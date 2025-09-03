$(document).ready(function () {
    $("#txtname").on("input", function () {
        $(this).val($(this).val().replace(/[^A-Za-z\s]/g, ""));
    });
    
    $(".btn-info").on("click", addDetails);
    $("#txtbirthday").on("change", calculateAge);
    
    $("#txtbirthday").on("keydown", function (event) {
        if (event.key === "Enter") {
            event.preventDefault();
            calculateAge();
        }
    });

    $("#txtstate").on("change", loadCities);
    $("#txtpincode").on("input", validatePincode);
    
    $("#btnUpdate").on("click", updateDetails);
    $("#btnReset").on("click", resetForm);
});

var cityData = {
    "Gujarat": ["Ahmedabad", "Porbandar", "Vadodara", "Rajkot"],
    "Rajasthan": ["Jaipur", "Jodhpur", "Udaipur", "Ajmer"],
    "Maharashtra": ["Mumbai", "Pune", "Nagpur", "Nashik"],
    "Kerala": ["Thiruvananthapuram", "Kochi", "Kozhikode", "Thrissur"],
    "Bihar": ["Patna", "Gaya", "Bhagalpur", "Muzaffarpur"]
};

function loadCities() {
    var state = $("#txtstate").val();
    var cityDropdown = $("#txtcity");
    cityDropdown.html("<option value='' selected='selected'>Select</option>");

    if (state !== "" && cityData[state]) {
        $.each(cityData[state], function (index, city) {
            cityDropdown.append(new Option(city, city));
        });
    }
    $(".selectpicker").selectpicker('refresh');
}

function validateName() {
    var nameField = $("#txtname");
    var nameValue = $.trim(nameField.val());
    
    var namePattern = /^[A-Za-z\s]+$/;  

    if (nameValue === "") {
        alert("Please enter your name.");
        return false;
    }

    if (nameValue.length < 2) {
        alert("Name must be at least 2 characters long.");
        nameField.val("");
        return false;
    }

    if (!namePattern.test(nameValue)) {
        alert("Name can only contain alphabets and spaces.");
        nameField.val(nameValue.replace(/[^A-Za-z\s]/g, "")); 
        return false;
    }

    return true;  
}

function calculateAge() {
    var birthdate = $("#txtbirthday").val();
    if (!birthdate) return;

    var parts = birthdate.split("/");
    if (parts.length !== 3) return;

    var dob = new Date(parts[2], parts[1] - 1, parts[0]);
    if (isNaN(dob)) return;

    var today = new Date();
    if (dob > today) {
        alert("Invalid birthdate. Please enter a past date.");
        $("#txtbirthday, #txtage").val("");
        return;
    }

    var age = today.getFullYear() - dob.getFullYear();
    var m = today.getMonth() - dob.getMonth();
    if (m < 0 || (m === 0 && today.getDate() < dob.getDate())) {
        age--;
    }

    if (age < 18) {
        alert("Not eligible. Age must be 18 or above.");
        $("#txtbirthday, #txtage").val("");
    } else {
        $("#txtage").val(age);
    }
}

function validatePincode() {
    var $pincodeField = $("#txtpincode");
    var pincode = $pincodeField.val();
    var regex = /^[0-9]{6}$/;

    if (!/^[0-9]*$/.test(pincode)) {
        alert("Pincode number is use no alphabets allowed!");
        $pincodeField.val(pincode.replace(/\D/g, ""));
        return;
    }

    if (pincode.length > 6) {
        alert("Pincode 6 digit number allowed!");
        $pincodeField.val(pincode.slice(0, 6));
    }

    if (pincode.length === 6 && !regex.test(pincode)) {
        alert("Pincode 6 digit number allowed!");
        $pincodeField.val("");
    }
}

var selectedRow = null;  

function editRow(btn) {
    var row = $(btn).closest("tr");
    selectedRow = row;
    
    var cells = row.find("td");

    $("#txtname").val(cells.eq(0).text());
    $("#txtbirthday").val(cells.eq(1).text());
    $("#txtage").val(cells.eq(2).text());
    
    var languages = cells.eq(3).text().split(", ");
    $("#engckbx").prop("checked", languages.includes("English"));
    $("#hinckbx").prop("checked", languages.includes("Hindi"));
    $("#gujckbx").prop("checked", languages.includes("Gujarati"));
    
    var gender = cells.eq(4).text();
    $("#singleassign").prop("checked", gender === "Male");
    $("#multiassign").prop("checked", gender === "Female");
    
    $("textarea").val(cells.eq(5).text());
    var selectedState = cells.eq(6).text();
    var selectedCity = cells.eq(7).text();

    $("#txtstate").val(selectedState);
    
    loadCities();
    setTimeout(function () {
        $("#txtcity").val(selectedCity).selectpicker("refresh");
    }, 100);

    $("#txtpincode").val(cells.eq(8).text());

    $("#txtstate").selectpicker("refresh");

    $("#btnAdd").hide();
    $("#btnUpdate, #btnReset").css("display", "inline-block");

    $("#empId").val(row.attr("data-id"));
}


