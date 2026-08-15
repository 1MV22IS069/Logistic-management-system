<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>

<html>

<head>
<title>Receive Cargo</title>
</head>

<body>

	<h1>Receive Cargo at Warehouse</h1>

	<form method="post"
		action="${pageContext.request.contextPath}/admin/warehouse/receive">

		<label>Cargo ID:</label> <input type="number" name="cargoId" required />

		<br>
		<br> <label>Storage Location:</label> <input type="text"
			name="storageLocation" placeholder="Example: A-12" required /> <br>
		<br>

		<button type="submit">Receive Cargo</button>

	</form>

	<br>

	<a href="${pageContext.request.contextPath}/admin/warehouse"> View
		Warehouse Records </a>

</body>

</html>