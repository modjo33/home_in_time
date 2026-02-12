class PagesController < ApplicationController
  def home
  end

  def devis
  end

  def prestations
  end

  def prestations_syndic
  end

  def clients
  end

  def mentions_legales
  end

  def sitemap
    respond_to do |format|
      format.xml { render layout: false }
    end
  end
end
