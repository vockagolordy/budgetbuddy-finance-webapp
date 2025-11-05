package app.database;

import app.model.Category;
import app.model.Goal;

import java.util.List;

public interface GoalRepository {
    Long createGoal(Goal goal);
    List<Category> getCategoriesForGoal(Long goalId);
}
