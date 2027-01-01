# 班级学生成绩管理系统（StudentScoreManager）

> 《Java EE 及高级开发课程设计》课程设计成果 —— 教师录入与管理成绩、学生查询本人成绩、按课程/班级统计平均分与及格率。

| 项 | 内容 |
|---|---|
| 课程 | Java EE 及高级开发课程设计（课程编号 I123S00102，3 学分，第 5–16 周） |
| 题目 | 班级学生成绩管理系统 |
| 抽题编号 | 见《选题确认单》（题库编号以任课教师下发的确认单为准，本文不臆造） |
| 姓名 | 杨泳荣 |
| 学号 | 24110741069 |
| 班级 | 软工二班 |
| 院系 | 昆明学院 信息工程学院 软件工程专业 2024 级 |
| 任课教师 | 骆霄 |
| 仓库地址 | https://github.com/18082939178/javaee-cd-2026-24110741069-yangyongrong |
| 仓库命名规则 | `javaee-cd-{年份}-{学号}-{姓名拼音}` |
| 技术基线 | Java EE 8（`javax.servlet`）+ Servlet/JSP/JSTL + JDBC + MySQL 8.0 + Tomcat 9 + Maven |
| 当前版本 | v1.6（四轮评语整改完成；答辩材料见 `docs/答辩/`） |

---

## 一、文档导航

按课程《设计方案》表 3 的目录要求组织，全部交付文档如下：

| 类别 | 文档 | 路径 | 内容 |
|---|---|---|---|
| 总览 | 本文件 | `README.md` | 题目、技术栈、运行步骤、目录说明、AI 使用声明 |
| 需求 | 需求规格说明书 | `docs/需求/需求规格说明书.md` | 系统边界（含 2.1.1 可执行验收标准）、用例图、15 个用例、主流程与异常流程、FR-01~FR-34、BR-01~08、NFR-01~07、E-01~E-20、需求追溯矩阵、验收标准 |
| 设计 | 架构设计说明书 | `docs/设计/架构设计说明书.md` | 分层/模块/部署图、17 个 JSP 清单、10 条 ADR（含被否决方案与代价、Filter 与拦截器对比）、DAO 事务与安全架构（含 XSS 关卡复核记录）、分层检查命令、扩展性分析 |
| 设计 | 数据库设计说明书 | `docs/设计/数据库设计说明书.md` | ER 图、4 表字段明细、约束与索引、范式分析、阈值双位置标注、数据量估算（教学班/全校双口径）与三层测试数据生成策略 |
| 设计 | 接口清单 | `docs/设计/接口清单.md` | 10 个端点契约、统一错误属性 `error`、22 个接口码 ↔ 需求异常编号 ↔ 代码分支对照、验证码图片规格、请求响应示例 |
| 测试 | 测试用例集 | `docs/测试/测试用例集.md` | 60 条功能用例 + 9 条安全用例；每条带「关联异常编号」列，§10 为 E-01~E-20 反向覆盖表 |
| 测试 | 测试报告 | `docs/测试/测试报告.md` | 环境、3.1~3.8 共 78 条实测明细（含两轮真机回归）、统计页真实数值、静态检查、未覆盖项声明 |
| 测试 | 缺陷登记与回归记录 | `docs/测试/缺陷登记与回归记录.md` | DEF-01~17，含代码缺陷修复与回归记录、文档不一致的修正 |
| 测试 | 安全自查表 | `docs/测试/安全自查表.md` | 12 项检查，含 3 项中危如实声明与改进路径 |
| 答辩 | 答辩演示脚本 | `docs/答辩/答辩演示脚本.md` | 10 分钟（陈述与演示 6 分钟 + 质询 4 分钟）时间轴、开场前 10 分钟检查（含 8080 被 Steam 占用处理）、主流程演示表、评委指定操作速查、演示后复位、应急处理、数据口径速查 |
| 答辩 | 答辩问答手册 | `docs/答辩/答辩问答手册.md` | 质询 4 分钟追问题库（需求/架构/6 张代码走查卡/数据库事务/安全/测试/过程/AI/压力题）、评语中不成立项的固定口径、答题结构、禁忌清单、上场前自测 10 问 |
| 答辩 | 答辩题应答稿 | `docs/答辩/答辩题应答稿.md` | 只上传视频场次的 5 道生成题逐题应答：改密调用链行号、HTTP 明文与强制 HTTPS 五层改造、旧密码错误演示与 200 状态码、篡改 userId 的水平越权演示、`ScoreDao.findList` 参数绑定前后对比、10 分钟录像时间表与录制检查 |
| 答辩 | 答辩 PPT | `docs/答辩/答辩PPT.pptx` | 8 页，对应 6 分钟陈述与演示（封面 / 边界 / 架构 / 三条 ADR / 质量 / 演示路径 / AI 与迭代 / 结束） |
| 迭代 | 评语回应台账 | `docs/迭代/评语回应台账.md` | 第一至四轮共 43 条评语（14 + 10 + 10 + 9）逐条回应：问题定位 → 修改文件 → 提交号 → 是否闭环；含经核实不成立项的复核命令 |
| 答辩 | AI 使用说明 | `docs/答辩/AI使用说明.md` | L1/L2/L3 分级、本项目的 AI 使用边界、未采纳建议 |
| 总结 | 工程总结报告 | `docs/工程总结报告.md` | 目标达成、质量问题、设计取舍、可复用经验 |
| 运维 | 部署说明 | `docs/部署说明.md` | 从零部署五步、同机多实例端口改法、11 条故障分支与验证口径 |
| 运维 | 环境配置说明 | `docs/环境配置说明.md` | IDEA 导入、Tomcat 配置、JDK 与编码设置；第八节为演示准备（边界数据、规模数据、事务回滚 SQL 与实测输出） |
| 记录 | AI 使用日志 | `AI_LOG.md` | 分阶段 AI 协作记录、版本冲突记录、未采纳建议及原因 |
| 数据 | 数据库脚本 | `db/01_schema.sql`、`db/02_init_data.sql` | 建库建表 + 初始化数据（20 条成绩基线，分开便于重复初始化） |
| 数据 | 演示脚本（可选） | `db/demo/01_boundary_scores.sql`、`02_rollback_triggers.sql`、`03_scale_scores.sql`、`99_cleanup_demo.sql` | 边界成绩 8 条 / 回滚演示触发器 / 递归 CTE 扩到 200 条 / 清理复位，用法见环境配置说明第八节 |
| 归档 | 实验报告 | `实验报告/` | 本学期 8 次实验报告原件 |

