<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, model.Employe" %>
<!DOCTYPE html>
<html>
<head><title>Liste des Employés</title></head>
<body>
<h2>Liste des Employés</h2>
<a href="employe-form.jsp">+ Ajouter un employé</a>
<table border="1">
    <tr>
        <th>ID</th><th>Nom</th><th>Prénom</th>
        <th>Poste</th><th>Salaire</th><th>Actions</th>
    </tr>
    <% List<Employe> employes = (List<Employe>) request.getAttribute("employes");
       for(Employe e : employes) { %>
    <tr>
        <td><%= e.getId() %></td>
        <td><%= e.getNom() %></td>
        <td><%= e.getPrenom() %></td>
        <td><%= e.getPoste() %></td>
        <td><%= e.getSalaire() %></td>
        <td>
            <a href="EmployeServlet?action=edit&id=<%= e.getId() %>">Modifier</a> |
            <a href="EmployeServlet?action=delete&id=<%= e.getId() %>"
               onclick="return confirm('Supprimer ?')">Supprimer</a>
        </td>
    </tr>
    <% } %>
</table>
</body>
</html>
