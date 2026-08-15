<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Logistics Management - Login</title>

</head>

<body>

	<h2>Logistics Management System</h2>

	<h3>Login</h3>

	<form action="${pageContext.request.contextPath}/perform-login"
		method="post">

		<div>
			<label>Username:</label> <input type="text" name="username" required />
		</div>

		<div>
			<label>Password:</label> <input type="password" name="password"
				required />
		</div>

		<!-- CSRF TOKEN -->
		<input type="hidden" name="${_csrf.parameterName}"
			value="${_csrf.token}" />

		<button type="submit">Login</button>

	</form>

	<%
	String error = request.getParameter("error");

	if (error != null) {
	%>

	<p style="color: red;">Invalid username or password.</p>

	<%
	}

	String logout = request.getParameter("logout");

	if (logout != null) {
	%>

	<p style="color: green;">You have been logged out successfully.</p>

	<%
	}
	%>
	<br>

	<a href="${pageContext.request.contextPath}/register"> New
		customer? Register here </a>

</body>
</html>