import React from 'react';

export default function Architecture() {
	return (
		<div style={{ padding: 20 }}>
			<h2>Architecture Overview</h2>
			<p>
				This project follows a serverless-first approach: Cloudflare
				Pages (static), AWS Lambda (Python), API Gateway HTTP, DynamoDB
				(on-demand), and S3 for artifacts. The goal is to keep the idle
				cost under $10-15/month and enable an interview "demo mode" when
				needed.
			</p>

			<h3>Key Components</h3>
			<ul>
				<li>Frontend: Cloudflare Pages (Vite + React)</li>
				<li>API: AWS Lambda behind API Gateway (HTTP API)</li>
				<li>Storage: S3 (artifact buckets) + DynamoDB (on-demand)</li>
				<li>
					Infra: Terraform modules in{' '}
					<code>infrastructure/terraform/</code>
				</li>
				<li>CI/CD: GitHub Actions with OIDC role for secure deploys</li>
			</ul>

			<h3>Modes</h3>
			<p>
				Idle (default) — static site only. Demo (interview) — enable
				Lambdas, seed demo data, pre-warm functions for 24 hours.
			</p>
		</div>
	);
}
