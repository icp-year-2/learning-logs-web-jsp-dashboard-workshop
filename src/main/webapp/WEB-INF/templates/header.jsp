<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<header class="header">
  <div class="logo">
    <a href="${pageContext.request.contextPath}/dashboard" style="text-decoration: none">
      <img src="${pageContext.request.contextPath}/static/images/book.png" alt="LL" />
    </a>
    <h3>Learning Log</h3>
  </div>
  <div class="usersession">
    <a href="${pageContext.request.contextPath}/dashboard" style="text-decoration: none">
      <h3><c:out value="${sessionScope.user.username}" /></h3>
    </a>
    <a href="${pageContext.request.contextPath}/logout" class="logout"
       onclick="return confirm('Are you sure you want to logout?');">Logout</a>
  </div>
</header>
