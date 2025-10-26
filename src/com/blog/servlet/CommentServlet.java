package com.blog.servlet;

import com.blog.dao.CommentDAO;
import com.blog.model.Comment;
import com.blog.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/comment")
public class CommentServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
        throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect("login.jsp");
            return;
        }
        User u = (User) session.getAttribute("user");
        int postId = Integer.parseInt(req.getParameter("postId"));
        String commentText = req.getParameter("comment");

        Comment c = new Comment();
        c.setPostId(postId);
        c.setUserId(u.getId());
        c.setComment(commentText);

        CommentDAO dao = new CommentDAO();
        dao.add(c);
        res.sendRedirect("viewpost.jsp?id=" + postId);
    }
}
