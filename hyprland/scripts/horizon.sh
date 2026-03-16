
source ~/venv/othmani/bin/activate

cd ~/projects/alofok/frontend/
kitty --detach --hold /home/ka1ser/.bun/bin/bun run dev  --host

cd ~/projects/alofok/backend/
kitty --detach --hold uvicorn app.main:app --reload
