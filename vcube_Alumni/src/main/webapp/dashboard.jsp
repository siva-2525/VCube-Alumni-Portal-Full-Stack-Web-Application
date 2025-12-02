<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<c:if
	test="${sessionScope.user == null || sessionScope.user.role != 'ADMIN'}">
	<c:redirect url="login.jsp" />
</c:if>

<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8" />
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Admin Dashboard - VCube</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet" />
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"
	rel="stylesheet" />
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap"
	rel="stylesheet">

<style>
:root {
	--primary: #003366;
	--secondary: #ff9900;
	--bg: #f4f7f6;
}

body {
	font-family: 'Poppins', sans-serif;
	background-color: var(--bg);
	margin: 0;
}

/* Sidebar Styling */
.sidebar {
	height: 100vh;
	background-color: var(--primary);
	color: white;
	position: fixed;
	width: 250px;
	padding-top: 20px;
	left: 0;
	top: 0;
	overflow-y: auto;
	z-index: 1000;
}

.sidebar a {
	color: rgba(255, 255, 255, 0.8);
	text-decoration: none;
	display: block;
	padding: 15px 25px;
	transition: 0.3s;
}

.sidebar a:hover, .sidebar a.active {
	background-color: rgba(255, 255, 255, 0.1);
	color: white;
	border-left: 4px solid var(--secondary);
}

.nav-logo {
	font-weight: 800;
	font-size: 1.5rem;
	padding: 0 25px 30px;
	display: block;
}

/* Main Content */
.main-content {
	margin-left: 250px;
	padding: 30px;
	transition: margin-left 0.3s;
}

/* Cards */
.stat-card {
	background: white;
	border-radius: 10px;
	padding: 20px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
	display: flex;
	align-items: center;
	justify-content: space-between;
}

.stat-icon {
	width: 60px;
	height: 60px;
	border-radius: 50%;
	background: rgba(0, 51, 102, 0.1);
	color: var(--primary);
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 24px;
}

/* Buttons */
.btn-action {
	height: 100%;
	display: flex;
	flex-direction: column;
	align-items: center;
	justify-content: center;
	padding: 25px;
	border-radius: 12px;
	font-weight: 600;
	text-transform: uppercase;
	letter-spacing: 0.5px;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
	transition: transform 0.2s;
	color: white;
	text-decoration: none;
}

.btn-action:hover {
	transform: translateY(-5px);
	color: white;
}

.btn-action i {
	font-size: 2rem;
	margin-bottom: 10px;
}

/* Custom Colors for Buttons */
.bg-blue {
	background-color: #0d6efd;
}

.bg-indigo {
	background-color: #6610f2;
}

.bg-purple {
	background-color: #6f42c1;
}

.bg-pink {
	background-color: #d63384;
}

.bg-orange {
	background-color: #fd7e14;
}

.bg-teal {
	background-color: #20c997;
}

/* MOBILE RESPONSIVENESS */
@media ( max-width : 991px) {
	.sidebar {
		position: relative;
		width: 100%;
		height: auto;
		padding: 10px;
		display: flex;
		flex-wrap: wrap;
		justify-content: center;
		box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
	}
	.sidebar a {
		padding: 10px 15px;
		font-size: 0.9rem;
		display: inline-block;
		border-left: none;
		border-bottom: 3px solid transparent;
	}
	.sidebar a:hover, .sidebar a.active {
		border-left: none;
		border-bottom: 3px solid var(--secondary);
	}
	.nav-logo {
		width: 100%;
		text-align: center;
		padding-bottom: 10px;
		border-bottom: 1px solid rgba(255, 255, 255, 0.1);
		margin-bottom: 10px;
	}
	.main-content {
		margin-left: 0;
		padding: 20px;
	}
	.stat-card {
		margin-bottom: 15px;
	}
}
</style>
</head>
<body>

	<div class="sidebar">
		<div class="nav-logo">
			VCUBE <span style="color: var(--secondary)">ADMIN</span>
		</div>
		<a href="dashboard.jsp" class="active"><i
			class="fas fa-tachometer-alt me-2"></i> Dashboard</a> <a
			href="admin-alumni"><i class="fas fa-users me-2"></i> Manage
			Alumni</a> <a href="admin-events"><i
			class="fas fa-calendar-check me-2"></i> Events & Jobs</a> <a
			href="admin-content"><i class="fas fa-edit me-2"></i> Website
			Content</a> <a href="jobs"><i class="fas fa-handshake me-2"></i> Job
			Referrals</a> <a href="gallery"><i class="fas fa-images me-2"></i>
			Photo Gallery</a> <a href="logout" class="mt-5"><i
			class="fas fa-sign-out-alt me-2"></i> Logout</a>
	</div>

	<div class="main-content">
		<h3 class="fw-bold mb-4">Dashboard Overview</h3>

		<div class="row g-4 mb-5">
			<div class="col-md-4">
				<div class="stat-card">
					<div>
						<h6 class="text-muted">Total Alumni</h6>
						<h2 class="fw-bold m-0">1,250</h2>
					</div>
					<div class="stat-icon">
						<i class="fas fa-user-graduate"></i>
					</div>
				</div>
			</div>
			<div class="col-md-4">
				<div class="stat-card">
					<div>
						<h6 class="text-muted">Active Events</h6>
						<h2 class="fw-bold m-0">5</h2>
					</div>
					<div class="stat-icon">
						<i class="fas fa-calendar-alt"></i>
					</div>
				</div>
			</div>
			<div class="col-md-4">
				<div class="stat-card">
					<div>
						<h6 class="text-muted">New Registrations</h6>
						<h2 class="fw-bold m-0 text-success">12</h2>
					</div>
					<div class="stat-icon">
						<i class="fas fa-user-plus"></i>
					</div>
				</div>
			</div>
		</div>

		<h5 class="fw-bold mb-3">Quick Actions</h5>
		<div class="row g-3">
			<div class="col-md-3 col-sm-6">
				<a href="admin-events" class="btn-action bg-blue"> <i
					class="fas fa-bullhorn"></i> Post Update
				</a>
			</div>

			<div class="col-md-3 col-sm-6">
				<a href="admin-alumni" class="btn-action bg-teal"> <i
					class="fas fa-users-cog"></i> Manage Students
				</a>
			</div>

			<div class="col-md-3 col-sm-6">
				<a href="admin-content" class="btn-action bg-indigo"> <i
					class="fas fa-edit"></i> Edit Website
				</a>
			</div>

			<div class="col-md-3 col-sm-6">
				<a href="jobs" class="btn-action bg-orange"> <i
					class="fas fa-check-circle"></i> Approve Jobs
				</a>
			</div>

			<div class="col-md-3 col-sm-6">
				<a href="gallery" class="btn-action bg-pink"> <i
					class="fas fa-images"></i> Manage Gallery
				</a>
			</div>
			<div class="col-md-3">
				<a href="contact" class=" btn-action bg-pink "> <i
					class="fas fa-envelope"></i> Inbox
				</a>
			</div>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>