# 1
def unusual_sort(l: list):
    seq_1  = None
    seq_2 = None
    n = len(l)
    if sum(l) / n > 0:
        seq_1 = l[:(n//3)*2]
    else:
        seq_1 = l[:(n//3)]
    seq_1.sort()
    seq_2 = l[len(seq_1):]
    seq_2.reverse()
    return seq_1 + seq_2

print(unusual_sort([4,3,5,1,8,7]))

# 2
l = list(map(int, input().split()))
def view_marks():
    print(l)

def rewrite_exam(idx, mark):
    try:
        l[idx] = mark
    except IndexError:
        print('такого номера нет!')

def is_salary_exists():
    if sum(l) / len(l) >= 10.7:
        print('Стипендия выходит')
    else:
        print('Стипендия не выходит')

def print_reversed(direction):
    if direction == 1:
        print(sorted(l))
    elif direction == 0:
        print(sorted(l, reverse=True))

while True:
    ch = input('''Меню для пользователя
          1.Просмотреть все оценки
          2.Пересдать экзамен
          3.Выходит ли стипендия
          4.Вывести оценки по возрастанию/убыванию
          5.Выход
          Ваш выбор: ''')
    if ch == '1':
        view_marks()
    if ch == '2':
        idx = int(input('Введите номер элемента списка: '))
        mark = int(input('Введите новую оценку: '))
        rewrite_exam(idx, mark)
    if ch == '3':
        is_salary_exists()
    if ch == '4':
        dr = int(input('1-По возврастанию\n0-По убыванию'))
        print_reversed(dr)
    if ch == '5':
        break



def bubble_sort(l: list):
    n = len(l)
    for i in range(n):
        swapped = False
        for j in range(n):
            if l[i] < l[j]:
                l[j], l[i] = l[i], l[j]
                swapped = True
        print(l)
        if not swapped:
            break
    return l

l = [3, 4, 2, 1, 7, 6, 4, 5, 8]
print(bubble_sort(l))



