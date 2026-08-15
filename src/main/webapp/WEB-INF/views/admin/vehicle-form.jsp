<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Register Vehicle</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: #f4f6f9;
            color: #333;
        }

        .container {
            width: 90%;
            max-width: 700px;
            margin: 50px auto;
        }

        .card {
            background: #ffffff;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
        }

        .header {
            margin-bottom: 25px;
            border-bottom: 1px solid #e5e7eb;
            padding-bottom: 15px;
        }

        .header h1 {
            margin: 0;
            color: #1f2937;
            font-size: 28px;
        }

        .header p {
            margin: 8px 0 0;
            color: #6b7280;
            font-size: 14px;
        }

        .error {
            background: #fee2e2;
            color: #b91c1c;
            border: 1px solid #fecaca;
            padding: 12px 15px;
            border-radius: 6px;
            margin-bottom: 20px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #374151;
        }

        input[type="text"],
        input[type="number"],
        select {
            width: 100%;
            padding: 11px 12px;
            border: 1px solid #d1d5db;
            border-radius: 6px;
            font-size: 15px;
            background: #ffffff;
            color: #111827;
            transition: border-color 0.2s, box-shadow 0.2s;
        }

        input[type="text"]:focus,
        input[type="number"]:focus,
        select:focus {
            outline: none;
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }

        select {
            cursor: pointer;
        }

        .hint {
            display: block;
            margin-top: 6px;
            font-size: 12px;
            color: #6b7280;
        }

        .actions {
            display: flex;
            gap: 12px;
            margin-top: 25px;
        }

        .btn {
            display: inline-block;
            padding: 11px 20px;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: bold;
            text-decoration: none;
            cursor: pointer;
            text-align: center;
        }

        .btn-primary {
            background: #2563eb;
            color: #ffffff;
        }

        .btn-primary:hover {
            background: #1d4ed8;
        }

        .btn-secondary {
            background: #e5e7eb;
            color: #374151;
        }

        .btn-secondary:hover {
            background: #d1d5db;
        }

        @media (max-width: 600px) {

            .container {
                width: 95%;
                margin: 25px auto;
            }

            .card {
                padding: 20px;
            }

            .actions {
                flex-direction: column;
            }

            .btn {
                width: 100%;
            }
        }

    </style>

</head>

<body>

<div class="container">

    <div class="card">

        <!-- Header -->
        <div class="header">

            <h1>Register Vehicle</h1>

            <p>
                Enter the vehicle details to register a new vehicle.
            </p>

        </div>


        <!-- Error Message -->
        <c:if test="${not empty error}">

            <div class="error">
                ${error}
            </div>

        </c:if>


        <!-- Vehicle Form -->
        <form method="post"
              action="${pageContext.request.contextPath}/admin/vehicle/add">


            <!-- Registration Number -->
            <div class="form-group">

                <label for="registrationNumber">
                    Registration Number
                </label>

                <input type="text"
                       id="registrationNumber"
                       name="registrationNumber"
                       placeholder="Example: KA01AB1234"
                       required />

                <span class="hint">
                    Enter the vehicle's official registration number.
                </span>

            </div>


            <!-- Vehicle Type -->
            <div class="form-group">

                <label for="vehicleType">
                    Vehicle Type
                </label>

                <select id="vehicleType"
                        name="vehicleType"
                        required>

                    <option value="">
                        -- Select Vehicle Type --
                    </option>

                    <option value="TRUCK">
                        Truck
                    </option>

                    <option value="VAN">
                        Van
                    </option>

                    <option value="CONTAINER">
                        Container
                    </option>

                </select>

            </div>


            <!-- Capacity -->
            <div class="form-group">

                <label for="capacity">
                    Capacity (kg)
                </label>

                <input type="number"
                       id="capacity"
                       name="capacity"
                       placeholder="Example: 5000"
                       step="0.01"
                       min="0.01"
                       required />

                <span class="hint">
                    Enter the maximum cargo capacity in kilograms.
                </span>

            </div>


            <!-- Buttons -->
            <div class="actions">

                <button type="submit"
                        class="btn btn-primary">
                    Register Vehicle
                </button>

                <a href="${pageContext.request.contextPath}/admin/vehicle"
                   class="btn btn-secondary">
                    Cancel
                </a>

            </div>

        </form>

    </div>

</div>

</body>

</html>