class BookingsController < ApplicationController
  before_action :set_booking, only: %i[show edit update destroy payment]

  # GET /bookings
  def index
    @bookings = Booking.all
  end

  # GET /bookings/1
  def show
  end

  # GET /bookings/new
  def new
  @booking = Booking.new

  if params[:event_id].present?
    @event = Event.find_by(id: params[:event_id])
    if @event
      @booking.event = @event
    else
      redirect_to events_path, alert: "Event not found."
    end
  else
    redirect_to events_path, alert: "Event ID missing."
  end
end


  

  # GET /bookings/1/edit
  def edit
  end

  # POST /bookings
def create
  @booking = Booking.new(booking_params)
  @event = Event.find(@booking.event_id)

  respond_to do |format|
    if @event.capacity <= 0
      format.html { redirect_to events_path, alert: "Sorry, this event is fully booked." }
    elsif @booking.save
      @event.decrement!(:capacity)  # reduce capacity by 1
      
      # ✅ Send confirmation email
      BookingMailer.confirmation_email(@booking).deliver_later

      format.html { redirect_to payment_booking_path(@booking), notice: "Booking was successfully created. A confirmation email has been sent." }
    else
      format.html { render :new, status: :unprocessable_entity }
    end
  end
end



  # PATCH/PUT /bookings/1
  def update
    respond_to do |format|
      if @booking.update(booking_params)
        format.html { redirect_to @booking, notice: "Booking was successfully updated." }
        format.json { render :show, status: :ok, location: @booking }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @booking.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /bookings/1
  def destroy
    @booking.destroy!
    respond_to do |format|
      format.html { redirect_to bookings_path, notice: "Booking was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

 def confirmation
  @booking = Booking.find(params[:id])
end


  # GET /bookings/:id/payment
  def payment
    @booking = Booking.find(params[:id])
  end

 def process_payment
  @booking = Booking.find(params[:id])

  credit_card = ActiveMerchant::Billing::CreditCard.new(
    number: params[:card_number],
    month: params[:expiry_month],
    year: params[:expiry_year],
    verification_value: params[:cvv],
    first_name: @booking.name.split.first,
    last_name: @booking.name.split.last
  )

  if credit_card.valid?
    amount_in_cents = 1000  # ₹10 as example
    response = GATEWAY.purchase(amount_in_cents, credit_card)

    if response.success?
      @booking.update(status: 'paid')
      redirect_to confirmation_booking_path(@booking), notice: "🎉 Your event is booked! Enjoy the event!"
    else
      flash.now[:alert] = "❌ Payment failed: #{response.message}"
      render :payment
    end
  else
    flash.now[:alert] = "❌ Invalid credit card details"
    render :payment
  end
end




  private

    # Use callbacks to share common setup or constraints between actions.
    def set_booking
      @booking = Booking.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def booking_params
      params.require(:booking).permit(:event_id, :name, :age, :email, :contact, :status)
    end
end
