<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %> <!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <title>Manage Referrals</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet"/>
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3><i class="fas fa-handshake text-warning"></i> Alumni Job Referrals</h3>
        <a href="${pageContext.request.contextPath}/dashboard.jsp" class="btn btn-secondary">Back to Dashboard</a>
    </div>

    <c:if test="${empty pendingJobs}">
        <div class="alert alert-info text-center py-4">
            <i class="fas fa-check-circle fa-2x mb-3"></i><br>
            All caught up! No pending job referrals.
        </div>
    </c:if>

    <div class="row">
        <c:forEach var="j" items="${pendingJobs}">
            <div class="col-md-6 mb-4">
                <div class="card shadow-sm border-start border-5 border-warning h-100">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-start mb-2">
                            <h5 class="card-title text-primary fw-bold mb-0">${j.companyName}</h5>
                            <span class="badge bg-warning text-dark">Pending Review</span>
                        </div>
                        
                        <h6 class="text-dark fw-bold mb-3">${j.jobRole}</h6>
                        
                        <div class="p-3 bg-light rounded mb-3 border">
                            <small class="text-muted text-uppercase fw-bold" style="font-size:0.7rem;">Description & Criteria</small>
                            <p class="small text-secondary mb-0 mt-1">${j.description}</p>
                        </div>
                        
                        <div class="mb-3">
                            <c:choose>
                                <%-- Case 1: It is an Email Address --%>
                                <c:when test="${fn:contains(j.applyLink, '@')}">
                                    <a href="mailto:${j.applyLink}" class="btn btn-sm btn-outline-info w-100">
                                        <i class="fas fa-envelope me-1"></i> Verify Email (${j.applyLink})
                                    </a>
                                </c:when>
                                
                                <%-- Case 2: It is a Website URL --%>
                                <c:otherwise>
                                    <a href="${j.applyLink}" target="_blank" class="btn btn-sm btn-outline-primary w-100">
                                        <i class="fas fa-external-link-alt me-1"></i> Verify Application Link
                                    </a>
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <div class="bg-white p-2 rounded mb-3 border-top border-bottom">
                            <small class="d-block text-muted">Referral By:</small>
                            <div class="d-flex align-items-center mt-1">
                                <div class="bg-secondary text-white rounded-circle d-flex align-items-center justify-content-center me-2" style="width:30px; height:30px; font-size:0.8rem;">
                                    <i class="fas fa-user"></i>
                                </div>
                                <div>
                                    <strong class="d-block" style="font-size:0.9rem;">${j.alumniName}</strong>
                                    <small class="text-muted" style="font-size:0.8rem;">${j.alumniEmail}</small>
                                </div>
                            </div>
                        </div>

                        <div class="d-flex gap-2">
                            <a href="jobs?action=approve&id=${j.id}" class="btn btn-success flex-fill" onclick="return confirm('Approve and make Live?')">
                                <i class="fas fa-check me-1"></i> Approve
                            </a>
                            <a href="jobs?action=reject&id=${j.id}" class="btn btn-outline-danger flex-fill" onclick="return confirm('Reject this posting?')">
                                <i class="fas fa-times me-1"></i> Reject
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>