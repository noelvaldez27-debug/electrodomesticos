/**
 * Order Model
 */

module.exports = (sequelize, DataTypes) => {
  const Order = sequelize.define(
    'Order',
    {
      id: {
        type: DataTypes.INTEGER,
        primaryKey: true,
        autoIncrement: true,
      },
      order_number: {
        type: DataTypes.STRING(50),
        allowNull: false,
        unique: true,
      },
      user_id: {
        type: DataTypes.INTEGER,
        allowNull: false,
        references: {
          model: 'users',
          key: 'id',
        },
      },
      subtotal: {
        type: DataTypes.DECIMAL(10, 2),
        allowNull: false,
      },
      discount: {
        type: DataTypes.DECIMAL(10, 2),
        defaultValue: 0,
      },
      shipping_cost: {
        type: DataTypes.DECIMAL(10, 2),
        defaultValue: 0,
      },
      tax: {
        type: DataTypes.DECIMAL(10, 2),
        defaultValue: 0,
      },
      total: {
        type: DataTypes.DECIMAL(10, 2),
        allowNull: false,
      },
      status: {
        type: DataTypes.ENUM('pending', 'confirmed', 'preparing', 'shipped', 'delivered', 'cancelled'),
        defaultValue: 'pending',
      },
      payment_method: {
        type: DataTypes.ENUM('card', 'transfer', 'cash_on_delivery'),
      },
      payment_status: {
        type: DataTypes.ENUM('pending', 'paid', 'refunded', 'failed'),
        defaultValue: 'pending',
      },
      shipping_address: {
        type: DataTypes.JSONB,
        allowNull: false,
      },
      shipping_method: {
        type: DataTypes.ENUM('home_delivery', 'pickup'),
      },
      tracking_number: {
        type: DataTypes.STRING(100),
      },
      courier: {
        type: DataTypes.STRING(100),
      },
      estimated_delivery: {
        type: DataTypes.DATEONLY,
      },
      delivered_at: {
        type: DataTypes.DATE,
      },
      notes: {
        type: DataTypes.TEXT,
      },
      coupon_code: {
        type: DataTypes.STRING(50),
      },
      invoice_type: {
        type: DataTypes.ENUM('boleta', 'factura'),
        defaultValue: 'boleta',
      },
      invoice_data: {
        type: DataTypes.JSONB,
      },
    },
    {
      tableName: 'orders',
      timestamps: true,
      underscored: true,
    }
  );

  return Order;
};
