import { expect, it } from 'vitest';
import React from 'react';
import ReactDOM from 'react-dom';
import App from './App';

it('renders without crashing', () => {
  const div = document.createElement('div');
  ReactDOM.render(<App />, div);
  expect(div.textContent).toContain('Kubernetes cluster on Oracle Cloud');
  expect(div.querySelector('img').getAttribute('src')).toBeTruthy();
  ReactDOM.unmountComponentAtNode(div);
});
