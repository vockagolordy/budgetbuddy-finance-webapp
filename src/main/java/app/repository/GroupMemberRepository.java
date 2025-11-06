package app.repository;

import app.model.GroupMember;
import java.util.List;
import java.util.Optional;

public interface GroupMemberRepository {
    GroupMember save(GroupMember groupMember);
    Optional<GroupMember> findById(int id);
    Optional<GroupMember> findByUserAndGroup(int userId, int groupId);
    List<GroupMember> findAll();
    List<GroupMember> findByUserId(int userId);
    List<GroupMember> findByGroupId(int groupId);
    List<GroupMember> findByGroupIdWithRole(int groupId, String role);
    boolean updateRole(int userId, int groupId, String newRole);
    boolean delete(int id);
    boolean deleteByUserAndGroup(int userId, int groupId);
    boolean existsByUserAndGroup(int userId, int groupId);
    int countByGroupId(int groupId);
    Optional<GroupMember> getOldestMemberAfterCreator(int groupId); // Для передачи прав при пропаже креатора
}