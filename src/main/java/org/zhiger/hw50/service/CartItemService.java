package org.zhiger.hw50.service;

import org.zhiger.hw50.model.CartItem;

import java.util.List;

public interface CartItemService {

    List<CartItem> getAll();
    void save(CartItem cartItem);
}
