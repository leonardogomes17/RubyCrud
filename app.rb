require 'sinatra'
require_relative 'lib/patient_api_client'
require 'date'

# Configuration
set :bind, '0.0.0.0'
set :port, 4567

# Helpers
helpers do
  def h(text)
    Rack::Utils.escape_html(text)
  end
end

# Valid Routes

# 1. List All Patients
get '/' do
  @patients = PatientApiClient.get_all_patients
  erb :index
end

# 2. New Patient Form
get '/patients/new' do
  @patient = nil
  @agreements = PatientApiClient.get_all_agreements
  erb :form
end

# 3. Create or Edit Patient (Submit)
post '/patients' do
  # Construct patient object from params
  patient_data = {
    patientId: params[:patientId].to_i,
    name: params[:name],
    surName: params[:surName],
    dateBirth: params[:dateBirth].to_s.empty? ? nil : params[:dateBirth], # API expects ISO string likely
    gender: params[:gender],
    cpf: params[:cpf],
    rg: params[:rg],
    ufRg: params[:ufRg],
    email: params[:email],
    cellphone: params[:cellphone].to_s.gsub(/\D/, ''),
    phone: params[:phone].to_s.gsub(/\D/, ''),
    agreementId: params[:agreementId].to_i,
    cardNumber: params[:cardNumber],
    cardValidate: params[:cardValidate].to_s.empty? ? nil : params[:cardValidate]
  }

  success = PatientApiClient.create_or_edit_patient(patient_data)

  if success
    redirect '/'
  else
    @error = "Failed to save patient. Please check the API."
    @patient = params # Maintain input
    @agreements = PatientApiClient.get_all_agreements
    erb :form
  end
end

# 4. View Patient Details
get '/patients/:id' do
  id = params[:id].to_i
  @patient = PatientApiClient.get_patient(id)
  
  if @patient
    erb :show
  else
    redirect '/'
  end
end

# 5. Edit Patient Form
get '/patients/:id/edit' do
  id = params[:id].to_i
  @patient = PatientApiClient.get_patient(id)
  @agreements = PatientApiClient.get_all_agreements
  
  if @patient
    erb :form
  else
    redirect '/'
  end
end

# 6. Delete (Deactivate) Patient
post '/patients/:id/delete' do
  id = params[:id].to_i
  PatientApiClient.deactivate_patient(id)
  redirect '/'
end
