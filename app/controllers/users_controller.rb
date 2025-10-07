class UsersController < ApplicationController
    skip_before_action :authorize, only: [:create, :login]
  


    def create # criar usuario
        @user = User.create(user_params)
        if @user.valid? # verificar se usuario é valido

            token = encode_token({user_id: @user.id}) # gerar token
            render json: {user: @user, token: token}, status: :created# mostrar token e 200
        else
            render json: {error: 'Usuario ou senha enválido ou ambos'}, status: :unprocessable_entity # mensagem de erro
        end

    end


    def login # criar login para logar com token
        @user = User.find_by(username: params[:username]) # pegar nome
        if @user && @user.authenticate(params[:password]) # verificar senha
            token = encode_token({user_id: @user.id}) # gerar token
            render json: {user: @user, token: token}, status: :ok # mostrar token e 200

        else
            render json: {error: 'Usuario ou senha enválido ou ambos'}, status: :unauthorized # mensagem de erro
        end

    end

    private

    def user_params # permitir um parametros a ser preenchido
        params.permit(:username, :password)
    end
end
