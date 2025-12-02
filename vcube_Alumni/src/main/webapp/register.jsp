<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Alumni Registration - VCube</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root { --primary-color: #003366; --secondary-color: #ff9900; --bg-color: #f0f2f5; }
        
        body { font-family: 'Poppins', sans-serif; background-color: var(--bg-color); }

        /* Navbar Matches Index */
        .navbar { background-color: white; box-shadow: 0 2px 10px rgba(0,0,0,0.05); }
        .navbar-brand { font-weight: 800; color: var(--primary-color) !important; font-size: 20px; }
        .navbar-logo { height: 40px; margin-right: 10px; background: white; padding: 2px; border-radius: 5px; }

        /* Registration Card */
        .register-container { max-width: 800px; margin: 50px auto; }
        .card { border: none; border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.08); overflow: hidden; }
        .card-header { background: linear-gradient(135deg, #003366 0%, #001f3f 100%); color: white; padding: 20px; text-align: center; border: none; }
        .card-header h4 { font-weight: 700; margin: 0; letter-spacing: 1px; }
        
        .form-section-title {
            color: var(--primary-color);
            font-weight: 700;
            border-bottom: 2px solid #eee;
            padding-bottom: 10px;
            margin-bottom: 20px;
            margin-top: 20px;
            font-size: 1.1rem;
        }
        
        .form-label { font-weight: 500; font-size: 0.9rem; color: #555; }
        .form-control, .form-select { border-radius: 8px; padding: 10px; border: 1px solid #ddd; }
        .form-control:focus { border-color: var(--secondary-color); box-shadow: 0 0 0 0.2rem rgba(255, 153, 0, 0.15); }
        
        .btn-register {
            background-color: var(--secondary-color);
            color: white;
            font-weight: 700;
            padding: 12px;
            border-radius: 8px;
            border: none;
            width: 100%;
            transition: 0.3s;
            text-transform: uppercase;
        }
        .btn-register:hover { background-color: #e68a00; transform: translateY(-2px); }
        
        .upload-box { border: 2px dashed #ddd; padding: 20px; text-align: center; border-radius: 10px; background: #f9f9f9; transition: 0.3s; cursor: pointer; }
        .upload-box:hover { border-color: var(--primary-color); background: #eef4fb; }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light fixed-top">
    <div class="container">
        <a class="navbar-brand d-flex align-items-center" href="index.jsp">
            <img src="https://images.speedycourse.com/18b9ef37-e884-4b8f-85f1-b3246f9566c2-20240828130618458.png?scale=down&w=200&h=200&mode=pad&quality=80&bgcolor=fff" alt="Logo" class="navbar-logo">
            VCUBE ALUMNI
        </a>
    </div>
</nav>
<div style="height: 70px;"></div>

<div class="container register-container">
    <div class="card">
        <div class="card-header">
            <h4><i class="fas fa-user-plus me-2"></i> Join the Network</h4>
            <p class="mb-0 small opacity-75">Connect with your batchmates and boost your career</p>
        </div>
        <div class="card-body p-4 p-md-5">
            
            <form method="post" action="register" enctype="multipart/form-data">
                
                <div class="form-section-title"><i class="fas fa-lock me-2"></i>Account Details</div>
                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label">Full Name <span class="text-danger">*</span></label>
                        <input name="name" class="form-control" placeholder="Enter your full name" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Email (Login ID) <span class="text-danger">*</span></label>
                        <input name="email" type="email" class="form-control" placeholder="example@gmail.com" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Password <span class="text-danger">*</span></label>
                        <input name="password" type="password" class="form-control" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Confirm Password</label>
                        <input type="password" class="form-control" required>
                    </div>
                </div>

                <div class="form-section-title"><i class="fas fa-briefcase me-2"></i>Professional & Academic</div>
                <div class="row g-3">
                    <div class="col-md-4">
                        <label class="form-label">Branch</label>
                        <select name="branch" class="form-select" required>
                            <option value="">Select Branch</option>
                            <option value="CSE">CSE</option>
                            <option value="ECE">ECE</option>
                            <option value="EEE">EEE</option>
                            <option value="MECH">MECH</option>
                            <option value="CIVIL">CIVIL</option>
                        </select>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Passout Year</label>
                        <select name="passout_year" class="form-select" required>
                            <option value="">Select Year</option>
                            <option value="2025">2025</option>
                            <option value="2024">2024</option>
                            <option value="2023">2023</option>
                            <option value="2022">2022</option>
                        </select>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Current Location</label>
                        <input name="location" class="form-control" placeholder="City">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Company Name</label>
                        <input name="company" class="form-control" placeholder="Where are you working?">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Designation</label>
                        <input name="designation" class="form-control" placeholder="Job Title">
                    </div>
                </div>

                <div class="form-section-title"><i class="fas fa-cloud-upload-alt me-2"></i>Documents</div>
                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label">Profile Picture</label>
                        <div class="upload-box" onclick="document.getElementById('profileUpload').click()">
                            <i class="fas fa-camera fa-2x text-secondary mb-2"></i><br>
                            <span class="text-muted small">Click to upload JPG/PNG</span>
                            <input type="file" name="profile" id="profileUpload" hidden accept="image/*">
                        </div>
                    </div>
                    
                    <div class="col-md-6">
                        <label class="form-label">Upload Resume (PDF)</label>
                        <div class="upload-box" onclick="document.getElementById('resumeUpload').click()">
                            <i class="fas fa-file-pdf fa-2x text-danger mb-2"></i><br>
                            <span class="text-muted small">Click to upload CV</span>
                            <input type="file" name="resume" id="resumeUpload" hidden accept="application/pdf">
                        </div>
                    </div>
                </div>

                <div class="mt-4">
                    <button type="submit" class="btn btn-register">Register Now</button>
                </div>
            </form>
            
            <div class="text-center mt-3">
                <small>Already registered? <a href="login.jsp" class="fw-bold" style="color:var(--primary-color)">Login Here</a></small>
            </div>
        </div>
    </div>
</div>

</body>
</html>