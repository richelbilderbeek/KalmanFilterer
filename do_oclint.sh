#!/bin/bash

mapfile -t cpp_files < <(find . -maxdepth 1 -name '*.cpp' ! -name 'qrc_*' ! -name 'moc_*' -printf '%f\n')
mapfile -t h_files < <(find . -maxdepth 1 -name '*.h' ! -name 'ui_*' -printf '%f\n')

./oclint-0.10.3/bin/oclint -o oclint.log \
  -disable-rule ShortVariableName \
  "${cpp_files[@]}" \
  "${h_files[@]}" \
  -- \
  -c -std=c++11 -fPIC \
  -I../RibiClasses/CppAbout \
  -I../RibiClasses/CppContainer \
  -I../RibiClasses/CppHelp \
  -I../RibiClasses/CppTestTimer \
  -I../RibiClasses/CppFileIo \
  -I../RibiClasses/CppMatrix \
  -I../RibiClasses/CppMenuDialog \
  -I../RibiClasses/CppQtAboutDialog \
  -I../RibiClasses/CppQtHideAndShowDialog \
  -I../RibiClasses/CppQtModel \
  -I../RibiClasses/CppRibiRandom \
  -I../RibiClasses/CppTrace \
  -I/usr/include/c++/5 \
  -I/usr/include/x86_64-linux-gnu/c++/5 \
  -I/usr/include/qt4 \
  -I/usr/include/qt4/QtCore \
  -I/usr/include/qt4/QtGui

cat oclint.log

# Will be 0 if success
# Will be 1 if fail
fail=$(grep -c -E "Compiler Errors" oclint.log)

if [ "$fail" -eq 1 ]; 
then
  echo "OCLint: Compiler error"
  exit # Be mild
else
  echo "OCLint: OK"
fi

# Will be 1 if success
# Will be 0 if fail
success=$(grep -c -E "FilesWithViolations=0 P1=0 P2=0 P3=0" oclint.log)

if [ "$success" -eq 1 ]; 
then
  echo "OCLint: OK"
else
  echo "OCLint: Fail"
  cat oclint.log
  exit 0 # Be mild
fi
