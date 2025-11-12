<%-- 
    Document   : index.jsp
    Created on : 11-Nov-2025, 10:08:51 pm
    Author     : laxmi
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html>
<head>
  <meta charset="utf-8"/>
  <title>University Portal</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
  <div class="container">
    <a class="navbar-brand" href="${pageContext.request.contextPath}/">University Management</a>
    <div>
      <a class="btn btn-outline-light" href="${pageContext.request.contextPath}/students">View Students</a>
    </div>
  </div>
</nav>

<div class="container mt-5">
  <div class="card shadow-sm">
    <div class="card-body">
      <h1 class="h4">Welcome</h1>
      <p>Use the admin desktop app or the web pages to manage students and courses.</p>
      <a class="btn btn-primary" href="${pageContext.request.contextPath}/students">Go to Students</a>
    </div>
  </div>
</div>
</body>
</html>
