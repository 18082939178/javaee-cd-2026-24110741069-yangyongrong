-- =====================================================================
-- 演示脚本 99：清理所有演示痕迹，恢复到 02_init_data.sql 的基线状态
-- 执行：mysql -uroot -p --default-character-set=utf8mb4 student_score < db/demo/99_cleanup_demo.sql
-- 期望输出：t_user=6、t_student=5、t_course=4、t_score=20
-- =====================================================================

USE student_score;

-- 1. 删除回滚演示触发器
DROP TRIGGER IF EXISTS trg_demo_block_student_insert;
DROP TRIGGER IF EXISTS trg_demo_block_student_delete;

-- 2. 删除边界/规模演示成绩（基线学期的 20 条保留）
DELETE FROM t_score WHERE term <> '2025-2026-1';

-- 3. 删除演示期间可能新增的 202399xx 测试学生及其账号（按删除顺序：成绩→学生→账号）
DELETE FROM t_score WHERE student_id IN (SELECT id FROM t_student WHERE student_no LIKE '202399%');
DELETE FROM t_student WHERE student_no LIKE '202399%';
DELETE FROM t_user WHERE username LIKE '202399%';

-- 4. 核对基线
SELECT (SELECT COUNT(*) FROM t_user)    AS t_user_cnt,
       (SELECT COUNT(*) FROM t_student) AS t_student_cnt,
       (SELECT COUNT(*) FROM t_course)  AS t_course_cnt,
       (SELECT COUNT(*) FROM t_score)   AS t_score_cnt,
       (SELECT COUNT(*) FROM information_schema.TRIGGERS
         WHERE TRIGGER_SCHEMA = 'student_score' AND TRIGGER_NAME LIKE 'trg_demo_%') AS demo_triggers;
