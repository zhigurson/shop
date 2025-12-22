package org.zhiger.hw50.service;

import org.zhiger.hw50.model.Product;

import java.util.List;

public interface ProductService {
     List<Product> getAll();
     void save(Product product);
     void deleteById(String id);
     Product  findById(String id);
}
