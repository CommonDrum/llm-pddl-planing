command for generation 
python .\src\generation.py "data/processed/blocks-world/block-words-aaai_p01_hyp-0_full/obs.dat" "data/processed/blocks-world/block-words-aaai_p01_hyp-0_full/template.pddl"

```
docker build -t symk-app .
Powershell:
docker run -v ${pwd}/data:/app/data -it symk-app
Unix:
docker run -v $(pwd)/data:/app/data -it symk-app
```


After going into the container you need to activate the python venv with:

```
source env/bin/activate
```
