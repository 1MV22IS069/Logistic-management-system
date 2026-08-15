<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>

<head>
<title>Customer Dashboard</title>
</head>

<body>

	<h1>Customer Dashboard</h1>

	<p>Only CUSTOMER users can access this page.</p>

	<form action="${pageContext.request.contextPath}/logout" method="post">

		<button type="submit">Logout</button>

	</form>

</body>

</html>