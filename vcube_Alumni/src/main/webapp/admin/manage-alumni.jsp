<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <title>Manage Alumni (Admin)</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    
    <style>
        /* --- GLOBAL VCUBE THEME --- */
        :root {
            --primary-color: #003366;   /* VCube Deep Blue */
            --secondary-color: #ff9900; /* VCube Orange */
            --light-bg: #f0f2f5;
            --text-dark: #333;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--light-bg);
            color: var(--text-dark);
        }

        /* --- PAGE HEADER --- */
        .page-header {
            background-color: var(--primary-color);
            color: white;
            padding: 20px 0;
            margin-bottom: 30px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        /* --- CARD STYLING --- */
        .card {
            border: none;
            border-radius: 12px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            overflow: hidden;
        }

        .card-header {
            background-color: white;
            border-bottom: 1px solid #eee;
            padding: 15px 20px;
        }

        .card-footer {
            background-color: white;
            border-top: 1px solid #eee;
        }

        /* --- TABLE STYLING --- */
        .table thead {
            background-color: #f8f9fa;
            color: var(--primary-color);
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.85rem;
        }
        
        .table-hover tbody tr:hover {
            background-color: rgba(0, 51, 102, 0.03);
        }

        .table td {
            vertical-align: middle;
            font-size: 0.95rem;
        }

        /* --- BADGES --- */
        .badge {
            font-weight: 500;
            letter-spacing: 0.5px;
            padding: 6px 12px;
            border-radius: 50px;
        }
        .bg-danger { background-color: #dc3545 !important; }
        .bg-success { background-color: #198754 !important; }

        /* --- BUTTONS --- */
        .btn-outline-primary {
            color: var(--primary-color);
            border-color: var(--primary-color);
        }
        .btn-outline-primary:hover {
            background-color: var(--primary-color);
            color: white;
        }
        
        .btn-outline-danger {
            color: #dc3545;
            border-color: #dc3545;
        }
        .btn-outline-danger:hover {
            background-color: #dc3545;
            color: white;
        }
        
        .btn-secondary {
            background-color: #6c757d;
            border: none;
        }
    </style>
</head>
<body class="bg-light">

    <div class="page-header">
        <div class="container d-flex justify-content-between align-items-center">
            <h4 class="mb-0"><i class="fas fa-users-cog me-2"></i> Manage Alumni Directory</h4>
            <a href="${pageContext.request.contextPath}/dashboard.jsp" class="btn btn-outline-light btn-sm">
                <i class="fas fa-arrow-left me-2"></i> Back to Dashboard
            </a>
        </div>
    </div>

    <div class="container mt-4">
        
        <div class="card shadow-sm border-0">
            <div class="card-header bg-white border-bottom py-3">
                <h5 class="mb-0 text-primary fw-bold">Registered Users List</h5>
            </div>
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover mb-0 align-middle">
                        <thead class="table-light">
                            <tr>
                                <th class="ps-4">ID</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Role</th>
                                <th>Branch</th>
                                <th class="text-center">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:if test="${empty data}">
                                <tr>
                                    <td colspan="6" class="text-center py-5 text-muted">
                                        <i class="fas fa-user-slash fa-3x mb-3 opacity-25"></i><br>
                                        No alumni found in the database.
                                    </td>
                                </tr>
                            </c:if>

                            <c:forEach var="a" items="${data}">
                                <tr>
                                    <td class="ps-4 text-muted">#${a.id}</td>
                                    <td class="fw-bold">${a.name}</td>
                                    <td>${a.email}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${a.role == 'ADMIN'}">
                                                <span class="badge bg-danger">ADMIN</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-success">ALUMNI</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>${not empty a.branch ? a.branch : '-'}</td>
                                    <td class="text-center">
                                        <a href="${pageContext.request.contextPath}/alumni-view?id=${a.id}" class="btn btn-sm btn-outline-primary" target="_blank" title="View Profile">
                                            <i class="fas fa-eye"></i>
                                        </a>
                                        
                                        <c:if test="${a.id != sessionScope.user.id}">
                                            <a href="admin-alumni?action=delete&id=${a.id}" 
                                               class="btn btn-sm btn-outline-danger ms-1" 
                                               onclick="return confirm('Are you sure you want to permanently delete ${a.name}? This cannot be undone.');"
                                               title="Delete User">
                                                <i class="fas fa-trash"></i>
                                            </a>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
            <div class="card-footer bg-white text-end py-3">
                <small class="text-muted">Total Records: ${data != null ? data.size() : 0}</small>
            </div>
        </div>

    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>