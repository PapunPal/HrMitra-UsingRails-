class Document < ApplicationRecord
  DOC_TYPES = ["Marksheet", "Photo ID", "Address Proof", "other"].freeze

  belongs_to :employee
  has_one_attached :file
  
end
