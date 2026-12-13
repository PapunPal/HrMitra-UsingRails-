class EmployeesController < ApplicationController
    before_action :set_employee, only: [:show, :edit, :update, :destroy]

    def index
        @employees = Employee.all
    end
    def new
        @employee = Employee.new
    end
    def create
        @employee = Employee.new(employee_params)
        if @employee.save
            redirect_to @employee, notice: "Employee created successfully."
        else
            render :new
        end
    end

    def show
    end

    def edit    
    end

    def update
        if @employee.update(employee_params)
            redirect_to @employee, notice: "Employee updated successfully."
        else
            render :edit, status: :unprocessable_entity
        end
    end
 
    def destroy
        @employee.destroy
        redirect_to employees_path, notice: "Employee deleted successfully.", status: :see_other
    end

    private

    def set_employee
        @employee = Employee.find(params[:id])
        rescue ActiveRecord::RecordNotFound
            redirect_to employees_path, alert: "Employee not found."
    end

    def employee_params
        params.require(:employee).permit(
            :first_name, :last_name, :personal_email,
            :city, :state, :country, :pincode, :address_line_1,
            :date_of_birth, :job_title, :date_of_joining, :about
        )
    end
end