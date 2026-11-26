###### Class vd.d (vd.d)
.class public final Lvd/d;
.super Ljava/lang/Object;

# interfaces
.implements Lvd/g0;


# virtual methods
.method public final close()V
    .registers 1

    return-void
.end method

.method public final flush()V
    .registers 1

    return-void
.end method

.method public final timeout()Lvd/j0;
    .registers 2

    sget-object v0, Lvd/j0;->NONE:Lvd/j0;

    return-object v0
.end method

.method public final write(Lvd/e;J)V
    .registers 4

    invoke-virtual {p1, p2, p3}, Lvd/e;->skip(J)V

    return-void
.end method
