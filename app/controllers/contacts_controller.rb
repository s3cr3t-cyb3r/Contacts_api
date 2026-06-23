class ContactsController < ApplicationController
    def index
        contacts = Contact.all

        render json: contacts
    end

    def show
        contact = Contact.find_by(id: params[:id])

        render json: contact
    end

    def create
        contact = Contact.create(
            name: params[:name],
            cell: params[:cell]
        )

        render json: contact
    end

    def update
        contact = Contact.find_by(id: params[:id])
        
        contact.update(
            name: params[:name],
            cell: params[:cell]
        )

        render json: contact
    end

    def delete
        contact = Contact.find_by(id: params[:id])

        contact.destroy

        render json: { message: "Contact Removed" }
    end
end
