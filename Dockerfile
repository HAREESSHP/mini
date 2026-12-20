FROM tomcat:9.0-jdk17-temurin

WORKDIR /app
COPY src/ /app/src/
COPY WebContent/ /app/WebContent/

RUN rm -rf /app/WebContent/WEB-INF/classes \
    && mkdir -p /app/WebContent/WEB-INF/classes \
    && javac --release 8 -encoding UTF-8 \
       -cp "/app/WebContent/WEB-INF/lib/*" \
       -d /app/WebContent/WEB-INF/classes \
       $(find /app/src -type f -name '*.java') \
    && rm -f /app/WebContent/WEB-INF/lib/servlet-api.jar \
              /app/WebContent/WEB-INF/lib/jsp-api.jar \
    && rm -rf /usr/local/tomcat/webapps/* \
    && mkdir -p /usr/local/tomcat/webapps/ROOT \
    && cp -R /app/WebContent/. /usr/local/tomcat/webapps/ROOT/

EXPOSE 10000
CMD ["sh", "-c", "sed -i \"s/port=\\\"8080\\\"/port=\\\"${PORT:-10000}\\\"/\" /usr/local/tomcat/conf/server.xml && exec /usr/local/tomcat/bin/catalina.sh run"]
