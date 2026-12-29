package com.score.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

/**
 * 数据库连接工具类（JDBC + MySQL 8）
 */
public class DBUtil {

    /** 驱动类 */
    private static final String DRIVER = "com.mysql.cj.jdbc.Driver";
    /** 默认连接地址：可用环境变量 DB_URL 覆盖，不改代码即可换库/端口 */
    private static final String DEFAULT_URL = "jdbc:mysql://localhost:3306/student_score"
            + "?useUnicode=true&characterEncoding=utf8"
            + "&serverTimezone=Asia/Shanghai"
            + "&useSSL=false&allowPublicKeyRetrieval=true";
    private static final String DEFAULT_USERNAME = "root";
    private static final String DEFAULT_PASSWORD = "123456";

    /** 生效值：环境变量优先，未设置时回退到上方默认值 */
    private static final String URL = env("DB_URL", DEFAULT_URL);
    private static final String USERNAME = env("DB_USER", DEFAULT_USERNAME);
    private static final String PASSWORD = env("DB_PASSWORD", DEFAULT_PASSWORD);

    /** 读取环境变量；空值与未设置都回退到默认值，避免把空串当成密码 */
    private static String env(String key, String fallback) {
        String value = System.getenv(key);
        return (value == null || value.trim().isEmpty()) ? fallback : value.trim();
    }

    static {
        try {
            Class.forName(DRIVER);
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("MySQL 驱动加载失败，请检查依赖", e);
        }
    }

    /** 获取数据库连接 */
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }

    /** 关闭资源（连接、语句、结果集） */
    public static void close(Connection conn, Statement stmt, ResultSet rs) {
        if (rs != null) {
            try {
                rs.close();
            } catch (SQLException ignored) {
            }
        }
        if (stmt != null) {
            try {
                stmt.close();
            } catch (SQLException ignored) {
            }
        }
        if (conn != null) {
            try {
                conn.close();
            } catch (SQLException ignored) {
            }
        }
    }

    public static void close(Connection conn, Statement stmt) {
        close(conn, stmt, null);
    }
}
