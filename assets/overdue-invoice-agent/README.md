# Overdue Invoice Agent

An AI Finance Operations agent that automatically identifies overdue invoices by customer segment and payment behaviour using Order-to-Cash data. It prioritizes and triggers personalized, data-driven follow-ups to reduce days sales outstanding and improve cash flow.

## Overview

Uses A2A Protocol, LangGraph, LiteLLM, and SAP Cloud SDK.

## Structure

- `app/main.py` - A2A server entry
- `app/agent_executor.py` - Request handling
- `app/agent.py` - Agent logic
