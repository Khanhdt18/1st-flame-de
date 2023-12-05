module ExperienceHelper
  def experience_rating_percentage(experience:, rating:)
    return 0 if experience.reviews_count.zero?
    ((experience.reviews.where(rating: rating).size.to_f / @experience.reviews_count) * 100).to_i 
  end
end
