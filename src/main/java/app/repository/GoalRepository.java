package app.repository;

import app.model.Goal;
import java.util.List;
import java.util.Optional;

public interface GoalRepository {
    Goal save(Goal goal);
    Optional<Goal> findById(int id);
    List<Goal> findAll();
    List<Goal> findByGroupId(int groupId);
    List<Goal> findByUserId(int userId); // Для личных целей
    Optional<Goal> findByGroupIdSingle(int groupId); // Одна цель на группу
    boolean update(Goal goal);
    boolean updateCurrentAmount(int goalId, double newAmount);
    boolean delete(int id);
    boolean deleteByGroupId(int groupId);
}