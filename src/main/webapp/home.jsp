<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="session.jsp" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Salles</title>
    
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            background-color: #e9ecef;
        }
        .form-container {
            background: #ffffff;
            padding: 2.5rem;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            text-align: center;
            width: 100%;
            max-width: 350px;
        }
        h2 {
            color: #333;
            margin-bottom: 1.5rem;
        }
        .btn-group {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }
        .btn {
            display: block;
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 15px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.2s ease;
        }
        .btn-primary {
            background-color: #28a745; /* Vert pour l'ajout */
            color: white;
        }
        .btn-primary:hover {
            background-color: #218838;
            transform: translateY(-2px);
        }
        .btn-secondary {
            background-color: #007bff; /* Bleu pour la liste */
            color: white;
        }
        .btn-secondary:hover {
            background-color: #0069d9;
            transform: translateY(-2px);
        }
        .btn-danger {
            background-color: #fff;
            color: #dc3545;
            border: 1px solid #dc3545;
            margin-top: 10px;
        }
        .btn-danger:hover {
            background-color: #dc3545;
            color: white;
        }
        .btn-outline-secondary{
            background-color:#ADD8E6 ; /* Vert pour l'ajout */
            color: white;
        }
        
        .btn-outline-secondary:hover{
          background-color: #ADD8E6;
         transform: translateY(-2px);
           
        }
        
    </style>
</head>
<body>

	<!-- Top User Bar -->
<div style="
    position: absolute;
    top: 20px;
    right: 30px;
    display: flex;
    align-items: center;
    gap: 10px;
">

    <!-- Username -->
    <span style="font-weight:600; color:#333;">
        <%= username %>
    </span>

    <!-- Avatar container -->
    <div style="position: relative;">
        <!-- Default user image -->
        <img src="images/default-user.png"
             alt="User"
             width="42"
             height="42"
             style="border-radius:50%; border:2px solid #ddd;">

        <!-- Green online dot -->
        <span style="
            position: absolute;
            bottom: 2px;
            right: 2px;
            width: 10px;
            height: 10px;
            background: #28a745;
            border: 2px solid white;
            border-radius: 50%;
        "></span>
    </div>
</div>

	
    <div class="form-container">
        <h2>Menu Gestion</h2>
        
        <div class="btn-group">
            <form action="${pageContext.request.contextPath}/addSalle.jsp" method="GET">
                <button type="submit" class="btn btn-primary">➕ Ajouter une salle</button>
            </form>

            <form action="${pageContext.request.contextPath}/Salles" method="GET">
                <button type="submit" class="btn btn-secondary">📋 Liste des salles</button>
            </form>
            <form action="Salles" method="get">
            <input type="hidden" name="action" value="filter">
   				 <button type="submit" class="btn btn-outline-secondary">Filtrer capacity > 30</button>
			</form>

            <hr style="border: 0; border-top: 1px solid #eee; margin: 10px 0;">

            <form action="${pageContext.request.contextPath}/logout" method="GET">
                <button type="submit" class="btn btn-danger">Sortir / Déconnexion</button>
            </form>
        </div>
    </div>

</body>
</html>