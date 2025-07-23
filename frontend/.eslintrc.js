module.exports = {
  env: {
    browser: true,
    es2021: true,
    node: true,
  },
  extends: [
    'react-app',
    'react-app/jest',
  ],
  parserOptions: {
    ecmaFeatures: {
      jsx: true,
    },
    ecmaVersion: 12,
    sourceType: 'module',
  },
  rules: {
    // React specific rules
    'react/prop-types': 'off', // Turning off for now as it requires extensive PropTypes setup
    
    // General JavaScript rules
    'no-unused-vars': 'warn',
    'no-console': 'warn',
    'no-debugger': 'error',
    'prefer-const': 'error',
    'no-var': 'error',
    
    // Code style - relaxed for this demo
    'indent': ['warn', 2],
    'quotes': ['warn', 'single'],
    'semi': ['warn', 'always'],
    'comma-dangle': 'off',
    'no-trailing-spaces': 'warn',
    
    // Best practices
    'eqeqeq': ['error', 'always'],
    'no-duplicate-imports': 'error',
    'no-multiple-empty-lines': ['error', { max: 2 }],
  },
  settings: {
    react: {
      version: 'detect',
    },
  },
};