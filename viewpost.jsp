<%@ page import="com.blog.dao.PostDAO,com.blog.dao.UserDAO,com.blog.dao.CommentDAO,com.blog.model.Post,com.blog.model.User,com.blog.model.Comment,java.util.List" %>
<jsp:include page="includes/header.jsp"/>
<%
    String idStr = request.getParameter("id");
    if (idStr == null) {
        out.println("<p>Post not found.</p>");
    } else {
        int id = Integer.parseInt(idStr);
        PostDAO pdao = new PostDAO();
        Post p = pdao.findById(id);
        if (p == null) {
            out.println("<p>Post not found.</p>");
        } else {
            UserDAO udao = new UserDAO();
            User author = udao.findById(p.getUserId());
%>
    <div class="post">
        <h2><%= p.getTitle() %></h2>
        <p class="meta">By <strong><%= (author!=null)?author.getUsername():"Unknown" %></strong> on <%= p.getCreatedAt() %></p>
        <div><%= p.getContent().replaceAll("\n", "<br/>") %></div>

        <%
            // show edit/delete if owner or admin
            com.blog.model.User current = (com.blog.model.User) session.getAttribute("user");
            if (current != null && (current.getId() == p.getUserId() || "admin".equals(current.getRole()))) {
        %>
            <hr/>
            <h3>Edit Post</h3>
            <form action="editpost" method="post">
                <input type="hidden" name="id" value="<%= p.getId() %>">
                <div class="form-group">
                    <input type="text" name="title" value="<%= p.getTitle() %>" required>
                </div>
                <div class="form-group">
                    <textarea name="content" rows="6" required><%= p.getContent() %></textarea>
                </div>
                <button type="submit">Save</button>
            </form>
            <form action="deletepost" method="post" style="margin-top:8px;">
                <input type="hidden" name="id" value="<%= p.getId() %>" />
                <button type="submit">Delete Post</button>
            </form>
        <% } %>
    </div>

    <h3>Comments</h3>
    <%
        CommentDAO cdao = new CommentDAO();
        List<Comment> comments = cdao.findByPostId(p.getId());
        UserDAO ud = new UserDAO();
        for (Comment c : comments) {
            User cu = ud.findById(c.getUserId());
    %>
        <div class="comment">
            <p class="meta"><strong><%= (cu!=null)?cu.getUsername():"Unknown" %></strong> said on <%= c.getCreatedAt() %>:</p>
            <p><%= c.getComment().replaceAll("\n", "<br/>") %></p>
            <% com.blog.model.User cur = (com.blog.model.User) session.getAttribute("user");
               if (cur != null && ("admin".equals(cur.getRole()) || cur.getId() == c.getUserId())) { %>
                <form action="admin" method="post" style="display:inline">
                    <input type="hidden" name="action" value="deleteComment">
                    <input type="hidden" name="id" value="<%= c.getId() %>">
                    <button type="submit">Delete Comment</button>
                </form>
            <% } %>
        </div>
    <% } %>

    <%
        com.blog.model.User currentUser = (com.blog.model.User) session.getAttribute("user");
        if (currentUser == null) {
    %>
      <p><a href="login.jsp">Login</a> to comment.</p>
    <% } else { %>
      <form action="comment" method="post">
        <input type="hidden" name="postId" value="<%= p.getId() %>">
        <div class="form-group">
          <textarea name="comment" rows="4" placeholder="Write a comment..." required></textarea>
        </div>
        <button type="submit">Submit Comment</button>
      </form>
    <% } %>

<%
        }
    }
%>
<jsp:include page="includes/footer.jsp" />
