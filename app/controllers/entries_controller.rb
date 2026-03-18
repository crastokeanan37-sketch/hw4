class EntriesController < ApplicationController

  def new
  end

  def create
    @entry = Entry.new
    @entry["title"] = params["title"]
    @entry["description"] = params["description"]
    @entry["occurred_on"] = params["occurred_on"]
    @entry["place_id"] = params["place_id"]
    @entry["user_id"] = session["user_id"]

    if params["image"].present?
      uploaded = params["image"]
      filename = "#{SecureRandom.hex}_#{uploaded.original_filename}"
      path = Rails.root.join("public", "uploads", filename)
      FileUtils.mkdir_p(Rails.root.join("public", "uploads"))
      File.binwrite(path, uploaded.read)
      @entry["image"] = "/uploads/#{filename}"
    end

    @entry.save
    redirect_to "/places/#{@entry["place_id"]}"
  end

end
