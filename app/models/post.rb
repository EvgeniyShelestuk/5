class Post < ApplicationRecord
  before_validation :apply_defaults

  validates :title, :body, :author, :category, presence: true
  validates :reading_minutes, numericality: { only_integer: true, greater_than: 0 }, allow_nil: true

  scope :newest_first, -> { order(Arel.sql("COALESCE(published_at, created_at) DESC")) }
  scope :featured_first, -> { order(featured: :desc).newest_first }

  def display_date
    (published_at || created_at || Time.current).strftime("%b %d, %Y")
  end

  def estimated_reading_time
    minutes = reading_minutes.presence || [(body.to_s.split.size / 220.0).ceil, 1].max
    "#{minutes} min read"
  end

  def summary
    deck.presence || body.to_s.truncate(160)
  end

  private

  def apply_defaults
    self.published_at ||= Time.current
    self.reading_minutes ||= [(body.to_s.split.size / 220.0).ceil, 1].max
    self.featured = false if featured.nil?
  end
end
