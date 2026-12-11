# Lately I've been experimenting with AI models a little more, so I created a seperate file which includes all the configurations, so I can add and get rid of stuff easier
{ unstable, ... }:

{
  services.ollama = {
    enable = true;
    package = unstable.ollama-vulkan;

    environmentVariables = {
      OLLAMA_CONTEXT_LENGTH = "24576";
      OLLAMA_VULKAN = "1";
      OLLAMA_IGPU_ENABLE = "1";
      OLLAMA_KV_CACHE_TYPE = "q8_0";
      GGML_VK_PREFER_HOST_MEMORY = "1";
      OLLAMA_KEEP_ALIVE = "30m";
      OLLAMA_FLASH_ATTENTION = "1";
    };
  };

  environment.systemPackages = with unstable; [
    antigravity-cli
    github-copilot-cli
  ];

  home-manager.users.dima.programs.opencode = {
    enable = true;
    package = unstable.opencode;

    settings = {
      plugin = [
        "opencode-github-copilot-auto-model"
      ];
      provider = {
        ollama = {
          npm = "@ai-sdk/openai-compatible";
          name = "Ollama (local)";
          options = {
            baseURL = "http://localhost:11434/v1";
            headerTimeout = false;
            timeout = false;
            chunkTimeout = false;
          };
          models = {
            "github-copilot/auto" = {
              name = "Copilot Auto";
              tools = true;
            };
            "qwen3.5:0.8b" = {
              name = "Qwen 3.5 0.8B";
              tools = true;
            };
            "qwen3.5:4b" = {
              name = "Qwen 3.5 4B";
              tools = true;
            };
            "qwen3.5:9b" = {
              name = "Qwen 3.5 9B";
              tools = true;
            };

            "rnj-1:8b" = {
              name = "RNJ-1 8B";
              tools = true;
            };

            "gemma4:12b" = {
              name = "Gemma 4 12B";
              tools = true;
            };

            "granite4:8b" = {
              name = "Granite 4.2 8B";
              tools = true;
            };

            "ministral-3:8b" = {
              name = "Ministral 3 8B";
              tools = true;
            };

            "phi4-mini" = {
              name = "Phi-4 Mini";
              tools = true;
            };

            "deepseek-coder:6.7b" = {
              name = "DeepSeek Coder 6.7B";
              tools = false;
            };
          };
        };
      };
    };
  };
}
