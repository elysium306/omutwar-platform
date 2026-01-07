import React from 'react';

export default function APIDocs() {
	return (
		<div>
			<h2>API Docs</h2>
			<p>
				Interactive API documentation is available below. If the
				embedded view does not render, open{' '}
				<a href='/api-docs/index.html'>/api-docs/index.html</a>.
			</p>
			<iframe
				title='API Docs'
				src='/api-docs/index.html'
				style={{ width: '100%', height: '70vh', border: 'none' }}
			/>
		</div>
	);
}
