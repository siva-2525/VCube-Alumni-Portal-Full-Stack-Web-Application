<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<c:if test="${sessionScope.user == null}">
    <c:redirect url="login.jsp"/>
</c:if>

<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Post Job Referral - VCube</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f0f2f5;
        }
        
        .navbar {
            background-color: white;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }
        
        .navbar-brand {
            font-weight: 700;
            color: #003366 !important;
            font-size: 1.1rem;
        }

        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            overflow: hidden;
        }

        .card-header {
            background: linear-gradient(135deg, #003366 0%, #001f3f 100%);
            color: white;
            padding: 20px;
            border: none;
        }

        .form-label {
            font-weight: 600;
            font-size: 0.9rem;
            color: #555;
        }

        .form-control {
            padding: 12px;
            border-radius: 8px;
            border: 1px solid #ddd;
        }
        
        .form-control:focus {
            border-color: #ff9900;
            box-shadow: 0 0 0 0.2rem rgba(255, 153, 0, 0.15);
        }

        .btn-submit {
            background-color: #ff9900;
            color: white;
            font-weight: 700;
            padding: 12px;
            border: none;
            border-radius: 8px;
            transition: 0.3s;
        }
        .btn-submit:hover {
            background-color: #e68a00;
            color: white;
            transform: translateY(-2px);
        }

        .btn-back {
            background-color: #e9ecef;
            color: #333;
            font-weight: 600;
            padding: 12px;
            border: none;
            border-radius: 8px;
            transition: 0.3s;
        }
        .btn-back:hover {
            background-color: #dde0e3;
            color: #000;
        }
    </style>
</head>
<body class="bg-light">

    <nav class="navbar navbar-expand-lg navbar-light sticky-top">
        <div class="container">
            <a class="navbar-brand" href="main-menu.jsp">
                <i class="fas fa-chevron-left me-2"></i> Back to Dashboard
            </a>
        </div>
    </nav>

    <div class="container mt-5 mb-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card">
                    <div class="card-header">
                        <h4 class="mb-0"><i class="fas fa-briefcase me-2"></i> Share a Job Opportunity</h4>
                        <p class="mb-0 small opacity-75">Help your juniors get placed at your company!</p>
                    </div>
                    <div class="card-body p-4 p-md-5">
                        
                        <c:if test="${param.success != null}">
                            <div class="alert alert-success text-center mb-4">
                                <i class="fas fa-check-circle fa-3x mb-3 text-success"></i>
                                <h5>Successfully Posted!</h5>
                                <p>Thank you for contributing. Your referral has been sent to the Admin for approval.</p>
                                <a href="main-menu.jsp" class="btn btn-success btn-sm px-4 rounded-pill">Return to Dashboard</a>
                            </div>
                        </c:if>

                        <form action="jobs" method="post">
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label">Company Name</label>
                                    <input name="company" class="form-control" required placeholder="e.g. TCS, Infosys">
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Job Role</label>
                                    <input name="role" class="form-control" required placeholder="e.g. Java Developer">
                                </div>
                                <div class="col-12">
                                    <label class="form-label">Application Link / HR Email</label>
                                    <input name="link" class="form-control" required placeholder="https://careers.company.com/apply... or hr@company.com">
                                </div>
                                <div class="col-12">
                                    <label class="form-label">Description & Eligibility</label>
                                    <textarea name="description" class="form-control" rows="4" placeholder="Mention skills required, passout year eligibility, or any special instructions..."></textarea>
                                </div>
                            </div>

                            <div class="d-grid gap-2 mt-4">
                                <button type="submit" class="btn btn-submit">
                                    <i class="fas fa-paper-plane me-2"></i> Submit Referral
                                </button>
                                <a href="main-menu.jsp" class="btn btn-back text-center">
                                    Cancel & Back to Dashboard
                                </a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>