package oop.EventPlaningSystem.project;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import javax.sql.DataSource;

public class EventDBUtil {
	
	// Set reference to data source
	private DataSource dataSource;

	public EventDBUtil(DataSource thedataSource) {
		this.dataSource = thedataSource;
	}


	//List the events using list getEvents method
	//get events from DB and return as list 
	public List<Event> getEvents() throws Exception{
		
		List<Event> events = new ArrayList<>();
		
		//Setup JDBC objects
		Connection myConn = null;
		Statement myStmt = null;
		ResultSet myRs = null;
		
		try {
		//get connection to DB
			myConn = dataSource.getConnection();
		
		//Create Sql statement
			String sql = "Select * from eventTest";
			myStmt = myConn.createStatement();
		
		//execute query
			myRs = myStmt.executeQuery(sql);
		
		//process result test
			while(myRs.next()) {
			
			//retrieve data from result set
			int id  = myRs.getInt("id");
			String eventName = myRs.getString("Event_Name");
            double eventBudget = myRs.getDouble("Event_Budget");
			int seatingCapacity = myRs.getInt("Seating_Capacity");
			int hallRating = myRs.getInt("Hall_Rating"); 
			String location = myRs.getString("Location");
			String description = myRs.getString("description");
			
			//Create new Event object
			Event tempEvent = new Event(id,eventName,eventBudget,seatingCapacity,hallRating,location,description);
			
			//Add it to the list of students
			events.add(tempEvent);
			}
		
		return events;
			
		}finally {
			//closing JDBC object
			//To avoid eventual memory leaks that may occur with growing connections
			close(myConn, myStmt, myRs);
		}
		
	}
	
