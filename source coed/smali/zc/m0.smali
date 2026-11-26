###### Class zc.m0 (zc.m0)
.class public final Lzc/m0;
.super Ljava/lang/Object;


# direct methods
.method public static final a(JLic/c;)Ljava/lang/Object;
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_9

    sget-object p0, Lcc/r;->a:Lcc/r;

    return-object p0

    :cond_9
    new-instance v0, Lzc/i;

    invoke-static {p2}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object p2

    const/4 v1, 0x1

    invoke-direct {v0, v1, p2}, Lzc/i;-><init>(ILgc/d;)V

    invoke-virtual {v0}, Lzc/i;->s()V

    const-wide v1, 0x7fffffffffffffffL

    cmp-long p2, p0, v1

    if-gez p2, :cond_28

    iget-object p2, v0, Lzc/i;->e:Lgc/f;

    invoke-static {p2}, Lzc/m0;->b(Lgc/f;)Lzc/l0;

    move-result-object p2

    invoke-interface {p2, p0, p1, v0}, Lzc/l0;->D(JLzc/i;)V

    :cond_28
    invoke-virtual {v0}, Lzc/i;->r()Ljava/lang/Object;

    move-result-object p0

    sget-object p1, Lhc/a;->a:Lhc/a;

    if-ne p0, p1, :cond_31

    return-object p0

    :cond_31
    sget-object p0, Lcc/r;->a:Lcc/r;

    return-object p0
.end method

.method public static final b(Lgc/f;)Lzc/l0;
    .registers 2

    sget-object v0, Lgc/e$a;->a:Lgc/e$a;

    invoke-interface {p0, v0}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object p0

    instance-of v0, p0, Lzc/l0;

    if-eqz v0, :cond_d

    check-cast p0, Lzc/l0;

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    if-nez p0, :cond_12

    sget-object p0, Lzc/i0;->a:Lzc/l0;

    :cond_12
    return-object p0
.end method

.method public static final c(J)J
    .registers 6

    sget v0, Lyc/b;->d:I

    const/4 v0, 0x1

    const-wide/16 v1, 0x0

    cmp-long v3, p0, v1

    if-lez v3, :cond_b

    const/4 v3, 0x1

    goto :goto_c

    :cond_b
    const/4 v3, 0x0

    :goto_c
    if-ne v3, v0, :cond_2e

    const-wide/32 v1, 0xf423f

    sget-object v3, Lyc/d;->b:Lyc/d;

    invoke-static {v1, v2, v3}, Landroidx/appcompat/widget/i;->s(JLyc/d;)J

    move-result-wide v1

    invoke-static {p0, p1, v1, v2}, Lyc/b;->e(JJ)J

    move-result-wide p0

    long-to-int v1, p0

    and-int/2addr v1, v0

    if-ne v1, v0, :cond_27

    invoke-static {p0, p1}, Lyc/b;->d(J)Z

    move-result v1

    if-nez v1, :cond_27

    shr-long/2addr p0, v0

    return-wide p0

    :cond_27
    sget-object v0, Lyc/d;->c:Lyc/d;

    invoke-static {p0, p1, v0}, Lyc/b;->g(JLyc/d;)J

    move-result-wide p0

    return-wide p0

    :cond_2e
    if-nez v3, :cond_31

    return-wide v1

    :cond_31
    new-instance p0, Lcc/h;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0
.end method
