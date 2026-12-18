.PHONY: test build

build:
	python3 -m pip install --upgrade pip
	pip install -r requirements.txt
	python3 -m poetry build

run:
	python3 -m main

test:
	python3 -m unittest -v tests/