---

## 二、技术栈

| 层 | 技术选型 | 选择理由（详见 ADR） |
|---|---|---|
| 表示层 | JSP + JSTL + EL + CSS（无前端框架） | 课程要求体现服务端渲染与 JSTL 使用（ADR-005） |
| 控制层 | Servlet 3.0+ 注解配置（`@WebServlet`），10 个 Servlet | 避免 web.xml 冗长，注解更直观 |
| 鉴权 | `Filter` 统一拦截（`@WebFilter("/*")`） | 一处控制全部路径，避免每个 Servlet 重复判权限（ADR-004） |
| 数据访问 | JDBC + DAO 模式，全部 `PreparedStatement` | 课程要求手写 JDBC，不使用 ORM/连接池（ADR-003） |
| 数据库 | MySQL 8.0（`utf8mb4`） | 实验室统一版本 |
| 容器 | Tomcat 9.0.x（Servlet 4.0，`javax` 命名空间） | 与实验室一致；Tomcat 10+ 的 `jakarta` 会导致 war 无法部署（ADR-002） |
| 构建 | Maven，打包 war | 一条命令出可部署产物 |
| JDK | 8（编译目标 1.8） | 实验室 JDK 基线 |

---

## 三、环境要求

| 组件 | 版本 | 说明 |
|---|---|---|
| JDK/JRE | 1.8 | 本项目基于 Java EE 8，需 `javax` 环境 |
| Maven | 3.6+ | 构建 war |
| MySQL | 8.0 | 库名 `student_score` |
| Tomcat | **9.0.x** | ⚠️ 不要用 Tomcat 10+，它改用 `jakarta.*`，本项目 war 会 404 |

---

## 四、运行步骤

### 0. 部署前确认环境变量、端口与数据库连接

第一轮评语指出 README「缺少具体的环境变量配置和数据库连接设置说明」，这一节把部署前必须确认的项列成清单，逐项打勾再往下走。

**① 环境变量（Windows，命令行 `set` 或系统属性里配）**

