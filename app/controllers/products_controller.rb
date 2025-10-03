class ProductsController < ApplicationController

  before_action :authorize_request

  def index
    # products = Product.all

    products = policy_scope(Product)

    render json: products
  end 

  def create
    product = Product.new(
      name: params[:name],
      price: params[:price],
      user_id: params[:user_id]

    )

    if product.save
      render json: product, status: :created
    else 
      render json: product.errors, status: :unprocessable_entity
    end 
  end 
end
