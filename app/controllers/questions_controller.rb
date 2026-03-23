class QuestionsController < ApplicationController
  def ask
    @question = params[:question]
  end

  def answer
    @question = params[:question]
    # If the message is I am going to work, the coach will answer Great!
    @answer = if params[:question] == "I am going to work"
                "Great!"
              elsif params[:question]&.include?("?")
                "Silly question, get dressed and go to work!"
              else
                "I don't care, get dressed and go to work!"
              end
  end
end
