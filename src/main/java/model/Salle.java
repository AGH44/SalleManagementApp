package model;

public class Salle {
	
	String code ;
	String nome;
	long capacity;
	
	
	
	public Salle(String code, String nome, long capacity) {
		super();
		this.code = code;
		this.nome = nome;
		this.capacity = capacity;
	}
	
	public String getCode() {
		return code;
	}
	public void setCode(String code) {
		this.code = code;
	}
	public String getNome() {
		return nome;
	}
	public void setNome(String nome) {
		this.nome = nome;
	}
	public long getCapacity() {
		return capacity;
	}
	public void setCapacity(long capacity) {
		this.capacity = capacity;
	}
	
	
	

}
