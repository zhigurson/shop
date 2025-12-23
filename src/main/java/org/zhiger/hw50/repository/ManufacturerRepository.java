package org.zhiger.hw50.repository;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;
import org.zhiger.hw50.model.Manufacturer;

@Repository
public interface ManufacturerRepository extends CrudRepository<Manufacturer,String> {
}
