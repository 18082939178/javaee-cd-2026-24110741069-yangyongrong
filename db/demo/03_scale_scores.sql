-- =====================================================================
-- 演示脚本 03：规模演示数据（可选，不属于初始化基线）
-- 前置：已执行 db/01_schema.sql 与 db/02_init_data.sql（基线 20 条成绩）
-- 作用：用 MySQL 8 递归 CTE 为现有 5 名学生 × 4 门课程再各生成 9 个学期（2016-2017-1 ~ 2024-2025-1），
--       新增 5 × 4 × 9 = 180 条，t_score 合计 200 条，用于演示列表分页/筛选与聚合在百行级的响应
--       （对照数据库设计说明书第 7 节：演示基线 20 条 = 最小可复算集，200 条 = 教学班一学期量级，
--        估算的 800 条/年 = 50 人 × 8 门 × 2 学期）
-- 执行：mysql -uroot -p --default-character-set=utf8mb4 student_score < db/demo/03_scale_scores.sql
-- 清理：mysql -uroot -p --default-character-set=utf8mb4 student_score < db/demo/99_cleanup_demo.sql
-- 分数生成规则：50 + MOD(student_id*37 + course_id*53 + n*29, 101)/2，落在 50.00~100.00，步长 0.5
-- =====================================================================

USE student_score;

-- 可重复执行：先清掉 2025-2026-1 之外的演示学期
DELETE FROM t_score WHERE term <> '2025-2026-1';

INSERT INTO t_score (student_id, course_id, score, term)
WITH RECURSIVE seq(n) AS (
    SELECT 1
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 9
)
SELECT s.id,
       c.id,
       50 + MOD(s.id * 37 + c.id * 53 + seq.n * 29, 101) / 2,
       CONCAT(2015 + seq.n, '-', 2016 + seq.n, '-1')
FROM t_student s
CROSS JOIN t_course c
CROSS JOIN seq;

-- 核对：总数应为 200（基线 20 + 新增 180）
SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT term) AS terms,
       MIN(score) AS min_score,
       MAX(score) AS max_score
FROM t_score;
