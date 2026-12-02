module.exports = {
    jwtSecret: process.env.JWT_SECRET || 'your-secret-key',
    jwtExpiration: process.env.JWT_EXPIRATION || '24h',
    jwtRefreshExpiration: process.env.JWT_REFRESH_EXPIRATION || '7d',
};