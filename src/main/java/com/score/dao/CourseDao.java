package com.score.dao;

import com.score.entity.Course;
import com.score.util.DBUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 * 课程数据访问对象
 */
public class CourseDao {

    /**
     * 查询全部课程
     */
    public List<Course> findAll() {
        String sql = "SELECT id, course_name, credit, teacher FROM t_course ORDER BY id";
        List<Course> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapRow(rs));
            }
            return list;
        } catch (SQLException e) {
            throw new RuntimeException("查询课程列表失败", e);
        } finally {
            DBUtil.close(conn, ps, rs);
        }
    }

    /**
     * 根据 ID 查询课程
     */
    public Course findById(Long id) {
        String sql = "SELECT id, course_name, credit, teacher FROM t_course WHERE id = ?";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setLong(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                return mapRow(rs);
            }
            return null;
        } catch (SQLException e) {
            throw new RuntimeException("查询课程失败", e);
        } finally {
            DBUtil.close(conn, ps, rs);
        }
    }

    /**
     * 判断同名课程是否已存在（FR-14 / E-CRS-01）
     * 同名判定忽略首尾空格，由调用方先 trim
     */
    public boolean existsByName(String courseName) {
        String sql = "SELECT COUNT(*) FROM t_course WHERE course_name = ?";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, courseName);
            rs = ps.executeQuery();
            rs.next();
            return rs.getInt(1) > 0;
        } catch (SQLException e) {
            throw new RuntimeException("检查课程名称失败", e);
        } finally {
            DBUtil.close(conn, ps, rs);
        }
    }

    /**
     * 新增课程
     */
    public void insert(Course course) {
        String sql = "INSERT INTO t_course (course_name, credit, teacher) VALUES (?, ?, ?)";
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, course.getCourseName());
            ps.setDouble(2, course.getCredit());
            ps.setString(3, course.getTeacher());
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("新增课程失败", e);
        } finally {
            DBUtil.close(conn, ps);
        }
    }

    /**
     * 删除课程（只删 t_course 单表单行）。
     *
     * <p><b>事务说明</b>：本方法不涉及跨表操作，故无需事务（{@code setAutoCommit(false)} 等一概不用）。
     * 早期版本曾在事务内级联删除 t_score，第二轮整改已改为「有成绩拒绝删除」：
     * 调用方 {@code CourseManageServlet.delete} 先调 {@code ScoreDao.countByCourse(id) > 0}
     * 拦截并提示「该课程已有成绩，无法删除」（E-10 / E-CRS-02）；即使并发穿透，
     * 外键 {@code fk_score_course} 也会阻止删除，因此数据库层限制仍然成立。</p>
     *
     * @param id 课程主键 t_course.id
     */
    public void delete(Long id) {
        String sql = "DELETE FROM t_course WHERE id = ?";
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setLong(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("删除课程失败", e);
        } finally {
            DBUtil.close(conn, ps);
        }
    }

    private Course mapRow(ResultSet rs) throws SQLException {
        Course c = new Course();
        c.setId(rs.getLong("id"));
        c.setCourseName(rs.getString("course_name"));
        c.setCredit(rs.getDouble("credit"));
        c.setTeacher(rs.getString("teacher"));
        return c;
    }
}
