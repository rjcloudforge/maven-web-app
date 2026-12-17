FROM tomcat:latest
LABEL MAINTAINER Rajasekhar.Miriyala <miriyala7252@gmail.com>
LABEL organization="RJCloud Forge Technologies"
EXPOSE 8080
COPY target/maven-web-app.war /usr/local/tomcat/webapps/maven-web-app.war
