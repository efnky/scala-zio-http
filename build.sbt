ThisBuild / scalaVersion := "2.13.16"

lazy val root = (project in file("."))
  .settings(
    name := "scala-zio-http",
    version := "1.0.0",
    libraryDependencies += "dev.zio" %% "zio-http" % "3.0.1"
  )
