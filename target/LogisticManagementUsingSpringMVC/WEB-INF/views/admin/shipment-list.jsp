<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>

<title>Shipment List</title>

</head>

<body>

	<h2>Shipment List</h2>

	<a href="${pageContext.request.contextPath}/admin/shipment/add">
		Create Shipment </a>

	<br>
	<br>

	<table border="1" cellpadding="8">

		<thead>

			<tr>

				<th>Shipment Code</th>
				<th>Customer ID</th>
				<th>Cargo ID</th>
				<th>Warehouse ID</th>
				<th>Vehicle ID</th>
				<th>Driver ID</th>
				<th>Source</th>
				<th>Destination</th>
				<th>Weight</th>
				<th>Quantity</th>
				<th>Shipping Cost</th>
				<th>Status</th>
				<th>Created Date</th>

			</tr>

		</thead>

		<tbody>

			<c:forEach var="shipment" items="${shipmentList}">

				<tr>

					<td>${shipment.shipmentCode}</td>

					<td>${shipment.customerId}</td>

					<td>${shipment.cargoId}</td>

					<td>${shipment.warehouseId}</td>

					<td>${shipment.vehicleId}</td>

					<td>${shipment.driverId}</td>

					<td>${shipment.source}</td>

					<td>${shipment.destination}</td>

					<td>${shipment.weight}</td>

					<td>${shipment.quantity}</td>

					<td>${shipment.shippingCost}</td>

					<td>${shipment.status}</td>

					<td>${shipment.createdDate}</td>

				</tr>

			</c:forEach>

		</tbody>

	</table>

</body>
</html>