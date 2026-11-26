###### Class ah.b2 (ah.b2)
.class public final synthetic Lah/b2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# virtual methods
.method public final run()V
    .registers 6

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/e2;->g()V

    sget-object v0, Lsc/d;->a:Lsc/d$a;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v1

    const/16 v3, 0xa

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lag/h0;->m(JJ)J

    move-result-wide v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lsc/d;->b:Lsc/a;

    invoke-virtual {v0, v1, v2}, Lsc/d;->v(J)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    new-instance v0, Lah/f2;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method
