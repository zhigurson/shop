package org.zhiger.hw50.service.impl;

import org.springframework.stereotype.Service;
import org.zhiger.hw50.model.Product;
import org.zhiger.hw50.repository.ProductRepository;
import org.zhiger.hw50.service.ProductService;

import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.StreamSupport;

@Service
public class ProductServiceImpl implements ProductService {

    private final ProductRepository productRepository;

    public ProductServiceImpl(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }


    @Override
    public List<Product> getAll() {
        return StreamSupport.stream(productRepository.findAll().spliterator(),false)
                .collect(Collectors.toList());
    }

    @Override
    public void save(Product product) {
        productRepository.save(product);
    }

    @Override
    public void deleteById(String id) {
        productRepository.deleteById(id);
    }

    @Override
    public Product  findById(String id) {
        return productRepository.findById(id).orElse(null);
    }
}
