<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<c:if test="${sessionScope.user == null}">
    <c:redirect url="login.jsp" />
</c:if>

<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Update Profile - VCube</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root { --primary: #003366; --secondary: #ff9900; --bg: #f0f2f5; }
        body { font-family: 'Poppins', sans-serif; background-color: var(--bg); }

        /* Navbar */
        .navbar { background: white; box-shadow: 0 2px 10px rgba(0,0,0,0.05); }
        .navbar-brand { font-weight: 700; color: var(--primary); }

        /* Card Styling */
        .card { border: none; border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.08); overflow: hidden; }
        .card-header { background: linear-gradient(135deg, var(--primary) 0%, #001f3f 100%); color: white; padding: 20px; border: none; }
        
        /* Profile Image Preview */
        .profile-preview-container { position: relative; display: inline-block; }
        .profile-preview {
            width: 120px; height: 120px;
            object-fit: cover;
            border-radius: 50%;
            border: 4px solid white;
            box-shadow: 0 5px 15px rgba(0,0,0,0.15);
        }
        .camera-icon-btn {
            position: absolute; bottom: 5px; right: 5px;
            background: var(--secondary); color: white;
            border-radius: 50%; width: 35px; height: 35px;
            display: flex; align-items: center; justify-content: center;
            cursor: pointer; transition: 0.3s;
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
        }
        .camera-icon-btn:hover { transform: scale(1.1); background: #e68a00; }

        /* Form Styling */
        .form-label { font-weight: 600; font-size: 0.9rem; color: #555; }
        .form-control { padding: 12px; border-radius: 8px; border: 1px solid #ddd; }
        .form-control:focus { border-color: var(--secondary); box-shadow: 0 0 0 0.2rem rgba(255, 153, 0, 0.15); }
        
        .section-title {
            color: var(--primary); font-weight: 700; font-size: 1.1rem;
            border-bottom: 2px solid #eee; padding-bottom: 10px; margin: 25px 0 15px 0;
        }

        /* Resume Box */
        .resume-box {
            border: 2px dashed #ddd; padding: 15px; border-radius: 10px;
            text-align: center; background: #f9f9f9; cursor: pointer; transition: 0.3s;
        }
        .resume-box:hover { border-color: var(--primary); background: #eef4fb; }
        
        .btn-save {
            background-color: var(--secondary); color: white; font-weight: 700;
            padding: 12px 30px; border-radius: 50px; border: none; width: 100%;
            text-transform: uppercase; letter-spacing: 1px; transition: 0.3s;
        }
        .btn-save:hover { background-color: #e68a00; transform: translateY(-2px); }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light fixed-top">
    <div class="container">
        <a class="navbar-brand" href="main-menu.jsp">
            <i class="fas fa-arrow-left me-2"></i> Back to Dashboard
        </a>
    </div>
</nav>
<div style="height: 80px;"></div>

<div class="container mb-5">
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="card">
                <div class="card-header text-center">
                    <h4 class="mb-0">Update Profile</h4>
                    <p class="mb-0 small opacity-75">Keep your career details up to date</p>
                </div>
                <div class="card-body p-4 p-md-5">
                    
                    <form method="post" action="update-profile" enctype="multipart/form-data">
                        
                        <div class="text-center mb-4">
                            <div class="profile-preview-container">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.user.profilePic}">
                                        <img src="${pageContext.request.contextPath}/${sessionScope.user.profilePic}" 
                                             class="profile-preview" id="previewImg"
                                             onerror="this.src='https://cdn-icons-png.flaticon.com/512/3135/3135715.png'">
                                    </c:when>
                                    <c:otherwise>
                                        <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" class="profile-preview" id="previewImg">
                                    </c:otherwise>
                                </c:choose>
                                
                                <label class="camera-icon-btn" title="Change Photo">
                                    <i class="fas fa-camera"></i>
                                    <input type="file" name="profile" hidden onchange="previewFile()" accept="image/*">
                                </label>
                            </div>
                            <div class="small text-muted mt-2">Click icon to change photo</div>
                        </div>

                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">Full Name</label>
                                <input type="text" class="form-control bg-light" value="${sessionScope.user.name}" readonly>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Email Address</label>
                                <input type="text" class="form-control bg-light" value="${sessionScope.user.email}" readonly>
                            </div>
                        </div>

                        <div class="section-title"><i class="fas fa-briefcase me-2"></i>Professional Details</div>
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">Company / Organization</label>
                                <input name="company" class="form-control" value="${sessionScope.user.company}" placeholder="Current Company">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Designation</label>
                                <input name="designation" class="form-control" value="${sessionScope.user.designation}" placeholder="Job Title">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Current Location</label>
                                <input name="location" class="form-control" value="${sessionScope.user.location}" placeholder="City, Country">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Short Bio</label>
                                <input name="bio" class="form-control" value="${sessionScope.user.bio}" placeholder="Describe yourself...">
                            </div>
                        </div>

                        <div class="section-title"><i class="fas fa-file-alt me-2"></i>Resume / CV</div>
                        <div class="row">
                            <div class="col-md-12">
                                <div class="resume-box" onclick="document.getElementById('resumeUpload').click()">
                                    <i class="fas fa-cloud-upload-alt fa-2x text-primary mb-2"></i>
                                    <h6 class="fw-bold mb-1">Upload New Resume</h6>
                                    <span class="text-muted small d-block mb-2">Supported Format: PDF (Max 5MB)</span>
                                    
                                    <c:if test="${not empty sessionScope.user.resume}">
                                        <span class="badge bg-success"><i class="fas fa-check-circle me-1"></i> Current Resume Exists</span>
                                    </c:if>
                                    
                                    <input type="file" name="resume" id="resumeUpload" hidden accept="application/pdf" onchange="showFileName(this)">
                                    <div id="fileNameDisplay" class="text-primary mt-2 small fw-bold"></div>
                                </div>
                            </div>
                        </div>

                        <div class="mt-4">
                            <button type="submit" class="btn btn-save">Save Changes</button>
                        </div>

                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    function previewFile() {
        var preview = document.querySelector('#previewImg');
        var file    = document.querySelector('input[type=file]').files[0];
        var reader  = new FileReader();
        reader.onloadend = function () { preview.src = reader.result; }
        if (file) { reader.readAsDataURL(file); }
    }

    function showFileName(input) {
        var display = document.getElementById('fileNameDisplay');
        if(input.files && input.files[0]) {
            display.innerHTML = "<i class='fas fa-file-pdf me-1'></i> Selected: " + input.files[0].name;
        }
    }
</script>

</body>
</html>