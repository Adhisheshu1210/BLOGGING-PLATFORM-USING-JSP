package com.blog.servlet;

import com.blog.dao.CommentDAO;
import com.blog.dao.PostDAO;
import com.blog.dao.UserDAO;
import com.blog.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * Simple admin actions (delete post/comment via POST with admin session).
 */
@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null) { res.sendRedirect("login.jsp"); return; }
        User u = (User) session.getAttribute("user");
        if (u == null || !"admin".equals(u.getRole())) {
            res.sendRedirect("index.jsp");
            return;
        }

        String action = req.getParameter("action");
        if ("deletePost".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            new PostDAO().delete(id);
        } else if ("deleteComment".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            new CommentDAO().delete(id);
        }
        res.sendRedirect("admin.jsp");
    }
}
