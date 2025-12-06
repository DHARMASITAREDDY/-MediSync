<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <a class="navbar-brand" href="dashboard.jsp">Hospital Admin</a>
    <div class="collapse navbar-collapse">
        <ul class="navbar-nav mr-auto">
            <li class="nav-item"><a class="nav-link" href="patients.jsp">Patients</a></li>
            <li class="nav-item"><a class="nav-link" href="doctor.jsp">Doctors</a></li>
            <li class="nav-item"><a class="nav-link" href="appointment.jsp">Appointments</a></li>
        </ul>
        <span class="navbar-text mr-3">Welcome, <%= username %></span>
        <a href="LogoutServlet" class="btn btn-light btn-sm">Logout</a>
    </div>
</nav>
