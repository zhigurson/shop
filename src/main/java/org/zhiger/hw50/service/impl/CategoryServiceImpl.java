package org.zhiger.hw50.service.impl;

import org.springframework.stereotype.Service;
import org.zhiger.hw50.model.Category;
import org.zhiger.hw50.repository.CategoryRepository;
import org.zhiger.hw50.service.CategoryService;

import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.StreamSupport;

@Service
public class CategoryServiceImpl implements CategoryService {

    private final CategoryRepository repository;

    public CategoryServiceImpl(CategoryRepository repository) {
        this.repository = repository;
    }

    @Override
    public List<Category> getAll() {
        return StreamSupport
                .stream(repository.findAll().spliterator(), false)
                .collect(Collectors.toList());
    }

    @Override
    public Category findById(String id) {
        return repository.findById(id).orElse(null);
    }

    @Override
    public void save(Category category) {
        repository.save(category);
    }

    @Override
    public void deleteById(String id) {
        repository.deleteById(id);
    }
}
