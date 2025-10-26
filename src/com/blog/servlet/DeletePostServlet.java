package com.blog.servlet;

import com.blog.dao.PostDAO;
import com.blog.dao.PostDAO;
import com.blog.model.Post;
import com.blog.model.User;
import com.blog.dao.PostDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/deletepost")
public class DeletePostServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
        throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect("login.jsp");
            return;
        }
        User u = (User) session.getAttribute("user");
        int id = Integer.parseInt(req.getParameter("id"));

        PostDAO dao = new PostDAO();
        Post p = dao.findById(id);
        if (p != null && (p.getUserId() == u.getId() || "admin".equals(u.getRole()))) {
            dao.delete(id);
        }
        res.sendRedirect("index.jsp");
    }
}
