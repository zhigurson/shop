package org.zhiger.hw50.repository;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;
import org.zhiger.hw50.model.Cart;
@Repository
public interface CartRepository extends CrudRepository<Cart,String> {
    Cart findByClient_Email(String email);

}
