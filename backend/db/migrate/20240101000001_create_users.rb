class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :email, null: false, index: { unique: true }
      t.string :password_digest, null: false
      t.string :name, null: false
      t.integer :role, null: false, default: 2 # 0: admin, 1: manager, 2: user
      t.boolean :email_verified, null: false, default: false
      t.string :otp_code
      t.datetime :otp_expires_at
      t.integer :otp_resend_count, default: 0
      t.datetime :otp_resend_attempted_at

      t.timestamps
    end
  end
end
