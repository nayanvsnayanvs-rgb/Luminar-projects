package com.flower.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.flower.entity.Stock;
import com.flower.repository.StockRepository;

@Service
public class StockServiceImpl implements StockService {
	
	@Autowired
	private StockRepository stockRepository;

	@Override
	public void saveStock(Stock stock) {
		stockRepository.save(stock);
		
	}

	@Override
	public List<Stock> getAllStocks() {
		
		return stockRepository.findAll();
	}

}
