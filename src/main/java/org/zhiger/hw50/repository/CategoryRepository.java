package org.zhiger.hw50.repository;

import org.springframework.data.repository.CrudRepository;
import org.zhiger.hw50.model.Category;

public interface CategoryRepository
        extends CrudRepository<Category, String> {

    Category findByName(String name);
}
