# Backend To Do List
## Getting Started
```shell
just spring
#or
./mvnw -DskipTests spring-boot:run
```
## Building For Production
```shell
just build
#or
./mvnw -DskipTests clean package
```
## Linting and testing
```shell
just lint
#or
./mvnw checkstyle:check pmd:check

just test
#or
./mvnw test

#lint+test
just ci
```
## Check dependencies
Dump compile dependencies to dependencies.txt
```shell
just dependencies
#or
./mvnw dependency:tree -Dscope=compile > dependencies.txt
```
Dump dependencies updates to updates.txt
```shell
just updates
#or
./mvnw versions:display-dependency-updates > updates.txt
```