| 变量 | 应设为 | 怎么确认 | 不设的后果 |
|---|---|---|---|
| `JAVA_HOME` | JDK 8 根目录，如 `C:\Program Files\Java\jdk1.8.0_xxx` | `"%JAVA_HOME%\bin\java" -version` 输出 `1.8.0_xxx` | Maven 构建失败（`mvn` 找不到 javac） |
| `JRE_HOME` | JRE 8 根目录，如 `C:\Program Files\Java\jre1.8.0_491` | `"%JRE_HOME%\bin\java.exe" -version` | `catalina.bat` 启动报「JAVA_HOME/JRE_HOME 未设置」 |
| `CATALINA_HOME` | Tomcat 9 根目录，如 `D:\Tomcat9\apache-tomcat-9.0.123` | `"%CATALINA_HOME%\bin\version.bat"` 显示 `Server version: 9.0.x`、`JVM Version: 1.8.x` | 脚本找不到 Tomcat |
| `PATH` | 追加 `%JAVA_HOME%\bin` | `java -version` / `mvn -v` 能直接跑 | 每次都要写全路径 |

> 关键点：**`JAVA_HOME` 与 `JRE_HOME` 都必须是 8**。机器上装了多个 JDK 时，`catalina.bat` 会用 `JRE_HOME` 启动，若它指向 17/21，启动时虽不报错，但访问页面会抛 `UnsupportedClassVersionError`。

**② 端口**

| 端口 | 谁用 | 检查命令 | 端口被占时的处理 |
|---|---|---|---|
| 8080 | Tomcat HTTP | `netstat -ano \| findstr :8080` | 改 `%CATALINA_HOME%\conf\server.xml` 的 `<Connector port="8080">`，或杀掉占用进程 |
| 3306 | MySQL | `netstat -ano \| findstr :3306` | 一般只改 DBUtil 的 URL 端口即可 |
| 8005 | Tomcat shutdown | 同上 | 多实例并存时才会冲突，改 `server.xml` 的 `<Server port="8005">` |

**③ 数据库连接（这是最容易出错的一步）**

连接参数有**两种配置方式**（`DBUtil` 先读环境变量，未设置或为空时回退到源码默认常量）：

**方式 A（推荐，改环境变量，不必改源码）**：Tomcat 启动前设置，然后重启 Tomcat 生效。

| 环境变量 | 默认值（未设置时） | 说明 |
|---|---|---|
| `DB_URL` | `jdbc:mysql://localhost:3306/student_score?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai&useSSL=false&allowPublicKeyRetrieval=true` | 库名或端口不同就改；四个参数不要删（中文、时区、SSL、公钥获取） |
| `DB_USER` | `root` | 数据库账号 |
| `DB_PASSWORD` | `123456` | **换机器必须改** |

```bash
set DB_URL=jdbc:mysql://localhost:3306/student_score?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai&useSSL=false&allowPublicKeyRetrieval=true
set DB_USER=root
set DB_PASSWORD=你的密码
%CATALINA_HOME%\bin\catalina.bat run
```

写进 Tomcat 启动脚本（免每次 `set`，第三轮评语建议的「Tomcat 配置示例」）：在 `%CATALINA_HOME%\bin\setenv.bat` 里写下面三行，Tomcat 启动时自动加载；Linux / macOS 则在 `bin/setenv.sh` 用 `export` 或直接在终端导出后 `catalina.sh run`：

```bat
rem %CATALINA_HOME%\bin\setenv.bat
set "DB_URL=jdbc:mysql://localhost:3306/student_score?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai&useSSL=false&allowPublicKeyRetrieval=true"
set "DB_USER=root"
set "DB_PASSWORD=你的密码"
```

```bash
# Linux / macOS：二选一，写进 $CATALINA_HOME/bin/setenv.sh 或终端直接 export
export DB_URL='jdbc:mysql://localhost:3306/student_score?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai&useSSL=false&allowPublicKeyRetrieval=true'
export DB_USER=root
export DB_PASSWORD='你的密码'
$CATALINA_HOME/bin/catalina.sh run
```

> 注意：Windows 的 `setenv.bat` 必须放在 `bin` 目录且文件名固定为 `setenv.bat`；值里含 `&` 时整行要加双引号（如上），否则 `&` 会被 `cmd` 当命令分隔符截断。

**方式 B（改源码常量）**：在 `src/main/java/com/score/util/DBUtil.java` 的 `DEFAULT_URL` / `DEFAULT_USERNAME` / `DEFAULT_PASSWORD` 上改，改完要重新 `mvn package`。

> 2026-12-29 实测：默认（不设环境变量）`DBUtil.getConnection()` 成功；只设 `DB_PASSWORD=wrongpass` 时抛 `Access denied for user 'root'@'localhost'`；改回正确值或删除该变量即恢复。

