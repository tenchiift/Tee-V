###### Class yb.a (yb.a)
.class public final Lyb/a;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/p;


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    check-cast p1, Lzb/e;

    check-cast p2, Lac/a;

    iget-boolean v0, p1, Lzb/e;->a:Z

    if-eqz v0, :cond_e

    const/high16 p1, -0x1000000

    invoke-virtual {p2, p1}, Lac/a;->a(I)V

    goto :goto_1e

    :cond_e
    iget-object p1, p1, Lzb/e;->e:Lzb/f;

    iget-object p1, p1, Lzb/f;->a:Lzb/g;

    sget-object v0, Lzb/g;->e:Lzb/g;

    const/4 v1, -0x1

    if-eq p1, v0, :cond_1b

    invoke-virtual {p2, v1}, Lac/a;->a(I)V

    goto :goto_1e

    :cond_1b
    invoke-virtual {p2, v1}, Lac/a;->a(I)V

    :goto_1e
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
