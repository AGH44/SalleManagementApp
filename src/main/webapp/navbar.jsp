<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page session="true" %>

<!-- NAVBAR -->
<nav class="navbar navbar-light bg-white shadow-sm px-3">
    <div class="container-fluid">

        <!-- Back button with logo -->
        <c:if test="${not empty backUrl}">
            <a href="${backUrl}" class="btn btn-sm btn-outline-secondary d-flex align-items-center gap-1">
                &#x2B05; <!-- UTF-8 left arrow -->
            </a>
        </c:if>

        <c:if test="${empty backUrl}">
            <button class="btn btn-sm btn-outline-secondary d-flex align-items-center gap-1" onclick="history.back()">
                &#x2B05;
            </button>
        </c:if>

        <!-- Page title -->
        <span class="navbar-brand mx-auto fw-semibold fs-6">
            <c:out value="${pageTitle}" />
        </span>

        <!-- User info -->
        <c:if test="${not empty sessionScope.username}">
            <div class="d-flex align-items-center gap-2">
                <span class="fw-semibold small">
                    ${sessionScope.username}
                </span>

                <div class="position-relative">
                    <img src="images/default-user.png" width="32" height="32" class="rounded-circle border">
                    <!-- Green online dot -->
                    <span class="position-absolute bottom-0 end-0
                                 translate-middle p-1 bg-success
                                 border border-white rounded-circle"></span>
                </div>
            </div>
        </c:if>

    </div>
</nav>
