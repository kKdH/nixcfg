let
  mkEffortVariants = f: map (id: { inherit id; } // f id);

  googleThinkingVariants = mkEffortVariants (effort: {
    settings.thinkingConfig = {
      includeThoughts = true;
      thinkingLevel = effort;
    };
  });

  mistralEffortVariants = mkEffortVariants (effort: {
    settings.reasoningEffort = effort;
  });

  aigwEffortVariants = mkEffortVariants (effort: {
    settings.reasoningEffort = effort;
  });
in
{
  google = {
    sdk = "@opencode/ai/providers/google";
    displayName = "Google";
    models = {
      "gemini-4-carbon" = {
        displayName = "Gemini 4 Carbon";
        capabilities = {
          tools = true;
          input = ["text" "image" "audio" "video" "pdf"];
          output = ["text"];
        };
        cost = {
          input = 4.00;
          output = 20.00;
        };
        limit = {
          context = 1048576;
          output = 65536;
        };
        variants = googleThinkingVariants [ "low" "medium" "high" ];
      };
      "gemini-4-neon" = {
        displayName = "Gemini 4 Neon";
        capabilities = {
          tools = true;
          input = ["text" "image" "audio" "video"];
          output = ["text"];
        };
        cost = {
          input = 3.00;
          output = 15.00;
        };
        limit = {
          context = 1048576;
          output = 65536;
        };
        variants = googleThinkingVariants [ "low" "medium" "high" "xhigh" ];
      };
      "gemini-helium" = {
        displayName = "Gemini Helium";
        capabilities = {
          tools = true;
          input = ["text" "image" "audio" "video"];
          output = ["text"];
        };
        cost = {
          input = 1.50;
          output = 7.50;
        };
        limit = {
          context = 1048576;
          output = 65536;
        };
        variants = googleThinkingVariants [ "minimal" "low" "medium" "high" "xhigh" ];
      };
    };
  };
  mistral = {
    sdk = "aisdk:@ai-sdk/mistral";
    displayName = "Mistral AI";
    models = {
      "mistral-5-0-flash" = {
        displayName = "Mistral 5 Flash";
        capabilities = {
          tools = true;
          input = [ "text" "image" ];
          output = [ "text" ];
        };
        cost = {
          input = 0.21;
          output = 0.60;
        };
        limit = {
          context = 1048576;
          output = 256000;
        };
        variants = mistralEffortVariants [ "low" "high" "max" ];
      };
      "deepseek-v4-1-flash-1017" = {
        displayName = "DeepSeek V4.1 Flash";
        capabilities = {
          tools = true;
          input = [ "text" "image" ];
          output = [ "text" ];
        };
        cost = {
          input = 0.30;
          output = 1.20;
        };
        limit = {
          context = 1048576;
          output = 128000;
        };
        variants = mistralEffortVariants [ "none" "low" "high" "xhigh" "max" ];
      };
      "zai-glm-5-3" = {
        displayName = "GLM 5.3";
        capabilities = {
          tools = true;
          input = [ "text" ];
          output = [ "text" ];
        };
        cost = {
          input = 1.40;
          output = 4.40;
        };
        limit = {
          context = 1048576;
          output = 131072;
        };
        variants = mistralEffortVariants [ "low" "high" "max" ];
      };
    };
  };
  moonshot = {
    sdk = "aisdk:@ai-sdk/openai-compatible";
    displayName = "Moonshot AI";
    models = {
      "kimi-k2.7-code" = {
        displayName = "Kimi K2.7 Code";
        cost = {
          input = 0.95;
          output = 4.00;
        };
        limit = {
          context = 262144;
          output = 64000;
        };
      };
      "kimi-k3.1-pro" = {
        displayName = "Kimi K3.1 Pro";
        capabilities = {
          tools = true;
          input = [ "text" "image" "video" ];
          output = [ "text" ];
        };
        cost = {
          input = 2.00;
          output = 10.00;
          cache = {
            read = 0.20;
            write = 4.00;
          };
        };
        limit = {
          context = 1048576;
          output = 128000;
        };
      };
      "kimi-k3.1-pro-highspeed" = {
        displayName = "Kimi K3.1 Pro Highspeed";
        capabilities = {
          tools = true;
          input = [ "text" "image" "video" ];
          output = [ "text" ];
        };
        cost = {
          input = 4.00;
          output = 20.00;
          cache = {
            read = 0.20;
            write = 8.00;
          };
        };
        limit = {
          context = 1048576;
          output = 128000;
        };
      };
    };
  };
  aigw = {
    sdk = "@opencode/ai/providers/openai-compatible";
    displayName = "AI Gateway";
    settings = {
    };
    models = {
      "gemini-4-carbon" = {
        displayName = "Gemini 4 Carbon";
        capabilities = {
          tools = true;
          input = ["text" "image" "audio" "video" "pdf"];
          output = ["text"];
        };
        cost = {
          input = 3.79;
          output = 18.97;
        };
        limit = {
          context = 1048576;
          output = 65536;
        };
        variants = aigwEffortVariants [ "low" "medium" "high" ];
      };
      "gemini-4-argon" = {
        displayName = "Gemini 4 Argon";
        capabilities = {
          tools = true;
          input = ["text" "image" "audio" "video"];
          output = ["text"];
        };
        cost = {
          input = 1.90;
          output = 9.48;
        };
        limit = {
          context = 1048576;
          output = 65536;
        };
        variants = aigwEffortVariants [ "low" "medium" "high" ];
      };
      "gemini-4-neon" = {
        displayName = "Gemini 4 Neon";
        capabilities = {
          tools = true;
          input = ["text" "image" "audio" "video"];
          output = ["text"];
        };
        cost = {
          input = 2.84;
          output = 14.22;
        };
        limit = {
          context = 1048576;
          output = 65536;
        };
        variants = aigwEffortVariants [ "low" "medium" "high" "xhigh" ];
      };
      "gemini-4-hydrogen" = {
        displayName = "Gemini 4 Hydrogen";
        capabilities = {
          tools = true;
          input = ["text" "image" "audio" "video"];
          output = ["text"];
        };
        cost = {
          input = 1.42;
          output = 7.11;
        };
        limit = {
          context = 1048576;
          output = 65536;
        };
        variants = aigwEffortVariants [ "low" "medium" "high" "xhigh" ];
      };
      "gpt-6-luna" = {
        displayName = "GPT 6 Luna";
        capabilities = {
          tools = true;
          input = ["text" "image" "pdf"];
          output = ["text"];
        };
        cost = {
          input = 0.10;
          output = 0.52;
          cache = {
            read = 0.01;
            write = 0.13;
          };
        };
        limit = {
          context = 1050000;
          output = 128000;
        };
      };
      "gpt-6.1-terra" = {
        displayName = "GPT 6.1 Terra";
        capabilities = {
          tools = true;
          input = ["text" "image" "pdf"];
          output = ["text"];
        };
        cost = {
          input = 1.03;
          output = 5.17;
          cache = {
            read = 0.052;
            write = 1.29;
          };
        };
        limit = {
          context = 1050000;
          output = 128000;
        };
      };
      "gpt-6.1-sol" = {
        displayName = "GPT 6.1 Sol";
        capabilities = {
          tools = true;
          input = ["text" "image" "pdf"];
          output = ["text"];
        };
        cost = {
          input = 2.07;
          output = 10.34;
          cache = {
            read = 0.10;
            write = 2.59;
          };
        };
        limit = {
          context = 1050000;
          output = 128000;
        };
      };
      "gpt-6.2-astra" = {
        displayName = "GPT 6.2 Astra";
        capabilities = {
          tools = true;
          input = ["text" "image" "pdf"];
          output = ["text"];
        };
        cost = {
          input = 8.28;
          output = 41.38;
          cache = {
            read = 0.41;
            write = 10.34;
          };
        };
        limit = {
          context = 1050000;
          output = 128000;
        };
      };
      "zai.glm-5.4" = {
        displayName = "GLM 5.4";
        capabilities = {
          tools = true;
          input = ["text" "image"];
          output = ["text"];
        };
        cost = {
          input = 1.21;
          output = 3.79;
        };
        limit = {
          context = 872000;
          output = 128000;
        };
      };
    };
  };
  nx-anthropic-bedrock = {
    sdk = "aisdk:@ai-sdk/amazon-bedrock";
    displayName = "Anthropic (NX Bedrock)";
    settings = {
      region = "eu-central-1";
    };
    models = {
      "claude-haiku-4.5" = {
        displayName = "Haiku 4.5";
        capabilities = {
          tools = true;
          input = ["text" "image" "pdf"];
          output = ["text"];
        };
        cost = {
          input = 1.10;
          output = 5.50;
          cache = {
            read = 0.11;
            write = 1.375;
          };
        };
        limit = {
          context = 200000;
          output = 64000;
        };
      };
      "claude-sonnet-4.6" = {
        displayName = "Sonnet 4.6";
        capabilities = {
          tools = true;
          input = ["text" "image" "pdf"];
          output = ["text"];
        };
        cost = {
          input = 3.30;
          output = 16.50;
          cache = {
            read = 0.33;
            write = 4.125;
          };
        };
        limit = {
          context = 250000;
          output = 128000;
        };
      };
      "claude-opus-4.6" = {
        displayName = "Opus 4.6";
        capabilities = {
          tools = true;
          input = ["text" "image" "pdf"];
          output = ["text"];
        };
        cost = {
          input = 5.50;
          output = 27.50;
          cache = {
            read = 0.55;
            write = 6.875;
          };
        };
        limit = {
          context = 250000;
          output = 128000;
        };
      };
    };
  };
  nx-anthropic-vertex = {
    sdk = "@opencode/ai/providers/google-vertex/messages";
    displayName = "Anthropic (NX Vertex)";
    models = {
      "claude-haiku-5-5" = {
        displayName = "Haiku 5.5";
        capabilities = {
          tools = true;
          input = ["text" "image" "pdf"];
          output = ["text"];
        };
        cost = {
          input = 0.10;
          output = 0.50;
          cache = {
            read = 0.01;
            write = 0.125;
          };
        };
        limit = {
          context = 1000000;
          output = 128000;
        };
      };
      "claude-sonnet-5-5" = {
        displayName = "Sonnet 5.5";
        capabilities = {
          tools = true;
          input = ["text" "image" "pdf"];
          output = ["text"];
        };
        cost = {
          input = 2.00;
          output = 10.00;
          cache = {
            read = 0.10;
            write = 2.50;
          };
        };
        limit = {
          context = 1000000;
          output = 128000;
        };
      };
      "claude-opus-5-5" = {
        displayName = "Opus 5.5";
        capabilities = {
          tools = true;
          input = ["text" "image" "pdf"];
          output = ["text"];
        };
        cost = {
          input = 4.00;
          output = 20.00;
          cache = {
            read = 0.20;
            write = 5.00;
          };
        };
        limit = {
          context = 1000000;
          output = 128000;
        };
      };
    };
  };
  nx-google = {
    sdk = "@opencode/ai/providers/google";
    displayName = "Google (NX)";
    models = {
      "gemini-4-argon" = {
        displayName = "Gemini 4 Argon";
        capabilities = {
          tools = true;
          input = ["text" "image" "audio" "video"];
          output = ["text"];
        };
        cost = {
          input = 2.00;
          output = 10.00;
        };
        limit = {
          context = 1048576;
          output = 65536;
        };
      };
      "gemini-4-neon" = {
        displayName = "Gemini 4 Neon";
        capabilities = {
          tools = true;
          input = ["text" "image" "audio" "video"];
          output = ["text"];
        };
        cost = {
          input = 2.00;
          output = 10.00;
        };
        limit = {
          context = 1048576;
          output = 65536;
        };
      };
      "gemini-3.8-flash" = {
        displayName = "Gemini 3.8 Flash";
        capabilities = {
          tools = true;
          input = ["text" "image" "audio" "video"];
          output = ["text"];
        };
        cost = {
          input = 0.75;
          output = 3.75;
        };
        limit = {
          context = 1048576;
          output = 65536;
        };
      };
    };
  };
  nx-moonshot = {
    sdk = "aisdk:@ai-sdk/openai-compatible";
    displayName = "Moonshot AI (NX)";
    models = {
      "moonshotai.kimi-k2.5" = {
        displayName = "Kimi K2.5";
        capabilities = {
          tools = true;
          input = ["text"];
          output = ["text"];
        };
        cost = {
          input = 1.55;
          output = 4.96;
        };
        limit = {
          context = 256000;
          output = 65536;
        };
      };
    };
  };
  nx-openai = {
    sdk = "aisdk:@ai-sdk/azure";
    displayName = "Open AI (NX)";
    settings = {
      useDeploymentBasedUrls = true;
    };
    models = {
      # rule of thumb
      # cache.read = input * 0.1
      # cache.write = input * 1.25
      "gpt-6-luna" = {
        displayName = "GPT 6 Luna";
        capabilities = {
          tools = true;
          input = ["text" "image" "pdf"];
          output = ["text"];
        };
        cost = {
          input = 0.12;
          output = 0.60;
          cache = {
            read = 0.012;
            write = 0.15;
          };
        };
        limit = {
          context = 1050000;
          output = 128000;
        };
      };
      "gpt-6.1-terra" = {
        displayName = "GPT 6.1 Terra";
        capabilities = {
          tools = true;
          input = ["text" "image" "pdf"];
          output = ["text"];
        };
        cost = {
          input = 4.40;
          output = 19.80;
          cache = {
            read = 0.44;
            write = 5.50;
          };
        };
        limit = {
          context = 1050000;
          output = 128000;
        };
      };
      "gpt-6-sol" = {
        displayName = "GPT 6 Sol";
        capabilities = {
          tools = true;
          input = ["text" "image" "pdf"];
          output = ["text"];
        };
        cost = {
          input = 2.40;
          output = 12.00;
          cache = {
            read = 0.24;
            write = 3.00;
          };
        };
        limit = {
          context = 1050000;
          output = 128000;
        };
      };
      "gpt-6-astra" = {
        displayName = "GPT 6 Astra";
        capabilities = {
          tools = true;
          input = ["text" "image" "pdf"];
          output = ["text"];
        };
        cost = {
          input = 12.00;
          output = 60.00;
          cache = {
            read = 1.20;
            write = 15.00;
          };
        };
        limit = {
          context = 1050000;
          output = 128000;
        };
      };
    };
  };
  nx-zhipu = {
    sdk = "aisdk:@ai-sdk/openai-compatible";
    displayName = "Zhipu AI (NX)";
    models = {
      "zai.glm-5" = {
        displayName = "GLM 5";
        capabilities = {
          tools = true;
          input = [ "text" "image" ];
          output = [ "text" ];
        };
        cost = {
          input = 1.00;
          output = 3.20;
        };
        limit = {
          context = 200000;
          output = 128000;
        };
      };
    };
  };
  ollama = {
    sdk = "@opencode/ai/providers/openai-compatible";
    displayName = "Ollama (local)";
    api.url = "http://localhost:11434/v1";
    models = {
      "gemma4:12b-it-qat" = {
        displayName = "Gemma 4 12b";
      };
      "gemma4:e2b" = {
        displayName = "Gemma 4 e2b";
      };
    };
  };
}
