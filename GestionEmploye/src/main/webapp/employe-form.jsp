<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head><title>Formulaire Employé</title></head>
<body>
<h2>${empty employe ? "Ajouter" : "Modifier"} un Employé</h2>
<form action="EmployeServlet" method="post">
    <input type="hidden" name="action" value="${empty employe ? 'add' : 'update'}"/>
    <% if(request.getAttribute("employe") != null) { %>
        <input type="hidden" name="id" value="${employe.id}"/>
    <% } %>
    Nom     : <input type="text" name="nom"    value="${employe.nom}"/><br/>
    Prénom  : <input type="text" name="prenom" value="${employe.prenom}"/><br/>
    Poste   : <input type="text" name="poste"  value="${employe.poste}"/><br/>
    Salaire : <input type="text" name="salaire" value="${employe.salaire}"/><br/>
    <input type="submit" value="${empty employe ? 'Ajouter' : 'Modifier'}"/>
</form>
<a href="EmployeServlet?action=list">← Retour à la liste</a>
</body>
</html>
