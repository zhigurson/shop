package org.zhiger.hw50.service.impl;

import org.zhiger.hw50.model.Manufacturer;
import org.zhiger.hw50.repository.ManufacturerRepository;
import org.zhiger.hw50.service.ManufacturerService;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.StreamSupport;

@Service
public class ManufacturerServiceImpl implements ManufacturerService {

    private final ManufacturerRepository repository;

    public ManufacturerServiceImpl(ManufacturerRepository repository) {
        this.repository = repository;
    }

    @Override
    public List<Manufacturer> getAll() {
        return StreamSupport
                .stream(repository.findAll().spliterator(), false)
                .collect(Collectors.toList());
    }

    @Override
    public void save(Manufacturer manufacturer) {
        repository.save(manufacturer);
    }

    @Override
    public void deleteById(String id) {
        repository.deleteById(id);
    }

    @Override
    public Manufacturer findById(String id) {
        return repository.findById(id).orElse(null);
    }
}
