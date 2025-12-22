package org.zhiger.hw50.service;

import org.zhiger.hw50.model.Manufacturer;

import java.util.List;

public interface ManufacturerService {
    List<Manufacturer> getAll();
    void save(Manufacturer manufacturer);
    void deleteById(String id);
    Manufacturer findById(String id);
}
