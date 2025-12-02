<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <title>Inbox - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet"/>
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3><i class="fas fa-inbox text-primary"></i> Messages Inbox</h3>
        <a href="${pageContext.request.contextPath}/dashboard.jsp" class="btn btn-secondary">Back to Dashboard</a>
    </div>

    <div class="card shadow-sm border-0">
        <div class="card-body p-0">
            <table class="table table-hover mb-0">
                <thead class="table-dark">
                    <tr>
                        <th>Date</th>
                        <th>Name</th>
                        <th>Subject</th>
                        <th>Message</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:if test="${empty messages}">
                        <tr><td colspan="5" class="text-center py-4">No new messages.</td></tr>
                    </c:if>
                    
                    <c:forEach var="m" items="${messages}">
                        <tr>
                            <td class="small text-muted">${m.createdAt}</td>
                            <td>
                                <strong>${m.name}</strong><br>
                                <small class="text-muted">${m.email}</small>
                            </td>
                            <td class="text-primary fw-bold">${m.subject}</td>
                            <td class="text-secondary small" style="max-width: 300px;">${m.message}</td>
                            <td>
                                <a href="mailto:${m.email}" class="btn btn-sm btn-success"><i class="fas fa-reply"></i> Reply</a>
                                <a href="contact?delete=${m.id}" class="btn btn-sm btn-danger" onclick="return confirm('Delete message?')"><i class="fas fa-trash"></i></a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

</body>
</html>