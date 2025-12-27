<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>    
<%
    // Get current session, do not create a new one
    HttpSession session1 = request.getSession(false);

    if (session1 == null || session1.getAttribute("username") == null) {
        // No session → redirect to login page
        response.sendRedirect("login.jsp");
        return;
    }

    String username = (String) session.getAttribute("username");
%>