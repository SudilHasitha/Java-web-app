<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <link rel="stylesheet" href="css/search-style.css">
    <script src="https://use.fontawesome.com/releases/v5.0.6/js/all.js">

    </script>
    
    <title>Document</title>
</head>
<body>
    <div class="container">
        <nav class="navbar">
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
                <li><a href="#">About <i class="fas fa-address-card"></i></a></li>
                <li><a href="#">Services <i class="fab fa-servicestack"></i></a></li>
                <li><a href="#">Contact <i class="fas fa-mobile-alt"></i></a></li>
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

        <div class="split left">
            <h1>Search Event</h1>
            <a href="package-search-form.jsp" class="button"><i class="fas fa-search 4x"></i></a>
        </div>
        <div class="split right">
            <h1>Search Service Provider</h1>
            <a href="#" class="button"><i class="fas fa-search 4x"></i></a>
        </div>

    </div>
    <script src="js/search.js"></script>

</body>
</html>