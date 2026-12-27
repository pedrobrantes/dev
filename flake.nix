{
  description = "Personal development templates using Devenv";

  outputs = { self }: {
    templates = {
      base = {
        path = ./env/templates/base;
        description = "Minimal agent-ready environment with security git-hooks";
      };
      oss-launch = {
        path = ./env/templates/oss-launch;
        description = "Language-agnostic OSS launch pack (governance, strict-CSP headers, dual-host CI, checklist)";
      };
      python = {
        path = ./env/templates/python;
        description = "Python development environment";
      };
      data = {
        path = ./env/templates/data;
        description = "Data Analytics, Engineering & Science environment (Python, DuckDB, SQLFluff, contracts)";
      };
      science = {
        path = ./env/templates/science;
        description = "Computational Science environment for Bio, Chemistry & Physics (Python, uv, native libs, FAIR)";
      };
      hardware = {
        path = ./env/templates/hardware;
        description = "Physical Engineering & Hardware environment (CAD/BIM, EDA/PCB, Firmware, Sim-to-Real, BOM)";
      };
      agentic = {
        path = ./env/templates/agentic;
        description = "AI Agents, MCP, and LLM apps environment (Python, uv, evals)";
      };
      typescript = {
        path = ./env/templates/typescript;
        description = "TypeScript development environment (Node/Bun, Biome, Vitest)";
      };
      infra = {
        path = ./env/templates/infra;
        description = "Infrastructure as Code & DevOps environment (OpenTofu, ShellCheck, Hadolint, SOPS)";
      };
      rust = {
        path = ./env/templates/rust;
        description = "Rust development environment";
      };
      blood = {
        path = ./env/templates/blood;
        description = "Blood development environment (blood-nix overlay, clang, lld)";
      };
      node = {
        path = ./env/templates/node;
        description = "Node.js development environment";
      };
      go = {
        path = ./env/templates/go;
        description = "Go development environment";
      };
      android = {
        path = ./env/templates/android;
        description = "Android development environment";
      };
      c = {
        path = ./env/templates/c;
        description = "C development environment";
      };
      postgres = {
        path = ./env/templates/postgres;
        description = "PostgreSQL development environment";
      };
      r = {
        path = ./env/templates/r;
        description = "R development environment";
      };
      javascript = {
        path = ./env/templates/javascript;
        description = "JavaScript development environment";
      };
    };
  };
}
