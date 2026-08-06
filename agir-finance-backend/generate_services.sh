#!/bin/bash

# Base URL for Spring Initializr
URL="https://start.spring.io/starter.zip"
BOOT_VERSION="4.0.0"
JAVA_VERSION="21"
GROUP="com.agirfinance"

# Base dependencies for the 13 business microservices
BASE_DEPS="web,data-jpa,postgresql,flyway,validation,amqp,cloud-eureka,cloud-config-client,actuator,lombok,devtools"

function generate_service {
    SERVICE_NAME=$1
    EXTRA_DEPS=$2
    if [ -z "$EXTRA_DEPS" ]; then
        DEPS=$BASE_DEPS
    else
        DEPS="${BASE_DEPS},${EXTRA_DEPS}"
    fi

    echo "Generating ${SERVICE_NAME} with dependencies: ${DEPS}"
    curl -s -G "$URL" \
        -d type=maven-project \
        -d language=java \
        -d bootVersion=$BOOT_VERSION \
        -d baseDir=$SERVICE_NAME \
        -d groupId=$GROUP \
        -d artifactId=$SERVICE_NAME \
        -d name=$SERVICE_NAME \
        -d javaVersion=$JAVA_VERSION \
        -d dependencies=$DEPS \
        -o ${SERVICE_NAME}.zip

    unzip -q ${SERVICE_NAME}.zip
    rm ${SERVICE_NAME}.zip
    rm -rf ${SERVICE_NAME}/.mvn ${SERVICE_NAME}/mvnw ${SERVICE_NAME}/mvnw.cmd ${SERVICE_NAME}/HELP.md
}

function generate_infra {
    SERVICE_NAME=$1
    DEPS=$2
    
    echo "Generating INFRA ${SERVICE_NAME} with dependencies: ${DEPS}"
    curl -s -G "$URL" \
        -d type=maven-project \
        -d language=java \
        -d bootVersion=$BOOT_VERSION \
        -d baseDir=$SERVICE_NAME \
        -d groupId=$GROUP \
        -d artifactId=$SERVICE_NAME \
        -d name=$SERVICE_NAME \
        -d javaVersion=$JAVA_VERSION \
        -d dependencies=$DEPS \
        -o ${SERVICE_NAME}.zip

    unzip -q ${SERVICE_NAME}.zip
    rm ${SERVICE_NAME}.zip
    rm -rf ${SERVICE_NAME}/.mvn ${SERVICE_NAME}/mvnw ${SERVICE_NAME}/mvnw.cmd ${SERVICE_NAME}/HELP.md
}

# 1. INFRASTRUCTURE SERVICES
generate_infra "discovery-service" "cloud-eureka-server,actuator,lombok"
generate_infra "config-server" "cloud-config-server,cloud-eureka,actuator,lombok"
generate_infra "gateway-service" "cloud-gateway,cloud-eureka,data-redis-reactive,security,oauth2-resource-server,actuator,lombok"

# 2. BUSINESS SERVICES (Phase 1)
generate_service "compte-service" "security,oauth2-resource-server"
generate_service "kyc-service" "webflux"
generate_service "mobilemoney-service" "webflux,cloud-resilience4j"
generate_service "notification-service" ""

# 3. BUSINESS SERVICES (Phase 2)
generate_service "dashboard-service" "cache,data-redis"
generate_service "virement-service" ""
generate_service "tarification-service" ""

# 4. BUSINESS SERVICES (Phase 3)
generate_service "credit-service" ""
generate_service "communaute-service" ""
generate_service "groupe-service" ""
generate_service "contrat-service" ""

# 5. BUSINESS SERVICES (Phase 4)
generate_service "franchise-service" ""
generate_service "carte-service" ""

echo "All services generated successfully."
