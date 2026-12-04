package com.flower.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.flower.entity.FlowerName;
import com.flower.repository.FlowerNameRepository;

@Service
public class FlowerNameServiceImpl implements FlowerNameService {
	
	@Autowired
	private FlowerNameRepository flowerNameRepository;

	@Override
	public FlowerName saveFlowerName(FlowerName flowerName) {
		return flowerNameRepository.save(flowerName);
		
	}

	@Override
	public List<FlowerName> getAllFlowerNames() {
	    return flowerNameRepository.findAll();
	}

}
