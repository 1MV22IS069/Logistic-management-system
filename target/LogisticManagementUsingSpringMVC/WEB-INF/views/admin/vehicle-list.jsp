<%@ page contentType="text/html;charset=UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>

<html>

<head>
<title>Vehicles</title>
</head>

<body>

	<h1>Vehicle Management</h1>

	<a href="${pageContext.request.contextPath}/admin/vehicle/add">
		Register New Vehicle </a>

	<br>
	<br>


	<c:if test="${not empty error}">

		<p style="color: red;">${error}</p>

	</c:if>


	<table border="1">

		<thead>

			<tr>

				<th>Vehicle Code</th>

				<th>Registration Number</th>

				<th>Type</th>

				<th>Capacity</th>

				<th>Status</th>

				<th>Driver ID</th>

				<th>Actions</th>

			</tr>

		</thead>


		<tbody>

			<c:forEach var="vehicle" items="${vehicleList}">

				<tr>

					<td>${vehicle.vehicleCode}</td>

					<td>${vehicle.registrationNumber}</td>

					<td>${vehicle.vehicleType}</td>

					<td>${vehicle.capacity}</td>

					<td>${vehicle.status}</td>

					<td><c:choose>

							<c:when test="${not empty vehicle.driverId}">
                        ${vehicle.driverId}
                    </c:when>

							<c:otherwise>
                        Not Assigned
                    </c:otherwise>

						</c:choose></td>

					<td><a
						href="${pageContext.request.contextPath}/admin/vehicle/edit/${vehicle.vehicleId}">
							Edit </a> |

						<form method="post"
							action="${pageContext.request.contextPath}/admin/vehicle/delete/${vehicle.vehicleId}"
							style="display: inline;">

							<button type="submit"
								onclick="return confirm('Deactivate this vehicle?');">

								Deactivate</button>

						</form></td>
					<c:if test="${empty vehicle.driverId}">

						<a
							href="${pageContext.request.contextPath}/admin/vehicle/assign-driver/${vehicle.vehicleId}">
							Assign Driver </a>

					</c:if>
					<c:if test="${not empty vehicle.driverId}">

						<span> Driver ID: ${vehicle.driverId} </span>

						<form
							action="${pageContext.request.contextPath}/admin/vehicle/unassign-driver/${vehicle.vehicleId}"
							method="post" style="display: inline;">

							<button type="submit">Unassign Driver</button>

						</form>

					</c:if>

				</tr>

			</c:forEach>

		</tbody>

	</table>

</body>

</html>