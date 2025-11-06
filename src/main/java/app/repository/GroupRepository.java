package app.repository;

import app.model.Group;
import java.util.List;
import java.util.Optional;

public interface GroupRepository {
    Group save(Group group);
    Optional<Group> findById(int id);
    List<Group> findAll();
    List<Group> findByUserId(int userId);
    List<Group> findByCreatorId(int creatorId);
    boolean update(Group group);
    boolean delete(int id);
    boolean existsByName(String name);
}