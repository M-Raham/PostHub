# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Create default admin user
admin = User.find_or_initialize_by(email: 'admin@posthub.com')
if admin.new_record?
  admin.name = 'Admin'
  admin.password = 'admin123'
  admin.role = :admin
  admin.email_verified = true
  admin.save!
  puts "✓ Created admin user: admin@posthub.com / admin123"
else
  puts "✓ Admin user already exists: admin@posthub.com"
end

# Create default manager user
manager = User.find_or_initialize_by(email: 'manager@posthub.com')
if manager.new_record?
  manager.name = 'Manager'
  manager.password = 'manager123'
  manager.role = :manager
  manager.email_verified = true
  manager.save!
  puts "✓ Created manager user: manager@posthub.com / manager123"
else
  puts "✓ Manager user already exists: manager@posthub.com"
end

puts "\nDefault users created successfully!"
puts "Admin: admin@posthub.com / admin123"
puts "Manager: manager@posthub.com / manager123"
