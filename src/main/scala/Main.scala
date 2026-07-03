import zio._
import zio.http._

object Main extends ZIOAppDefault {
  val routes: Routes[Any, Response] =
    Routes(
      Method.GET / Root -> handler(Response.text("scala-zio-http (ZIO HTTP, port 8080)"))
    )

  override val run =
    Server.serve(routes).provide(Server.defaultWithPort(8080))
}
