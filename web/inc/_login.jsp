<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!-- Background image -->
  <div id="intro" class="bg-image shadow-2-strong" style="margin-top: 60px;">
    <div class="mask d-flex align-items-center h-100" style="background-color: rgba(0, 0, 0, 0.8);">
      <div class="container">
        <div class="row justify-content-center">
          <div class="col-xl-5 col-md-8">
              <form class="bg-white rounded shadow-5-strong p-5" action="" method="post">
              <p class="text-center h1 fw-bold mb-3 mx-1 mx-md-4 mt-4">Sign in</p>
              <div style="color: red">${login_error}</div>
              <!-- Email input -->
<!--              <div class="form-outline mb-4" data-mdb-input-init>
                <input type="text" name="emailphone" class="form-control" />
                <label class="form-label" for="form1Example1">Email address or Phone number</label>
              </div>-->
                <div class="mb-4">
                    <label class="form-label" for="form1Example1">Email address or Phone number</label>
                    <input type="text" name="emailphone" class="form-control" />
                </div>


              <!-- Password input -->
<!--              <div class="form-outline mb-4" data-mdb-input-init>
                <input type="password" name="password" class="form-control" />
                <label class="form-label" for="form1Example2">Password</label>
              </div>-->
            <div class="mb-4">
                <label class="form-label" for="form1Example2">Password</label>
                <input type="password" name="password" class="form-control" />
            </div>


              <!-- 2 column grid layout for inline styling -->
              <div class="row mb-4">
                <div class="col d-flex justify-content-center">
                  <!-- Checkbox -->
                  <div class="form-check">
                    <input class="form-check-input" type="checkbox" value="" id="form1Example3" checked />
                    <label class="form-check-label" for="form1Example3">
                      Remember me
                    </label>
                  </div>
                </div>

                <div class="col text-center">
                  <!-- Simple link -->
                  <a href="#!">Forgot password?</a>
                </div>
              </div>

              <!-- Submit button -->
              <button type="submit" class="btn btn-primary btn-block" data-mdb-ripple-init>Sign in</button>
              <div>Don't have an account? <a href="register" style="color: red">Register</a></div>
            </form>
          </div>
        </div>
      </div>
    </div>
  </div>
  <!-- Background image -->