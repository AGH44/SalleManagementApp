<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="session.jsp" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rooms</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, sans-serif;
            background: #f3f6fb;
            margin: 0;
            padding: 0;
        }

        .content-wrapper {
            padding: 40px 20px;
        }

        .table-container {
            max-width: 1000px;
            margin: auto;
            background: white;
            border-radius: 14px;
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.08);
            overflow: hidden;
        }

        .table-header {
            padding: 20px 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: linear-gradient(135deg, #2563eb, #1e40af);
            color: white;
        }

        .table-header h2 {
            margin: 0;
            font-size: 22px;
            font-weight: 600;
        }

        .btn-add {
            background: white;
            color: #2563eb;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            font-weight: 600;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: all 0.2s;
        }

        .btn-add:hover {
            background: #f0f9ff;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(255, 255, 255, 0.3);
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead {
            background: #f9fafb;
        }

        th {
            padding: 16px 14px;
            text-align: center;
            text-transform: uppercase;
            font-size: 12px;
            letter-spacing: 0.08em;
            color: #6b7280;
            font-weight: 600;
        }

        td {
            padding: 16px 14px;
            text-align: center;
            font-size: 15px;
            color: #111827;
        }

        tbody tr {
            transition: all 0.2s ease;
        }

        tbody tr:hover {
            background: #eef2ff;
        }

        tbody tr:not(:last-child) td {
            border-bottom: 1px solid #e5e7eb;
        }

        .badge-capacity {
            display: inline-block;
            padding: 6px 14px;
            border-radius: 20px;
            background: #dcfce7;
            color: #166534;
            font-weight: 600;
            font-size: 14px;
        }

        .action-buttons {
            display: flex;
            gap: 8px;
            justify-content: center;
            align-items: center;
        }

        .btn-edit {
            background: #3b82f6;
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 6px;
            font-size: 14px;
            cursor: pointer;
            transition: all 0.2s;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .btn-edit:hover {
            background: #2563eb;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(59, 130, 246, 0.3);
        }

        .btn-delete {
            background: #ef4444;
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 6px;
            font-size: 14px;
            cursor: pointer;
            transition: all 0.2s;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .btn-delete:hover {
            background: #dc2626;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(239, 68, 68, 0.3);
        }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #6b7280;
        }

        .empty-state i {
            font-size: 64px;
            color: #d1d5db;
            margin-bottom: 16px;
        }

        .empty-state h3 {
            font-size: 20px;
            font-weight: 600;
            color: #374151;
            margin-bottom: 8px;
        }

        .empty-state p {
            font-size: 14px;
            margin-bottom: 24px;
        }

        .room-code {
            font-family: 'Courier New', monospace;
            background: #f3f4f6;
            padding: 4px 8px;
            border-radius: 4px;
            font-weight: 600;
            color: #374151;
        }

        .alert-toast {
            animation: slideIn 0.3s ease-out;
            z-index: 1050;
            min-width: 300px;
        }

        @keyframes slideIn {
            from {
                transform: translateX(100%);
                opacity: 0;
            }
            to {
                transform: translateX(0);
                opacity: 1;
            }
        }

        /* Modal Styles */
        .modal-content {
            border-radius: 14px;
            border: none;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.15);
        }

        .modal-header {
            background: linear-gradient(135deg, #2563eb, #1e40af);
            color: white;
            border-radius: 14px 14px 0 0;
            padding: 20px 25px;
            border: none;
        }

        .modal-title {
            font-weight: 600;
            font-size: 20px;
        }

        .btn-close {
            filter: brightness(0) invert(1);
        }

        .modal-body {
            padding: 25px;
        }

        .modal-footer {
            border-top: 1px solid #e5e7eb;
            padding: 20px 25px;
        }

        .form-label {
            font-weight: 500;
            color: #374151;
            margin-bottom: 8px;
        }

        .form-control {
            border: 1.5px solid #e5e7eb;
            border-radius: 8px;
            padding: 10px 14px;
            transition: all 0.2s;
        }

        .form-control:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }

        .form-control:disabled {
            background: #f9fafb;
            cursor: not-allowed;
        }

        .btn-primary-modal {
            background: linear-gradient(135deg, #2563eb, #1e40af);
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            font-weight: 600;
            transition: all 0.2s;
        }

        .btn-primary-modal:hover {
            background: linear-gradient(135deg, #1d4ed8, #1e3a8a);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(37, 99, 235, 0.3);
        }

        .btn-secondary-modal {
            background: #6b7280;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            font-weight: 600;
            transition: all 0.2s;
        }

        .btn-secondary-modal:hover {
            background: #4b5563;
        }
    </style>
</head>
<body>
<%
    request.setAttribute("pageTitle", "Rooms Management");
    request.setAttribute("backUrl", request.getContextPath() + "/home.jsp");
%>

<%@ include file="navbar.jsp" %>

<div class="content-wrapper">
    <div class="table-container">
        <div class="table-header">
            <h2><i class="bi bi-door-open"></i> Room List</h2>
            <a href="addRoom.jsp" class="btn-add">
                <i class="bi bi-plus-circle"></i>
                Add New Room
            </a>
        </div>

        <c:choose>
            <c:when test="${empty listeSalles}">
                <div class="empty-state">
                    <i class="bi bi-inbox"></i>
                    <h3>No Rooms Found</h3>
                    <p>Get started by adding your first room</p>
                    <a href="addRoom.jsp" class="btn-add">
                        <i class="bi bi-plus-circle"></i>
                        Add Room
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <table>
                    <thead>
                        <tr>
                            <th>Code</th>
                            <th>Name</th>
                            <th>Capacity</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="salle" items="${listeSalles}">
                            <tr>
                                <td>
                                    <span class="room-code">${salle.code}</span>
                                </td>
                                <td>${salle.nome}</td>
                                <td>
                                    <span class="badge-capacity">
                                        <i class="bi bi-people-fill"></i> ${salle.capacity}
                                    </span>
                                </td>
                                <td>
                                    <div class="action-buttons">
                                        <!-- Edit Button -->
                                        <button type="button" 
                                                class="btn-edit" 
                                                onclick="openEditModal('${salle.code}', '${salle.nome}', ${salle.capacity})">
                                            <i class="bi bi-pencil-square"></i>
                                            Edit
                                        </button>
                                        
                                        <!-- Delete Button -->
                                        <form action="Salles" method="post" style="display:inline;" onsubmit="return confirmDelete('${salle.code}', '${salle.nome}');">
                                            <input type="hidden" name="action" value="Delete">
                                            <input type="hidden" name="code" value="${salle.code}">
                                            <button type="submit" class="btn-delete">
                                                <i class="bi bi-trash"></i>
                                                Delete
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<!-- Edit Room Modal -->
<div class="modal fade" id="editRoomModal" tabindex="-1" aria-labelledby="editRoomModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="editRoomModalLabel">
                    <i class="bi bi-pencil-square"></i> Edit Room
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <form action="Salles" method="post" id="editRoomForm">
                <input type="hidden" name="action" value="Update">
                <input type="hidden" name="oldCode" id="oldCode">
                
                <div class="modal-body">
                    <div class="mb-3">
                        <label for="editCode" class="form-label">
                            <i class="bi bi-tag"></i> Code
                        </label>
                        <input type="text" 
                               class="form-control" 
                               id="editCode" 
                               name="code"
                               disabled
                               required>
                        <small class="text-muted">Room code cannot be changed</small>
                    </div>

                    <div class="mb-3">
                        <label for="editNome" class="form-label">
                            <i class="bi bi-pencil"></i> Name
                        </label>
                        <input type="text" 
                               class="form-control" 
                               id="editNome" 
                               name="nome"
                               placeholder="e.g., Conference Room A"
                               maxlength="100"
                               required>
                    </div>

                    <div class="mb-3">
                        <label for="editCapacity" class="form-label">
                            <i class="bi bi-people"></i> Capacity
                        </label>
                        <input type="number" 
                               class="form-control" 
                               id="editCapacity" 
                               name="capacity"
                               min="1"
                               max="1000"
                               placeholder="e.g., 25"
                               required>
                        <small class="text-muted">Maximum number of people (1-1000)</small>
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary-modal" data-bs-dismiss="modal">
                        <i class="bi bi-x-circle"></i> Cancel
                    </button>
                    <button type="submit" class="btn btn-primary-modal">
                        <i class="bi bi-check-circle"></i> Update Room
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- SUCCESS TOAST -->
<c:if test="${not empty successMessage}">
    <div class="alert alert-success alert-dismissible fade show position-fixed top-0 end-0 m-4 shadow alert-toast" 
         role="alert">
        <i class="bi bi-check-circle-fill"></i>
        <strong>Success!</strong> ${successMessage}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
</c:if>

<!-- ERROR TOAST -->
<c:if test="${not empty errorMessage}">
    <div class="alert alert-danger alert-dismissible fade show position-fixed top-0 end-0 m-4 shadow alert-toast" 
         role="alert">
        <i class="bi bi-exclamation-triangle-fill"></i>
        <strong>Error!</strong> ${errorMessage}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
</c:if>

<c:if test="${not empty operation}">
    <div class="alert alert-success alert-dismissible fade show position-fixed top-0 end-0 m-3 alert-toast" role="alert">
        <i class="bi bi-check-circle-fill"></i> ${operation}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
</c:if>

<c:if test="${not empty deletion}">
    <div class="alert alert-danger alert-dismissible fade show position-fixed top-0 end-0 m-3 alert-toast">
        <i class="bi bi-exclamation-triangle-fill"></i> ${deletion}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
     
</c:if>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // Open edit modal with room data
    function openEditModal(code, nome, capacity) {
        document.getElementById('oldCode').value = code;
        document.getElementById('editCode').value = code;
        document.getElementById('editNome').value = nome;
        document.getElementById('editCapacity').value = capacity;
        
        const modal = new bootstrap.Modal(document.getElementById('editRoomModal'));
        modal.show();
    }

    // Custom delete confirmation
    function confirmDelete(code, name) {
        return confirm(`Are you sure you want to delete room "${name}" (${code})?\n\nThis action cannot be undone.`);
    }

    // Auto-dismiss alerts after 5 seconds
    document.addEventListener('DOMContentLoaded', function() {
        const alerts = document.querySelectorAll('.alert-toast');
        alerts.forEach(alert => {
            setTimeout(() => {
                const bsAlert = new bootstrap.Alert(alert);
                bsAlert.close();
            }, 5000);
        });
    });

    // Form validation
    document.getElementById('editRoomForm').addEventListener('submit', function(e) {
        if (!this.checkValidity()) {
            e.preventDefault();
            e.stopPropagation();
        }
        this.classList.add('was-validated');
    });
</script>

</body>
</html>