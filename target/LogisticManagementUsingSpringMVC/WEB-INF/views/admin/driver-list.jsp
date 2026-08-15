<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
<title>Driver List</title>
</head>

<body>

	<h2>Active Drivers</h2>

	<a href="${pageContext.request.contextPath}/admin/driver/register">
		Register New Driver </a>

	<br>
	<br>

	<table border="1">

		<thead>

			<tr>
				<th>ID</th>
				<th>Driver Code</th>
				<th>Name</th>
				<th>Phone</th>
				<th>License Number</th>
				<th>Status</th>
				<th>Action</th>
			</tr>

		</thead>

		<tbody>

			<c:forEach var="driver" items="${drivers}">

				<tr>

					<td>${driver.driverId}</td>

					<td>${driver.driverCode}</td>

					<td>${driver.driverName}</td>

					<td>${driver.phone}</td>

					<td>${driver.licenseNumber}</td>

					<td>${driver.status}</td>

					<td><a
						href="${pageContext.request.contextPath}/admin/driver/view/${driver.driverId}">
							View </a> &nbsp; <a
						href="${pageContext.request.contextPath}/admin/driver/edit/${driver.driverId}">
							Edit </a> &nbsp;

						<form
							action="${pageContext.request.contextPath}/admin/driver/deactivate/${driver.driverId}"
							method="post" style="display: inline;">

							<button type="submit">Deactivate</button>

						</form></td>

				</tr>

			</c:forEach>

		</tbody>

	</table>

</body>
</html>