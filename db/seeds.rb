posts = [
  {
    title: "Designing Rails CRUD that feels editorial",
    deck: "A simple resource can still feel intentional when the page hierarchy, actions, and empty states are treated as product design.",
    body: "Rails gives CRUD its structure, but the interface decides whether that structure feels mechanical or humane.\n\nFor Inkline, the index behaves like a real archive: posts are searchable, categories are scannable, and the featured story gets enough room to breathe without turning the page into a marketing hero.\n\nThe show page slows the rhythm down. It removes the surrounding noise, keeps the edit and delete actions close, and lets the article body carry the experience.",
    author: "Marta Koval",
    category: "Design",
    published_at: 2.days.ago,
    reading_minutes: 5,
    featured: true
  },
  {
    title: "Small controllers, richer views",
    deck: "The controller prepares a focused set of records while the ERB templates own the presentation rhythm.",
    body: "A good Rails view does not need to be thin in the visual sense. It needs to be honest about what belongs to presentation.\n\nHere the controller handles filtering and ordering, the model owns defaults and display helpers, and the templates assemble the user-facing workflow.",
    author: "Oleh Danylenko",
    category: "Rails",
    published_at: 5.days.ago,
    reading_minutes: 4
  },
  {
    title: "A calm archive for repeat reading",
    deck: "Dense interfaces work best when spacing, contrast, and actions are predictable.",
    body: "Blog archives are repeat-use interfaces. A reader may scan them quickly, while an editor may return to them every day.\n\nThat makes hierarchy more important than decoration. Filters sit near search, cards have stable action zones, and the typography keeps the archive readable at a glance.",
    author: "Iryna Shevchenko",
    category: "Notes",
    published_at: 8.days.ago,
    reading_minutes: 3
  },
  {
    title: "What a form should promise",
    deck: "A content form is less intimidating when publishing metadata and writing space share one clear path.",
    body: "The new and edit pages use the same form, but they still communicate where the writer is in the workflow.\n\nThe preview panel is deliberately modest. It does not pretend to be a full renderer; it simply confirms the shape of the story before saving.",
    author: "Nazar Bondar",
    category: "Workflow",
    published_at: 12.days.ago,
    reading_minutes: 6
  }
]

posts.each do |attributes|
  Post.find_or_create_by!(title: attributes[:title]) do |post|
    post.assign_attributes(attributes)
  end
end
