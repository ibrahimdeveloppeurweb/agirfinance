import glob

for f in glob.glob('*/src/main/resources/application.properties'):
    if 'gateway-service' in f or 'discovery-service' in f or 'config-server' in f:
        continue
    with open(f, 'r') as file:
        content = file.read()
    if 'server.port' not in content:
        with open(f, 'a') as file:
            file.write('\nserver.port=0\n')
        print(f"Added server.port=0 to {f}")
