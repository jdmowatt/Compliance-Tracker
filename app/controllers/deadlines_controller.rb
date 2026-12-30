class DeadlinesController < ApplicationController
  before_action :set_business

  def create
    deadline = @business.deadlines.new(deadline_params)
    if deadline.save
      redirect_to @business, notice: "Deadline added."
    else
      redirect_to @business, alert: deadline.errors.full_messages.to_sentence
    end
  end

  def update
    deadline = @business.deadlines.find(params[:id])
    deadline.update(completed: !deadline.completed)
    redirect_to @business
  end

  def destroy
    @business.deadlines.find(params[:id]).destroy
    redirect_to @business, status: :see_other
  end

  private

  def set_business
    @business = Current.user.businesses.find(params[:business_id])
  end

  def deadline_params
    params.expect(deadline: [:title, :due_on])
  end
end