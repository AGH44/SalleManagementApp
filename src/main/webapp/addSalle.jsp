<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="session.jsp" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Room</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

    <style>
        body {
            font-family: 'Segoe UI', Tahoma, sans-serif;
            background: #f3f6fb;
            min-height: 100vh;
        }

        .form-container {
            max-width: 360px; /* SMALL FORM */
            margin-top: 50px;
            background: #fff;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 12px 30px rgba(0,0,0,0.08);
        }

        .form-header {
            font-size: 18px;
            font-weight: 600;
            text-align: center;
            background: linear-gradient(135deg, #2563eb, #1e40af);
            color: white;
            padding: 10px;
            border-radius: 8px;
            margin-bottom: 20px;
        }

        .input-group-text {
            background: #f9fafb;
            border: 1.5px solid #e5e7eb;
            border-right: none;
        }

        .input-with-icon {
            border-left: none;
        }

        .alert-toast {
            z-index: 1050;
            min-width: 280px;
        }
    </style>
</head>

<body>

<%
    request.setAttribute("pageTitle", "Add Room");
    request.setAttribute("backUrl", request.getContextPath() + "/Salles");
%>

<%@ include file="navbar.jsp" %>

<div class="container d-flex justify-content-center">
    <div class="form-container">

        <div class="form-header">
            <i class="bi bi-door-open"></i> Add New Room
        </div>

        <form action="Salles" method="post" id="addRoomForm">
            <input type="hidden" name="action" value="add">

            <!-- Code -->
            <div class="mb-3">
                <label for="code" class="form-label"><i class="bi bi-hash"></i> Code</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-tag"></i></span>
                    <input type="text" class="form-control input-with-icon" id="code" name="code" 
                           placeholder="R101" value="${param.code}" maxlength="6" pattern="[A-Za-z]{3}[0-9]{3}" required>
                </div>
                <div class="form-text">First 3 letters + last 3 digits (e.g., ABC123)</div>
            </div>

            <!-- Name -->
            <div class="mb-3">
                <label for="nome" class="form-label"><i class="bi bi-pencil"></i> Name</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-card-text"></i></span>
                    <input type="text" class="form-control input-with-icon" id="nome" name="nome" 
                           placeholder="Conference Room A" value="${param.nome}" maxlength="50" required>
                </div>
            </div>

            <!-- Capacity -->
            <div class="mb-3">
                <label for="capacity" class="form-label"><i class="bi bi-people"></i> Capacity</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-person-fill"></i></span>
                    <input type="number" class="form-control input-with-icon" id="capacity" name="capacity" 
                           placeholder="25" min="1" max="500" value="${param.capacity}" required>
                </div>
            </div>

            <!-- Submit -->
            <button type="submit" class="btn btn-primary w-100">
                <i class="bi bi-plus-circle"></i> Add Room
            </button>
        </form>

    </div>
</div>

<!-- Error Toast -->
<c:if test="${not empty codeRepeted}">
    <div class="alert alert-danger alert-dismissible fade show position-fixed top-0 end-0 m-3 alert-toast">
        <i class="bi bi-exclamation-triangle-fill"></i> ${codeRepeted}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>

<c:if test="${not empty updates}">
    <div class="alert alert-success alert-dismissible fade show position-fixed top-0 end-0 m-3 alert-toast" role="alert">
        <i class="bi bi-check-circle-fill"></i> ${updates}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
</c:if>


<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // Auto-format code input to uppercase letters
    const codeInput = document.getElementById('code');
    codeInput.addEventListener('input', function() {
        this.value = this.value.toUpperCase().replace(/[^A-Z0-9]/g,'');
    });
</script>

</body>
</html>
