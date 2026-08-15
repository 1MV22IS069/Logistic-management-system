<%@ page contentType="text/html;charset=UTF-8"%>

<html>
<head>
<title>Register Driver</title>
</head>

<body>

	<h2>Register Driver</h2>

	<form action="${pageContext.request.contextPath}/admin/driver/register"
		method="post">

		<label>Username:</label> <input type="text" name="username" required>

		<br>
		<br> <label>Password:</label> <input type="password"
			name="password" required> <br>
		<br> <label>Driver Name:</label> <input type="text"
			name="driverName" required> <br>
		<br> <label>Phone:</label> <input type="text" name="phone"
			required> <br>
		<br> <label>License Number:</label> <input type="text"
			name="licenseNumber" required> <br>
		<br>

		<button type="submit">Recruit Driver</button>

	</form>

	<br>

	<a href="${pageContext.request.contextPath}/admin/driver/list">
		Back to Driver List </a>

</body>
</html>