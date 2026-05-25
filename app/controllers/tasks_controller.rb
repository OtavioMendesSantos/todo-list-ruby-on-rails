class TasksController < ApplicationController
  before_action :set_task, only: [:complete, :destroy]

  # GET /tasks
  def index
    @tasks = current_user.tasks
    render json: @tasks
  end

  # POST /tasks
  def create
    @task = current_user.tasks.build(task_params)
    if @task.save
      render json: @task, status: :created
    else
      render json: { errors: @task.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PATCH /tasks/:id/complete
  def complete
    if @task.update(completed: !@task.completed)
      render json: @task
    else
      render json: { errors: @task.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /tasks/:id
  def destroy
    @task.destroy
    head :no_content
  end

  private

  def set_task
    # Enforce ownership and existence
    @task = current_user.tasks.find_by(id: params[:id])
    
    unless @task
      render json: { error: 'Task not found or unauthorized' }, status: :not_found
    end
  end

  def task_params
    params.permit(:title, :description)
  end
end
