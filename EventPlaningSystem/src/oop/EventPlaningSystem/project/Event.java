package oop.EventPlaningSystem.project;

public class Event {
	
	private int id;
	private String eventName;
	private double eventBudget;
	private int seatingCapacity;
	private int hallRating; 
	private String location;
	private String description;
	
	
	
	public Event(String eventName, double eventBudget, int seatingCapacity) {
		super();
		this.eventName = eventName;
		this.eventBudget = eventBudget;
		this.seatingCapacity = seatingCapacity;
	}

	public Event(int id, String eventName, double eventBudget, int seatingCapacity, int hallRating, String location,
			String description) {
		super();
		this.id = id;
		this.eventName = eventName;
		this.eventBudget = eventBudget;
		this.seatingCapacity = seatingCapacity;
		this.hallRating = hallRating;
		this.location = location;
		this.description = description;
	}

	public Event(String eventName, double eventBudget, int seatingCapacity, int hallRating, String location,
			String description) {
		super();
		this.eventName = eventName;
		this.eventBudget = eventBudget;
		this.seatingCapacity = seatingCapacity;
		this.hallRating = hallRating;
		this.location = location;
		this.description = description;
	}


	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getEventName() {
		return eventName;
	}

	public void setEventName(String eventName) {
		this.eventName = eventName;
	}

	public double getEventBudget() {
		return eventBudget;
	}

	public void setEventBudget(double eventBudget) {
		this.eventBudget = eventBudget;
	}

	public int getSeatingCapacity() {
		return seatingCapacity;
	}

	public void setSeatingCapacity(int seatingCapacity) {
		this.seatingCapacity = seatingCapacity;
	}

	public int getHallRating() {
		return hallRating;
	}

	public void setHallRating(int hallRating) {
		this.hallRating = hallRating;
	}

	public String getLocation() {
		return location;
	}

	public void setLocation(String location) {
		this.location = location;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}
	
	
}	