function updateDetails() {
    if (!selectedRow || !validateName()) {
        return;
    }

    var empId = $(selectedRow).attr("data-id"); 
    var name = $.trim($("#txtname").val());
    var birthdate = $.trim($("#txtbirthday").val());
    var age = $.trim($("#txtage").val());
    var address = $.trim($("textarea").val());
    var state = $("#txtstate").val();
    var city = $("#txtcity").val();
    var pincode = $.trim($("#txtpincode").val());

    var languages = [];
    if ($("#engckbx").prop("checked")) languages.push("English");
    if ($("#hinckbx").prop("checked")) languages.push("Hindi");
    if ($("#gujckbx").prop("checked")) languages.push("Gujarati");

    var gender = $("input[name='assignselect']:checked");

    
    if (birthdate === "") {
        alert("Please select your birthdate.");
        return;
    }
    if (age === "" || age < 18) {
        alert("Age must be 18 or above.");
        return;
    }
    if (languages.length === 0) {
        alert("Please select at least one language.");
        return;
    }
    if (gender.length === 0) {
        alert("Please select your gender.");
        return;
    }
    if (address === "") {
        alert("Please enter your address.");
        return;
    }
    if (state === "") {
        alert("Please select a state.");
        return;
    }
    if (city === "") {
        alert("Please select a city.");
        return;
    }
    if (pincode === "") {
        alert("Please enter your pincode.");
        return;
    }
    if (pincode.length !== 6) {
        alert("Pincode must be exactly 6 digits.");
        return;
    }

    var updatedData = {
        name: name,
        birthdate: birthdate,
        age: age,
        address: address,
        state: state,
        city: city,
        pincode: pincode,
        language: languages.join(", "),
        gender: gender.val()
    };

    $.ajax({
        type: "PUT",
        url: "/employees/" + empId,
        contentType: "application/json",
        data: JSON.stringify(updatedData),
        success: function(response) {
            alert("Data updated successfully!");

            $(selectedRow).find("td").eq(0).text(response.name);
            $(selectedRow).find("td").eq(1).text(response.birthdate);
            $(selectedRow).find("td").eq(2).text(response.age);
            $(selectedRow).find("td").eq(3).text(response.language);
            $(selectedRow).find("td").eq(4).text(response.gender);
            $(selectedRow).find("td").eq(5).text(response.address);
            $(selectedRow).find("td").eq(6).text(response.state);
            $(selectedRow).find("td").eq(7).text(response.city);
            $(selectedRow).find("td").eq(8).text(response.pincode);

            resetForm();
        },
        error: function() {
            alert("Error updating data.");
        }
    });
}


function resetForm() {
    $("#txtname, #txtbirthday, #txtage, textarea, #txtpincode").val("");
    
    $("#engckbx, #hinckbx, #gujckbx").prop("checked", false);
    $("input[name='assignselect']").prop("checked", false);

    $("#txtstate").val("").selectpicker("refresh");
    $("#txtcity").html("<option value='' selected='selected'>Select</option>").selectpicker("refresh");

    $("#btnAdd").css("display", "inline-block");
    $("#btnUpdate, #btnReset").css("display", "none");

    selectedRow = null;
}

function deleteRow(btn) {
    var row = $(btn).closest("tr");
    var id = row.data("id");

    if (!confirm("Are you sure you want to delete this record?")) return;

    $.ajax({
        type: "DELETE",
        url: "/employees/" + id,
        success: function() {
            alert("Data deleted successfully!");
            row.remove();
        },
        error: function() {
            alert("Error deleting data.");
        }
    });
}

