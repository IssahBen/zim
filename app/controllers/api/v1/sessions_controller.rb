# app/controllers/api/v1/sessions_controller.rb
module Api
  module V1
    class SessionsController < ApplicationController
      # POST /api/v1/login
      def create
        user = Organizer.find_by(email: organizer_params[:email])

        # Handle missing user
        unless user
          return render json: { error: "You are not a current user. Please sign up." }, status: :unauthorized
        end

        # Handle password check
        if user.valid_password?(organizer_params[:password])
          render json: {
            user: user.as_json(only: [ :email]),
          }, status: :ok
        else
          render json: { error: "Invalid email or password." }, status: :unauthorized
        end
      end

      def destroy
        head :ok
      end 

      private

      def organizer_params
        params.require(:user).permit(:email, :password)
      end
    end
  end
end
