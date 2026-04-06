<%--
  Created by IntelliJ IDEA.
  User: ntlong
  Date: 06/04/2026
  Time: 09:56 SA
  To change this template use File | Settings | File Templates.
--%>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.Map" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Simple Dictionary</title>
</head>
<body>
<%!
  Map<String, String> dic = new HashMap<>();
%>

<%
  dic.put("hello", "Xin chào");
  dic.put("how", "Thế nào");
  dic.put("book", "Quyển vở");
  dic.put("computer", "Máy tính");

  String search = request.getParameter("search");
  String result = null;

  if (search != null) {
    search = search.trim().toLowerCase();
    result = dic.get(search);
  }
%>

<h2>Vietnamese Dictionary</h2>

<form action="dictionary.jsp" method="post">
  <input type="text" name="search" placeholder="Enter your word:" value="<%= search != null ? search : "" %>"/>
  <input type="submit" id="submit" value="Search"/>
</form>

<hr>

<%
  if (search != null && !search.isEmpty()) {
    if (result != null) {
%>
<p>Từ: <b><%= search %></b></p>
<p>Nghĩa: <b><%= result %></b></p>
<%
} else {
%>
<p style="color:red;">Không tìm thấy từ: <b><%= search %></b></p>
<%
    }
  }
%>

</body>
</html>