
source ~/venv/othmani/bin/activate

cd ~/projects/sol/frontend/
kitty --detach --hold /home/ka1ser/.bun/bin/bun run dev 

cd ~/projects/sol/backend/
kitty --detach --hold python main.py

cd ~/projects/sol/backend/
kitty --detach --hold python -m agent.agent dev
