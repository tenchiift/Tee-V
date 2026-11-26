###### Class m3.g (m3.g)
.class public final Lm3/g;
.super Ljava/lang/Object;


# direct methods
.method public static final a(Landroidx/lifecycle/k;Lic/c;)Ljava/lang/Object;
    .registers 7

    instance-of v0, p1, Lm3/e;

    if-eqz v0, :cond_13

    move-object v0, p1

    check-cast v0, Lm3/e;

    iget v1, v0, Lm3/e;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lm3/e;->d:I

    goto :goto_18

    :cond_13
    new-instance v0, Lm3/e;

    invoke-direct {v0, p1}, Lic/c;-><init>(Lgc/d;)V

    :goto_18
    iget-object p1, v0, Lm3/e;->c:Ljava/lang/Object;

    iget v1, v0, Lm3/e;->d:I

    const/4 v2, 0x1

    if-eqz v1, :cond_33

    if-ne v1, v2, :cond_2b

    iget-object p0, v0, Lm3/e;->b:Lkotlin/jvm/internal/a0;

    iget-object v0, v0, Lm3/e;->a:Landroidx/lifecycle/k;

    :try_start_25
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    goto :goto_71

    :catchall_29
    move-exception p1

    goto :goto_82

    :cond_2b
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_33
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/lifecycle/k;->b()Landroidx/lifecycle/k$b;

    move-result-object p1

    sget-object v1, Landroidx/lifecycle/k$b;->d:Landroidx/lifecycle/k$b;

    invoke-virtual {p1, v1}, Landroidx/lifecycle/k$b;->a(Landroidx/lifecycle/k$b;)Z

    move-result p1

    if-eqz p1, :cond_45

    sget-object p0, Lcc/r;->a:Lcc/r;

    return-object p0

    :cond_45
    new-instance p1, Lkotlin/jvm/internal/a0;

    invoke-direct {p1}, Lkotlin/jvm/internal/a0;-><init>()V

    :try_start_4a
    iput-object p0, v0, Lm3/e;->a:Landroidx/lifecycle/k;

    iput-object p1, v0, Lm3/e;->b:Lkotlin/jvm/internal/a0;

    iput v2, v0, Lm3/e;->d:I

    new-instance v1, Lzc/i;

    invoke-static {v0}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lzc/i;-><init>(ILgc/d;)V

    invoke-virtual {v1}, Lzc/i;->s()V

    new-instance v0, Lm3/f;

    invoke-direct {v0, v1}, Lm3/f;-><init>(Lzc/i;)V

    iput-object v0, p1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    invoke-virtual {p0, v0}, Landroidx/lifecycle/k;->a(Landroidx/lifecycle/q;)V

    invoke-virtual {v1}, Lzc/i;->r()Ljava/lang/Object;

    move-result-object v0
    :try_end_6a
    .catchall {:try_start_4a .. :try_end_6a} :catchall_7d

    sget-object v1, Lhc/a;->a:Lhc/a;

    if-ne v0, v1, :cond_6f

    return-object v1

    :cond_6f
    move-object v0, p0

    move-object p0, p1

    :goto_71
    iget-object p0, p0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p0, Landroidx/lifecycle/q;

    if-eqz p0, :cond_7a

    invoke-virtual {v0, p0}, Landroidx/lifecycle/k;->c(Landroidx/lifecycle/q;)V

    :cond_7a
    sget-object p0, Lcc/r;->a:Lcc/r;

    return-object p0

    :catchall_7d
    move-exception v0

    move-object v4, v0

    move-object v0, p0

    move-object p0, p1

    move-object p1, v4

    :goto_82
    iget-object p0, p0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p0, Landroidx/lifecycle/q;

    if-eqz p0, :cond_8b

    invoke-virtual {v0, p0}, Landroidx/lifecycle/k;->c(Landroidx/lifecycle/q;)V

    :cond_8b
    throw p1
.end method
