<%@ page import="com.blog.model.User" %>
<%@ page session="true" %>
<%
    User current = (User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Blogging Platform</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<header>
    <div class="container">
        <h1><a href="index.jsp">My Blog</a></h1>
        <nav>
            <ul>
                <li><a href="index.jsp">Home</a></li>
                <% if (current == null) { %>
                    <li><a href="login.jsp">Login</a></li>
                    <li><a href="register.jsp">Register</a></li>
                <% } else { %>
                    <li><a href="newpost.jsp">New Post</a></li>
                    <li>Welcome, <strong><%= current.getUsername() %></strong></li>
                    <li><a href="logout">Logout</a></li>
                    <% if ("admin".equals(current.getRole())) { %>
                        <li><a href="admin.jsp">Admin</a></li>
                    <% } %>
                <% } %>
            </ul>
        </nav>
    </div>
</header>
<main class="container">