改完用一条命令自检，不必等部署：

```bash
mysql -u root -p -e "SELECT COUNT(*) FROM student_score.t_score"
# 期望输出 20（初始化数据条数）
```

### 1. 初始化数据库

按顺序执行两个脚本（拆开的好处：改初始化数据不必重建表）：

```bash
# 建库建表（含索引、外键、注释）
mysql -u root -p < db/01_schema.sql

# 初始化数据（20 条成绩、4 门课、2 个班、6 个账号）
# Windows 下必须加 --default-character-set=utf8mb4，否则中文姓名报 ERROR 1366
mysql -u root -p --default-character-set=utf8mb4 student_score < db/02_init_data.sql
```

也可以在 Navicat / MySQL Workbench 里打开这两个文件依次执行。两个脚本都是可重复执行的幂等写法（建表用 `IF NOT EXISTS`，初始化数据先清后插）。

### 2. 配置数据库连接

优先用环境变量 `DB_URL` / `DB_USER` / `DB_PASSWORD`（见第 0 节 ③）；不想设环境变量时改 `src/main/java/com/score/util/DBUtil.java` 的默认常量（改后需重新打包）：

```java
private static final String DEFAULT_URL      = "jdbc:mysql://localhost:3306/student_score"
        + "?useUnicode=true&characterEncoding=utf8"
        + "&serverTimezone=Asia/Shanghai"
        + "&useSSL=false&allowPublicKeyRetrieval=true";
private static final String DEFAULT_USERNAME = "root";
private static final String DEFAULT_PASSWORD = "123456";   // 改成你的密码
```

### 3. 构建 war

```bash
mvn clean package -DskipTests
# 产物：target/StudentScoreManager.war
```

### 4. 部署到 Tomcat 9

```bash
# 方式 A：拷贝 war 到 webapps（推荐，与生产一致）
copy target\StudentScoreManager.war %CATALINA_HOME%\webapps\

# 方式 B：IDEA 中配 Tomcat 运行 war exploded（开发时更快）
```

启动 Tomcat（注意 JRE 必须是 1.8）：

```bash
set JAVA_HOME=C:\Program Files\Java\jdk1.8.0_xxx
set JRE_HOME=C:\Program Files\Java\jre1.8.0_491
%CATALINA_HOME%\bin\catalina.bat run
```

### 5. 验证部署

```bash
curl http://localhost:8080/StudentScoreManager/health.jsp
# 期望：STATUS=OK;DB=UP;APP=StudentScoreManager;CONTAINER=Tomcat9;TIME=...
```

`DB=UP` 表示容器与数据库都通了。若 `DB=DOWN`，先查 MySQL 是否启动、账号密码是否改对。

### 6. 登录

浏览器打开 `http://localhost:8080/StudentScoreManager/login`，用下方测试账号登录。

### 7. 常见部署失败对照表

按上面步骤走仍起不来时，先在这里对号入座（都是本项目实际踩过的）：

| 现象 | 最可能的原因 | 处理 |
|---|---|---|
| 全站 404，日志无报错 | 用了 Tomcat 10+，它只认 `jakarta.*` | 换回 Tomcat 9.0.x，这是最常见的一条 |
| 全站 404，日志显示 `Context [/StudentScoreManager]` 启动成功 | 访问路径漏了 context 名 | 认清 `webapps` 下的目录名/war 名，路径为 `/{war 名}/login` |
| 页面能开，登录后提示「页面出错了」，错误信息含「查询…失败」 | DBUtil 密码或库名不对，DAO 抛了 `RuntimeException` | 改 DBUtil 三常量 → 重新 `mvn package` → 重新部署 |
| `health.jsp` 显示 `DB=DOWN` | MySQL 服务没启动 / 端口不是 3306 | 启动 MySQL 服务，核对 `netstat` 与 URL 端口 |
| 中文全部显示成 `???` | 库或表不是 `utf8mb4` | 重跑 `db/01_schema.sql`，不要用旧库 |
| 启动正常，访问时抛 `UnsupportedClassVersionError` | `JRE_HOME` 指向了高版本 JDK | 把 `JRE_HOME` 改成 jre1.8.x |
| 刚刚改的 JSP 没生效 | 直接改了 `webapps` 下解压目录里的文件，又被 war 覆盖 | 改源码后重新 `mvn package` 再部署；临时验证可改解压目录但不要提交 |

