###### Class cc.l (cc.l)
.class public final Lcc/l;
.super Ljava/lang/Object;


# direct methods
.method public static final a(Ljava/lang/Object;)V
    .registers 2

    instance-of v0, p0, Lcc/k$a;

    if-nez v0, :cond_5

    return-void

    :cond_5
    check-cast p0, Lcc/k$a;

    iget-object p0, p0, Lcc/k$a;->a:Ljava/lang/Throwable;

    throw p0
.end method
