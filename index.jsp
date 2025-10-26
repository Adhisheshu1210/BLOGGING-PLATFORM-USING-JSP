<%@ page import="java.util.*,com.blog.dao.PostDAO,com.blog.model.Post,com.blog.dao.UserDAO,com.blog.model.User" %>
<jsp:include page="includes/header.jsp"/>
<h2>All Posts</h2>
<%
    PostDAO postDao = new PostDAO();
    List<Post> posts = postDao.getAllPosts();
    UserDAO userDao = new UserDAO();
    if (posts.isEmpty()) {
%>
    <p>No posts yet. <a href="newpost.jsp">Write the first post</a>.</p>
<%
    } else {
        for (Post p : posts) {
            User author = userDao.findById(p.getUserId());
%>
    <div class="post">
        <h2><a href="viewpost.jsp?id=<%=p.getId()%>"><%=p.getTitle()%></a></h2>
        <p class="meta">By <strong><%= (author!=null)?author.getUsername():"Unknown" %></strong> on <%=p.getCreatedAt()%></p>
        <p><%= (p.getContent().length() > 250) ? p.getContent().substring(0, 250) + "..." : p.getContent() %></p>
        <p><a href="viewpost.jsp?id=<%=p.getId()%>">Read more</a></p>
    </div>
<%
        }
    }
%>
<jsp:include page="includes/footer.jsp"/>
