/**
 * User Model
 * Modelo de usuarios (clientes y administradores)
 */

module.exports = (sequelize, DataTypes) => {
  const User = sequelize.define(
    'User',
    {
      id: {
        type: DataTypes.INTEGER,
        primaryKey: true,
        autoIncrement: true,
      },
      name: {
        type: DataTypes.STRING(100),
        allowNull: false,
      },
      lastname: {
        type: DataTypes.STRING(100),
        allowNull: false,
      },
      email: {
        type: DataTypes.STRING(150),
        allowNull: false,
        unique: true,
        validate: {
          isEmail: true,
        },
      },
      password: {
        type: DataTypes.STRING(255),
        allowNull: false,
      },
      role: {
        type: DataTypes.ENUM('client', 'admin'),
        defaultValue: 'client',
      },
      phone: {
        type: DataTypes.STRING(20),
      },
      dni: {
        type: DataTypes.STRING(20),
      },
      status: {
        type: DataTypes.ENUM('active', 'inactive', 'blocked'),
        defaultValue: 'active',
      },
      email_verified: {
        type: DataTypes.BOOLEAN,
        defaultValue: false,
      },
      reset_token: {
        type: DataTypes.STRING(255),
      },
      reset_token_expires: {
        type: DataTypes.DATE,
      },
      last_login: {
        type: DataTypes.DATE,
      },
    },
    {
      tableName: 'users',
      timestamps: true,
      underscored: true,
    }
  );

  // Método de instancia para ocultar password en JSON
  User.prototype.toJSON = function () {
    const values = { ...this.get() };
    delete values.password;
    delete values.reset_token;
    delete values.reset_token_expires;
    return values;
  };

  return User;
};
