package org.zhiger.hw50.repository;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;
import org.zhiger.hw50.model.Category;

@Repository
public interface CategoryRepository
        extends CrudRepository<Category, String> {

    Category findByName(String name);
}
