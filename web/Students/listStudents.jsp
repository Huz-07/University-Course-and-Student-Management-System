<%-- 
    Document   : listStudents
    Created on : 11-Nov-2025, 10:09:58 pm
    Author     : laxmi
--%>

<%@ page import="java.util.List" %>
<%@ page import="com.university.model.Student" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html>
<head>
  <meta charset="utf-8"/>
  <title>Students - University</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
  <div class="container">
    <a class="navbar-brand" href="${pageContext.request.contextPath}/">University Management</a>
    <div>
      <a class="btn btn-outline-light" href="${pageContext.request.contextPath}/students">Refresh</a>
    </div>
  </div>
</nav>

<div class="container mt-4">
  <div class="row">
    <div class="col-md-8">
      <div class="card mb-3 shadow-sm">
        <div class="card-header">
          <strong>Students</strong>
        </div>
        <div class="card-body">
          <table class="table table-sm table-striped">
            <thead>
              <tr>
                <th>ID</th><th>Name</th><th>Email</th><th>DOB</th><th>Course ID</th>
              </tr>
            </thead>
            <tbody>
              <%
                List<Student> students = (List<Student>) request.getAttribute("students");
                if (students != null && !students.isEmpty()) {
                    for (Student s : students) {
              %>
                 <tr>
                   <td><%= s.getId() %></td>
                   <td><%= s.getFirstName() %> <%= s.getLastName() %></td>
                   <td><%= s.getEmail() %></td>
                   <td><%= s.getDob() %></td>
                   <td><%= s.getCourseId() %></td>
                 </tr>
              <%
                    }
                } else {
              %>
                 <tr><td colspan="5" class="text-center">No students found.</td></tr>
              <%
                }
              %>
            </tbody>
          </table>
        </div>
      </div>
    </div>

    <div class="col-md-4">
      <div class="card shadow-sm">
        <div class="card-header"><strong>Add Student</strong></div>
        <div class="card-body">
          <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
          </c:if>
          <form method="post" action="${pageContext.request.contextPath}/students">
            <div class="mb-2">
              <label class="form-label">First name</label>
              <input class="form-control" name="firstName" required />
            </div>
            <div class="mb-2">
              <label class="form-label">Last name</label>
              <input class="form-control" name="lastName" required />
            </div>
            <div class="mb-2">
              <label class="form-label">Email</label>
              <input class="form-control" name="email" type="email" required />
            </div>
            <div class="mb-2">
              <label class="form-label">DOB</label>
              <input class="form-control" name="dob" type="date" required />
            </div>
            <div class="mb-2">
              <label class="form-label">Course ID (optional)</label>
              <input class="form-control" name="courseId" />
            </div>
            <button class="btn btn-primary w-100" type="submit">Add Student</button>
          </form>
        </div>
      </div>
    </div>

  </div>
</div>
</body>
</html>

