class RoomRepository
  def initialize(csv_filepath)
    @csv_filepath = csv_filepath
    @rooms = []

    load_csv
  end

  def find(room_id)
    @rooms.find { |room| room.id == room_id }
  end

  private

  def load_csv
    CSV.foreach(@csv_filepath, headers: :first_row, header_converters: :symbol) do |row|
      row[:id] = row[:id].to_i
      row[:capacity] = row[:capacity].to_i

      room = Room.new(row)
      @rooms << room
    end
  end
end
