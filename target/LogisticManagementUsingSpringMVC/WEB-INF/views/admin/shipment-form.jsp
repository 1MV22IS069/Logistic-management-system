<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>

<title>Create Shipment</title>
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>

</head>

<body>

	<h2>Create Shipment</h2>

	<c:if test="${not empty error}">
		<div style="color: red;">${error}</div>
	</c:if>

	<form action="${pageContext.request.contextPath}/admin/shipment/add"
		method="post">

		<h3>Shipment Details</h3>

		<label for="customerId">Customer</label> <select id="customerId"
			name="customerId" class="form-control">

			<option value="">-- Select Customer --</option>

			<c:forEach var="customer" items="${customerList}">

				<option value="${customer.customerId}">
					${customer.customerCode} - ${customer.fullName}</option>

			</c:forEach>

		</select> <br> <br> <label for="cargoId">Cargo</label>

<select id="cargoId"
        name="cargoId"
        class="form-control">

    <option value="">-- Select Customer First --</option>

</select> <br> <br> <label for="warehouseId">Warehouse</label>

<select id="warehouseId"
        name="warehouseId"
        class="form-control">

    <option value="">-- Select Cargo First --</option>

</select> <br> <br> <label for="vehicleId">Vehicle</label>

<select id="vehicleId"
        name="vehicleId"
        class="form-control">

    <option value="">-- Select Vehicle --</option>

    <c:forEach var="vehicle" items="${vehicleList}">

        <option value="${vehicle.vehicleId}">
            ${vehicle.vehicleCode}
            -
            ${vehicle.registrationNumber}
        </option>

    </c:forEach>

</select> <br> <br>

		<button type="submit">Create Shipment</button>

	</form>

	<br>

	<a href="${pageContext.request.contextPath}/admin/shipment"> Back
		to Shipment List </a>
<script>
$(document).ready(function () {

    $("#customerId").change(function () {

        var customerId = $(this).val();

        $("#cargoId").empty();
        $("#warehouseId").empty();

        $("#warehouseId").append(
            '<option value="">-- Select Cargo First --</option>'
        );

        if (customerId === "") {

            $("#cargoId").append(
                '<option value="">-- Select Customer First --</option>'
            );

            return;
        }

        $("#cargoId").append(
            '<option value="">Loading cargo...</option>'
        );

        $.ajax({
            url: "${pageContext.request.contextPath}/admin/shipment/cargo",
            type: "GET",
            data: {
                customerId: customerId
            },

            success: function (cargoList) {

                $("#cargoId").empty();

                $("#cargoId").append(
                    '<option value="">-- Select Cargo --</option>'
                );

                if (cargoList.length === 0) {

                    $("#cargoId").append(
                        '<option value="">No cargo available</option>'
                    );

                    return;
                }

                $.each(cargoList, function (index, cargo) {

                    $("#cargoId").append(
                        '<option value="' +
                        cargo.cargoId +
                        '">' +
                        cargo.cargoCode +
                        ' - ' +
                        cargo.description +
                        '</option>'
                    );

                });
            },

            error: function () {

                $("#cargoId").empty();

                $("#cargoId").append(
                    '<option value="">Unable to load cargo</option>'
                );
            }
        });
    });
});

$("#cargoId").change(function () {

    var cargoId = $(this).val();

    $("#warehouseId").empty();

    if (cargoId === "") {

        $("#warehouseId").append(
            '<option value="">-- Select Cargo First --</option>'
        );

        return;
    }

    $("#warehouseId").append(
        '<option value="">Loading warehouse...</option>'
    );

    $.ajax({

        url: "${pageContext.request.contextPath}/admin/shipment/warehouse",

        type: "GET",

        data: {
            cargoId: cargoId
        },

        success: function (warehouse) {

            $("#warehouseId").empty();

            if (!warehouse) {

                $("#warehouseId").append(
                    '<option value="">Cargo not received at warehouse</option>'
                );

                return;
            }

            $("#warehouseId").append(
                '<option value="' +
                warehouse.warehouseId +
                '">' +
                warehouse.warehouseCode +
                ' - ' +
                warehouse.storageLocation +
                '</option>'
            );

        },

        error: function () {

            $("#warehouseId").empty();

            $("#warehouseId").append(
                '<option value="">Unable to load warehouse</option>'
            );
        }

    });

});
</script>

</body>
</html>
