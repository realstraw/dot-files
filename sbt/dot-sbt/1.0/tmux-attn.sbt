// Flag this tmux window in the status line (see ~/bin/tmux-agent-attn) when an
// sbt command runs TMUX_ATTN_SECONDS+ (default 15) and you're looking elsewhere.
// Each command typed at the sbt prompt is one evaluation: initial() .. afterAllCompleted().
Global / progressReports += {
  val thresholdMs = sys.env.get("TMUX_ATTN_SECONDS")
    .flatMap(s => scala.util.Try(s.toLong).toOption).getOrElse(15L) * 1000
  val script = new java.io.File(sys.props("user.home"), "bin/tmux-agent-attn")
  TaskProgress(new ExecuteProgress[Task] {
    @volatile private var start = System.currentTimeMillis()
    def initial(): Unit = start = System.currentTimeMillis()
    def afterRegistered(task: Task[_], allDeps: Iterable[Task[_]], pendingDeps: Iterable[Task[_]]): Unit = ()
    def afterReady(task: Task[_]): Unit = ()
    def beforeWork(task: Task[_]): Unit = ()
    def afterWork[A](task: Task[A], result: Either[Task[A], Result[A]]): Unit = ()
    def afterCompleted[A](task: Task[A], result: Result[A]): Unit = ()
    def afterAllCompleted(results: sbt.internal.util.RMap[Task, Result]): Unit =
      if (sys.env.contains("TMUX_PANE") && script.canExecute &&
          System.currentTimeMillis() - start >= thresholdMs)
        scala.util.Try {
          new ProcessBuilder(script.getPath)
            .redirectInput(new java.io.File("/dev/null")) // script reads hook JSON from stdin
            .redirectOutput(ProcessBuilder.Redirect.DISCARD)
            .redirectError(ProcessBuilder.Redirect.DISCARD)
            .start()
        }
    def stop(): Unit = ()
  })
}

// sbt reads progressReports at evaluation time, which lintUnused can't see.
Global / excludeLintKeys += progressReports
