require "csv"

loop do
    puts "1 → 新規でメモを作成する / 2 → 既存のメモを編集する"
    memo_type = gets.to_i

    if memo_type == 1
        puts "拡張子を除いたファイル名を入力してください"
        file_name = gets.chomp
        
        puts "メモしたい内容を記入してください"
        puts "完了したら Ctrl + Z → Enterを押してください ※Macの場合はCtrl + D"
        memo = readlines
        CSV.open("#{file_name}.csv", "w") { |csv| csv << memo }
        break
    
    elsif memo_type == 2
        puts "拡張子を除いたファイル名を入力してください"
        file_name = gets.chomp

        puts "編集・追加したい内容を記入してください"
        puts "完了したら Ctrl + Z → Enter を押してください ※Macの場合はCtrl + D"
        memo = readlines
        CSV.open("#{file_name}.csv", "a") { |csv| csv << memo }
        break
    
    else
        puts "1か2を入力してください"
    end
end
