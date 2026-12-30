-- =====================================================================
-- 演示脚本 02：事务回滚见证触发器（可选，仅用于演示/答辩，测完务必清理）
-- 前置：已执行 db/01_schema.sql 与 db/02_init_data.sql
-- 原理：StudentDao 只有两处事务——insert（t_user → t_student）与 delete（t_score → t_student → t_user）。
--       要让事务在中途失败，用触发器在「第二步」抛 SQLSTATE 45000，模拟数据库报错：
--         · trg_demo_block_student_insert：向 t_student 插入 class_name='演示回滚' 的行时失败
--           → 第一步已插入的 t_user 必须被回滚掉（t_user 里查不到该学号）
--         · trg_demo_block_student_delete：删除 student_no='20230103' 的学生时失败
--           → 第一步已删除的 t_score 必须被回滚回来（该生 4 条成绩仍在）
-- 执行：mysql -uroot -p --default-character-set=utf8mb4 student_score < db/demo/02_rollback_triggers.sql
-- 清理：mysql -uroot -p --default-character-set=utf8mb4 student_score < db/demo/99_cleanup_demo.sql
-- =====================================================================

USE student_score;

DROP TRIGGER IF EXISTS trg_demo_block_student_insert;
DROP TRIGGER IF EXISTS trg_demo_block_student_delete;

DELIMITER $$

CREATE TRIGGER trg_demo_block_student_insert
BEFORE INSERT ON t_student
FOR EACH ROW
BEGIN
    IF NEW.class_name = '演示回滚' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'demo: 模拟 t_student 写入失败，用于观察 insert 事务回滚';
    END IF;
END$$

CREATE TRIGGER trg_demo_block_student_delete
BEFORE DELETE ON t_student
FOR EACH ROW
BEGIN
    IF OLD.student_no = '20230103' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'demo: 模拟 t_student 删除失败，用于观察 delete 事务回滚';
    END IF;
END$$

DELIMITER ;

-- 核对：应返回 2 行
SELECT TRIGGER_NAME, EVENT_MANIPULATION, EVENT_OBJECT_TABLE, ACTION_TIMING
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'student_score' AND TRIGGER_NAME LIKE 'trg_demo_%'
ORDER BY TRIGGER_NAME;
