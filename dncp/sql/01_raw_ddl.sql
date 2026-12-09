CREATE SCHEMA IF NOT EXISTS raw;

DROP TABLE IF EXISTS raw.main;
CREATE TABLE raw.main (
  "id" text,
  "tag" text,
  "date" text,
  "ocid" text,
  "language" text,
  "initiationType" text,
  "buyer_id" text,
  "buyer_name" text,
  "tender_id" text,
  "tender_additionalProcurementCategories" text,
  "tender_mainProcurementCategoryDetails" text,
  "tender_title" text,
  "tender_awardCriteriaDetails" text,
  "tender_status" text,
  "tender_procurementMethodDetails" text,
  "tender_coveredBy" text,
  "tender_submissionMethodDetails" text,
  "tender_mainProcurementCategory" text,
  "tender_eligibilityCriteria" text,
  "tender_procurementMethod" text,
  "tender_hasEnquiries" text,
  "tender_numberOfTenderers" text,
  "tender_awardCriteria" text,
  "tender_datePublished" text,
  "tender_submissionMethod" text,
  "tender_statusDetails" text,
  "tender_value_amount" text,
  "tender_value_currency" text,
  "tender_bidOpening_date" text,
  "tender_bidOpening_address_streetAddress" text,
  "tender_awardPeriod_startDate" text,
  "tender_tenderPeriod_endDate" text,
  "tender_tenderPeriod_startDate" text,
  "tender_tenderPeriod_durationInDays" text,
  "tender_enquiryPeriod_endDate" text,
  "tender_enquiryPeriod_startDate" text,
  "tender_enquiryPeriod_durationInDays" text,
  "tender_procuringEntity_id" text,
  "tender_procuringEntity_name" text,
  "tender_enquiriesAddress_streetAddress" text,
  "planning_estimatedDate" text,
  "planning_identifier" text,
  "planning_budget_description" text,
  "planning_budget_amount_amount" text,
  "planning_budget_amount_currency" text,
  "tender_techniques_hasElectronicAuction" text,
  "tender_contractPeriod_durationInDays" text,
  "tender_contractPeriod_maxExtentDate" text,
  "tender_techniques_hasFrameworkAgreement" text,
  "tender_contractPeriod_endDate" text,
  "tender_contractPeriod_startDate" text,
  "secondStage_id" text
);

DROP TABLE IF EXISTS raw.awards;
CREATE TABLE raw.awards (
  "id" text,
  "date" text,
  "statusDetails" text,
  "status" text,
  "value_amount" text,
  "value_currency" text,
  "main_ocid" text,
  "main_id" text,
  "invitationID" text,
  "relatedBids" text,
  "buyer_id" text,
  "buyer_name" text
);

DROP TABLE IF EXISTS raw.awards_suppliers;
CREATE TABLE raw.awards_suppliers (
  "id" text,
  "name" text,
  "main_ocid" text,
  "main_id" text,
  "awards_id" text
);

DROP TABLE IF EXISTS raw.parties;
CREATE TABLE raw.parties (
  "id" text,
  "name" text,
  "roles" text,
  "details_type" text,
  "details_level" text,
  "details_entityType" text,
  "identifier_id" text,
  "identifier_scheme" text,
  "identifier_legalName" text,
  "contactPoint_name" text,
  "contactPoint_email" text,
  "contactPoint_telephone" text,
  "main_ocid" text,
  "main_id" text,
  "address_region" text,
  "address_locality" text,
  "address_countryName" text,
  "address_streetAddress" text,
  "details_legalEntityTypeDetail" text,
  "details_activityTypes" text,
  "contactPoint_url" text,
  "contactPoint_faxNumber" text,
  "details_scale" text
);
