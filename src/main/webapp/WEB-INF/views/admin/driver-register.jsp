<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Register Driver - Logistics Management</title>

<style>
* {
	box-sizing: border-box;
}

body {
	margin: 0;
	font-family: Arial, Helvetica, sans-serif;
	background-color: #f4f6f8;
	color: #1f2937;
}

.header {
	background-color: #1f2937;
	color: white;
	padding: 20px 40px;
}

.header h1 {
	margin: 0;
	font-size: 24px;
}

.header p {
	margin: 6px 0 0;
	color: #d1d5db;
}

.container {
	max-width: 650px;
	margin: 50px auto;
	padding: 0 20px;
}

.card {
	background-color: white;
	padding: 35px;
	border-radius: 12px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
}

.card h2 {
	margin-top: 0;
	margin-bottom: 8px;
	color: #1f2937;
}

.subtitle {
	color: #6b7280;
	margin-bottom: 30px;
}

.form-group {
	margin-bottom: 20px;
}

.form-group label {
	display: block;
	margin-bottom: 7px;
	font-weight: bold;
	color: #374151;
}

.form-group input {
	width: 100%;
	padding: 12px 14px;
	border: 1px solid #d1d5db;
	border-radius: 6px;
	font-size: 14px;
	outline: none;
	transition: border-color 0.2s, box-shadow 0.2s;
}

.form-group input:focus {
	border-color: #2563eb;
	box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.12);
}

.button-container {
	margin-top: 30px;
}

.btn {
	width: 100%;
	padding: 13px;
	border: none;
	border-radius: 6px;
	font-size: 15px;
	font-weight: bold;
	cursor: pointer;
}

.btn-primary {
	background-color: #2563eb;
	color: white;
}

.btn-primary:hover {
	background-color: #1d4ed8;
}

.back-link {
	display: block;
	text-align: center;
	margin-top: 20px;
	color: #2563eb;
	text-decoration: none;
	font-weight: bold;
}

.back-link:hover {
	text-decoration: underline;
}

.required {
	color: #dc2626;
}
</style>

</head>

<body>

	<!-- Header -->

	<div class="header">

		<h1>Logistics Management System</h1>

		<p>Driver Management</p>

	</div>


	<!-- Main Content -->

	<div class="container">

		<div class="card">

			<h2>Register New Driver</h2>

			<p class="subtitle">Create a driver account and add their details
				to the system.</p>


			<form
				action="${pageContext.request.contextPath}/admin/driver/register"
				method="post">


				<!-- Username -->

				<div class="form-group">

					<label for="username"> Username <span class="required">*</span>
					</label> <input type="text" id="username" name="username"
						placeholder="Enter username" required>

				</div>


				<!-- Password -->

				<div class="form-group">

					<label for="password"> Password <span class="required">*</span>
					</label> <input type="password" id="password" name="password"
						placeholder="Enter password" required>

				</div>


				<!-- Driver Name -->

				<div class="form-group">

					<label for="driverName"> Driver Name <span class="required">*</span>
					</label> <input type="text" id="driverName" name="driverName"
						placeholder="Enter driver's full name" required>

				</div>


				<!-- Phone -->

				<div class="form-group">

					<label for="phone"> Phone <span class="required">*</span>
					</label> <input type="tel" id="phone" name="phone"
						placeholder="Enter phone number" required>

				</div>


				<!-- License Number -->

				<div class="form-group">

					<label for="licenseNumber"> License Number <span
						class="required">*</span>
					</label> <input type="text" id="licenseNumber" name="licenseNumber"
						placeholder="Enter license number" required>

				</div>


				<!-- Submit -->

				<div class="button-container">

					<button type="submit" class="btn btn-primary">Register
						Driver</button>

				</div>

			</form>


			<!-- Back -->

			<a class="back-link"
				href="${pageContext.request.contextPath}/admin/driver/list"> ←
				Back to Driver List </a>

		</div>

	</div>

</body>

</html>