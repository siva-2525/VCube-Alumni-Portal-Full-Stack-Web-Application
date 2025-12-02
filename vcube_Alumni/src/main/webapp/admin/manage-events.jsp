<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8" />
<title>Manage Events - Admin</title>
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
body {
	font-family: 'Poppins', sans-serif;
	background-color: #f4f7f6;
}

.page-header {
	background-color: #003366;
	color: white;
	padding: 20px 0;
	margin-bottom: 30px;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
}

.card {
	border: none;
	border-radius: 12px;
	box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
}

.card-header {
	background-color: white;
	border-bottom: 1px solid #eee;
	font-weight: 700;
	color: #003366;
	padding: 20px;
}

.btn-vcube {
	background-color: #ff9900;
	color: white;
	border: none;
	padding: 10px 20px;
	border-radius: 8px;
	font-weight: 600;
	width: 100%;
}

.btn-vcube:hover {
	background-color: #e68a00;
	color: white;
}

.table thead {
	background-color: #003366;
	color: white;
}

/* Badges */
.badge-placement {
	background-color: #d4edda;
	color: #155724;
	border: 1px solid #c3e6cb;
}

.badge-workshop {
	background-color: #cce5ff;
	color: #004085;
	border: 1px solid #b8daff;
}

.badge-event {
	background-color: #fff3cd;
	color: #856404;
	border: 1px solid #ffeeba;
}
</style>
</head>
<body class="bg-light">

	<div class="page-header">
		<div
			class="container d-flex justify-content-between align-items-center">
			<h4 class="mb-0">
				<i class="fas fa-bullhorn me-2"></i> Manage Events & News
			</h4>
			<a href="${pageContext.request.contextPath}/dashboard.jsp"
				class="btn btn-outline-light btn-sm">Back to Dashboard</a>
		</div>
	</div>

	<div class="container">
		<div class="row">
			<div class="col-lg-4 mb-4">
				<div class="card h-100">
					<div class="card-header">Post New Update</div>
					<div class="card-body">
						<form action="${pageContext.request.contextPath}/admin-events"
							method="post">
							<div class="mb-3">
								<label class="form-label">Category</label> <select name="type"
									class="form-select">
									<option value="PLACEMENT">Placement Drive</option>
									<option value="WORKSHOP">Workshop</option>
									<option value="EVENT">Event</option>
								</select>
							</div>
							<div class="mb-3">
								<label>Title</label><input type="text" name="title"
									class="form-control" required>
							</div>
							<div class="mb-3">
								<label>Date</label><input type="date" name="date"
									class="form-control" required>
							</div>
							<div class="mb-3">
								<label>Location</label><input type="text" name="location"
									class="form-control" required>
							</div>
							<div class="mb-3">
								<label>Description</label>
								<textarea name="description" class="form-control" rows="4"></textarea>
							</div>
							<div class="mb-3">
								<label class="form-label">Application / Meeting Link</label> <input
									type="text" name="link" class="form-control"
									placeholder="https://zoom.us/... or Google Form URL">
							</div>
							<button type="submit" class="btn btn-vcube">Publish
								Update</button>
						</form>
					</div>
				</div>
			</div>

			<div class="col-lg-8">
				<div class="card">
					<div class="card-body p-0">
						<table class="table table-hover mb-0">
							<thead>
								<tr>
									<th>Date</th>
									<th>Title</th>
									<th>Type</th>
									<th>Location</th>
									<th>Action</th>
								</tr>
							</thead>
							<tbody>
								<c:forEach var="e" items="${events}">
									<tr>
										<td>${e.eventDate}</td>
										<td><strong>${e.title}</strong></td>
										<td><span
											class="badge ${e.type == 'PLACEMENT' ? 'badge-placement' : (e.type == 'WORKSHOP' ? 'badge-workshop' : 'badge-event')}">
												${e.type} </span></td>
										<td>${e.location}</td>
										<td><a href="admin-events?delete=${e.id}"
											class="btn btn-sm btn-danger"
											onclick="return confirm('Delete?');"><i
												class="fas fa-trash"></i></a></td>
									</tr>
								</c:forEach>
							</tbody>
						</table>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>
</html>