<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %> <c:if test="${sessionScope.user == null}">
    <c:redirect url="login.jsp" />
</c:if>

<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Events & Opportunities - VCube</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet"/>
    
    <style>
        /* Page-Specific Styles */
        .event-card {
            border: none;
            border-radius: 12px;
            background: white;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            transition: transform 0.3s;
            height: 100%;
            overflow: hidden;
            display: flex;
            flex-direction: column;
        }
        .event-card:hover { 
            transform: translateY(-5px); 
            box-shadow: 0 10px 25px rgba(0,0,0,0.1); 
        }
        
        /* Color Coding Stripes */
        .border-PLACEMENT { border-top: 5px solid #28a745; }
        .border-WORKSHOP { border-top: 5px solid #007bff; }
        .border-EVENT { border-top: 5px solid #ffc107; }

        /* Date Box */
        .date-box {
            background-color: #f8f9fa;
            padding: 10px;
            border-radius: 8px;
            text-align: center;
            min-width: 80px;
            border: 1px solid #eee;
        }
        .date-day { 
            font-size: 1.5rem; 
            font-weight: 700; 
            line-height: 1; 
            color: var(--primary-color); 
        }
        .date-month { 
            font-size: 0.75rem; 
            text-transform: uppercase; 
            color: #666; 
            font-weight: 600;
            margin-top: 2px;
        }

        .btn-apply {
            background-color: var(--primary-color);
            color: white;
            border-radius: 50px;
            padding: 8px 25px;
            transition: 0.3s;
            text-decoration: none;
            display: block;
            text-align: center;
        }
        .btn-apply:hover {
            background-color: var(--secondary-color);
            color: white;
        }
    </style>
</head>
<body class="bg-light">

    <nav class="navbar navbar-expand-lg navbar-light fixed-top">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center" href="main-menu.jsp">
                <i class="fas fa-chevron-left me-2"></i> Back to Dashboard
            </a>
            <div class="d-flex align-items-center">
                <span class="text-muted small me-2 d-none d-md-block">Logged in as</span>
                <span class="fw-bold text-primary">${sessionScope.user.name}</span>
            </div>
        </div>
    </nav>
    <div style="height: 80px;"></div>

    <div class="container py-4">
        
        <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap">
            <h3 class="fw-bold" style="color: var(--primary-color);">Notice Board</h3>
            <div class="btn-group">
                <a href="student-events" class="btn btn-sm btn-outline-dark ${empty param.type ? 'active' : ''}">All</a>
                <a href="student-events?type=PLACEMENT" class="btn btn-sm btn-outline-success ${param.type == 'PLACEMENT' ? 'active' : ''}">Jobs Only</a>
                <a href="student-events?type=WORKSHOP" class="btn btn-sm btn-outline-primary ${param.type == 'WORKSHOP' ? 'active' : ''}">Workshops</a>
            </div>
        </div>

        <div class="row g-4">
            
            <c:if test="${empty events}">
                <div class="col-12 text-center py-5">
                    <i class="fas fa-folder-open fa-3x text-muted mb-3 opacity-50"></i>
                    <h5 class="text-muted">No updates available right now.</h5>
                    <p class="text-muted small">Check back later for new placement drives and events.</p>
                </div>
            </c:if>

            <c:forEach var="e" items="${events}">
                <div class="col-md-6 col-lg-4">
                    <div class="event-card border-${e.type} p-4">
                        
                        <div class="d-flex justify-content-between align-items-start mb-3">
                            <div class="date-box">
                                <div class="date-day">
                                    <span class="d-block"><fmt:formatDate value="${e.eventDate}" pattern="dd"/></span>
                                </div>
                                <div class="date-month">
                                    <fmt:formatDate value="${e.eventDate}" pattern="MMM yyyy"/>
                                </div>
                            </div>
                            
                            <span class="badge rounded-pill ${e.type == 'PLACEMENT' ? 'bg-success' : (e.type == 'WORKSHOP' ? 'bg-primary' : 'bg-warning text-dark')}">
                                ${e.type}
                            </span>
                        </div>

                        <h5 class="fw-bold mb-2 text-dark">${e.title}</h5>
                        
                        <p class="text-muted small mb-3">
                            <i class="fas fa-map-marker-alt me-1 text-danger"></i> ${e.location}
                        </p>
                        
                        <p class="text-secondary small flex-grow-1" style="min-height: 60px;">
                            ${e.description}
                        </p>

                        <div class="d-grid mt-3">
                            <c:choose>
                                
                                <%-- Case 1: External Link Exists --%>
                                <c:when test="${not empty e.externalLink}">
                                    <a href="${e.externalLink}" target="_blank" class="btn btn-apply">
                                        <i class="fas fa-external-link-alt me-1"></i> 
                                        ${e.type == 'PLACEMENT' ? 'Apply Externally' : 'Join Link'}
                                    </a>
                                </c:when>
                                
                                <%-- Case 2: Internal Quick Apply --%>
                                <c:otherwise>
                                    <a href="apply?eid=${e.id}" class="btn btn-outline-primary rounded-pill" onclick="return confirm('Confirm application for ${e.title}?')">
                                        <i class="fas fa-check-circle me-1"></i> Quick Apply
                                    </a>
                                </c:otherwise>
                                
                            </c:choose>
                        </div>

                    </div>
                </div>
            </c:forEach>

        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>