### 8. 演示数据与事务回滚脚本（可选，答辩用）

第二轮评语要求演示时能直接展示「成绩边界值」与「事务回滚」。这两类数据不并进 `02_init_data.sql`（否则 85.0% 及格率、JavaEE 均分 76.8 等可复算结论会失效），而是固化在 `db/demo/` 下，用时加载、演示完一键复位：

```bash
# ① 边界成绩 8 条：0 / 100 / 59.5 / 60 / 89.5 / 90 / 99.99 / 0.01（学期 2026-2027-1）
mysql -uroot -p --default-character-set=utf8mb4 student_score < db/demo/01_boundary_scores.sql
# ② 规模演示：递归 CTE 新增 180 条，t_score 合计 200 条
mysql -uroot -p --default-character-set=utf8mb4 student_score < db/demo/03_scale_scores.sql
# ③ 事务回滚触发器：新增学生/删除学生各 1 个，在事务第二步抛 SQLSTATE 45000
mysql -uroot -p --default-character-set=utf8mb4 student_score < db/demo/02_rollback_triggers.sql
# ④ 演示完清理，恢复 6 账号 / 5 学生 / 4 课程 / 20 成绩
mysql -uroot -p --default-character-set=utf8mb4 student_score < db/demo/99_cleanup_demo.sql
```

完整步骤、核对 SQL、预期结果与本轮实测输出见 `docs/环境配置说明.md` 第八节；脚本逐条说明见 `docs/设计/数据库设计说明书.md` §7.2。

---

## 五、测试账号

| 角色 | 用户名 | 初始密码 | 说明 |
|---|---|---|---|
| 教师 | `teacher01` | `123456` | 张老师，可管理学生/课程/成绩、查看统计、导出 CSV |
| 学生 | `stu001` ~ `stu005` | `123456` | 王小明、李小红、赵大勇、陈静怡、刘子豪，只看本人成绩 |

> 密码在库中以 MD5 存储；首次登录后可在「修改密码」页改成自己的密码。

---

## 六、功能清单

**教师端**

| 功能 | 说明 | 对应需求 |
|---|---|---|
| 登录 / 登出 | 账号 + 密码 + 图形验证码，验证码一次失效 | FR-01、FR-02、FR-03 |
| 修改密码 | 校验原密码，新密码 6~20 位，两次一致，不与原密码相同 | FR-04 |
| 学生管理 | 新增（自动建登录账号，初始密码 123456）、编辑（学号只读，姓名/班级为空有提示）、删除（事务级联删成绩与账号） | FR-10~FR-13 |
| 课程管理 | 新增（同名课程拒绝：`课程已存在`）、删除（**有成绩的课程拒绝删除**：`该课程已有成绩，无法删除`，课程与成绩均保留） | FR-14、FR-15 |
| 成绩录入 | 选学生/课程/学期，0~100 分，支持两位小数；非数字、越界、重复录入均拦截 | FR-16、FR-17 |
| 成绩查询 | 按课程、班级筛选 | FR-18 |
| 成绩修改 / 删除 | 可改分数与学期，仍受 0~100、两位小数与 `(学生,课程,学期)` 唯一性约束；非法输入回显提示不静默 | FR-19、FR-20 |
| CSV 导出 | 跟随当前筛选，UTF-8 BOM，Excel 直接打开不乱码，字段含逗号自动转义 | FR-21 |
| 成绩统计 | 按课程 / 按班级：平均分、及格率、优秀率、最高最低、不及格人数 | FR-22、FR-23 |
| 成绩段分布 | 五段（<60/60~69/70~79/80~89/90~100）条形图，纯 CSS | FR-24 |
| 不及格预警 | 顶部提示存在不及格成绩的项目数与人数 | FR-25 |

**学生端**

| 功能 | 说明 | 对应需求 |
|---|---|---|
| 本人成绩 | 只查会话中的 studentId，不接受外部传参；标注是否及格 | FR-30、FR-31 |
| 个人统计 | 门数、均分、最高、最低、及格门数、及格率 | FR-32 |
| 班级排名 | 每门课的班内名次，同分按学号小者优先 | FR-33 |
| 学习预警 | 本人不及格门数提示 | FR-34 |

**差异化特色（7 项）**

