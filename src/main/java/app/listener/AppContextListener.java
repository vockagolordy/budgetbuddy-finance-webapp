package app.listener;

import app.repository.*;
import app.service.SecurityService;
import app.service.SecurityServiceImpl;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

@WebListener
public class AppContextListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        UserRepository userRepository = new UserRepositoryJdbc();
        SessionRepository sessionRepository = new SessionRepositoryJdbc();
        GroupRepository groupRepository = new GroupRepositoryJdbc();
        GroupMemberRepository groupMemberRepository = new GroupMemberRepositoryJdbc();
        GoalRepository goalRepository = new GoalRepositoryJdbc();
        ContributionRepository contributionRepository = new ContributionRepositoryJdbc();
        ExpenseRepository expenseRepository = new ExpenseRepositoryJdbc();

        SecurityService securityService = new SecurityServiceImpl(userRepository, sessionRepository);

        var ctx = sce.getServletContext();
        ctx.setAttribute("securityService", securityService);
        ctx.setAttribute("userRepository", userRepository);
        ctx.setAttribute("sessionRepository", sessionRepository);
        ctx.setAttribute("groupRepository", groupRepository);
        ctx.setAttribute("groupMemberRepository", groupMemberRepository);
        ctx.setAttribute("goalRepository", goalRepository);
        ctx.setAttribute("contributionRepository", contributionRepository);
        ctx.setAttribute("expenseRepository", expenseRepository);
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
    }
}