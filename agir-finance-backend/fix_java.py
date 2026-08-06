import os
import glob

for filepath in glob.glob('/Users/mac/Documents/GBAT-MICRO/agir-finance-backend/**/pom.xml', recursive=True):
    with open(filepath, 'r') as f:
        content = f.read()
    if '<java.version>21</java.version>' in content:
        content = content.replace('<java.version>21</java.version>', '<java.version>17</java.version>')
        with open(filepath, 'w') as f:
            f.write(content)
        print(f"Updated {filepath}")
