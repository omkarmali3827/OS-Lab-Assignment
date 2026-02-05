#!/bin/bash

tr -s ' ' '\n' < input.txt | grep -i '^[aeiou]*$' > vowels.txt
tr -s ' ' '\n' < input.txt | grep -i '^[^aeiou]*$' > consonants.txt
tr -s ' ' '\n' < input.txt | grep -i '^[^aeiou][a-z]*[aeiou][a-z]*$' > mixed.txt

echo "Vowel-only words:"
cat vowels.txt
echo "Consonant-only words:"
cat consonants.txt
echo "Mixed words:"
cat mixed.txt
