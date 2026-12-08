# frozen_string_literal: true

module Users
  class InvitationsController < Devise::InvitationsController
    before_action :require_super_admin, only: [:new, :create]

    def edit
      resource.clear_placeholder_name
      super
    end

    private

    # Names are NOT NULL but optional here; the invitee replaces the placeholder on acceptance.
    def invite_params
      super.compact_blank.with_defaults(User::PLACEHOLDER_NAME)
    end

    def require_super_admin
      head(:forbidden) unless current_user.super_admin?
    end
  end
end
