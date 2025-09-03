<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">

<head>
	<title>Emerging Five</title>
	<meta charset="utf-8" />
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<meta http-equiv="X-UA-Compatible" content="IE=edge" />

	<link rel="stylesheet" type="text/css" href="assets/plugins/bootstrap/css/bootstrap.css">
	<link rel="stylesheet" type="text/css" href="assets/plugins/bootstrap-datepicker/css/bootstrap-datepicker.min.css">
	<link rel="stylesheet" type="text/css" href="assets/plugins/bootstrap-select/css/bootstrap-select.min.css">

	<link rel="stylesheet" type="text/css" href="assets/custom/css/custom.css">

</head>

<body>
	<div class="container-fluid">
		<div class="row pt-1">
			<div class="col-xl-12 col-lg-12 col-sm-12 colmspadding">
				<div class="card mb-2">
					<div class="card-header">
						<h6 class="mb-0">Add Details</h6>
					</div>
					<div class="card-body">
						<div class="row pl-2 pr-2">
							<div class="col-xl-3 col-lg-3 col-sm-3 colmspadding">
								<div class="form-group">
									<label>Name</label>
									<input type="text" class="form-control" id="txtname">
								</div>
							</div>

							<div class="col-xl-2 col-lg-3 col-sm-3 colmspadding">
								<div class="form-group">
									<label>Birthdate</label>
									<div class="input-group date">
										<input type="text" class="form-control" placeholder="dd/mm/yyyy" id="txtbirthday">
									</div>
								</div>
							</div>

							<div class="col-xl-1 col-lg-3 col-sm-3 colmspadding">
								<div class="form-group">
									<label>Age</label>
									<input type="text" class="form-control" id="txtage" readonly>
								</div>
							</div>
							
							<div class="col-xl-3 col-lg-3 col-sm-3 colmspadding">
								<div class="form-group">
									<label>Language Known</label>
									<div>
										<div class="custom-control custom-checkbox top-0 d-inline-block">
											<input type="checkbox" name="language" class="custom-control-input" id="engckbx" value="English">
											<label class="custom-control-label " for="engckbx">English</label>
										</div>
										
										<div class="custom-control custom-checkbox top-0 d-inline-block ml-2">
											<input type="checkbox" name="language" class="custom-control-input" id="hinckbx" value="Hindi">
											<label class="custom-control-label " for="hinckbx">Hindi</label>
										</div>
										
										<div class="custom-control custom-checkbox top-0 d-inline-block ml-2">
											<input type="checkbox" name="language" class="custom-control-input" id="gujckbx" value="Gujarati">
											<label class="custom-control-label " for="gujckbx">Gujarati</label>
										</div>
									</div>
								</div>
							</div>
							
							<div class="col-xl-2 col-lg-3 col-sm-3 colmspadding">
								<div class="form-group">
									<label>Gender</label>
									<div>

										
										<div class="custom-control custom-radio top-0 d-inline-block">
											<input type="radio" id="singleassign" name="assignselect" value="Male" class="custom-control-input">
											<label class="custom-control-label font-weight-300 m-t-5" for="singleassign">Male</label>
										</div>
										
										<div class="custom-control custom-radio top-0 d-inline-block ml-2">
											<input type="radio" id="multiassign" name="assignselect" value="Female" class="custom-control-input">
											<label class="custom-control-label font-weight-300 m-t-5" for="multiassign">Female</label>
										</div>
									</div>
								</div>
							</div>
						</div>

						<div class="row pl-2 pr-2">
							<div class="col-xl-4 col-lg-3 col-sm-3 colmspadding">
								<div class="form-group">
									<label>Address</label>
									<textarea class="form-control textareasize"></textarea>
								</div>
							</div>
							
							<div class="col-xl-2 col-lg-3 col-sm-3 colmspadding">
								<div class="form-group">
									<label>State</label>
									<select id="txtstate" class="selectpicker form-control" data-size="5" data-style="lineheight16 bg-transfer"
										data-live-search="true">
										<option value="" selected="selected">Select</option>
										<option value="Gujarat">Gujarat</option>
										<option value="Rajasthan">Rajasthan</option>
										<option value="Maharashtra">Maharashtra</option>
										<option value="Kerala">Kerala</option>
										<option value="Bihar">Bihar</option>
									</select>
								</div>
							</div>
							
							<div class="col-xl-2 col-lg-3 col-sm-3 colmspadding">
								<div class="form-group">
									<label>City</label>
									<select id="txtcity" class="selectpicker form-control" data-size="5" data-style="lineheight16 bg-transfer"
										data-live-search="true">
										<option value="" selected="selected">Select</option>
									</select>
								</div>
							</div>
							

							<div class="col-xl-1 col-lg-3 col-sm-3 colmspadding">
								<div class="form-group">
									<label>Pin Code</label>
									<input type="text" class="form-control" id="txtpincode">
								</div>
							</div>

							<div class="col-xl-2 col-lg-3 col-sm-3 colmspadding mt-auto mb-auto">
								<div class="form-group">
									<a class="btn btn-info text-white btn-padding" id="btnAdd">Add</a>
									<a class="btn btn-success text-white btn-padding" id="btnUpdate" style="display: none;">Update</a>
									<a class="btn btn-success text-white btn-padding" id="btnReset" style="display: none;">Reset</a>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>

		<div class="row">
			<div class="col-xl-12 col-lg-12 col-sm-12 colmspadding">
				<div class="card">
					<div class="card-header">
						<h6 class="mb-0">Display Details</h6>
					</div>
					<div class="card-body">
						<div class="row">
							<div class="col-xl-12 col-lg-12 col-sm-12">
								<table class="table table-bordered mb-0" id="sampleTable">
									<thead>
										<tr>
											<th scope="col">Name</th>
											<th scope="col">Birthdate</th>
											<th scope="col">Age</th>
											<th scope="col">Language</th>
											<th scope="col">Gender</th>
											<th scope="col">Address</th>
											<th scope="col">State</th>
											<th scope="col">City</th>
											<th scope="col">Pin Code</th>
											<th scope="col">Action</th>
										</tr>
									</thead>
									
									<tbody>
									
									</tbody>
								</table>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
		&nbsp;
		&nbsp;
		&nbsp;
		<div class="row">
					<div class="col-xl-12 col-lg-12 col-sm-12 colmspadding mt-auto text-center" >
								<div class="form-group">
									<a href="#" class="btn btn-info text-white btn-padding" onclick="generateJson()">Save and Generate JSON</a>
																	
								</div>
							</div>
		</div>
	</div>

	<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>	
	<script src="assets/plugins/jquery/popper.min.js"></script>
	<script src="assets/plugins/bootstrap/js/bootstrap.min.js"></script>
	<script src="assets/plugins/moment/moment.js"></script>
	<script src="assets/plugins/bootstrap-datepicker/js/bootstrap-datepicker.min.js"></script>
	<script src="assets/plugins/bootstrap-select/js/bootstrap-select.js"></script>
	<script src="js/crudScript.js"></script>

	<script>
		$('#txtbirthday').datepicker({
			autoclose: true,
			todayHighlight: true,
			format: "dd/mm/yyyy",
			clearBtn: true,
			yearRange: '1900:2150',
		});
	</script>
</body>

</html>