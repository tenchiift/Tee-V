###### Class cc.s (cc.s)
.class public final Lcc/s;
.super Ljava/lang/Object;

# interfaces
.implements Lcc/e;
.implements Ljava/io/Serializable;


# instance fields
.field public a:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "+TT;>;"
        }
    .end annotation
.end field

.field public b:Ljava/lang/Object;


# virtual methods
.method public final getValue()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Lcc/s;->b:Ljava/lang/Object;

    sget-object v1, Lcc/q;->a:Lcc/q;

    if-ne v0, v1, :cond_11

    iget-object v0, p0, Lcc/s;->a:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcc/s;->b:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-object v0, p0, Lcc/s;->a:Lpc/a;

    :cond_11
    iget-object v0, p0, Lcc/s;->b:Ljava/lang/Object;

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcc/s;->b:Ljava/lang/Object;

    sget-object v1, Lcc/q;->a:Lcc/q;

    if-eq v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    if-eqz v0, :cond_14

    invoke-virtual {p0}, Lcc/s;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_14
    const-string v0, "Lazy value not initialized yet."

    return-object v0
.end method
