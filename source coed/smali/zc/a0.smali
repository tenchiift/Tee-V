###### Class zc.a0 (zc.a0)
.class public final Lzc/a0;
.super Ljava/lang/Object;


# direct methods
.method public static final a(Lgc/f;Ljava/lang/Throwable;)V
    .registers 5

    :try_start_0
    sget-object v0, Lzc/z$a;->a:Lzc/z$a;

    invoke-interface {p0, v0}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v0

    check-cast v0, Lzc/z;

    if-eqz v0, :cond_10

    invoke-interface {v0, p0, p1}, Lzc/z;->handleException(Lgc/f;Ljava/lang/Throwable;)V
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    return-void

    :catchall_e
    move-exception v0

    goto :goto_14

    :cond_10
    invoke-static {p0, p1}, Landroidx/lifecycle/s;->k(Lgc/f;Ljava/lang/Throwable;)V

    return-void

    :goto_14
    if-ne p1, v0, :cond_17

    goto :goto_22

    :cond_17
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Exception while trying to handle coroutine exception"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {v1, p1}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    move-object p1, v1

    :goto_22
    invoke-static {p0, p1}, Landroidx/lifecycle/s;->k(Lgc/f;Ljava/lang/Throwable;)V

    return-void
.end method
