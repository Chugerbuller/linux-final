#!/bin/bash
# создаём каталог task с вложенными директориями
mkdir -p task/dir1 task/dir2 task/dir3/dir4


# изменяем текущую директорию на task
cd task


# создаём пустой файл task/dir2/empty
touch dir2/empty


# создаём файл task/dir2/hello.sh
cat > dir2/hello.sh << 'EOF'
#!/bin/bash
echo "$1, привет!"
EOF


# устанавливаем права rwxrw-r-- для hello.sh
chmod 764 dir2/hello.sh


# сохраняем список файлов dir2 в dir2/list.txt
ls -1 dir2 > dir2/list.txt


# копируем содержимое dir2 в dir3/dir4
cp -r dir2/* dir3/dir4/


# записываем список *.txt из task в dir1/summary.txt
find . -type f -name "*.txt" > dir1/summary.txt


# дописываем содержимое dir2/list.txt в summary.txt
cat dir2/list.txt >> dir1/summary.txt


# определяем переменную окружения NAME
export NAME="Всем студентам"


# запускаем hello.sh и дописываем вывод в summary.txt
./dir2/hello.sh "$NAME" >> dir1/summary.txt


# перемещаем и переименовываем summary.txt
mv dir1/summary.txt "Практическое задание"


# выводим содержимое файла
cat "Практическое задание"


# ищем строки с "dir" и сортируем
grep "dir" "Практическое задание" | sort


# меняем директорию на родительскую
cd ..


# удаляем директорию task со всем содержимым
rm -rf task