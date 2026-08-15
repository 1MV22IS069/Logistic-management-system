<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<title>Customer Registration</title>

</head>

<body>

	<h2>Customer Registration</h2>

	<%
	String error = (String) request.getAttribute("error");

	if (error != null) {
	%>

	<p style="color: red;">
		<%=error%>
	</p>

	<%
	}
	%>

	<form action="${pageContext.request.contextPath}/register"
		method="post">

		<div>
			<label>Username:</label> <input type="text" name="username" required>
		</div>

		<br>

		<div>
			<label>Password:</label> <input type="password" name="password"
				required>
		</div>

		<br>

		<div>
			<label>Full Name:</label> <input type="text" name="fullName" required>
		</div>

		<br>

		<div>
			<label>Email:</label> <input type="email" name="email" required>
		</div>

		<br>

		<div>
			<label>Phone:</label> <input type="text" name="phone">
		</div>

		<br>

		<div>
			<label>Address:</label>

			<textarea name="address"></textarea>
		</div>

		<br>

		<button type="submit">Register</button>

	</form>

	<br>

	<a href="${pageContext.request.contextPath}/login"> Already have an
		account? Login </a>

</body>

</html>