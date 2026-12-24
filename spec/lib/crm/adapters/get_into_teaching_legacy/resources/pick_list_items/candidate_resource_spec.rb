require "rails_helper"

RSpec.describe CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::CandidateResource do
  let(:client) { instance_double(CRM::Adapters::GetIntoTeachingLegacy::Client) }

  subject(:resource) { described_class.new(client) }

  describe "#initial_teacher_training_years" do
    it "returns a GIT PickListItems::Candidate::InitialTeacherTrainingYearsResource" do
      expect(resource.initial_teacher_training_years).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::Candidate::InitialTeacherTrainingYearsResource)
    end
  end

  describe "#preferred_education_phases" do
    it "returns a GIT PickListItems::Candidate::PreferredEducationPhasesResource" do
      expect(resource.preferred_education_phases).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::Candidate::PreferredEducationPhasesResource)
    end
  end

  describe "#channels" do
    it "returns a GIT PickListItems::Candidate::ChannelsResource" do
      expect(resource.channels).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::Candidate::ChannelsResource)
    end
  end

  describe "#mailing_list_subscription_channels" do
    it "returns a GIT PickListItems::Candidate::MailingListSubscriptionChannelsResource" do
      expect(resource.mailing_list_subscription_channels).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::Candidate::MailingListSubscriptionChannelsResource)
    end
  end

  describe "#event_subscription_channels" do
    it "returns a GIT PickListItems::Candidate::EventSubscriptionChannelsResource" do
      expect(resource.event_subscription_channels).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::Candidate::EventSubscriptionChannelsResource)
    end
  end

  describe "#teacher_training_adviser_subscription_channels" do
    it "returns a GIT PickListItems::Candidate::TeacherTrainingAdviserSubscriptionChannelsResource" do
      expect(resource.teacher_training_adviser_subscription_channels).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::Candidate::TeacherTrainingAdviserSubscriptionChannelsResource)
    end
  end

  describe "#gcse_statuses" do
    it "returns a GIT PickListItems::Candidate::GcseStatusesResource" do
      expect(resource.gcse_statuses).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::Candidate::GcseStatusesResource)
    end
  end

  describe "#retake_gcse_statuses" do
    it "returns a GIT PickListItems::Candidate::RetakeGcseStatusesResource" do
      expect(resource.retake_gcse_statuses).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::Candidate::RetakeGcseStatusesResource)
    end
  end

  describe "#consideration_journey_stages" do
    it "returns a GIT PickListItems::Candidate::ConsiderationJourneyStagesResource" do
      expect(resource.consideration_journey_stages).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::Candidate::ConsiderationJourneyStagesResource)
    end
  end

  describe "#adviser_eligibilities" do
    it "returns a GIT PickListItems::Candidate::AdviserEligibilitiesResource" do
      expect(resource.adviser_eligibilities).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::Candidate::AdviserEligibilitiesResource)
    end
  end

  describe "#adviser_requirements" do
    it "returns a GIT PickListItems::Candidate::AdviserRequirementsResource" do
      expect(resource.adviser_requirements).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::Candidate::AdviserRequirementsResource)
    end
  end

  describe "#types" do
    it "returns a GIT PickListItems::Candidate::TypesResource" do
      expect(resource.types).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::Candidate::TypesResource)
    end
  end

  describe "#assignment_statuses" do
    it "returns a GIT PickListItems::Candidate::AssignmentStatusesResource" do
      expect(resource.assignment_statuses).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::Candidate::AssignmentStatusesResource)
    end
  end

  describe "#situations" do
    it "returns a GIT PickListItems::Candidate::SituationsResource" do
      expect(resource.situations).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::Candidate::SituationsResource)
    end
  end

  describe "#citizenships" do
    it "returns a GIT PickListItems::Candidate::CitizenshipsResource" do
      expect(resource.citizenships).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::Candidate::CitizenshipsResource)
    end
  end

  describe "#visa_statuses" do
    it "returns a GIT PickListItems::Candidate::VisaStatusesResource" do
      expect(resource.visa_statuses).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::Candidate::VisaStatusesResource)
    end
  end

  describe "#locations" do
    it "returns a GIT PickListItems::Candidate::LocationsResource" do
      expect(resource.locations).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::Candidate::LocationsResource)
    end
  end

  describe "#has_qualified_teacher_statuses" do
    it "returns a GIT PickListItems::Candidate::HasQualifiedTeacherStatusesResource" do
      expect(resource.has_qualified_teacher_statuses).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::Candidate::HasQualifiedTeacherStatusesResource)
    end
  end
end
