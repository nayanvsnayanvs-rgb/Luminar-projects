package com.flower.service;

import java.util.List;

import com.flower.entity.SalesSubItems;

public interface SalesSubItemsService {
	
	public void saveSalesSubItems(SalesSubItems salesSubItems);
	
	List<SalesSubItems> getAllSalesSubItems();
	
	

}
