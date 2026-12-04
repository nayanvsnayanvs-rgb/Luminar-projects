package com.flower.service;

import com.flower.repository.FlowerRateRepository;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.flower.entity.FlowerRate;

@Service
public class FlowerRateServiceImpl implements FlowerRateService {

	@Autowired
	private FlowerRateRepository flowerRateRepository;

	@Override
	public void saveFlowerRate(FlowerRate flowerRate) {
		flowerRateRepository.save(flowerRate);

	}

	@Override
	public List<FlowerRate> getAllFlowerRates() {
		
		return flowerRateRepository.findAll();
	}

}
