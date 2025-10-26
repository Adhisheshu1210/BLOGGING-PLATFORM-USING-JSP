<jsp:include page="includes/header.jsp"/>
<h2>Register</h2>
<% String err = (String) request.getAttribute("error"); if (err != null) { %>
    <p class="error"><%= err %></p>
<% } %>
<form action="register" method="post">
    <div class="form-group">
        <input type="text" name="username" placeholder="Choose username" required>
    </div>
    <div class="form-group">
        <input type="password" name="password" placeholder="Choose password" required>
    </div>
    <button type="submit">Register</button>
</form>
<jsp:include page="includes/footer.jsp"/>
