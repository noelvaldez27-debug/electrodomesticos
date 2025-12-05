/**
 * Product Controller
 * Controlador de productos
 */

const { Product, Brand, Category, Review, User } = require('../models');
const { Op } = require('sequelize');

/**
 * @desc    Obtener todos los productos
 * @route   GET /api/v1/products
 * @access  Public
 */
const getProducts = async (req, res, next) => {
  try {
    const {
      page = 1,
      limit = 12,
      category,
      brand,
      minPrice,
      maxPrice,
      search,
      sort = 'createdAt',
      order = 'DESC',
      status = 'active',
    } = req.query;

    // Construir filtros
    const where = { status };

    if (category) {
      where.category_id = category;
    }

    if (brand) {
      where.brand_id = brand;
    }

    if (minPrice || maxPrice) {
      where.price = {};
      if (minPrice) where.price[Op.gte] = minPrice;
      if (maxPrice) where.price[Op.lte] = maxPrice;
    }

    if (search) {
      where.name = { [Op.iLike]: `%${search}%` };
    }

    // Paginación
    const offset = (page - 1) * limit;

    // Consulta
    const { count, rows: products } = await Product.findAndCountAll({
      where,
      include: [
        {
          model: Brand,
          as: 'brand',
          attributes: ['id', 'name', 'slug', 'logo'],
        },
        {
          model: Category,
          as: 'category',
          attributes: ['id', 'name', 'slug'],
        },
      ],
      limit: parseInt(limit),
      offset,
      order: [[sort, order]],
    });

    res.json({
      success: true,
      data: {
        products,
        pagination: {
          total: count,
          page: parseInt(page),
          pages: Math.ceil(count / limit),
          limit: parseInt(limit),
        },
      },
    });
  } catch (error) {
    next(error);
  }
};

/**
 * @desc    Obtener producto por ID
 * @route   GET /api/v1/products/:id
 * @access  Public
 */
const getProductById = async (req, res, next) => {
  try {
    const product = await Product.findByPk(req.params.id, {
      include: [
        {
          model: Brand,
          as: 'brand',
          attributes: ['id', 'name', 'slug', 'logo', 'country'],
        },
        {
          model: Category,
          as: 'category',
          attributes: ['id', 'name', 'slug'],
        },
        {
          model: Review,
          as: 'reviews',
          where: { status: 'approved' },
          required: false,
          include: [
            {
              model: User,
              as: 'user',
              attributes: ['id', 'name', 'lastname'],
            },
          ],
        },
      ],
    });

    if (!product) {
      return res.status(404).json({
        success: false,
        message: 'Producto no encontrado',
      });
    }

    // Incrementar vistas
    await product.increment('views');

    res.json({
      success: true,
      data: { product },
    });
  } catch (error) {
    next(error);
  }
};

/**
 * @desc    Crear producto
 * @route   POST /api/v1/products
 * @access  Private/Admin
 */
const createProduct = async (req, res, next) => {
  try {
    const product = await Product.create({
      ...req.body,
      created_by: req.user.id,
    });

    res.status(201).json({
      success: true,
      message: 'Producto creado exitosamente',
      data: { product },
    });
  } catch (error) {
    next(error);
  }
};

/**
 * @desc    Actualizar producto
 * @route   PUT /api/v1/products/:id
 * @access  Private/Admin
 */
const updateProduct = async (req, res, next) => {
  try {
    const product = await Product.findByPk(req.params.id);

    if (!product) {
      return res.status(404).json({
        success: false,
        message: 'Producto no encontrado',
      });
    }

    await product.update(req.body);

    res.json({
      success: true,
      message: 'Producto actualizado exitosamente',
      data: { product },
    });
  } catch (error) {
    next(error);
  }
};

/**
 * @desc    Eliminar producto
 * @route   DELETE /api/v1/products/:id
 * @access  Private/Admin
 */
const deleteProduct = async (req, res, next) => {
  try {
    const product = await Product.findByPk(req.params.id);

    if (!product) {
      return res.status(404).json({
        success: false,
        message: 'Producto no encontrado',
      });
    }

    // Soft delete (cambiar a inactivo)
    await product.update({ status: 'inactive' });

    res.json({
      success: true,
      message: 'Producto desactivado exitosamente',
    });
  } catch (error) {
    next(error);
  }
};

module.exports = {
  getProducts,
  getProductById,
  createProduct,
  updateProduct,
  deleteProduct,
};
