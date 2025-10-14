module Api 
  module V1
    class EventsController < ApplicationController
      def index
        events = Event.all
        render json: events, status: :ok
      end

      def show
        event = Event.find(params[:id])
        render json: event, status: :ok
      end

      def create
        event = Event.new(event_params)
        if event.save
          render json: event, status: :created
        else
          render json: { errors: event.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def update
        event = Event.find(params[:id])
        if event.update(event_params)
          render json: event, status: :ok
        else
          render json: { errors: event.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def destroy
        event = Event.find(params[:id])
        event.destroy
        head :no_content
      end

      private

      def event_params
        params.require(:event).permit(:name,:location, :date,:time,:description, :price, :picture, :rules, :attending, :guest)
      end
    end
  end
end