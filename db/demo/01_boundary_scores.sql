-- =====================================================================
-- 演示脚本 01：边界成绩数据（可选，不属于初始化基线）
-- 前置：已执行 db/01_schema.sql 与 db/02_init_data.sql（基线 20 条成绩）
-- 执行顺序（重要，第三、四轮评语要求写明）：
--   1) 先用基线 20 条完成常规演示（列表 / 统计 / 导出），此时 85.0% 及格率、JavaEE 均分 76.8 等数字可复算；
--   2) 再执行本脚本：新增 8 条（学期 2026-2027-1），总条数变 28，统计与及格率随之变化，口播时要说明口径；
--   3) 演示结束执行 db/demo/99_cleanup_demo.sql，复位到 6 账号 / 5 学生 / 4 课程 / 20 成绩。
--   本脚本可重复执行（先 DELETE 学期 2026-2027-1 再 INSERT），不会影响基线 20 条。
-- 作用：为「成绩边界值」演示/测试补充 8 条合法边界数据（学期 2026-2027-1），
--       覆盖 0.00 / 100.00 / 59.50（差 0.5 分及格）/ 60.00 / 89.50（差 0.5 分优秀）/
--       90.00 / 99.99（两位小数上限）/ 0.01（两位小数下限）
-- 执行：mysql -uroot -p --default-character-set=utf8mb4 student_score < db/demo/01_boundary_scores.sql
-- 清理：mysql -uroot -p --default-character-set=utf8mb4 student_score < db/demo/99_cleanup_demo.sql
-- 注意：999.99、-1 这类非法值故意不放进 SQL——t_score 有 CHECK (score BETWEEN 0 AND 100)，
--       它们由应用层 ScoreServlet.validateScore 拦截（TC-27、TC-28），演示时应从页面或 curl 输入。
--       系统没有批量导入功能，边界值一律逐条从录入/修改表单输入；本脚本只负责预置合法边界。
-- =====================================================================

USE student_score;

-- 可重复执行：先清掉本脚本自己的学期数据
DELETE FROM t_score WHERE term = '2026-2027-1';

INSERT INTO t_score (student_id, course_id, score, term) VALUES
(1, 1,   0.00, '2026-2027-1'),
(1, 2, 100.00, '2026-2027-1'),
(1, 3,  59.50, '2026-2027-1'),
(1, 4,  60.00, '2026-2027-1'),
(2, 1,  89.50, '2026-2027-1'),
(2, 2,  90.00, '2026-2027-1'),
(2, 3,  99.99, '2026-2027-1'),
(2, 4,   0.01, '2026-2027-1');

-- 核对：应为 8 条，min=0.00，max=100.00
SELECT COUNT(*) AS demo_rows, MIN(score) AS min_score, MAX(score) AS max_score
FROM t_score WHERE term = '2026-2027-1';
