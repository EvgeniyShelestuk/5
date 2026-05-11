module ApplicationHelper
  def post_initials(post)
    post.author.to_s.split.map { |part| part.first }.join.first(2).presence || "IN"
  end

  def article_paragraphs(post)
    post.body.to_s.split(/\n{2,}/).map(&:strip).reject(&:blank?)
  end
end
