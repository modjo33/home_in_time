Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Pages statiques
  get "prestations", to: "pages#prestations"
  get "prestations/syndic-de-copropriete", to: "pages#prestations_syndic", as: :prestations_syndic
  get "nos-clients", to: "pages#clients", as: :clients
  get "mentions-legales", to: "pages#mentions_legales", as: :mentions_legales

  # Sitemap
  get "sitemap.xml", to: "pages#sitemap", as: :sitemap, defaults: { format: :xml }

  # Devis
  get  "devis",                   to: "pages#devis"
  get  "devis/syndic",            to: "devis#syndic",            as: :devis_syndic
  get  "devis/gestion-locative",  to: "devis#gestion_locative",  as: :devis_gestion_locative
  get  "devis/transaction",       to: "devis#transaction",       as: :devis_transaction
  post "devis",                   to: "devis#create",            as: :devis_create
  get  "devis/confirmation",      to: "devis#confirmation",      as: :devis_confirmation

  # Contact
  get  "contact", to: "contact#new", as: :contact
  post "contact", to: "contact#create"

  root "pages#home"
end
