<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%> 
<section class="h-100 gradient-custom">
    <div class="container py-5">
        <div class="row d-flex justify-content-center my-4">
            
            <div class="col-md-8">
                
                <div class="mb-3 d-flex justify-content-between align-items-center">
                    
                    <h5 class="mb-0">
                        <a href="home" class="btn btn-outline-light btn-sm">
                            <i class="fas fa-long-arrow-alt-left me-2"></i>Continue shopping
                        </a>
                    </h5>

                    <h5 class="mb-0">
                        <a href="cart?clear=OK" class="btn btn-danger btn-sm">
                            <i class="fas fa-trash-alt me-2"></i>Empty cart
                        </a>
                    </h5>
                </div>
                <div class="card mb-4">
                    <div class="card-header py-3">
                        <h5 class="mb-0">Cart - <c:out value="${sessionScope.cart.size()}" default="0"/> items</h5>
                    </div>
                    
                    <div class="card-body">
                        
                        <c:set var="total" value="0"/>
                        
                        <c:forEach items="${sessionScope.cart}" var="product">
                            
                            <div class="row">
                                
                                <div class="col-lg-3 col-md-12 mb-4 mb-lg-0">
                                    <div class="bg-image hover-overlay hover-zoom ripple rounded" data-mdb-ripple-color="light">
                                        <img src="./assets/images/${product.image}" class="w-100" alt="${product.name}" />
                                        <a href="#!"><div class="mask" style="background-color: rgba(251, 251, 251, 0.2)"></div></a>
                                    </div>
                                </div>

                                <div class="col-lg-5 col-md-6 mb-4 mb-lg-0">
                                    <p><strong>${product.name}</strong></p>
                                    <p>Mô tả: ${product.description}</p>
                                    
                                    <form action="cart" method="post" class="d-inline-block">
                                        <input type="hidden" name="id_product" value="${product.id}">
                                        <button type="submit" name="action" value="delete" class="btn btn-danger btn-sm me-1 mb-2" title="Remove item">
                                            <i class="fas fa-trash"></i>
                                        </button>
                                    </form>
                                    
                                    <button type="button" class="btn btn-primary btn-sm mb-2" title="Move to the wish list">
                                        <i class="fas fa-heart"></i>
                                    </button>
                                </div>

                                <div class="col-lg-4 col-md-6 mb-4 mb-lg-0">
                                    <form action="cart" method="post">
                                        <input type="hidden" name="id_product" value="${product.id}">
                                        
                                        <div class="d-flex mb-4" style="max-width: 300px">
                                            
                                            <button type="submit" name="action" value="decrease_quantity" class="btn btn-primary px-3 me-2">
                                                <i class="fas fa-minus"></i>
                                            </button>

                                            <div data-mdb-input-init class="form-outline">
                                                <input id="form_q_${product.id}" min="1" name="quantity" value="${product.quantity}" type="number" 
                                                       class="form-control" onchange="this.form.submit()" style="text-align: right; height: 40px;"/>
                                                <label class="form-label" for="form_q_${product.id}">Số lượng</label>
                                            </div>

                                            <button type="submit" name="action" value="increase_quantity" class="btn btn-primary px-3 ms-2">
                                                <i class="fas fa-plus"></i>
                                            </button>
                                        </div>
                                    </form>
                                    
                                    <p class="text-start text-md-center">
                                        <strong>$${product.price * product.quantity}</strong>
                                    </p>
                                </div>
                            </div>
                            <hr class="my-4" />
                            <c:set var="total" value="${total + product.quantity * product.price}"/>
                        </c:forEach>
                        </div>
                </div>
                
                <div class="card mb-4">
                    <div class="card-body">
                        <p><strong>Thời gian giao hàng dự kiến</strong></p>
                        <p class="mb-0">**Ngày giao hàng dự kiến**</p>
                    </div>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="card mb-4">
                    <div class="card-header py-3">
                        <h5 class="mb-0">Thông tin đơn hàng</h5>
                    </div>
                    <div class="card-body">
                        <ul class="list-group list-group-flush">
                            <li class="list-group-item d-flex justify-content-between align-items-center border-0 px-0 pb-0">
                                Giá tổng sản phẩm
                                <span>$${total}</span>
                            </li>
                            <li class="list-group-item d-flex justify-content-between align-items-center px-0">
                                Phí Ship
                                <span>$${total * 0.1}</span> 
                            </li>
                            <li class="list-group-item d-flex justify-content-between align-items-center border-0 px-0 mb-3">
                                <div>
                                    <strong>Tổng đơn hàng</strong>
                                </div>
                                <span><strong>$${total * 1.1}</strong></span>
                            </li>
                        </ul>

                        <a href="payment" class="btn btn-primary btn-lg btn-block">
                            Thanh toán
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>