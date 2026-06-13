# 1
# codes = [9,8,7,6,5,4,3,2,1]
# numbers = [799999991, 799999992, 799999993, 799999994, 799999995, 799999996, 799999997, 799999998, 799999999]
# obj1 = {}
# obj2 = {}
# for i in range(len(codes)):
#     obj1[codes[i]] = numbers[i]
# for i in range(len(numbers)):
#     obj2[numbers[i]] = codes[i]
# while True:
#     print("""
#           1.Отсортировать по идентификационным кодам
#           2.Отсортировать по номерам телефона
#           3.Вывести пользователей
#           4.выход""")
#     ch = input()
#     if ch == '1':
#         codes.sort()
#     if ch == '2':
#         numbers.sort()
#     if ch == '3':
#         print("""
#               1.Вывести по кодам
#               2.Вывести по номерам телефонов""")
#         ch2 = input()
#         if ch2 == '1':
#             for code in codes:
#                 print(f'Пользователь с кодом {code} и телефоном {obj1[code]}')
#         if ch2 == '2':
#             for number in numbers:
#                 print(f'Пользователь с кодом {obj2[number]} и телефоном {number}')

#     if ch == '4':
#         break

# 2

years = [1906, 1907, 1908, 1909, 1910, 1901, 1902, 1903, 1904, 1905]
names = ['Книга 1', 'Книга 2', 'Книга 3', 'Книга 4', 'Книга 5', 'Книга 6', 'Книга 7', 'Книга 8', 'Книга 9', 'Книга 10', ]
obj1 = {}
obj2 = {}
for i in range(len(years)):
    obj1[years[i]] = names[i]
for i in range(len(names)):
    obj2[names[i]] = years[i]
while True:
    print("""
          1.Отсортировать по годам выпуска
          2.Отсортировать по названиям
          3.Вывести книги
          4.выход""")
    ch = input()
    if ch == '1':
        years.sort()
    if ch == '2':
        names.sort()
    if ch == '3':
        print("""
              1.Вывести по годам
              2.Вывести по названиям""")
        ch2 = input()
        if ch2 == '1':
            for year in years:
                print(f'Книга, выпущенная в {year} и с названием {obj1[year]}')
        if ch2 == '2':
            for name in names:
                print(f'Книга, выпущенная в {obj2[name]} и с названием {name}')

    if ch == '4':
        break