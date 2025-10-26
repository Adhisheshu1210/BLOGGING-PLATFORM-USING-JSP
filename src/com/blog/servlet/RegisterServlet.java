package com.blog.servlet;

import com.blog.dao.UserDAO;
import com.blog.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
        throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        User u = new User();
        u.setUsername(username);
        u.setPassword(password); // hash in real app

        UserDAO dao = new UserDAO();
        boolean ok = dao.register(u);
        if (ok) {
            res.sendRedirect("login.jsp");
        } else {
            req.setAttribute("error", "Registration failed (maybe username exists).");
            req.getRequestDispatcher("register.jsp").forward(req, res);
        }
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        res.sendRedirect("register.jsp");
    }
}
