<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<html>
    <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <meta http-equiv="X-UA-Compatible" content="ie=edge">
            
            <link href="https://stackpath.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-BVYiiSIFeK1dGmJRAkycuHAHRg32OmUcww7on3RYdg4Va+PmSTsz/K68vbdEjh4u" crossorigin="anonymous">
            <link rel="stylesheet" href="css/index.css">
            <script src="https://use.fontawesome.com/releases/v5.0.6/js/all.js">

            </script>
    </head>

    <body>
     <div class="fullscreen-video-wrap">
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
                <li><a href="">Home <i class="fas fa-home"></i></a></li>
                <li><a href="">About <i class="fas fa-address-card"></i></a></li>
                <li><a href="">Services <i class="fab fa-servicestack"></i></a></li>
                <li><a href="">Contact <i class="fas fa-mobile-alt"></i></a></li>
            </ul>
        </nav>

         <!--Side menu-->
         <div id="side-menu" class="side-nav">
                <a href="#" class="btn-close" onclick="closeSideMenu()">&times;</a>
                <a href="index2.jsp" >Home</a>
                <a href="#" >About</a>
                <a href="#" >Services</a>
                <a href="#" >Contact</a>
         </div>

         <div class="overlay"></div>
         <video playsinline="playsinline" autoplay="autoplay" muted="muted" loop="loop">
           <source src="video/test.mp4" type="video/mp4">
         </video>
         <div class="container h-100">
           <div class="d-flex h-100 text-center align-items-center">
             <div class="w-100 text-white">
               <h1 class="display-3">Welcome!</h1>
               <p class="lead mb-0">Event Planing System</p>
             </div>
           </div>
         </div>

         <!--Boxes-->
    <section class="boxes">
         
        <div class="box">
            <a href="login.jsp"><i class="fas fa-sign-in-alt fa-4x"></i></a> 
            <h3>Login</h3>
            <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Delectus maxime nesciunt quas praesentium doloremque, ea officiis ipsum asperiores repellat voluptatum ducimus quae nam adipisci quos inventore expedita soluta, atque repellendus!</p>
        </div>
        <div class="box">
            <a href="search.jsp"><i class="fas fa-search fa-4x"></i></a>
            <h3>Search</h3>
            <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Delectus maxime nesciunt quas praesentium doloremque, ea officiis ipsum asperiores repellat voluptatum ducimus quae nam adipisci quos inventore expedita soluta, atque repellendus!</p>
        </div>
        <div class="box">
            <a href="http://localhost:8080/EventPlaningSystem/EventConrollerServlet"><i class="fas fa-plus-square fa-4x"></i></a>
            <h3>Create</h3>
            <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Delectus maxime nesciunt quas praesentium doloremque, ea officiis ipsum asperiores repellat voluptatum ducimus quae nam adipisci quos inventore expedita soluta, atque repellendus!</p>
        </div>
            
    </section>

    <div class="container-footer">
        <footer>
            <h3>Follow us on Social Media</h3>
        </footer>
        <ul class="accordion">
            <li class="tab">
                <div class="social youtube">
                    <a href="https://youtube.com" target="_blank">Youtube</a>
                </div>
                <div class="content">
                    <h1>Youtube</h1>
                    <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Blanditiis obcaecati vero, quam molestias ad enim amet cumque iure vel quae. Mollitia veritatis, vitae totam laboriosam corrupti rerum cum alias sapiente!</p>
                </div>
            </li>
            <li class="tab">
                    <div class="social twitter">
                        <a href="https://twitter.com" target="_blank">Twitter</a>
                    </div>
                    <div class="content">
                        <h1>Twitter</h1>
                        <p>Lorem ipsum dolor sit amet, consectetur adipisicing elit. Aliquid nemo sed omnis quaerat ea beatae! Obcaecati explicabo ea vel, commodi molestias itaque! Reiciendis corporis quo libero id error eos quia?</p>
                    </div>
                </li>
                <li class="tab">
                        <div class="social facebook">
                            <a href="https://facebook.com" target="_blank">Facebook</a>
                        </div>
                        <div class="content">
                            <h1>Facebook</h1>
                            <p>Lorem ipsum dolor sit amet consectetur, adipisicing elit. A tempore laudantium rerum accusantium velit deleniti enim vero minima ut soluta sit est sequi nulla, commodi iure sapiente voluptatem eaque aliquid.</p>
                        </div>
                    </li>
                    <li class="tab">
                            <div class="social instagram">
                                <a href="https://instagram.com" target="_blank">Instagram</a>
                            </div>
                            <div class="content">
                                <h1>Instagram</h1>
                                <p>Lorem ipsum dolor sit amet consectetur, adipisicing elit. Repellat exercitationem aut doloremque, veritatis, fugiat eos dolor illo debitis, eaque a autem. Nam quasi voluptates in repellat earum reprehenderit tenetur illo?</p>
                            </div>
                        </li>
        </ul>
    </div>
         
    </div>
        
         <!--Implement function to open sidemenu and close it-->
         <script>
         function openSideMenu(){
             document.getElementById('side-menu').style.width = '250px';
             document.getElementById('main').style.marginLeft ='250px';
         }
         function closeSideMenu(){
             document.getElementById('side-menu').style.width = '0';
             document.getElementById('main').style.marginLeft ='0';
         }
         </script>
    </body>
</html>