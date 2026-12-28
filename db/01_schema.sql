-- =====================================================================
-- 班级学生成绩管理系统  01 建库与建表脚本
-- 数据库：MySQL 8.0  字符集：utf8mb4
-- 执行顺序：01_schema.sql → 02_init_data.sql
-- 执行方式：mysql -u root -p < db/01_schema.sql
-- =====================================================================

DROP DATABASE IF EXISTS student_score;
CREATE DATABASE student_score DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE student_score;

-- ---------------------------------------------------------------------
-- 1. 用户表（教师 / 学生共用登录账号）
--    role: 1 = 教师, 0 = 学生
--    password 存 MD5 值，默认密码均为 123456
--    为何用单表存两类账号：两类角色的登录流程完全一致，
--    差异只在 role 一列，分表会带来两套认证代码，收益为零。
-- ---------------------------------------------------------------------
CREATE TABLE t_user (
    id          BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键',
    username    VARCHAR(50)  NOT NULL COMMENT '登录名',
    password    CHAR(32)     NOT NULL COMMENT 'MD5加密后的密码',
    role        TINYINT      NOT NULL DEFAULT 0 COMMENT '角色：1教师 0学生',
    name        VARCHAR(50)  NOT NULL COMMENT '姓名',
    PRIMARY KEY (id),
    UNIQUE KEY uk_username (username)
) ENGINE=InnoDB COMMENT='用户表';

-- ---------------------------------------------------------------------
-- 2. 学生信息表
--    user_id 与学生账号一对一，删除账号前必须先处理学生记录（外键约束保证）
-- ---------------------------------------------------------------------
CREATE TABLE t_student (
    id          BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键',
    student_no  VARCHAR(20)  NOT NULL COMMENT '学号',
    name        VARCHAR(50)  NOT NULL COMMENT '姓名',
    class_name  VARCHAR(50)  NOT NULL COMMENT '班级',
    user_id     BIGINT       NOT NULL COMMENT '关联登录账号ID',
    PRIMARY KEY (id),
    UNIQUE KEY uk_student_no (student_no),
    KEY idx_class (class_name),
    CONSTRAINT fk_student_user FOREIGN KEY (user_id) REFERENCES t_user (id)
) ENGINE=InnoDB COMMENT='学生信息表';

-- ---------------------------------------------------------------------
-- 3. 课程表
-- ---------------------------------------------------------------------
CREATE TABLE t_course (
    id           BIGINT        NOT NULL AUTO_INCREMENT COMMENT '主键',
    course_name  VARCHAR(100)  NOT NULL COMMENT '课程名称',
    credit       DECIMAL(2,1)  NOT NULL DEFAULT 1.0 COMMENT '学分',
    teacher      VARCHAR(50)   NOT NULL COMMENT '任课教师',
    PRIMARY KEY (id)
) ENGINE=InnoDB COMMENT='课程表';

-- ---------------------------------------------------------------------
-- 4. 成绩表
--    uk_stu_course_term 保证"同一学生 + 同一课程 + 同一学期"只有一条记录，
--    这是重复录入的数据库层兜底；chk_score_range 保证分数在 0~100。
--    应用层先查重再插入是为了给出友好提示，数据库约束是为了防止并发穿透。
-- ---------------------------------------------------------------------
CREATE TABLE t_score (
    id          BIGINT        NOT NULL AUTO_INCREMENT COMMENT '主键',
    student_id  BIGINT        NOT NULL COMMENT '学生ID',
    course_id   BIGINT        NOT NULL COMMENT '课程ID',
    score       DECIMAL(5,2)  NOT NULL COMMENT '成绩（0~100）',
    term        VARCHAR(20)   NOT NULL COMMENT '学期，如 2025-2026-1',
    create_time DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '录入时间',
    PRIMARY KEY (id),
    UNIQUE KEY uk_stu_course_term (student_id, course_id, term),
    KEY idx_course (course_id),
    CONSTRAINT fk_score_student FOREIGN KEY (student_id) REFERENCES t_student (id),
    CONSTRAINT fk_score_course  FOREIGN KEY (course_id)  REFERENCES t_course (id),
    CONSTRAINT chk_score_range  CHECK (score >= 0 AND score <= 100)
) ENGINE=InnoDB COMMENT='成绩表';
