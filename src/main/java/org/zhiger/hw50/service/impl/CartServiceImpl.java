package org.zhiger.hw50.service.impl;

import org.springframework.stereotype.Service;
import org.zhiger.hw50.model.Cart;
import org.zhiger.hw50.repository.CartRepository;
import org.zhiger.hw50.service.CartService;

@Service
public class CartServiceImpl implements CartService {
    private final CartRepository cartRepository;

    public CartServiceImpl(CartRepository cartRepository) {
        this.cartRepository = cartRepository;
    }

    @Override
    public Cart findByEmail(String email) {
        return cartRepository.findByClient_Email(email);
    }

    @Override
    public Cart save(Cart cart) {
        return cartRepository.save(cart);
    }

    @Override
    public Cart findById(String id) {
        return cartRepository.findById(id).orElse(null);
    }
}
