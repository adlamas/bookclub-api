require "rails_helper"

RSpec.describe Book, type: :model do
  describe "factory" do
    it "is valid" do
      expect(build(:book)).to be_valid
    end

    it "builds a valid published audiobook" do
      book = build(:book, :audiobook, :published)

      expect(book).to be_valid
      expect(book).to be_audiobook
      expect(book).to be_published
    end
  end

  describe "validations" do
    it "is invalid without a title" do
      book = build(:book, title: nil)

      expect(book).not_to be_valid
      expect(book.errors[:title]).to include("can't be blank")
    end

    it "is invalid without a slug" do
      book = build(:book, slug: nil)

      expect(book).not_to be_valid
      expect(book.errors[:slug]).to include("can't be blank")
    end

    it "requires a unique slug" do
      create(:book, slug: "my-book")
      book = build(:book, slug: "my-book")

      expect(book).not_to be_valid
      expect(book.errors[:slug]).to include("has already been taken")
    end

    it "requires a unique isbn when present" do
      create(:book, isbn: "978-1-23456-789-0")
      book = build(:book, isbn: "978-1-23456-789-0")

      expect(book).not_to be_valid
      expect(book.errors[:isbn]).to include("has already been taken")
    end

    it "allows a nil isbn" do
      expect(build(:book, isbn: nil)).to be_valid
    end

    it "allows multiple books without an isbn" do
      create(:book, isbn: nil)

      expect(build(:book, isbn: nil)).to be_valid
    end
  end

  describe "enums" do
    it "defines the expected formats" do
      expect(described_class.formats).to eq("ebook" => 0, "audiobook" => 1)
    end

    it "defines the expected statuses" do
      expect(described_class.statuses).to eq("draft" => 0, "published" => 1)
    end
  end

  describe "defaults" do
    it "defaults format to ebook and status to draft" do
      book = described_class.new

      expect(book.format).to eq("ebook")
      expect(book.status).to eq("draft")
    end
  end
end
