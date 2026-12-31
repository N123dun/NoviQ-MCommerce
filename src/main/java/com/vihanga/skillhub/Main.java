package com.vihanga.skillhub;

import org.apache.catalina.Context;
import org.apache.catalina.LifecycleException;
import org.apache.catalina.startup.Tomcat;

import java.io.File;

/**
 * Embedded Tomcat Main class to run the webapp locally.
 */
public class Main {

    private static final int SERVER_PORT = 8080;
    private static final String CONTEXT_PATH = "/SkillHub";

    public static void main(String[] args) {
        try {
            Tomcat tomcat = new Tomcat();
            tomcat.setPort(SERVER_PORT);

            // Prevent Tomcat from creating a connector twice in some environments
            tomcat.getConnector();

            // Set webapp directory (HTML, CSS, JS, JSP files)
            String webappDirLocation = "src/main/webapp/";
            File webappDir = new File(webappDirLocation);
            if (!webappDir.exists()) {
                System.err.println("Webapp directory not found: " + webappDir.getAbsolutePath());
            }

            Context context = tomcat.addWebapp(CONTEXT_PATH, webappDir.getAbsolutePath());

            // Enable default servlet for static content
            Tomcat.addDefaultMimeTypeMappings(context);

            tomcat.start();

            System.out.println("================================================");
            System.out.println("Embedded Tomcat Started Successfully!");
            System.out.println("Web App URL: http://localhost:" + SERVER_PORT + CONTEXT_PATH);
            System.out.println("Index: http://localhost:" + SERVER_PORT + CONTEXT_PATH + "/index.jsp");
            System.out.println("================================================");

            tomcat.getServer().await();

        } catch (LifecycleException e) {
            System.err.println("❌ Tomcat Failed: " + e.getMessage());
            throw new RuntimeException("Tomcat Server Start Failed", e);
        }
    }
}

