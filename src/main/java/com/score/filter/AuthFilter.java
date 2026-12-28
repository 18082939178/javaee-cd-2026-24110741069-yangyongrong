package com.score.filter;

import com.score.entity.User;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * 登录认证与角色权限过滤器
 * - 未登录用户统一跳转登录页
 * - /teacher/* 仅教师（role=1）可访问
 * - /student/* 仅学生（role=0）可访问
 */
@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        req.setCharacterEncoding("UTF-8");

        // 当前请求路径（去掉上下文路径）
        String uri = req.getRequestURI();
        String ctx = req.getContextPath();
        String path = uri.substring(ctx.length());

        // 放行资源：登录页、登录/退出接口、验证码、健康检查、静态资源
        if (path.equals("/login.jsp") || path.equals("/login")
                || path.equals("/logout") || path.equals("/verifyCode")
                || path.equals("/health.jsp")
                || path.startsWith("/css/")
                || path.startsWith("/js/")) {
            chain.doFilter(request, response);
            return;
        }

        // 检查登录状态
        HttpSession session = req.getSession(false);
        User user = null;
        if (session != null) {
            user = (User) session.getAttribute("loginUser");
        }
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        // 角色权限校验
        if (path.startsWith("/teacher/") && user.getRole() != 1) {
            writeForbidden(resp, req, "当前账号为学生身份，无权访问教师页面。");
            return;
        }
        if (path.startsWith("/student/") && user.getRole() != 0) {
            writeForbidden(resp, req, "当前账号为教师身份，无权访问学生页面。");
            return;
        }

        chain.doFilter(request, response);
    }

    /**
     * 输出自定义 403 提示页。
     * 不用 sendError，是因为容器会接管响应体、渲染成英文默认错误页，
     * 用户看到的「被禁止」既没有原因也没有出口；这里保留 403 状态码，
     * 只替换响应体，保证状态语义不变、用户知道下一步去哪。
     */
    private void writeForbidden(HttpServletResponse resp, HttpServletRequest req, String reason)
            throws IOException {
        String home = req.getContextPath() + "/login.jsp";
        resp.setStatus(HttpServletResponse.SC_FORBIDDEN);
        resp.setContentType("text/html;charset=UTF-8");
        resp.getWriter().write(
                "<!DOCTYPE html><html lang=\"zh-CN\"><head><meta charset=\"UTF-8\">"
                        + "<title>403 无权限</title>"
                        + "<style>body{font-family:'Microsoft YaHei',Arial,sans-serif;background:#f2f5fa;"
                        + "display:flex;align-items:center;justify-content:center;height:100vh;margin:0}"
                        + ".box{background:#fff;padding:36px 44px;border-radius:10px;text-align:center;"
                        + "box-shadow:0 6px 24px rgba(30,60,120,.12);max-width:420px}"
                        + "h1{font-size:22px;color:#1e3c78;margin:0 0 14px}"
                        + "p{color:#5b6b82;font-size:14px;line-height:1.7;margin:0 0 22px}"
                        + "a{display:inline-block;padding:9px 22px;background:#1e3c78;color:#fff;"
                        + "border-radius:6px;text-decoration:none;font-size:14px}</style></head><body>"
                        + "<div class=\"box\"><h1>403 无权限访问</h1><p>" + reason
                        + "<br>如需访问，请使用对应身份重新登录。</p>"
                        + "<a href=\"" + home + "\">返回登录页</a></div></body></html>");
        resp.getWriter().flush();
    }

    @Override
    public void destroy() {
    }
}
