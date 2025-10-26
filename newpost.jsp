<%@ page session="true" %>
<jsp:include page="includes/header.jsp"/>
<%
    com.blog.model.User u = (com.blog.model.User) session.getAttribute("user");
    if (u == null) {
%>
    <p>You must <a href="login.jsp">login</a> to write a new post.</p>
<%
    } else {
%>
<h2>New Post</h2>
<form action="newpost" method="post">
    <div class="form-group">
        <input type="text" name="title" placeholder="Title" required>
    </div>
    <div class="form-group">
        <textarea name="content" rows="10" placeholder="Write your post here..." required></textarea>
    </div>
    <button type="submit">Publish</button>
</form>
<%
    }
%>
<jsp:include page="includes/footer.jsp"/>