| 特色 | 一句话说明 |
|---|---|
| 图形验证码 | 4 位去混淆字符 + 干扰线，点击刷新，忽略大小写，校验后即失效 |
| 事务级联删除 | 删学生时成绩与账号一并回滚或一并成功，不留孤儿数据 |
| CSV 带 BOM | 解决 Excel 打开中文乱码这一常见坑，且做字段转义 |
| 成绩段可视化 | 不引任何图表库，纯 CSS 画五段条形图，答辩可离线演示 |
| 班内排名徽章 | 同分规则明确（学号小者优先），不是「并列第 1」这种含糊处理 |
| 统一中文错误页 | 越权返回 403 仍保留状态码，但给出中文原因与返回入口，不用 Tomcat 英文默认页 |
| 探活页 | 一条 `curl` 就能判断「容器活着没有 + 数据库通不通」，部署排障的第一步 |

---

## 七、目录结构

```
StudentScoreManager
├── README.md                          # 本文件
├── AI_LOG.md                          # AI 使用日志（分阶段 + 未采纳建议）
├── pom.xml                            # Maven：war 打包、JDK 1.8、依赖 servlet/jstl/mysql
├── db/
│   ├── 01_schema.sql                  # 建库、4 张表、索引、外键、字段注释
│   └── 02_init_data.sql               # 初始化数据：2 班 / 4 课 / 6 账号 / 20 条成绩
├── docs/
│   ├── 需求/需求规格说明书.md
│   ├── 设计/架构设计说明书.md
│   ├── 设计/数据库设计说明书.md
│   ├── 设计/接口清单.md
│   ├── 测试/测试用例集.md
│   ├── 测试/测试报告.md
│   ├── 测试/缺陷登记与回归记录.md
│   ├── 测试/安全自查表.md
│   ├── 答辩/答辩演示脚本.md
│   ├── 答辩/答辩题应答稿.md
│   ├── 答辩/AI使用说明.md
│   ├── 工程总结报告.md
│   ├── 部署说明.md
│   ├── 环境配置说明.md
│   └── 仓库与令牌说明.md
├── 实验报告/                          # 本学期 8 份实验报告
└── src/main/
    ├── java/com/score/
    │   ├── entity/                    # User、Student、Course、Score、StatItem
    │   ├── dao/                       # UserDao、StudentDao、CourseDao、ScoreDao
    │   ├── servlet/                   # 登录、改密、学生、课程、成绩、统计、导出、学生端
    │   ├── filter/AuthFilter.java     # 登录校验 + 角色隔离 + 中文 403
    │   └── util/                      # DBUtil（JDBC）、MD5Util
    └── webapp/
        ├── login.jsp、changePwd.jsp、health.jsp
        ├── css/style.css
        ├── teacher/                   # 教师端 7 个页面
        └── student/                   # 学生端 2 个页面
```

---

## 八、分支与版本标签

按课程《设计方案》要求执行：`main` 为可运行主干，`dev` 为集成分支，功能在 `feature/*` 上开发，经 Pull Request 合入 `dev`，节点验收后再合入 `main`。

| 里程碑 | 标签 | 对应状态 |
|---|---|---|
| 需求冻结 | `v0.1` | 需求规格说明书 v0.1 定稿，用例与 FR 编号确定 |
| 架构评审通过 | `v0.2` | ADR、分层图、数据库设计、接口清单齐备 |
| 中期一 | `v0.3` | 核心闭环（登录→录入→统计）可演示 |
| 中期版本 | `v0.5` | 导出、排名、预警等特色功能完成 |
| 答辩版本 | `v1.0` | 文档、测试、安全自查齐全，可部署可演示 |

### 8.1 每个分支的用途（逐一说明）

第一轮评语指出「有 9 个分支但未在文档中说明各分支用途」，这里逐条登记：

