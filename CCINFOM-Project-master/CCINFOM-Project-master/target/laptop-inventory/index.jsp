<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String pageTitle = "Device Checker";
    String activePage = "home";
%>
<%@ include file="/WEB-INF/jspf/header.jspf" %>

<h1 class="h3">Laptops/Devices Requirements and Maintenance Checker</h1>
<p class="text-body-secondary">Choose a module.</p>
<div class="row g-3">
    <div class="col-md-6">
        <div class="card h-100 shadow-sm">
            <div class="card-body">
                <h2 class="card-title h5">School Records</h2>
                <p class="card-text">Add, edit, and delete school records.</p>
                <a href="ViewSchool" class="btn btn-primary stretched-link">Open</a>
            </div>
        </div>
    </div>
    <div class="col-md-6">
        <div class="card h-100 shadow-sm">
            <div class="card-body">
                <h2 class="card-title h5">Device Records</h2>
                <p class="card-text">Add, edit, and delete device records.</p>
                <a href="ViewDevice" class="btn btn-primary stretched-link">Open</a>
            </div>
        </div>
    </div>
    <div class="col-md-6">
        <div class="card h-100 shadow-sm">
            <div class="card-body">
                <h2 class="card-title h5">Requirements Assessments</h2>
                <p class="card-text">Check devices against required specifications.</p>
                <a href="<%= hasServlet(application, "/ViewAssessment") ? "ViewAssessment" : "assessments.jsp" %>" class="btn btn-primary stretched-link">Open</a>
            </div>
        </div>
    </div>
    <div class="col-md-6">
        <div class="card h-100 shadow-sm">
            <div class="card-body">
                <h2 class="card-title h5">Maintenance Records</h2>
                <p class="card-text">Track device problems and repairs.</p>
                <a href="<%= hasServlet(application, "/ViewMaintenance") ? "ViewMaintenance" : "maintenance.jsp" %>" class="btn btn-primary stretched-link">Open</a>
            </div>
        </div>
    </div>
    <div class="col-md-6">
        <div class="card h-100 shadow-sm">
            <div class="card-body">
                <h2 class="card-title h5">Reports</h2>
                <p class="card-text">Branch, device, and compliance reports.</p>
                <a href="reports.jsp" class="btn btn-primary stretched-link">Open</a>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jspf/footer.jspf" %>