function generateJson() {
    console.clear();

    var $table = $("#sampleTable tbody");
    var $rows = $table.find("tr");
    var jsonData = [];

    if ($rows.length === 0) {
        alert("No data available in the table.");
        return;
    }

    $rows.each(function () {
        var $cells = $(this).find("td");

        if ($cells.length < 9) return;

        var languages = $cells.eq(3).text().trim().split(",").map(function (lang) {
            return { "LanguageName": lang.trim() };
        });

        var rowData = {
            "Name": $cells.eq(0).text().trim(),
            "Birthdate": $cells.eq(1).text().trim(),
            "Age": $cells.eq(2).text().trim(),
            "Language": languages,
            "Gender": $cells.eq(4).text().trim(),
            "Address": $cells.eq(5).text().trim(),
            "State": $cells.eq(6).text().trim(),
            "City": $cells.eq(7).text().trim(),
            "Pincode": $cells.eq(8).text().trim()
        };

        jsonData.push(rowData);
    });

    var jsonString = JSON.stringify(jsonData, null, 2);

    console.log("Generated JSON Data:", jsonString);

    var maxLength = 900;
    for (var j = 0; j < jsonString.length; j += maxLength) {
        alert(jsonString.substring(j, j + maxLength));
    }
}

function loadEmployeeData() {
    $.ajax({
        type: "GET",
        url: "/employees",
        success: function(response) {
            $.each(response, function(index, emp) {
                var newRow = `<tr data-id="${emp.id}">
                                <td>${emp.name}</td>
                                <td>${emp.birthdate}</td>
                                <td>${emp.age}</td>
                                <td>${emp.language}</td>
                                <td>${emp.gender}</td>
                                <td>${emp.address}</td>
                                <td>${emp.state}</td>
                                <td>${emp.city}</td>
                                <td>${emp.pincode}</td>
                                <td>
									<a class="btn btn-success btn-sm text-white" onclick="editRow(this)">Edit</a>
									<a class="btn btn-danger btn-sm text-white ml-1" onclick="deleteRow(this)">Delete</a>
                                </td>
                             </tr>`;
                $("#sampleTable tbody").append(newRow);
            });
        },
        error: function() {
            alert("Error loading data.");
        }
    });
}

$(document).ready(function () {
    loadEmployeeData();
});


function addDetails() {
    if (!validateName()) { 
        return;
    }

    var name = $("#txtname").val().trim();
    var birthdate = $("#txtbirthday").val().trim();
    var age = $("#txtage").val().trim();
    var address = $("textarea").val().trim();
    var state = $("#txtstate").val();
    var city = $("#txtcity").val();
    var pincode = $("#txtpincode").val().trim();

    var languages = $("input[name='language']:checked").map(function() {
        return $(this).val();
    }).get();
    console.log("Selected Languages:", languages);

    var gender = $("input[name='assignselect']:checked");

    if (birthdate === "") {
        alert("Please select your birthdate.");
        return;
    }
    if (age === "" || age < 18) {
        alert("Age must be 18 or above.");
        return;
    }
    if (languages.length === 0) {
        console.log("Language array is empty!");
        alert("Please select at least one language.");
        return;
    }
    if (gender.length === 0) {
        alert("Please select your gender.");
        return;
    }
    if (address === "") {
        alert("Please enter your address.");
        return;
    }
    if (state === "") {
        alert("Please select a state.");
        return;
    }
    if (city === "") {
        alert("Please select a city.");
        return;
    }
    if (pincode === "" || pincode.length !== 6) {
        alert("Pincode must be exactly 6 digits.");
        return;
    }

    var empData = {
        name: name,
        birthdate: birthdate,
        age: age,
        address: address,
        state: state,
        city: city,
        pincode: pincode,
        language: languages.join(", "),
        gender: gender.val()
    };

    console.log(empData);

    $.ajax({
        type: "POST",
        url: "/employees",
        contentType: "application/json",
        data: JSON.stringify(empData),
        success: function(response) {
			console.log(response)
            alert("Data added successfully!");

            var newRow = `<tr data-id="${response.id}">
                            <td>${response.name}</td>
                            <td>${response.birthdate}</td>
                            <td>${response.age}</td>
                            <td>${response.language}</td>
                            <td>${response.gender}</td>
                            <td>${response.address}</td>
                            <td>${response.state}</td>
                            <td>${response.city}</td>
                            <td>${response.pincode}</td>
                            <td>
							<a class="btn btn-success btn-sm text-white" onclick="editRow(this)">Edit</a>
							<a class="btn btn-danger btn-sm text-white ml-1" onclick="deleteRow()">Delete</a>
                            </td>
                        </tr>`;

            $("#sampleTable tbody").append(newRow);
            resetForm();
        },
        error: function() {
            alert("Error adding data.");
        }
    });
}
