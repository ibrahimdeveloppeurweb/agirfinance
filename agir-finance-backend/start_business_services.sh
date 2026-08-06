#!/bin/bash
echo "Starting ALL 16 AGIR Finance microservices..."

mkdir -p logs

SERVICES=(
  "discovery-service"
  "config-server"
  "gateway-service"
  "compte-service"
  "kyc-service"
  "mobilemoney-service"
  "notification-service"
  "virement-service"
  "tarification-service"
  "credit-service"
  "communaute-service"
  "groupe-service"
  "contrat-service"
  "franchise-service"
  "carte-service"
  "dashboard-service"
)

for SERVICE in "${SERVICES[@]}"
do
  echo "Starting $SERVICE..."
  nohup java -jar $SERVICE/target/$SERVICE-0.0.1-SNAPSHOT.jar > logs/$SERVICE.log 2>&1 &
  echo $! > logs/$SERVICE.pid
  
  if [ "$SERVICE" == "config-server" ]; then
    echo "Waiting 25s for config-server to boot..."
    sleep 25
  elif [ "$SERVICE" == "discovery-service" ]; then
    echo "Waiting 5s for discovery-service to boot..."
    sleep 5
  else
    sleep 4
  fi
done

echo "All 16 services have been launched in the background!"
echo "Check the /logs directory for individual service logs."
