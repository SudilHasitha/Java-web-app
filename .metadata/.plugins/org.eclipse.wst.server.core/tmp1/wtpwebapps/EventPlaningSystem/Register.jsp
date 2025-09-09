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
    <link rel="stylesheet" href="css/packageSearchForm.css">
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
            <a href="" >Home</a>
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
        <h3 class="text-center">Registration Form</h3>
        <form class="form-horizontal" action="LoginControllerServlet" method="post">
            <input type="hidden" name="command" value="Register"/>
            
            <div class="form-group">
            <label for="" class="control-label ">User name:</label>
            <input type="text" name="User_Name" id="">
            </div>
            
            <div class="form-group">
            <label for="" class="control-label">Password:</label>
            <input type="password" name="Password" id="">
            </div>

			<div class="form-group">
            <label for="" class="control-label ">Email:</label>
            <input type="text" name="Email" id="">
            </div>
            
            <div class="form-group">
            <input type="submit" class="col-lg-2 col-lg-offset-5 btn btn-default"
            value="Register">
            </div>
            
            <div class="form-group">
            <button class="col-lg-2 col-lg-offset-5 btn btn-default" >Login</button> 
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
            height: 1400,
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