<%@ page import="com.blog.dao.PostDAO,com.blog.dao.CommentDAO,com.blog.dao.UserDAO,com.blog.model.Post,com.blog.model.Comment,com.blog.model.User,java.util.List" %>
<jsp:include page="includes/header.jsp" />
<%
    com.blog.model.User current = (com.blog.model.User) session.getAttribute("user");
    if (current == null || !"admin".equals(current.getRole())) {
%>
    <p>Access denied. Only admin can view this page.</p>
<%
    } else {
        PostDAO pdao = new PostDAO();
        List<Post> posts = pdao.getAllPosts();
        CommentDAO cdao = new CommentDAO();
%>
    <h2>Admin Dashboard</h2>

    <h3>All Posts</h3>
    <% for (Post p : posts) {
        UserDAO udao = new UserDAO();
        User author = udao.findById(p.getUserId());
    %>
        <div class="post">
            <h4><%= p.getTitle() %></h4>
            <p class="meta">By <%= (author!=null)?author.getUsername():"Unknown" %> on <%= p.getCreatedAt() %></p>
            <form action="admin" method="post" style="display:inline">
                <input type="hidden" name="action" value="deletePost" />
                <input type="hidden" name="id" value="<%= p.getId() %>" />
                <button type="submit">Delete Post</button>
            </form>
        </div>
    <% } %>

    <h3>Recent Comments</h3>
    <% // simple way: list comments by checking posts, or implement method to fetch latest comments
        // We'll list comments for first 50 posts for demo
        for (Post p : posts) {
            List<Comment> comments = cdao.findByPostId(p.getId());
            for (Comment c : comments) {
                UserDAO udao = new UserDAO();
                User cu = udao.findById(c.getUserId());
    %>
        <div class="comment">
            <p class="meta"><strong><%= (cu!=null)?cu.getUsername():"Unknown" %></strong> on post "<%= p.getTitle() %>" at <%= c.getCreatedAt() %></p>
            <p><%= c.getComment() %></p>
            <form action="admin" method="post">
                <input type="hidden" name="action" value="deleteComment" />
                <input type="hidden" name="id" value="<%= c.getId() %>" />
                <button type="submit">Delete Comment</button>
            </form>
        </div>
    <%      }
        }
    %>

<% } %>
<jsp:include page="includes/footer.jsp" />
