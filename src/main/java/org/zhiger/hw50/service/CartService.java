package org.zhiger.hw50.service;

import org.zhiger.hw50.model.Cart;

public interface CartService {
    Cart findByEmail(String email);
    Cart save(Cart cart);
    Cart findById(String id);
}
