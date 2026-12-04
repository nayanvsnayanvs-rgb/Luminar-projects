<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Flower</title>
</head>
<body>

<h2>Flower List</h2>
 
 <table border="1">
 
  <tr>
  	<th>ID</th>
  	<th>Name</th>
  	
  </tr>
 
 <c:forEach  var="flower"  items="${flowerNames}">
        <tr>
            <td>${flower.id}</td>
            <td>${flower.flowerName}</td>
           
        </tr>
    </c:forEach>
 
 </table>

</body>
</html>