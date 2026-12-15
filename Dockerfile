FROM python:3.11-slim
WORKDIR /app
# Official MCP Registry ownership verification (see server.json "name")
LABEL io.modelcontextprotocol.server.name="io.github.MapleSuLeader/materials-mcp"
RUN pip install --no-cache-dir "mcp>=2.0" fastapi uvicorn
COPY server.py requirements.txt ./
EXPOSE 8000
# stdio 为默认（Glama/客户端直接 command 启动）；--http 供托管模式
CMD ["python", "server.py"]
