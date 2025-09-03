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
										<input type="text" class="form-control" placeholder="dd/mm/yyyy"
											id="txtbirthday">
									</div>
								</div>
							</div>

							<div class="col-xl-1 col-lg-3 col-sm-3 colmspadding">
								<div class="form-group">
									<label>Age</label>
									<input type="text" class="form-control" id="txtage">
								</div>
							</div>
							
							<div class="col-xl-3 col-lg-3 col-sm-3 colmspadding">
								<div class="form-group">
									<label>Language Known</label>
									<div>
										<div class="custom-control custom-checkbox top-0 d-inline-block">
											<input type="checkbox" class="custom-control-input" id="engckbx">
											<label class="custom-control-label " for="engckbx">English</label>
										</div>
										
										<div class="custom-control custom-checkbox top-0 d-inline-block ml-2">
											<input type="checkbox" class="custom-control-input" id="hinckbx">
											<label class="custom-control-label " for="hinckbx">Hindi</label>
										</div>
										
										<div class="custom-control custom-checkbox top-0 d-inline-block ml-2">
											<input type="checkbox" class="custom-control-input" id="gujckbx">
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
											<input type="radio" id="singleassign" name="assignselect" class="custom-control-input">
											<label class="custom-control-label font-weight-300 m-t-5" for="singleassign">Male</label>
										</div>
										
										<div class="custom-control custom-radio top-0 d-inline-block ml-2">
											<input type="radio" id="multiassign" name="assignselect" class="custom-control-input">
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
									<select class="selectpicker form-control" data-size="5" data-style="lineheight16 bg-transfer"
											data-live-search="true">
										<option value="0" selected="selected">Select</option>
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
									<select class="selectpicker form-control" data-size="5" data-style="lineheight16 bg-transfer"
											data-live-search="true">
										<option value="0" selected="selected">Select</option>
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
									<a class="btn btn-info text-white btn-padding">Add</a>
									<a class="btn btn-success text-white btn-padding" style="display: none;">Update</a>
									<a class="btn btn-success text-white btn-padding" style="display: none;">Reset</a>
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
										<tr>
											<td>John Doe</td>
											<td>28/01/1990</td>
											<td>30</td>
											<td>Gujarati, English, Hindi</td>
											<td>Male</td>
											<td>opp, himalaya mall, gurucul road</td>
											<td>Gujarat</td>
											<td>Ahmedabad</td>
											<td>380005</td>
											<td>
												<a class="btn btn-success text-white btn-padding" onclick="editRow(this)">Edit</a>
												<a class="btn btn-danger text-white btn-padding ml-1" onclick="delete_Row()">Delete</a>
											</td>
										</tr>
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

	<script src="assets/plugins/jquery/jquery-3.5.1.slim.min.js"></script>
	<script src="assets/plugins/jquery/popper.min.js"></script>
	<script src="assets/plugins/bootstrap/js/bootstrap.min.js"></script>
	<script src="assets/plugins/moment/moment.js"></script>
	<script src="assets/plugins/bootstrap-datepicker/js/bootstrap-datepicker.min.js"></script>
	<script src="assets/plugins/bootstrap-select/js/bootstrap-select.js"></script>
	<script src="crudScript.js"></script>

	<script>
		$('#txtbirthday').datepicker({
			autoclose: true,
			todayHighlight: true,
			format: "dd/mm/yyyy",
			clearBtn: true,
			yearRange: '1900:2150',
		});
		
		function generateJson( ){
		
		var json_str = '[  { "Id": "1", "Name": "Cris Thomas", "Birthdate": "01/01/2020", "Age": 55, "Address": "102, Sri Flat, near Mahadev Society ", "State": [  { "StateId": "111", "StateName": "Gujarat" } ], "City":  [  { "StateId": "211", "StateName": "Ahmedabad" } ], "Pincode": 382345 , "Language": [  { "LanguageId": "11", "LanguageName": "English" }, { "LanguageId": "12", "LanguageName": "Hindi" }, { "LanguageId": "13", "LanguageName": "Gujarati" }  ], "Gender": [ { "id": "51", "GenderName": "Male" }  ] }, { "Id": "2", "Name": "Tejash Sharma", "Birthdate": "02/02/1986", "Age": 32, "Address": "B-2, Krishna Flat, near Jogesvary Park ", "State": [  { "StateId": "112", "StateName": "Maharastra" } ], "City":  [  { "StateId": "212", "StateName": "Mumbai" } ], "Pincode": 382345 , "Language": [  { "LanguageId": "11", "LanguageName": "English" }, { "LanguageId": "12", "LanguageName": "Hindi" }   ], "Gender": [ { "id": "51", "GenderName": "Male" }  ] }   ]'
		   
		   
		   var json_obj = JSON.parse(json_str);
		   
		   alert(JSON.stringify(json_obj));
		}
	</script>
</body>

</html>