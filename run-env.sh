docker run --rm -it \
  -v $(pwd):/app \
  -v $HOME/.ssh/:/home/dev/.ssh/:ro \
  -v $HOME/LLM-5G/lunarvim/config.lua:/home/dev/.config/lvim/config.lua \
  -v /var/run/docker.sock:/var/run/docker.sock:ro \
  -v lvim-data:/home/dev/.local/share \
  -v lvim-cache:/home/dev/.cache \
  -v lvim-state:/home/dev/.local/state \
  shieldwalll/lunarvim
