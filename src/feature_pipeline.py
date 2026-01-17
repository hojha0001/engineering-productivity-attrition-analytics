def create_features(df):
    feature_cols = [
        "avg_commits_3m",
        "avg_prs_3m",
        "avg_review_time_3m",
        "avg_engagement_3m"
    ]
    return df[feature_cols]
