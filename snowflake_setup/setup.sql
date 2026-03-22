-- =============================================================
-- Snowflake WORKLOAD_IDENTITY (OIDC) セットアップ
-- =============================================================
-- このSQLをACCOUNTADMINロールで実行してください。
--
-- 事前に以下の値を置き換えてください:
--   <GITHUB_OWNER>  : GitHubのOrganizationまたはユーザー名
--   <REPO_NAME>     : リポジトリ名
-- =============================================================

USE ROLE ACCOUNTADMIN;

-- SERVICEユーザーの作成（WORKLOAD_IDENTITY付き）
CREATE USER GITHUB_ACTIONS_USER
  TYPE = SERVICE
  DEFAULT_ROLE = SYSADMIN
  DEFAULT_WAREHOUSE = COMPUTE_WH
  WORKLOAD_IDENTITY = (
    TYPE = OIDC
    ISSUER = 'https://token.actions.githubusercontent.com'
    SUBJECT = 'repo:<GITHUB_OWNER>/<REPO_NAME>:ref:refs/heads/main'
  );

-- ロールの付与（実運用では最小権限ロールを推奨）
GRANT ROLE SYSADMIN TO USER GITHUB_ACTIONS_USER;

-- 確認
DESCRIBE USER GITHUB_ACTIONS_USER;
