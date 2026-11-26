###### Class bd.s (bd.s)
.class public final Lbd/s;
.super Ljava/lang/Object;


# direct methods
.method public static final a(Lbd/u;Lpc/a;Lic/c;)Ljava/lang/Object;
    .registers 7

    instance-of v0, p2, Lbd/q;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lbd/q;

    iget v1, v0, Lbd/q;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lbd/q;->d:I

    goto :goto_18

    :cond_13
    new-instance v0, Lbd/q;

    invoke-direct {v0, p2}, Lic/c;-><init>(Lgc/d;)V

    :goto_18
    iget-object p2, v0, Lbd/q;->c:Ljava/lang/Object;

    iget v1, v0, Lbd/q;->d:I

    const/4 v2, 0x1

    if-eqz v1, :cond_34

    if-ne v1, v2, :cond_2c

    iget-object p0, v0, Lbd/q;->b:Lkotlin/jvm/internal/m;

    move-object p1, p0

    check-cast p1, Lpc/a;

    :try_start_26
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_2a

    goto :goto_69

    :catchall_2a
    move-exception p0

    goto :goto_6f

    :cond_2c
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_34
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    invoke-interface {v0}, Lgc/d;->getContext()Lgc/f;

    move-result-object p2

    sget-object v1, Lzc/j1$a;->a:Lzc/j1$a;

    invoke-interface {p2, v1}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object p2

    if-ne p2, p0, :cond_73

    :try_start_43
    iput-object p0, v0, Lbd/q;->a:Lbd/u;

    move-object p2, p1

    check-cast p2, Lkotlin/jvm/internal/m;

    iput-object p2, v0, Lbd/q;->b:Lkotlin/jvm/internal/m;

    iput v2, v0, Lbd/q;->d:I

    new-instance p2, Lzc/i;

    invoke-static {v0}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object v0

    invoke-direct {p2, v2, v0}, Lzc/i;-><init>(ILgc/d;)V

    invoke-virtual {p2}, Lzc/i;->s()V

    new-instance v0, Lbd/r;

    invoke-direct {v0, p2}, Lbd/r;-><init>(Lzc/i;)V

    invoke-interface {p0, v0}, Lbd/x;->c(Lbd/r;)V

    invoke-virtual {p2}, Lzc/i;->r()Ljava/lang/Object;

    move-result-object p0
    :try_end_64
    .catchall {:try_start_43 .. :try_end_64} :catchall_2a

    sget-object p2, Lhc/a;->a:Lhc/a;

    if-ne p0, p2, :cond_69

    return-object p2

    :cond_69
    :goto_69
    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    sget-object p0, Lcc/r;->a:Lcc/r;

    return-object p0

    :goto_6f
    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    throw p0

    :cond_73
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "awaitClose() can only be invoked from the producer context"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
