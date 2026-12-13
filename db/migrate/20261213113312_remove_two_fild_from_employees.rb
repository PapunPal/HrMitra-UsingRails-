class RemoveTwoFildFromEmployees < ActiveRecord::Migration[8.1]
  def change
    remove_column :employees, :middle_name, :string
    remove_column :employees, :address_line_2, :string
  end
end
