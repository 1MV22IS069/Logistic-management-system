<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>

<html>

<head>

<title>My Cargo</title>

</head>

<body>

	<h1>My Cargo</h1>

	<a href="${pageContext.request.contextPath}/customer/cargo/new">
		Request New Transportation </a>

	<br>
	<br>

	<table border="1">

		<thead>

			<tr>
				<th>Cargo Code</th>
				<th>Description</th>
				<th>Type</th>
				<th>Weight</th>
				<th>Quantity</th>
				<th>Source</th>
				<th>Destination</th>
				<th>Status</th>
			</tr>

		</thead>

		<tbody>

			<c:forEach var="cargo" items="${cargoList}">

				<tr>

					<td>${cargo.cargoCode}</td>

					<td>${cargo.description}</td>

					<td>${cargo.cargoType}</td>

					<td>${cargo.weight}</td>

					<td>${cargo.quantity}</td>

					<td>${cargo.source}</td>

					<td>${cargo.destination}</td>

					<td>${cargo.status}</td>

				</tr>

			</c:forEach>

		</tbody>

	</table>

	<br>

	<a href="${pageContext.request.contextPath}/customer/home"> Back to
		Dashboard </a>

</body>

</html>