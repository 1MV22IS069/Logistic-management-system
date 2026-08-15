<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<title>Logistics Management</title>

</head>

<body>

	<h1>Welcome to Logistics Management System</h1>

	<p>Login successful.</p>

	<form action="${pageContext.request.contextPath}/logout" method="post">

		<input type="hidden" name="${_csrf.parameterName}"
			value="${_csrf.token}" />

		<button type="submit">Logout</button>

	</form>

</body>

</html>