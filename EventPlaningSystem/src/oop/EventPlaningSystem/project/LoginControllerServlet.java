package oop.EventPlaningSystem.project;

import java.io.IOException;

import javax.annotation.Resource;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.sql.DataSource;


@WebServlet("/LoginControllerServlet")
public class LoginControllerServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	//setup reference to EventDBUtil
		private LoginDBUtil loginDBUtil;       
	    // Define datasource/connection pool for resource injection
		@Resource(name="jdbc/test")
		// Create data member to refer to connection pool
		private DataSource dataSource;

		//Initialize eventDButil using init method
		//call by tomcat when the servlet initialized
		//work of constructor of the servlet carried out within the init method
		@Override
		public void init() throws ServletException {
			super.init();
			//Create instance of eventDBUtil and pass connection pool/datasource
			try {
				loginDBUtil = new LoginDBUtil(dataSource);
			}catch(Exception e) {
				throw new ServletException(e);
			}
		}
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		//list the Events in MVC fashion
				try {	
					
					//read the value of command parameter in the form
					String theCommand = request.getParameter("command");
					
					switch(theCommand) {
					
					case "Login":
						checkLogin(request,response);
						break;
						
					case "Register":
						register(request,response);
						break;
						
					default:
						checkLogin(request,response);
						
					}
					
				} catch (Exception e) {
					throw new ServletException(e);
				}
		
	}
	private void register(HttpServletRequest request, HttpServletResponse response) throws Exception{
		
		//read form data
		String name = request.getParameter("User_Name");
		String password = request.getParameter("Password");
		String email = request.getParameter("email");
		
		//create instance of login
		Login theLogin = new Login(name,password,email);
		
		//add to DB
		loginDBUtil.addUser(theLogin);
		
		//send to jsp login page
		RequestDispatcher dispatcher = request.getRequestDispatcher("/login.jsp");
		dispatcher.forward(request,response);
		
	}
	private void checkLogin(HttpServletRequest request, HttpServletResponse response) throws Exception{

		//read form data
		String name = request.getParameter("User_Name");
		String password = request.getParameter("Password");
		
		//create instance of login
		Login theLogin = new Login(name,password);
		
		//create instance for store results
		Login newLogin = new Login();
		newLogin	= loginDBUtil.checkUser(theLogin);
		
		//read password and name from result
		String resultName = newLogin.getUser_Name();
		String resultPassword = newLogin.getPassword();
		
		if((resultName.equals(name))&&(resultPassword.equals(password))) {
			//send to jsp login page
			RequestDispatcher dispatcher = request.getRequestDispatcher("/index2.jsp");
			dispatcher.forward(request,response);
		}if(!((resultName.equals(name))&&(resultPassword.equals(password)))) {
			//send to jsp login page
			RequestDispatcher dispatcher = request.getRequestDispatcher("/index.jsp");
			dispatcher.forward(request,response);
		}
	}

}
