package com.blog.servlet;

import com.blog.dao.PostDAO;
import com.blog.model.Post;
import com.blog.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/newpost")
public class NewPostServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
        throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        User u = (User) session.getAttribute("user");
        String title = req.getParameter("title");
        String content = req.getParameter("content");

        Post p = new Post();
        p.setUserId(u.getId());
        p.setTitle(title);
        p.setContent(content);

        PostDAO dao = new PostDAO();
        dao.create(p);
        res.sendRedirect("index.jsp");
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
        throws ServletException, IOException {
        res.sendRedirect("newpost.jsp");
    }
}
