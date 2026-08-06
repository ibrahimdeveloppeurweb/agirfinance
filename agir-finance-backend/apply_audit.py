import os
import re

root_dir = "/Users/mac/Documents/GBAT-MICRO/agir-finance-backend"

# 1. Update pom.xml files
def update_poms():
    for root, dirs, files in os.walk(root_dir):
        for name in files:
            if name == "pom.xml" and "common-lib" not in root and root != root_dir:
                filepath = os.path.join(root, name)
                with open(filepath, 'r') as f:
                    content = f.read()
                
                # Check if it's a business service
                if "spring-cloud-starter-netflix-eureka-client" in content and "common-lib" not in content:
                    print(f"Adding common-lib to {filepath}")
                    replacement = """		<dependency>
			<groupId>org.springframework.cloud</groupId>
			<artifactId>spring-cloud-starter-netflix-eureka-client</artifactId>
		</dependency>

		<dependency>
			<groupId>com.agirfinance</groupId>
			<artifactId>common-lib</artifactId>
			<version>0.0.1-SNAPSHOT</version>
		</dependency>"""
                    content = content.replace("<dependency>\n\t\t\t<groupId>org.springframework.cloud</groupId>\n\t\t\t<artifactId>spring-cloud-starter-netflix-eureka-client</artifactId>\n\t\t</dependency>", replacement)
                    content = content.replace("<dependency>\n            <groupId>org.springframework.cloud</groupId>\n            <artifactId>spring-cloud-starter-netflix-eureka-client</artifactId>\n        </dependency>", replacement.replace("\t", "    "))
                    
                    with open(filepath, 'w') as f:
                        f.write(content)

# 2. Update entities
def update_entities():
    for root, dirs, files in os.walk(root_dir):
        if "src/main/java" in root and "/domain" in root:
            for name in files:
                if name.endswith(".java"):
                    filepath = os.path.join(root, name)
                    with open(filepath, 'r') as f:
                        content = f.read()

                    if "@Entity" in content and "extends AuditableEntity" not in content:
                        print(f"Modifying {filepath}")
                        # Add import
                        if "import com.agirfinance.common_lib.audit.AuditableEntity;" not in content:
                            content = content.replace("import jakarta.persistence.*;", "import jakarta.persistence.*;\nimport com.agirfinance.common_lib.audit.AuditableEntity;")
                        
                        # Add extends
                        class_match = re.search(r'public class (\w+)\s*\{', content)
                        if class_match:
                            class_name = class_match.group(1)
                            content = re.sub(r'public class ' + class_name + r'\s*\{', f'public class {class_name} extends AuditableEntity {{', content)
                            
                            # Remove @CreationTimestamp block
                            content = re.sub(r'\s*@CreationTimestamp\s*@Column\([^)]+\)\s*private\s+LocalDateTime\s+\w+;', '', content)
                            # Sometimes @Column is missing or different format
                            content = re.sub(r'\s*@CreationTimestamp\s*private\s+LocalDateTime\s+\w+;', '', content)
                            
                            # Remove @UpdateTimestamp block
                            content = re.sub(r'\s*@UpdateTimestamp\s*@Column\([^)]+\)\s*private\s+LocalDateTime\s+\w+;', '', content)
                            content = re.sub(r'\s*@UpdateTimestamp\s*private\s+LocalDateTime\s+\w+;', '', content)

                            with open(filepath, 'w') as f:
                                f.write(content)

if __name__ == "__main__":
    update_poms()
    update_entities()
