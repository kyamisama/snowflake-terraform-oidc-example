# Snowflake x GitHub Actions OIDC - Terraformキーレスデプロイ

GitHub Actions OIDCを使って、シークレットなしでSnowflakeにTerraformデプロイを行うサンプルです。

## 構成

```
.
├── .github/workflows/
│   ├── terraform_apply.yml   # mainプッシュ時にapply
│   └── terraform_plan.yml    # PR時にplan
├── terraform/
│   ├── main.tf               # Provider設定（WORKLOAD_IDENTITY/JWT切り替え）
│   ├── variables.tf
│   ├── databases.tf          # サンプルリソース
│   ├── outputs.tf
│   └── environments/
│       └── dev.tfvars
└── snowflake_setup/
    └── setup.sql             # Snowflake側のユーザー作成SQL
```

## セットアップ

### 1. Snowflake

`snowflake_setup/setup.sql`のプレースホルダーを置き換えて実行:

```sql
USE ROLE ACCOUNTADMIN;

CREATE USER GITHUB_ACTIONS_USER
  TYPE = SERVICE
  DEFAULT_ROLE = SYSADMIN
  DEFAULT_WAREHOUSE = COMPUTE_WH
  WORKLOAD_IDENTITY = (
    TYPE = OIDC
    ISSUER = 'https://token.actions.githubusercontent.com'
    SUBJECT = 'repo:<GITHUB_OWNER>/<REPO_NAME>:ref:refs/heads/main'
  );

GRANT ROLE SYSADMIN TO USER GITHUB_ACTIONS_USER;
```

### 2. Terraform

`terraform/environments/dev.tfvars`を自身の環境に合わせて編集。

### 3. GitHub Actions

リポジトリにpushすれば自動でワークフローが実行されます。Secretsの登録は不要です。

## 技術スタック

- Snowflake Terraform Provider [`snowflakedb/snowflake`](https://registry.terraform.io/providers/snowflakedb/snowflake/latest/docs) v2.14+
- [WORKLOAD_IDENTITY (WIF)](https://docs.snowflake.com/en/user-guide/workload-identity-federation) - OIDC認証
- GitHub Actions OIDC

## 関連記事

<!-- Zenn記事公開後にURLを追加 -->

## ライセンス

MIT
