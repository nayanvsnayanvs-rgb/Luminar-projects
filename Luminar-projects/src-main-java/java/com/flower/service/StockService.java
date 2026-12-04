package com.flower.service;

import java.util.List;

import com.flower.entity.Stock;

public interface StockService {
	public void saveStock(Stock stock);
	List<Stock> getAllStocks();
	

}
