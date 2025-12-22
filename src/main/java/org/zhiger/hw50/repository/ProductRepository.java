package org.zhiger.hw50.repository;

import org.springframework.data.repository.CrudRepository;
import org.zhiger.hw50.model.Product;

public interface ProductRepository extends CrudRepository<Product, String> {

}
