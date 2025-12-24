package org.zhiger.hw50.repository;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;
import org.zhiger.hw50.model.CartItem;

@Repository
public interface CartItemRepository extends CrudRepository<CartItem,String> {
}
