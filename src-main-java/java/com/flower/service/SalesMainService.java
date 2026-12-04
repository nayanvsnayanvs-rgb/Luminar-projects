package com.flower.service;

import java.util.List;

import com.flower.entity.SalesMain;

public interface SalesMainService {
	
	public void saveSalesMain(SalesMain salesMain);
	
	List<SalesMain> getAllSalesMain();																						

}
