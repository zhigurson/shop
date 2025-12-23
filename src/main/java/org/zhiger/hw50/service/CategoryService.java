package org.zhiger.hw50.service;

import org.zhiger.hw50.model.Category;

import java.util.List;

public interface CategoryService {

    List<Category> getAll();

    Category findById(String id);

    void save(Category category);

    void deleteById(String id);
}
