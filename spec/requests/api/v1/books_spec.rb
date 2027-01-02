require "rails_helper"

RSpec.describe "Api::V1::Books", type: :request do
  describe "GET /api/v1/books" do
    it "returns all books as JSON" do
      older = create(:book, title: "Older", created_at: 2.days.ago)
      newer = create(:book, :audiobook, :published, title: "Newer", created_at: 1.day.ago)

      get "/api/v1/books"

      expect(response).to have_http_status(:ok)
      expect(response.media_type).to eq("application/json")

      json = JSON.parse(response.body)
      expect(json.map { |book| book["id"] }).to eq([ newer.id, older.id ])
      expect(json.first).to include(
        "title" => "Newer",
        "format" => "audiobook",
        "status" => "published"
      )
    end
  end
end
