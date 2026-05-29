# Avana AWS Infrastructure

This repository contains Terraform examples and architecture diagrams that accompany my **"How I Would Build Avana on AWS"** blog series.

## Disclaimer

Avana is a real live video dating application that is currently being developed.

I am **not affiliated with Avana** and I have **no knowledge of their actual architecture, infrastructure, or implementation details**.

Everything in this repository represents my own hypothetical AWS designs based on publicly available information about the product. The purpose of these projects is to practice cloud architecture, system design, Terraform, and AWS service selection.

## Goals

This project serves as:

- AWS Solutions Architect study material
- System design practice
- Terraform portfolio work
- Architecture documentation and tradeoff analysis

Rather than focusing on a single application deployment, each example explores a different part of a modern cloud-native application and the AWS services that could be used to support it.

## Architecture Series

### 1. Account Creation & Identity Verification

![Account Verification Architecture](diagrams/account-verification.png)

**Services explored:**

- Amazon Cognito
- AWS Lambda
- Amazon DynamoDB
- Amazon S3
- Amazon ECS Fargate
- Amazon Rekognition
- Amazon EventBridge
- Amazon SES
- Amazon API Gateway

**Topics covered:**

- User onboarding
- Identity verification
- Face liveness detection
- Event-driven architecture
- Authentication vs. verification
- Verification gating

Additional architecture topics will be added as the series continues.

## Repository Structure

```text
.
├── modules/
│   ├── cognito/
│   ├── lambda/
│   ├── profiles_table/
│   ├── profile_photos_bucket/
│   ├── eventbridge/
│   ├── ecs_cluster/
│   └── api_gateway/
│
├── examples/
│   └── account-verification/
│
└── diagrams/
```

## Design Philosophy

The focus of this repository is demonstrating architecture decisions and service tradeoffs rather than building a production-ready application.

Each example is intended to show:

- Why a service was selected
- What alternatives were considered
- The tradeoffs involved
- How components interact within a larger system

## Related Articles

### How I Would Design Account Creation & Identity Verification for Avana on AWS

*Link coming soon.*

More articles and corresponding Terraform examples will be added over time.