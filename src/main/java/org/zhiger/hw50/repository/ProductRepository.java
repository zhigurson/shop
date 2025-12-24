package org.zhiger.hw50.repository;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;
import org.zhiger.hw50.model.Product;

@Repository
public interface ProductRepository extends CrudRepository<Product, String> {

}
