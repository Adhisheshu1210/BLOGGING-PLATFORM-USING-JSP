package com.blog.servlet;

import com.blog.dao.PostDAO;
import com.blog.model.Post;
import com.blog.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/editpost")
public class EditPostServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
        throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect("login.jsp");
            return;
        }
        User u = (User) session.getAttribute("user");
        int id = Integer.parseInt(req.getParameter("id"));
        String title = req.getParameter("title");
        String content = req.getParameter("content");

        PostDAO dao = new PostDAO();
        Post existing = dao.findById(id);
        if (existing != null && (existing.getUserId() == u.getId() || "admin".equals(u.getRole()))) {
            existing.setTitle(title);
            existing.setContent(content);
            dao.update(existing);
        }
        res.sendRedirect("viewpost.jsp?id=" + id);
    }
}
