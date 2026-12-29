package com.score.servlet;

import com.score.dao.CourseDao;
import com.score.dao.ScoreDao;
import com.score.entity.Course;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * 教师端：课程管理 Servlet
 * 动作：list / add / delete
 */
@WebServlet("/teacher/course")
public class CourseManageServlet extends HttpServlet {

    private final CourseDao courseDao = new CourseDao();
    private final ScoreDao scoreDao = new ScoreDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        doPost(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        if (action == null) {
            action = "list";
        }

        switch (action) {
            case "list":
                forwardList(req, resp);
                break;
            case "add":
                add(req, resp);
                break;
            case "delete":
                delete(req, resp);
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/teacher/course?action=list");
        }
    }

    /** 回课程列表页：错误提示随 request 带过去，由 JSP 统一渲染 */
    private void forwardList(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        List<Course> courses = courseDao.findAll();
        req.setAttribute("courses", courses);
        req.getRequestDispatcher("/teacher/courseList.jsp").forward(req, resp);
    }

    private void add(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String courseName = req.getParameter("courseName");
        String creditStr = req.getParameter("credit");
        String teacher = req.getParameter("teacher");

        if (courseName == null || courseName.trim().isEmpty()
                || teacher == null || teacher.trim().isEmpty()) {
            req.setAttribute("error", "课程名称和任课教师不能为空");
            forwardList(req, resp);
            return;
        }
        String trimmedName = courseName.trim();
        if (courseDao.existsByName(trimmedName)) {
            // FR-14 / E-CRS-01：同名课程不允许重复新增
            req.setAttribute("error", "课程已存在");
            forwardList(req, resp);
            return;
        }
        double credit = 1.0;
        if (creditStr != null && !creditStr.isEmpty()) {
            try {
                credit = Double.parseDouble(creditStr.trim());
            } catch (NumberFormatException ignored) {
                credit = 1.0;
            }
        }

        Course course = new Course();
        course.setCourseName(trimmedName);
        course.setCredit(credit);
        course.setTeacher(teacher.trim());
        courseDao.insert(course);
        resp.sendRedirect(req.getContextPath() + "/teacher/course?action=list");
    }

    private void delete(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String idStr = req.getParameter("id");
        if (idStr == null || idStr.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/teacher/course?action=list");
            return;
        }
        Long id = Long.valueOf(idStr);
        if (scoreDao.countByCourse(id) > 0) {
            // FR-15 / E-CRS-02：有成绩的课程不允许删除，课程与成绩都保持原样
            req.setAttribute("error", "该课程已有成绩，无法删除");
            forwardList(req, resp);
            return;
        }
        courseDao.delete(id);
        resp.sendRedirect(req.getContextPath() + "/teacher/course?action=list");
    }
}
