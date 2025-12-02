<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>${alumni.name} - Alumni Card</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    
    <style>
        /* --- INTERNAL STYLES --- */
        :root {
            --primary-color: #003366; /* VCube Blue */
            --secondary-color: #ff9900; /* VCube Orange */
            --bg-color: #f0f2f5;
        }

        body {
            background-color: var(--bg-color);
            font-family: 'Poppins', sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
            margin: 0;
        }

        /* --- ID CARD WRAPPER --- */
        .id-card-wrapper {
            background: white;
            width: 100%;
            max-width: 600px;
            border-radius: 20px;
            box-shadow: 0 20px 50px rgba(0, 51, 102, 0.15);
            overflow: hidden;
            position: relative;
            border: 1px solid #e0e0e0;
        }

        /* --- HEADER --- */
        .card-header-id {
            background: linear-gradient(135deg, var(--primary-color) 0%, #001a33 100%);
            padding: 30px 20px;
            text-align: center;
            color: white;
        }
        
        .logo-area {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
            margin-bottom: 10px;
        }

        /* Specific Logo Style */
        .id-logo-img {
            height: 60px; /* Fixed Height */
            width: auto;
            border-radius: 8px;
            background-color: white;
            padding: 5px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        }

        .company-name {
            font-size: 1.8rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
            line-height: 1;
        }
        
        .card-title-badge {
            background-color: var(--secondary-color);
            color: white;
            padding: 5px 20px;
            border-radius: 50px;
            font-size: 0.85rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 2px;
            display: inline-block;
            margin-top: 15px;
        }

        /* --- BODY SECTION --- */
        .card-body-section {
            padding: 40px 30px;
            display: flex;
            align-items: center;
            gap: 30px;
            position: relative;
        }

        /* Watermark Background */
        .card-body-section::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            width: 300px;
            height: 300px;
            background-image: url('https://images.speedycourse.com/18b9ef37-e884-4b8f-85f1-b3246f9566c2-20240828130618458.png?scale=down&w=200&h=200&mode=pad&quality=80&bgcolor=fff');
            background-repeat: no-repeat;
            background-position: center;
            opacity: 0.05;
            z-index: 0;
            pointer-events: none;
        }

        .profile-photo-container {
            flex-shrink: 0;
            z-index: 1;
        }
        
        /* Specific Profile Image Style */
        .id-profile-img {
            width: 160px;
            height: 160px;
            border-radius: 15px;
            object-fit: cover;
            border: 4px solid white;
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        }

        /* --- DETAILS --- */
        .details-container {
            flex-grow: 1;
            z-index: 1;
            text-align: left;
        }

        .user-name {
            font-size: 1.6rem;
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 5px;
            text-transform: uppercase;
        }

        .designation {
            font-size: 1rem;
            color: #666;
            font-weight: 500;
            margin-bottom: 20px;
            border-bottom: 2px solid var(--secondary-color);
            display: inline-block;
            padding-bottom: 5px;
        }

        .info-grid {
            display: grid;
            grid-template-columns: 1fr;
            gap: 12px;
        }

        .info-item {
            display: flex;
            font-size: 0.95rem;
        }

        .info-label {
            font-weight: 600;
            color: #444;
            width: 100px;
            flex-shrink: 0;
        }

        .info-value {
            color: #222;
            font-weight: 500;
            word-break: break-word;
        }

        /* --- FOOTER --- */
        .card-footer-id {
            background-color: var(--secondary-color);
            padding: 15px;
            text-align: center;
            color: white;
            font-size: 0.9rem;
            font-weight: 500;
            letter-spacing: 0.5px;
        }

        /* --- ACTION BUTTONS --- */
        .action-buttons {
            position: fixed;
            bottom: 30px;
            right: 30px;
            display: flex;
            gap: 15px;
            z-index: 100;
        }
        
        .btn-resume {
            background-color: #28a745;
            border: none;
            color: white;
            padding: 10px 20px;
            border-radius: 50px;
            font-weight: 600;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
            display: flex;
            align-items: center;
            gap: 8px;
            text-decoration: none;
        }
        .btn-resume:hover {
            background-color: #218838;
            color: white;
            transform: translateY(-2px);
        }

        /* Mobile Responsive */
        @media (max-width: 576px) {
            .card-body-section {
                flex-direction: column;
                text-align: center;
            }
            .details-container {
                text-align: center;
            }
            .info-item {
                flex-direction: column;
            }
            .info-label {
                text-align: center;
                width: 100%;
                color: var(--primary-color);
                margin-bottom: 2px;
            }
            .info-value {
                text-align: center;
            }
            .action-buttons {
                position: relative;
                bottom: auto;
                right: auto;
                justify-content: center;
                margin-top: 20px;
                width: 100%;
                flex-wrap: wrap;
            }
        }
        
        /* Print Styles */
        @media print {
            body { background: white; }
            .action-buttons { display: none; }
            .id-card-wrapper { box-shadow: none; border: 1px solid #000; }
        }
    </style>
</head>
<body>

    <div class="id-card-wrapper">
        
        <div class="card-header-id">
            <div class="logo-area">
                <img src="https://images.speedycourse.com/18b9ef37-e884-4b8f-85f1-b3246f9566c2-20240828130618458.png?scale=down&w=200&h=200&mode=pad&quality=80&bgcolor=fff" 
                     class="id-logo-img" alt="VCube Logo">
                <div class="text-start">
                    <div class="company-name">VCube Software</div>
                    <div style="font-size: 0.8rem; opacity: 0.8; letter-spacing: 2px;">SOLUTIONS PVT LTD</div>
                </div>
            </div>
            <div class="card-title-badge">Alumni Membership Card</div>
        </div>

        <div class="card-body-section">
            <div class="profile-photo-container">
                <c:choose>
                    <c:when test="${not empty alumni.profilePic}">
                        <img src="${pageContext.request.contextPath}/${alumni.profilePic}" 
                             class="id-profile-img" 
                             onerror="this.src='https://via.placeholder.com/160?text=No+Photo'">
                    </c:when>
                    <c:otherwise>
                        <img src="https://via.placeholder.com/160?text=No+Photo" class="id-profile-img">
                    </c:otherwise>
                </c:choose>
            </div>

            <div class="details-container">
                <div class="user-name">${alumni.name}</div>
                <div class="designation">
                    ${not empty alumni.designation ? alumni.designation : 'Alumni Member'}
                    <c:if test="${not empty alumni.company}"> @ ${alumni.company}</c:if>
                </div>

                <div class="info-grid">
                    <div class="info-item"><div class="info-label">Member ID:</div><div class="info-value">VC-${1000 + alumni.id}</div></div>
                    <div class="info-item"><div class="info-label">Branch:</div><div class="info-value">${alumni.branch}</div></div>
                    <div class="info-item"><div class="info-label">Batch:</div><div class="info-value">${alumni.passoutYear}</div></div>
                    <div class="info-item"><div class="info-label">Email:</div><div class="info-value" style="font-size: 0.85rem;">${alumni.email}</div></div>
                    <div class="info-item"><div class="info-label">Location:</div><div class="info-value">${not empty alumni.location ? alumni.location : 'N/A'}</div></div>
                </div>
            </div>
        </div>

        <div class="card-footer-id">VCUBE ALUMNI NETWORK • LIFELONG CONNECTION</div>
    </div>

    <div class="action-buttons">
        <a href="dashboard.jsp" class="btn btn-secondary rounded-pill px-4 shadow">
            <i class="fas fa-arrow-left me-2"></i> Back
        </a>

        <c:if test="${not empty alumni.resume}">
            <a href="${pageContext.request.contextPath}/${alumni.resume}" target="_blank" class="btn btn-resume">
                <i class="fas fa-file-download"></i> Resume
            </a>
        </c:if>

        <button onclick="window.print()" class="btn btn-primary rounded-pill px-4 shadow" style="background-color: var(--primary-color); border: none;">
            <i class="fas fa-print me-2"></i> Print
        </button>
    </div>

</body>
</html>