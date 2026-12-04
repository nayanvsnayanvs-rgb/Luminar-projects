package com.flower.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.flower.entity.SalesSubItems;
import com.flower.repository.SalesSubItemsRepository;

@Service
public class SalesSubItemsServiceImpl implements SalesSubItemsService {
	
	@Autowired
	private SalesSubItemsRepository salesSubItemsRepository;

	@Override
	public void saveSalesSubItems(SalesSubItems salesSubItems) {
		salesSubItemsRepository.save(salesSubItems);
		
	}

	@Override
	public List<SalesSubItems> getAllSalesSubItems() {
		
		return salesSubItemsRepository.findAll();
	}
	

}
