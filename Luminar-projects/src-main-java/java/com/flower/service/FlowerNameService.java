package com.flower.service;

import java.util.List;

import com.flower.entity.FlowerName;

public interface FlowerNameService {
	
	
	public FlowerName saveFlowerName(FlowerName flowerName);
	List<FlowerName> getAllFlowerNames();

	

}
