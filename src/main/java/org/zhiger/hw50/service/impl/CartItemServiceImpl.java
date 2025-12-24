package org.zhiger.hw50.service.impl;

import org.springframework.stereotype.Service;
import org.zhiger.hw50.model.CartItem;
import org.zhiger.hw50.repository.CartItemRepository;
import org.zhiger.hw50.service.CartItemService;

import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.StreamSupport;

@Service
public class CartItemServiceImpl implements CartItemService {
    private final CartItemRepository cartItemRepository;

    public CartItemServiceImpl(CartItemRepository cartItemRepository) {
        this.cartItemRepository = cartItemRepository;
    }

    @Override
    public List<CartItem> getAll() {
        return StreamSupport.stream(cartItemRepository.findAll().spliterator(),false)
                .collect(Collectors.toList());
    }

    @Override
    public void save(CartItem cartItem) {
        cartItemRepository.save(cartItem);
    }

}
