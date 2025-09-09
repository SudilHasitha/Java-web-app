package oop.EventPlaningSystem.project;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import javax.annotation.Resource;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletConfig;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.sql.DataSource;

@WebServlet("/EventConrollerServlet")
public class EventConrollerServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	//setup reference to EventDBUtil
	private EventDBUtil eventDBUtil;       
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
			eventDBUtil = new EventDBUtil(dataSource);
		}catch(Exception e) {
			throw new ServletException(e);
		}
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		//list the Events in MVC fashion
		try {	
			
			//read the value of command parameter in the form
			String theCommand = request.getParameter("command");
			
			//if the command is missing set default to listing student
			if(theCommand == null) {
				theCommand = "LIST";
			}
			
			// move data to relevant method
			switch(theCommand) {
			
			case "LIST":
				listEvents(request,response);
				break;
				
			case "ADD":
				addEvent(request,response);
				break;
				
			case "LOAD":
				loadEvent(request, response);
				break;
				
			case "UPDATE":
				updateEvent(request,response);
				break;
				
			case "DELETE":
				deleteEvent(request,response);
				break;
			
			case "SEARCH":
				searchEvent(request,response);
				break;
				
			default:
				listEvents(request,response);
				
			}
			
		} catch (Exception e) {
			throw new ServletException(e);
		}
		
	}


	private void searchEvent(HttpServletRequest request, HttpServletResponse response) throws Exception{

		//read search results and assign to variables
		String eventName = request.getParameter("Event_Name");
		double eventBudget = Double.parseDouble(request.getParameter("Event_Budget"));
		int seatingCapacity = Integer.parseInt(request.getParameter("Seating_Capacity"));
		
		//create new event object
		Event theEvent = new Event(eventName,eventBudget,seatingCapacity);
		
		//pass the object to perform DB query and get new object as value
		List<Event> tempEvent = new ArrayList<>();
		tempEvent = eventDBUtil.searchEvent(theEvent);
		
		//place event in the request attribute
		request.setAttribute("THE_EVENT", tempEvent);
		
		//send to jsp page: SearchResult-Event.jsp
		RequestDispatcher dispatcher = request.getRequestDispatcher("/SearchResult-Event.jsp");
		dispatcher.forward(request, response);
		
	}

	private void deleteEvent(HttpServletRequest request, HttpServletResponse response)throws Exception {
		
		// read event id from data
		String theEventId = request.getParameter("eventId");
		
		//delete event from DB
		eventDBUtil.deleteEvent(theEventId);
		
		//send them back to "list-events" page
		listEvents(request,response);
	}

	private void updateEvent(HttpServletRequest request, HttpServletResponse response) throws Exception{

		// read event info from form data
		int id = Integer.parseInt(request.getParameter("eventId"));
		String eventName = request.getParameter("Event_Name");
		double eventBudget = Double.parseDouble(request.getParameter("Event_Budget"));
		int seatingCapacity = Integer.parseInt(request.getParameter("Seating_Capacity"));
		int hallRating = Integer.parseInt(request.getParameter("Hall_Rating")); 
		String location = request.getParameter("Hall_Location");
		String description = request.getParameter("description");		
		
		//create a new event object
		Event theEvent = new Event(id,eventName,eventBudget,seatingCapacity,hallRating,location,description);
		
		//perform update on database
		eventDBUtil.updateEvent(theEvent);
		
		//send them back to the "list-event" page
		listEvents(request,response);
	}

	private void loadEvent(HttpServletRequest request, HttpServletResponse response) throws Exception{

		//read event id from form data
		String theEventId = request.getParameter("eventId");
		
		//get event from database(DB util)
		Event theEvent = eventDBUtil.getEvent(theEventId);
		
		//place event in the request attribute
		request.setAttribute("THE_EVENT", theEvent);
		
		//send to jsp page: update-event.jsp
		RequestDispatcher dispatcher = request.getRequestDispatcher("/update-Event.jsp");
		dispatcher.forward(request, response);
	}

	private void addEvent(HttpServletRequest request, HttpServletResponse response) throws Exception {
		
		//read event info from form
		String eventName = request.getParameter("Event_Name");
		double eventBudget = Double.parseDouble(request.getParameter("Event_Budget"));
		int seatingCapacity = Integer.parseInt(request.getParameter("Seating_Capacity"));
		int hallRating = Integer.parseInt(request.getParameter("Hall_Rating")); 
		String location = request.getParameter("Hall_Location");
		String description = request.getParameter("description");
		
		//create new event object using data
		Event theEvent = new Event(eventName,eventBudget,seatingCapacity,hallRating,location,description);
		
		//add the event to DB
		eventDBUtil.addEvent(theEvent);
		
		//send back the event data to the list-events page 
		listEvents(request,response);
	}

	private void listEvents(HttpServletRequest request, HttpServletResponse response) throws Exception{

		//get Events from db util as list of Event objects
		List<Event> events = eventDBUtil.getEvents();
		
		//add events to the request
		//set attribute
		request.setAttribute("EVENT_LIST", events);
			
		//send to JSP page(view)
		RequestDispatcher dispatcher = request.getRequestDispatcher("/list-Events.jsp");
		dispatcher.forward(request,response);
	}

}
