package org.zhiger.hw50.repository;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;
import org.zhiger.hw50.model.Client;

@Repository
public interface ClientRepository extends CrudRepository<Client,String> {
    Client findByEmail(String email);
}
