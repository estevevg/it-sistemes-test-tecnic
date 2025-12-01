env:
	python3 -m venv env
	env/bin/pip install -U pip
	env/bin/pip install -r requirements.txt

build-context:
	docker build -t test-sistemes ./

run-context:
	docker run --rm -it \
	  -v $(shell pwd)/:/opt/app \
	  test-sistemes /bin/bash