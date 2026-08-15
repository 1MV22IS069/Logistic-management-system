<%@ page contentType="text/html;charset=UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>

<html>

<head>
<title>Warehouse</title>
</head>

<body>

	<h1>Warehouse Records</h1>

	<a href="${pageContext.request.contextPath}/admin/warehouse/receive">
		Receive Cargo </a>

	<br>
	<br>

	<table border="1">

		<thead>

			<tr>
				<th>Warehouse Code</th>
				<th>Cargo ID</th>
				<th>Arrival Date</th>
				<th>Storage Location</th>
				<th>Status</th>
			</tr>

		</thead>

		<tbody>

			<c:forEach var="warehouse" items="${warehouseList}">

				<tr>

					<td>${warehouse.warehouseCode}</td>

					<td>${warehouse.cargoId}</td>

					<td>${warehouse.arrivalDate}</td>

					<td>${warehouse.storageLocation}</td>

					<td>${warehouse.status}</td>

				</tr>

			</c:forEach>

		</tbody>

	</table>

</body>

</html>