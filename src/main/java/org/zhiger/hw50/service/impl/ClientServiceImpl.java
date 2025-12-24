package org.zhiger.hw50.service.impl;

import org.springframework.stereotype.Service;
import org.zhiger.hw50.model.Client;
import org.zhiger.hw50.repository.ClientRepository;
import org.zhiger.hw50.service.ClientService;

import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.StreamSupport;

@Service
public class ClientServiceImpl implements ClientService {
    private final ClientRepository clientRepository;

    public ClientServiceImpl(ClientRepository clientRepository) {
        this.clientRepository = clientRepository;
    }

    @Override
    public List<Client> getAll() {
        return StreamSupport.stream(clientRepository.findAll().spliterator(),false)
                .collect(Collectors.toList());
    }

    @Override
    public Client findByEmail(String email) {
        return clientRepository.findByEmail(email);
    }

    @Override
    public Client findById(String id) {
        return clientRepository.findById(id).orElse(null);
    }
}
