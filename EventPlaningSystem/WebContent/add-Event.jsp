<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">

    <link href="https://stackpath.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-BVYiiSIFeK1dGmJRAkycuHAHRg32OmUcww7on3RYdg4Va+PmSTsz/K68vbdEjh4u" crossorigin="anonymous">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0-beta/css/materialize.min.css">
    <script src="https://use.fontawesome.com/releases/v5.0.6/js/all.js">
    </script>
    <link rel="stylesheet" href="css/add-Event.css">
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
            <li><a href="">Home <i class="fas fa-home"></i></a></li>
            <li><a href="">About <i class="fas fa-address-card"></i></a></li>
            <li><a href="">Services <i class="fab fa-servicestack"></i></a></li>
            <li><a href="">Contact <i class="fas fa-mobile-alt"></i></a></li>
        </ul>
    </nav>

     <!--Side menu-->
     <div id="side-menu" class="side-nav">
            <a href="#" class="btn-close" onclick="closeSideMenu()">&times;</a>
            <a href="index.jsp" >Home</a>
            <a href="" >About</a>
            <a href="" >Services</a>
            <a href="" >Contact</a>
     </div>
    </div>

    <div class="slider">    
            <ul class = "slides">
                <li><img src="img/img2.jpg" alt=""></li>
                <li><img src="img/img3.jpg" alt=""></li>
                <li><img src="img/test.jpg" alt=""></li>
            </ul>
    </div>

    <div class="background"></div>

     <!--Form-->
     <div class="container container-form">
        <div class="container-sub">
        <h3 class="text-center">Add Event Form</h3>
        <form class="form-horizontal" name="EventAdd" action="EventConrollerServlet" onkeyup="validation1();" method="get">
			<input type="hidden" name="command" value="ADD"/>
			
            <div class="form-group">
            <label for="" class="control-label ">Event Name:</label>
            <input type="text" name="Event_Name" placeholder="Example: Birthday">
            </div>
            <div class="form-group">
            <label for="" class="control-label">Event Budget:</label>
            <input type="text" name="Event_Budget" placeholder="Example: 400000.00">
            </div>
            <div class="form-group">
            <label for="" class="control-label">Seating Capacity:</label>
            <input type="text" name="Seating_Capacity" placeholder="Example: 700">
            </div>
            
            <div class="form-group">
            <label for="" class="control-label">Hall Rating:</label>
            <input type="text" name="Hall_Rating" placeholder="Example: 0-7 value">
            </div>
            
            <div class="form-group">
            <label for="" class="control-label">Hall Location:</label>
            <input type="text" name="Hall_Location" placeholder="Example: Colombo">
            </div>

            <div class="form-group">
            <label for="" class="control-label">Description :</label>
            <input type="text" name="description" placeholder="Example: About event....">
            </div>
            
            <div class="form-group">
            <input type="submit" class="col-lg-2 col-lg-offset-5 btn btn-default"
            value="Save Event">
            <input type="button" class="col-lg-2 col-lg-offset-8 btn btn-default"
            value="View Event List" onclick="window.location.href='http://localhost:8080/EventPlaningSystem/EventConrollerServlet'; return false;">
            </div>

        </form>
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
         
         function validation1(){
        	 
        	 var Event_Name = document.EventAdd.Event_Name.value;
        	 var Event_Budget = document.EventAdd.Event_Budget.value;
        	 var Seating_Capacity = document.EventAdd.Seating_Capacity.value;
        	 var Hall_Rating = document.EventAdd.Hall_Rating.value;
        	 var Hall_Location = document.EventAdd.Hall_Location.value;
        	 var description = document.EventAdd.description.value;
        	 
        	 if(Event_Name = null || Event_Name = "" ){
        		 alert("Event name cannot blank");
        	 }
        	 if(!(Event_Budget.value.match(/[^0-9.-]/))){
        		 alert("Please Enter numeric value");
        	 }
        	 
        	 
         }
     </script>
</body>
</html>