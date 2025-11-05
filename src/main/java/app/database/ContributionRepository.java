package app.database;

import app.model.Contribution;

public interface ContributionRepository {
    Long createContribution(Contribution contribution);
}
