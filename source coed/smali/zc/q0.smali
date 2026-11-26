###### Class zc.q0 (zc.q0)
.class public final Lzc/q0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Executor;


# instance fields
.field public final a:Lzc/y;


# direct methods
.method public constructor <init>(Lzc/y;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lzc/q0;->a:Lzc/y;

    return-void
.end method


# virtual methods
.method public final execute(Ljava/lang/Runnable;)V
    .registers 4

    iget-object v0, p0, Lzc/q0;->a:Lzc/y;

    invoke-virtual {v0}, Lzc/y;->R()Z

    move-result v1

    if-eqz v1, :cond_e

    sget-object v1, Lgc/g;->a:Lgc/g;

    invoke-virtual {v0, v1, p1}, Lzc/y;->P(Lgc/f;Ljava/lang/Runnable;)V

    return-void

    :cond_e
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lzc/q0;->a:Lzc/y;

    invoke-virtual {v0}, Lzc/y;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
