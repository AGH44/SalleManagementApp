package utils;

import java.util.ArrayList;

import model.Salle;

public class SalleManager {
	
	public static final ArrayList<Salle> lstSalles = new ArrayList<Salle>() ;
	
	
	public SalleManager() {
		if(lstSalles.isEmpty()) {
			lstSalles.add(new Salle("ABC123", "Mohamed",100));
	        lstSalles.add(new Salle("EFJ345", "Ahmed", 200));
	        lstSalles.add(new Salle("HKY678", "Youssef", 50));
	        lstSalles.add(new Salle("DZX890", "Raid", 20));
	        lstSalles.add(new Salle("NMK345", "Adam", 40));
	        lstSalles.add(new Salle("DFJ555", "Younes", 10));
	        lstSalles.add(new Salle("RTY998", "Achraf", 15));
		}
	}

	public void  addSalle(Salle se) {
		lstSalles.add(se);	
	}
	
	public ArrayList<Salle> getAllSalles() {	
		return lstSalles;
	}
	
	
	public boolean removeSalle(String code) {
		
	 return	lstSalles.removeIf(salle -> salle.getCode().equals(code));
	}
	
	public String checkInputs(String code, String nom, String cap) {

		
	    String codePattern = "^[A-Za-z]{3}[0-9]{3}$";  
	    String namePattern = "^[A-Za-z ]{2,20}$";      
	    String capacityPattern = "^[1-9][0-9]*$";      

	   
	    if (code == null || code.trim().isEmpty() ||
	        nom == null || nom.trim().isEmpty() ||
	        cap == null || cap.trim().isEmpty()) {
	        return "Fill all inputs";
	    }


	    if (!code.matches(codePattern)) {
	        return "Code must be 3 letters followed by 3 numbers (e.g., ABC123)";
	    }
	    if (!nom.matches(namePattern)) {
	        return "Name must contain only letters and spaces (2-20 chars)";
	    }
	    if (!cap.matches(capacityPattern)) {
	        return "Capacity must be a positive number";
	    }

	    int capacityValue = Integer.parseInt(cap);
	    if (capacityValue <= 0) {
	        return "Capacity must be greater than 0";
	        
	    }

	    return "";
	}
	
	public boolean update(String code , String name , String cap) {
		
		for(Salle s : lstSalles) {
			
			if(s.getCode().equals(code)){
				s.setNome(name);
				s.setCapacity(Integer.parseInt(cap));
				return true;
				
			}
		}
		return false;
	}
	
	public ArrayList<Salle> filtrer(){
		
		return new ArrayList(
				lstSalles.stream()
				.filter(s -> s.getCapacity()>30)
				.toList());
	}


}
