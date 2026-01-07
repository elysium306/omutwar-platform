# Budget Module

Creates a simple AWS Cost Budget and SNS topic for alerts. This module is designed for low-cost monitoring of monthly spend.

Usage example:

```hcl
module "budget" {
  source = "../../modules/budget"

  budget_limit_amount = 20
  email_recipients     = ["me@example.com"]
}
```

Notes:

-   The module creates an SNS topic and subscribes the provided email addresses; subscriptions require confirmation by each recipient.
-   Budgets can take several hours to reflect forecasts; use as a guardrail rather than strict enforcement.

# Budget Module

Creates a simple AWS Cost Budget and SNS topic for alerts. This module is designed for low-cost monitoring of monthly spend.

Usage example:

```hcl
module "budget" {
  source = "../../modules/budget"

  budget_limit_amount = 20
  email_recipients     = ["me@example.com"]
}
```

Notes:

-   The module creates an SNS topic and subscribes the provided email addresses; subscriptions require confirmation by each recipient.
-   Budgets can take several hours to reflect forecasts; use as a guardrail rather than strict enforcement.
