package app.database;

import app.model.Category;
import java.util.List;

public interface CategoryRepository {
    Long createCategory(String name, Long parentId);
    List<Category> getAllCategories();
}
