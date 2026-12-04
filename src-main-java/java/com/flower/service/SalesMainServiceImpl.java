package com.flower.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.flower.entity.SalesMain;
import com.flower.repository.SalesMainRepository;

@Service
public class SalesMainServiceImpl implements SalesMainService{
	
	@Autowired
	private SalesMainRepository salesMainRepository;

	@Override
	public void saveSalesMain(SalesMain salesMain) {
    salesMainRepository.save(salesMain);
    
	}

	@Override
	public List<SalesMain> getAllSalesMain() {

		return salesMainRepository.findAll();
	}
	
	

}
