
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">

    <link href="https://stackpath.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-BVYiiSIFeK1dGmJRAkycuHAHRg32OmUcww7on3RYdg4Va+PmSTsz/K68vbdEjh4u" crossorigin="anonymous">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0-beta/css/materialize.min.css">
    <script src="https://use.fontawesome.com/releases/v5.0.6/js/all.js">
    </script>
    <link rel="stylesheet" href="css/list-Events.css">
    <title>Document</title>
  
     
</head>
<body>
 <!-- Background carousal -->
 

    <div class="navbar">
     <!--Slider-->
     <span class="open-slide" onclick="openSideMenu()">
            <a href="#">
                <svg width="30" height="30">
                    <path d="M0,5 30,5" stroke="#fff" stroke-width="5"/>
                    <path d="M0,14 30,14" stroke="#fff" stroke-width="5"/>
                    <path d="M0,23 30,23" stroke="#fff" stroke-width="5"/>
                </svg>
            </a>
        </span>
        <!--Menu bar items-->
        <ul class="navbar-nav">
            <li><a href="index2.jsp">Home <i class="fas fa-home"></i></a></li>
            <li><a href="">About <i class="fas fa-address-card"></i></a></li>
            <li><a href="">Services <i class="fab fa-servicestack"></i></a></li>
            <li><a href="">Contact <i class="fas fa-mobile-alt"></i></a></li>
        </ul>
    </div>

     <!--Side menu-->
     <div id="side-menu" class="side-nav">
            <a href="#" class="btn-close" onclick="closeSideMenu()">&times;</a>
            <a href="index2.jsp" >Home</a>
            <a href="" >About</a>
            <a href="" >Services</a>
            <a href="" >Contact</a>
     </div>

    <div class="slider">    
            <ul class = "slides">
                <li><img src="img/img2.jpg" alt=""></li>
                <li><img src="img/img3.jpg" alt=""></li>
                <li><img src="img/test.jpg" alt=""></li>
            </ul>
    </div>

    <div class="background"></div>

     <!--Table-->
     <div class="wrapper">
         <h3 class="text-center">Event List</h3>
	<table class="table-hover">
	<thead>
		<tr>
			<th>Event_Name</th>
			<th>Event_Budget</th>
			<th>Seating_Capacity</th>
			<th>Hall_Rating</th>
			<th>Location</th>
			<th>Description</th>
			<th>Action</th>
		</tr>
	</thead>
	<tbody>
		<c:forEach var="tempEvent" items="${EVENT_LIST}">
		
			<!-- Setup link for each student -->
			<c:url var="tempLink" value="EventConrollerServlet">
				<c:param name="command" value="LOAD"/>
				<c:param name="eventId" value="${tempEvent.id}"/>
			</c:url>
			
			<c:url var="deleteLink" value="EventConrollerServlet">
				<c:param name="command" value="DELETE"/>
				<c:param name="eventId" value="${tempEvent.id}"/>
			</c:url>
			
			<tr>
			<td>${tempEvent.eventName}</td>
			<td>${tempEvent.eventBudget}</td>
			<td>${tempEvent.seatingCapacity}</td>
			<td>${tempEvent.hallRating}</td>
			<td>${tempEvent.location}</td>
			<td>${tempEvent.description}</td>
			<td><a class = "btn btn-default" href="${tempLink}">Update</a>
				| <a class ="btn btn-default" href="${deleteLink}" onclick="if(!(confirm('Are you sure?'))) return false;">Delete</a>
			</td>
			</tr>
		</c:forEach>
	
	
    </tbody>
	</table>
	<div class="form-group">
        <input type="button" value="ADD EVENT" onclick="window.location.href='add-Event.jsp'; return false;" class="col-lg-2 col-lg-offset-5 btn btn-default"/>
    </div>
    </div>  

     <script src="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0-beta/js/materialize.min.js"></script>
     
     <script>
     
        // Intilalize slider
        const slider = document.querySelector('.slider');
        M.Slider.init(slider,{
            indicators:false,
            height: 700,
            transition:500,
            interval:3000
        });

        // slide menu
        function openSideMenu(){
             document.getElementById('side-menu').style.width = '200px';
             document.getElementById('main').style.marginLeft ='200px';
         }
         function closeSideMenu(){
             document.getElementById('side-menu').style.width = '0';
             document.getElementById('main').style.marginLeft ='0';
         }
     </script>	
	
	
</body>
</html>