| 分支 | 建它做什么 | 对应 PR | 现状 |
|---|---|---|---|
| `main` | 可演示主干，只接受来自 `dev` 的合并，每次合并打一个版本标签 | #8 | 长期保留 |
| `dev` | 集成分支，所有功能分支先合到这里，跑通再上 `main` | — | 长期保留 |
| `feature/repo-structure` | 把散乱目录重构为 Maven 标准结构（`src/main/java`、`webapp`、`db`、`docs`），是后续所有工作的地基 | #1 | 已合并，保留作过程证据 |
| `feature/requirement-v02` | 需求规格说明书 v0.2 重写：15 个用例、FR-01~34、BR、NFR、追溯矩阵 | #2 | 已合并 |
| `feature/design-adr` | 10 条 ADR、分层图、数据库设计说明书、接口清单 | #3 | 已合并 |
| `feature/auth-guard` | 越权双向拦截（`AuthFilter`）+ 403 中文页改造（DEF-02 的修复） | #4 | 已合并 |
| `feature/test-suite` | 测试用例集、测试报告、缺陷登记、安全自查表四件套 | #5 | 已合并 |
| `feature/readme` | README 与 AI_LOG 定稿 | #6 | 已合并 |
| `feature/deliverables` | 实验报告、答辩演示脚本、工程总结、部署说明 | #7 | 已合并 |
| `feature/review-r1` | 第一轮评语整改：需求边界验收标准、异常编号、ADR 权衡、数据库 DDL 对照、接口参数、README 部署清单与 AI_LOG 实验十 | 已合并 | 已合并到 `dev` / `main` |
| `feature/review-r1-fix` | 第一轮评语整改（代码侧补齐）：7 个 JSP 去 `<%=`、错误属性统一 `error`、DEF-08~14 修复（课程重名/删课拦截/学生编辑提示/小数位校验/学号不可改/成绩修改支持学期）、DBUtil 环境变量覆盖、文档与代码一致性复核 | fast-forward 并入 `dev`，再由 `dev` 合并到 `main` | 已合并到 `dev` / `main`（v1.2） |
| `feature/review-r2-fix` | 第二轮评语整改：用例补「关联异常编号」列与 15 条缺口用例；接口清单补验证码图片规格与需求异常编号列；`StudentDao` 事务 JavaDoc + `resetAutoCommit`；`db/demo/` 边界/规模/回滚脚本；环境配置说明第八节、测试报告 3.8、DEF-15~17 | fast-forward 并入 `dev`，再由 `dev` 合并到 `main` | 已合并到 `dev` / `main`（v1.3） |
| `feature/defense-prep` | **答辩准备**：答辩演示脚本重写为 10 分钟 v2.0（对齐 v1.3 全部数字与口径）；新增答辩问答手册（30+ 题、6 张代码走查卡、评语不成立项口径）；答辩 PPT 8 页同步 v1.3；验证码字符集说明更正（剔除 0/O/1/I，不含 L） | fast-forward 并入 `dev`，再由 `dev` 合并到 `main` | 已合并到 `dev` / `main`（v1.4） |
| `feature/defense-questions` | **视频答辩题应答**：新增答辩题应答稿（2026-12-30 平台生成的 5 道题：改密调用链与行号、HTTP 明文与 HTTPS 改造、旧密码错误演示与状态码、篡改 userId 的水平越权、`ScoreDao.findList` 参数绑定对比、10 分钟录像时间表）；README 导航同步 | fast-forward 并入 `dev`，再由 `dev` 合并到 `main` | 已合并到 `dev` / `main`（v1.5） |
| `feature/fix-grade-2024` | **答辩材料勘误**：答辩演示脚本开场「2023 级」更正为「2024 级」，与 README 学籍信息、学号 24 级一致；README 分支表登记 | fast-forward 并入 `dev`，再由 `dev` 合并到 `main` | 已合并到 `dev` / `main`（v1.5.1） |
| `feature/review-r3-r4-fix` | **第三、四轮评语整改**（以文档核对与演示准备为主，零业务代码改动）：接口清单 v0.4（导出文件名规则按 `ExportServlet.java:47` 改为 `成绩导出_<毫秒时间戳>.csv`、§3.3 示例补时间戳、验证码补「不含中文 / 干扰线固定 6 条」与行号）；需求 v0.5（边界值数据来源与录入口径、无批量导入、TC-15 编号纠偏）；数据库 v0.5（§7.2 边界值测试场景与执行顺序）；架构 v0.6（5.2 答辩落点 + §8 新增 4 行一致性证据）；测试用例集 v0.4（TC-27 备注、TC-21/TC-48 回滚对照步骤）；`01_boundary_scores.sql` 顺序注释；README 补 `setenv.bat` / Linux 环境变量示例；台账补第三、四轮 19 条；AI_LOG 实验十三 | fast-forward 并入 `dev`，再由 `dev` 合并到 `main` | 已合并到 `dev` / `main`（v1.6） |

**为什么不删已合并的 feature 分支**：课程《设计方案》要求体现分支开发过程，删掉分支后 `git log --graph` 就看不出并行开发与 PR 合并的痕迹，评分项会丢。保留的成本只是分支列表长一点。若将来要求整洁，可批量删除已合并分支（`git branch -r --merged dev` 可列出全部候选），但**不在本轮擅自删**，因为它同时是提交过程的一部分证据。

