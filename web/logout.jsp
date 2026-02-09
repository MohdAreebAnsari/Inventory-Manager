<%@ page language="java" %>
<%
    // 1?? Session destroy
    session.invalidate();

    // 2?? Proper redirect to login page
    response.sendRedirect("login.jsp");
%>