	private void close(Connection myConn, Statement myStmt, ResultSet myRs) {		
		try {
			if(myRs != null) {
				myRs.close();
			}
			
			if(myStmt != null) {
				myStmt.close();
			}
			
			//put connection to connection pool of database
			if(myConn != null) {
				myConn.close();
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
	}


	public void addEvent(Event theEvent) throws Exception{
		
		//Create JDBC
		Connection myConn = null;
		PreparedStatement myStmt = null;
		
		try {
			//get DB connection
			myConn = dataSource.getConnection();
			
			//create sql for insert
			String sql = "INSERT INTO eventTest "
						+"(Event_Name, Event_Budget, Seating_Capacity, Hall_Rating, Location, description) "
						+"VALUES (?, ?, ?, ?, ?, ?)";
			
			myStmt = myConn.prepareStatement(sql);
			
			//set the parameter values for the student
			myStmt.setString(1, theEvent.getEventName());
			myStmt.setDouble(2, theEvent.getEventBudget());
			myStmt.setInt(3, theEvent.getSeatingCapacity());
			myStmt.setInt(4, theEvent.getHallRating());
			myStmt.setString(5, theEvent.getLocation());
			myStmt.setString(6, theEvent.getDescription());
			
			//execute sql insert statement
			myStmt.execute();
			
		}finally {
			
			//Cleanup JDBC objects
			close(myConn,myStmt,null);
		}
	}


	public Event getEvent(String theEventId) throws Exception{

		Event theEvent = null;
		
		//Define JDBC objects
		Connection myConn = null;
		PreparedStatement myStmt = null;
		ResultSet myRs = null;
		
		int eventId;
		
		try {
			// convert event id to int
			eventId = Integer.parseInt(theEventId);
			
			//get connection to database
			myConn = dataSource.getConnection();
			
			//create sql to get selected event
			String sql = "SELECT * FROM eventTest WHERE id=?";
			
			//create prepared statement
			myStmt = myConn.prepareStatement(sql);
			
			//set parameters to above sql statement
			myStmt.setInt(1, eventId);
			
			//execute statement
			myRs = myStmt.executeQuery();
			
			//retrieve data from result set row
			if(myRs.next()) {
				
				String eventName = myRs.getString("Event_Name");
				double eventBudget = myRs.getDouble("Event_Budget");
				int seatingCapacity = myRs.getInt("Seating_Capacity");
				int hallRating = myRs.getInt("Hall_Rating"); 
				String location = myRs.getString("Location");
				String description = myRs.getString("description");
				
				//use the id to create new event object
				theEvent = new Event(eventName,eventBudget,seatingCapacity,hallRating,location,description);
			}else {
				throw new Exception("Could not find event id: "+eventId);
			}
			
			return theEvent;
		
		}finally {
			//Close JDBC objects
			close(myConn,myStmt,myRs);
		}
	}


	public void updateEvent(Event theEvent) throws Exception{
		
		Connection myConn = null;
		PreparedStatement myStmt = null;
		
		try {
		//Get DB connection
		myConn = dataSource.getConnection();
		
		//SQL statement to update
		String sql = "UPDATE eventTest "
					+"SET Event_Name=?, Event_Budget=?, Seating_Capacity=?, Hall_Rating=?, Location=?, description=? "
					+"WHERE id=?";
		
		//Prepare the statement
		myStmt = myConn.prepareStatement(sql);
		
		//Set parameters
		myStmt.setString(1, theEvent.getEventName());
		myStmt.setDouble(2, theEvent.getEventBudget());
		myStmt.setInt(3, theEvent.getSeatingCapacity());
		myStmt.setInt(4, theEvent.getHallRating());
		myStmt.setString(5, theEvent.getLocation());
		myStmt.setString(6, theEvent.getDescription());
		myStmt.setInt(7, theEvent.getId());
		
		//Execute SQL statement
		myStmt.execute();
		
		}finally {
		//close db conn objects
		 close(myConn, myStmt, null);
	
		}
		
	}


	public void deleteEvent(String theEventId) throws Exception{
		
		//define JDBC objects
		Connection myConn = null;
		PreparedStatement myStmt = null;
		
		try {
			//convert id to int
			int eventId = Integer.parseInt(theEventId);
			
			//get connection
			myConn = dataSource.getConnection();
			
			//write sql statement
			String sql = "DELETE from eventTest WHERE id=?";
			
			//use prepare statement
			myStmt = myConn.prepareStatement(sql);
			
			//set params
			myStmt.setInt(1, eventId);
			
			//execute sql statement
			myStmt.execute();
			
		}finally{
			//close JDBC objects
			close(myConn,myStmt,null);
		}
	}


	public List<Event> searchEvent(Event theEvent) throws Exception{
	
		//Define JDBC objects
		Connection myConn = null;
		PreparedStatement myStmt = null;
		ResultSet myRs = null;
	
		List<Event> events = new ArrayList<>();
		
		try {
			
			//get connection to database
			myConn = dataSource.getConnection();
			
			//create sql to get selected user
			String sql = "SELECT * FROM eventTest WHERE Event_Name=? and Event_Budget=? and Seating_Capacity=? ";
			
			//create prepared statement
			myStmt = myConn.prepareStatement(sql);
			
			//set parameters to above sql statement
			myStmt.setString(1, theEvent.getEventName());
			myStmt.setDouble(2, theEvent.getEventBudget());
			myStmt.setInt(3, theEvent.getSeatingCapacity());
			
			//execute statement
			myRs = myStmt.executeQuery();
			
			//retrieve data from result set row
			if(myRs.next()) {
				
				String eventName = myRs.getString("Event_Name");
				double eventBudget = myRs.getDouble("Event_Budget");
				int seatingCapacity = myRs.getInt("Seating_Capacity");
				int hallRating = myRs.getInt("Hall_Rating"); 
				String location = myRs.getString("Location");
				String description = myRs.getString("description");
				
				//use the id to create new event object
				Event tempEvent = new Event(eventName,eventBudget,seatingCapacity,hallRating,location,description);

				events.add(tempEvent);
			}else {
				throw new Exception("Could not find event\n");
			}
			
			return events;
		
		}finally {
			//Close JDBC objects
			close(myConn,myStmt,myRs);
		}
	}

}
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

