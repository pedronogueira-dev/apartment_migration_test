# app/helpers/entries_helper.rb
module EntriesHelper
  def fmt_decimal(val, digits: 2)
    return "-" if val.nil?
    number_with_precision(val, precision: digits)
  end

  def fmt_timestamp(ts)
    ts&.to_formatted_s(:long) || "-"
  end

  def entry_point_label(id, points_by_id)
    p = points_by_id[id]
    return "-" unless p
    "#{p[:serial_nr]} (#{format('%.6f', p[:lat])}, #{format('%.6f', p[:long])})"
  end

  def entry_type_label(id, types_by_id)
    t = types_by_id[id]
    return "-" unless t
    "#{t[:key]} — #{t[:name]}"
  end
end
