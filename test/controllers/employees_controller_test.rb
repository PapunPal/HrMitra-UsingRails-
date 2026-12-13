require "test_helper"

class EmployeesControllerTest < ActionDispatch::IntegrationTest
  test "employee show lists all of that employee's documents" do
    employee = employees(:one)
    additional_document = Document.create!(
      name: "Offer Letter",
      doc_type: "other",
      employee: employee
    )

    get employee_url(employee)

    assert_response :success
    assert_select "a[href=?]", document_path(documents(:one)), text: "MyString"
    assert_select "a[href=?]", document_path(additional_document), text: "Offer Letter"
    assert_select "a[href=?]", document_path(documents(:two)), count: 0
  end
end
