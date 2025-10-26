<jsp:include page="includes/header.jsp"/>
<h2>Login</h2>
<% String err = (String) request.getAttribute("error"); if (err != null) { %>
    <p class="error"><%= err %></p>
<% } %>
<form action="login" method="post">
    <div class="form-group">
        <input type="text" name="username" placeholder="Username" required>
    </div>
    <div class="form-group">
        <input type="password" name="password" placeholder="Password" required>
    </div>
    <button type="submit">Login</button>
</form>
<p>Don't have an account? <a href="register.jsp">Register</a></p>
<jsp:include page="includes/footer.jsp"/>
