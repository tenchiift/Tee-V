###### Class m6.a (m6.a)
.class public final Lm6/a;
.super Ljava/lang/Object;

# interfaces
.implements Lm6/h;


# virtual methods
.method public final a(Lm6/d;Lm6/e;)Lc7/z$a;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lm6/d;",
            "Lm6/e;",
            ")",
            "Lc7/z$a<",
            "Lm6/f;",
            ">;"
        }
    .end annotation

    new-instance v0, Lm6/g;

    invoke-direct {v0, p1, p2}, Lm6/g;-><init>(Lm6/d;Lm6/e;)V

    return-object v0
.end method

.method public final b()Lc7/z$a;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lc7/z$a<",
            "Lm6/f;",
            ">;"
        }
    .end annotation

    new-instance v0, Lm6/g;

    sget-object v1, Lm6/d;->n:Lm6/d;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lm6/g;-><init>(Lm6/d;Lm6/e;)V

    return-object v0
.end method
