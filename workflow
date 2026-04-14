name: Run Juice Shop

on:
  push:
    branches:
      - main
  workflow_dispatch:

jobs:
  run-juice-shop:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Start Juice Shop container
        run: |
          echo "starting Juice Shop..."
          docker run -d -p 3000:3000 bkimminich/juice

      - name: Wait for container to boot
        run: sleep 15

      - name: Check running containers
        run: docker ps


