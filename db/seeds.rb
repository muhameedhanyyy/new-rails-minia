# Users
user_data = [
  { name: "Alice Johnson",  email: "alice@example.com",     dob: "1990-03-15", phone_number: "555-0101", address: "123 Maple St, Springfield" },
  { name: "Bob Williams",   email: "bob@example.com",       dob: "1985-07-22", phone_number: "555-0102", address: "456 Oak Ave, Portland" },
  { name: "Carol Martinez", email: "carol@example.com",     dob: "1992-11-02", phone_number: "555-0103", address: "789 Pine Rd, Seattle" },
  { name: "David Brown",    email: "david@example.com",     dob: "1988-05-10", phone_number: "555-0104", address: "321 Elm St, Austin" },
  { name: "Eva Nguyen",     email: "eva@example.com",       dob: "1995-09-28", phone_number: "555-0105", address: "654 Cedar Ln, Denver" },
  { name: "Frank Patel",    email: "frank@example.com",     dob: "1983-12-17", phone_number: "555-0106", address: "987 Birch Dr, Chicago" },
  { name: "Grace Kim",      email: "grace@example.com",     dob: "1991-04-05", phone_number: "555-0107", address: "147 Walnut Way, Boston" },
  { name: "Henry Chen",     email: "henry@example.com",     dob: "1987-08-30", phone_number: "555-0108", address: "258 Spruce Ct, Miami" },
  { name: "Iris Thompson",  email: "iris@example.com",      dob: "1993-01-19", phone_number: "555-0109", address: "369 Ash Blvd, Phoenix" },
  { name: "Jack Garcia",    email: "jack@example.com",      dob: "1986-06-12", phone_number: "555-0110", address: "482 Redwood Ave, Atlanta" },
]

users = user_data.map { |attrs| User.find_or_create_by!(email: attrs[:email]) { |u| u.assign_attributes(attrs) } }

# Editors
editor_data = [
  { name: "Diana Reed",    email: "diana.reed@editorial.com" },
  { name: "Edward Stone",  email: "edward.stone@editorial.com" },
  { name: "Fiona Grant",   email: "fiona.grant@editorial.com" },
  { name: "George Nash",   email: "george.nash@editorial.com" },
  { name: "Hannah Cole",   email: "hannah.cole@editorial.com" },
  { name: "Ivan Hayes",    email: "ivan.hayes@editorial.com" },
  { name: "Julia Ford",    email: "julia.ford@editorial.com" },
  { name: "Kevin Bell",    email: "kevin.bell@editorial.com" },
  { name: "Laura Wells",   email: "laura.wells@editorial.com" },
  { name: "Marco Liu",     email: "marco.liu@editorial.com" },
]

editors = editor_data.map { |attrs| Editor.find_or_create_by!(email: attrs[:email]) { |e| e.assign_attributes(attrs) } }

# Posts
post_data = [
  { title: "Getting Started with Ruby on Rails",        content: "Ruby on Rails is a full-stack web framework that provides everything you need to build database-backed web applications..." },
  { title: "Understanding MVC Architecture",             content: "Model-View-Controller (MVC) is a design pattern that separates application logic into three interconnected components..." },
  { title: "Active Record Migrations Deep Dive",         content: "Migrations are a convenient way to alter your database schema over time in a consistent and reproducible way..." },
  { title: "RESTful Routing in Rails",                   content: "RESTful routes map HTTP verbs to controller actions, providing a clean and intuitive API for your application..." },
  { title: "Authentication with Devise",                 content: "Devise is a flexible authentication solution for Rails based on Warden. It provides everything from registration to session management..." },
  { title: "Background Jobs with Sidekiq",               content: "Sidekiq is a background job processing library that uses Redis to handle asynchronous tasks efficiently..." },
  { title: "Testing Rails Applications with RSpec",     content: "RSpec is a behaviour-driven development framework for Ruby that provides a rich DSL for writing expressive tests..." },
  { title: "Building JSON APIs with Rails",              content: "Rails makes it straightforward to build JSON APIs using built-in serialization and response formatting..." },
  { title: "Action Cable and WebSockets",                content: "Action Cable seamlessly integrates WebSockets with the rest of your Rails application, enabling real-time features..." },
  { title: "Optimizing Database Queries",                content: "N+1 queries can severely impact performance. Learn how to use eager loading, includes, and joins to optimize your queries..." },
  { title: "Asset Pipeline Essentials",                  content: "The asset pipeline provides a framework to concatenate, minify, and pre-process JavaScript and CSS assets..." },
  { title: "Deploying Rails with Docker",                content: "Containerizing your Rails application with Docker ensures consistent deployments across all environments..." },
  { title: "StimulusReflex for Interactive UIs",         content: "StimulusReflex lets you create rich, real-time interfaces without writing any client-side JavaScript..." },
  { title: "Rails Internationalization (I18n)",          content: "Rails I18n provides a framework for translating your application into multiple languages..." },
  { title: "Form Objects and Service Layers",            content: "Keeping controllers and models thin by extracting form logic into dedicated form objects and business logic into services..." },
  { title: "Caching Strategies in Rails",                content: "Learn about page caching, fragment caching, and Russian doll caching to speed up your Rails application..." },
  { title: "Mailer Basics and Action Mailbox",           content: "Rails mailers handle outgoing emails while Action Mailbox routes incoming emails to controller-like mailboxes..." },
  { title: "Securing Your Rails Application",            content: "Follow security best practices including strong parameters, CSRF protection, SQL injection prevention, and more..." },
  { title: "Custom Rails Generators",                    content: "Rails generators can automate repetitive code creation tasks. Learn to build your own generators..." },
  { title: "Upgrading Rails: A Practical Guide",         content: "Keep your Rails application up-to-date with a structured approach to version upgrades and deprecation handling..." },
]

users.cycle.each_with_index do |user, i|
  break if i >= post_data.size
  attrs = post_data[i]
  Post.find_or_create_by!(title: attrs[:title], user_id: user.id) do |p|
    p.content = attrs[:content]
  end
end

# Assign editors to posts (each post gets 1-3 editors, deterministic)
posts = Post.all.to_a

posts.each_with_index do |post, i|
  num_editors = (i % 3) + 1  # 1, 2, or 3 editors per post
  assigned = editors.values_at(*num_editors.times.map { |j| (i + j) % editors.size })
  assigned.each do |editor|
    PostEditor.find_or_create_by!(post: post, editor: editor)
  end
end