### 8.2 提交信息规范与历史自查

格式：`类型(范围): 说明`，类型取 `feat|fix|refactor|docs|test|chore`，单次提交只做一件事。

第一轮评语提到「部分提交如 fix bug 过于笼统」。自查结果（`git log --pretty=%s` 全量扫描）：

| 项 | 实测 |
|---|---|
| 含 `fix bug` 之类无信息提交 | **0 条** |
| 类型前缀分布 | `docs` 31、`feat` 9、`chore` 5、`fix` 5、`test` 3、`refactor` 2 |
| 缺「(范围)」括号的早期提交 | 4 条：`init: 班级学生成绩管理系统 JavaEE 课程设计`、`chore: 初始化工程骨架与公共界面`、`docs: 补需求文档、架构与数据库设计、AI使用日志…`、`docs: 补仓库地址与令牌保存说明…` |
| 处理 | **不改历史**。改写已推送的提交信息等于伪造提交时序，课程《考核大纲》对此有明确否决条款；这 4 条属工程起步阶段的整体性提交，标题已能说明范围，故保留原样，仅在此登记 |


---

## 九、AI 工具使用声明

本课程允许使用 AI 编程助手，但要求分级留痕。本项目的声明如下：

| 项 | 声明 |
|---|---|
| 工具 | 豆包（桌面端，办公/工作模式） |
| 使用级别 | **L2（须声明）**：AI 参与生成代码片段与文档草稿，本人逐项审查、修改并在真机验证后才采用 |
| 未使用的级别 | L3 禁区内容（如伪造运行结果、改写提交时序）一律未做 |
| 使用范围 | 文档结构化改写、测试用例设计、报错排查思路、SQL 与 JSP 片段初稿 |
| 不使用范围 | 事务与资源关闭的关键路径、成绩统计 SQL 的最终口径、任何「需要真实发生」的结果数据 |
| 留痕位置 | [`AI_LOG.md`](AI_LOG.md)：分 9 个阶段记录「时间·工具·目的·提示要点·产出摘要·采纳与修改·运行验证」，另含 8 条与基线冲突的记录与 8 条未采纳建议及原因 |
| 可核查性 | 报告中出现的每个数值（平均分 76.8、及格率 85.0%、成绩 20 条等）均来自本机部署后的真实页面与 SQL 查询，可用 `docs/测试/测试报告.md` 逐项复现 |

---

## 十、已知限制（如实列出）

| 限制 | 影响 | 若要改进 |
|---|---|---|
| 数据库连接未池化 | 并发用户增多时连接建立开销大，极端情况连接耗尽 | 引入 HikariCP，`DBUtil` 改为取连接池连接，改动集中在 1 个类 |
| 密码 MD5 存储 | 无盐，弱口令可被彩虹表反查 | 换 BCrypt + 每用户盐；课程环境因历史数据一致性保留 MD5（ADR-006） |
| 验证码无失败次数限制 | 理论上可脚本爆破 | 会话内计数 + 连续失败锁定 5 分钟 |
| 无 CSRF Token | 依赖内网环境与 SameSite 默认策略 | 过滤器下发 Token，表单隐藏域携带（约 40 行） |
| 导出 CSV 无「学分」列 | 教务若按学分核对需另查 | 联表带出 `t_course.credit`（DEF-06） |

以上限制在 `docs/设计/架构设计说明书.md`、`docs/测试/安全自查表.md`、`docs/测试/缺陷登记与回归记录.md` 中均有对应条目，不是隐藏项。

---

## 十一、技术要点

- **`PreparedStatement` 全覆盖**：全项目无裸 `Statement`，动态条件只拼接固定片段、参数一律绑定（安全自查 SEC-01）。
- **`c:out` 转义**：JSP 不出现 `<%= %>` 直出，杜绝 XSS（SEC-02）。
- **Filter 统一鉴权**：`/teacher/*` 与 `/student/*` 按会话角色隔离，越权返回 403 中文页（SEC-04）。
- **事务保证一致性**：删学生、删课程等跨表操作在同一次连接内提交或回滚。
- **SQL 聚合而非内存计算**：统计口径由 `GROUP BY` 完成，避免「取全表再在 Java 里算」的性能与一致性双重问题（ADR-008）。
- **`.gitignore` 排除凭据**：令牌、`.env`、凭据文件不进仓库（SEC-09）。
