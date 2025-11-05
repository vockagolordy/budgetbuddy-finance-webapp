package app.repository;

import app.model.User;
import java.util.*;

public interface GroupRepository {
    List<User> getGroupMembers(Long groupId);
}
