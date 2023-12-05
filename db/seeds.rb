
admin = User.create(email: "admin@1st-flame.com", password: "password", password_confirmation: 'password', terms_of_service: 1, role: "admin")
admin.skip_confirmation!
admin.save!
admin.profile.update(first_name: "admin", last_name: "1st flame")






