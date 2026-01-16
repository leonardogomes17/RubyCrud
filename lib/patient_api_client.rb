require 'httparty'
require 'json'

class PatientApiClient
  include HTTParty
  base_uri 'http://localhost:5132'
  read_timeout 120

  def self.get_all_patients
    response = get('/Patient/GetAll')
    parse_response(response)
  end

  def self.get_patient(id)
    response = get("/Patient/GetById", query: { id: id })
    parse_response(response)
  end

  def self.create_or_edit_patient(patient_data)
    # Ensure date fields are formatted correctly if needed
    # Swagger expects: 
    # {
    #   "patientId": 0,
    #   "name": "string",
    #   ...
    # }
    
    options = {
      body: patient_data.to_json,
      headers: { 'Content-Type' => 'application/json' }
    }
    
    response = post('/Patient/CreateOrEditPatient', options)
    response.success?
  end

  def self.deactivate_patient(id)
    response = delete("/Patient/Desactive", query: { id: id })
    response.success?
  end

  def self.get_all_agreements
    response = get('/Patient/GetAllAgreements')
    parse_response(response)
  end

  private

  def self.parse_response(response)
    if response.success?
      JSON.parse(response.body) rescue []
    else
      nil
    end
  end
end
