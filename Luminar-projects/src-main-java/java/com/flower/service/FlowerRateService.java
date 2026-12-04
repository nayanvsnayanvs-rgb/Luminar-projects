package com.flower.service;

import java.util.List;


import com.flower.entity.FlowerRate;

public interface FlowerRateService {
	
	public void saveFlowerRate(FlowerRate flowerRate);
	List<FlowerRate> getAllFlowerRates();


}
