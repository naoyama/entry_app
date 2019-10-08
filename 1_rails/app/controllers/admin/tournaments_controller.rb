
class Admin::TournamentsController < ApplicationController
  def index
    @tournaments = Tournament.all.order("schedule desc")
    render layout: "admin"
  end
  def new
    @tournament = Tournament.new
    @name_list = TournamentMaster.all
    @item_masters = ItemMaster.all
    @categorys = CategoryMaster.all
    render action: :info if params[:mode].present?
  end
  def edit
    @tournament = Tournament.find(params[:id])
  end
  def show
    @tournament = Tournament.find(params[:id])
    @tournament_details = TournamentDetail.where(tournament_id: params[:id])
  end
  def create
    tournament = Tournament.new params.require(:tournament).permit(:tournament_master_id)
    if image = params[:tournament][:image]
      tournament.image.attach(image)
    end
    tournament.application_start_date = DateTime.parse("#{params[:start_date]} #{params[:start_time]}")
    tournament.application_end_date = DateTime.parse("#{params[:end_date]} #{params[:end_time]}")
    tournament.schedule = DateTime.parse(params[:tournament][:schedule])
    tournament.save

    tournament_detail = TournamentDetail.new
    tournament_detail.tournament_id = tournament.id
    tournament_detail.item_master_id = params[:tournament_details][:item_master_id]
    tournament_detail.capacity = params[:tournament_details][:capacity]
    tournament_detail.fee = params[:tournament_details][:fee]
    tournament_detail.schedule = DateTime.parse(params[:tournament][:schedule])
    if params[:tournament_details][:schedule_start_time].present?
      tournament_detail.schedule_start_time = DateTime.parse(params[:tournament_details][:schedule_start_time])
    end
    if params[:tournament_details][:schedule_end_time].present?
      tournament_detail.schedule_end_time = DateTime.parse(params[:tournament_details][:schedule_end_time])
    end
    tournament_detail.save!

    redirect_to admin_tournaments_path
  end
  # 状況確認
  def confirm
    @tournament = Tournament.find(params[:id])
    @tournament_details = TournamentDetail.where(tournament_id: params[:id])
  end
  # Excel出力
  def excel
    @tournament_details = TournamentDetail.find(params[:id])
    @users = [
      {name: "田中一郎", age: 10, tel: "012-3456-7890"},
      {name: "田中一郎", age: 10, tel: "012-3456-7890"},
      {name: "田中一郎", age: 10, tel: "012-3456-7890"},
      {name: "田中一郎", age: 10, tel: "012-3456-7890"},
      {name: "田中一郎", age: 10, tel: "012-3456-7890"},
      {name: "田中一郎", age: 10, tel: "012-3456-7890"},
      {name: "田中一郎", age: 10, tel: "012-3456-7890"},
      {name: "田中一郎", age: 10, tel: "012-3456-7890"}
    ]
    respond_to do |format|
      format.html
      format.xlsx {
          response.headers['Content-Disposition'] = "attachment; filename=#{@tournament_details.tournament.tournament_master.name}_#{@tournament_details.item_master.name}.xlsx"
      }
    end
  end
end
