###### Class bd.p (bd.p)
.class public final Lbd/p;
.super Lbd/b;


# instance fields
.field public final k:Lbd/a;


# direct methods
.method public constructor <init>(ILbd/a;)V
    .registers 4

    invoke-direct {p0, p1}, Lbd/b;-><init>(I)V

    iput-object p2, p0, Lbd/p;->k:Lbd/a;

    sget-object v0, Lbd/a;->a:Lbd/a;

    if-eq p2, v0, :cond_1f

    const/4 p2, 0x1

    if-lt p1, p2, :cond_d

    return-void

    :cond_d
    const-string p2, "Buffered channel capacity must be at least 1, but "

    const-string v0, " was specified"

    invoke-static {p1, p2, v0}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_1f
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "This implementation does not support suspension for senders, use "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class p2, Lbd/b;

    invoke-static {p2}, Lkotlin/jvm/internal/b0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object p2

    invoke-virtual {p2}, Lkotlin/jvm/internal/e;->c()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " instead"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method


# virtual methods
.method public final K(Ljava/lang/Object;Z)Ljava/lang/Object;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;Z)",
            "Ljava/lang/Object;"
        }
    .end annotation

    iget-object p2, p0, Lbd/p;->k:Lbd/a;

    sget-object v0, Lbd/a;->c:Lbd/a;

    if-ne p2, v0, :cond_16

    invoke-super {p0, p1}, Lbd/b;->e(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of p2, p1, Lbd/k$b;

    if-eqz p2, :cond_15

    instance-of p2, p1, Lbd/k$a;

    if-eqz p2, :cond_13

    goto :goto_15

    :cond_13
    sget-object p1, Lcc/r;->a:Lcc/r;

    :cond_15
    :goto_15
    return-object p1

    :cond_16
    sget-object v6, Lbd/f;->d:Led/z;

    sget-object p2, Lbd/b;->f:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p2, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lbd/l;

    :cond_20
    :goto_20
    sget-object v0, Lbd/b;->b:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    move-result-wide v0

    const-wide v2, 0xfffffffffffffffL

    and-long v4, v0, v2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lbd/b;->w(JZ)Z

    move-result v7

    sget v8, Lbd/f;->b:I

    int-to-long v9, v8

    div-long v0, v4, v9

    rem-long v2, v4, v9

    long-to-int v2, v2

    iget-wide v11, p2, Led/x;->c:J

    cmp-long v3, v11, v0

    if-eqz v3, :cond_56

    invoke-static {p0, v0, v1, p2}, Lbd/b;->d(Lbd/b;JLbd/l;)Lbd/l;

    move-result-object v0

    if-nez v0, :cond_52

    if-eqz v7, :cond_20

    invoke-virtual {p0}, Lbd/b;->t()Ljava/lang/Throwable;

    move-result-object p1

    new-instance p2, Lbd/k$a;

    invoke-direct {p2, p1}, Lbd/k$a;-><init>(Ljava/lang/Throwable;)V

    return-object p2

    :cond_52
    move-object v1, v0

    move-object v3, p1

    move-object v0, p0

    goto :goto_59

    :cond_56
    move-object v1, p2

    move-object v0, p0

    move-object v3, p1

    :goto_59
    invoke-static/range {v0 .. v7}, Lbd/b;->i(Lbd/b;Lbd/l;ILjava/lang/Object;JLjava/lang/Object;Z)I

    move-result p1

    move-object p2, v1

    if-eqz p1, :cond_c1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_be

    const/4 v1, 0x2

    if-eq p1, v1, :cond_94

    const/4 v1, 0x3

    if-eq p1, v1, :cond_8c

    const/4 v1, 0x4

    if-eq p1, v1, :cond_75

    const/4 v1, 0x5

    if-eq p1, v1, :cond_70

    goto :goto_73

    :cond_70
    invoke-virtual {p2}, Led/d;->b()V

    :goto_73
    move-object p1, v3

    goto :goto_20

    :cond_75
    sget-object p1, Lbd/b;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v1

    cmp-long p1, v4, v1

    if-gez p1, :cond_82

    invoke-virtual {p2}, Led/d;->b()V

    :cond_82
    invoke-virtual {p0}, Lbd/b;->t()Ljava/lang/Throwable;

    move-result-object p1

    new-instance p2, Lbd/k$a;

    invoke-direct {p2, p1}, Lbd/k$a;-><init>(Ljava/lang/Throwable;)V

    return-object p2

    :cond_8c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "unexpected"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_94
    if-eqz v7, :cond_a3

    invoke-virtual {p2}, Led/x;->i()V

    invoke-virtual {p0}, Lbd/b;->t()Ljava/lang/Throwable;

    move-result-object p1

    new-instance p2, Lbd/k$a;

    invoke-direct {p2, p1}, Lbd/k$a;-><init>(Ljava/lang/Throwable;)V

    return-object p2

    :cond_a3
    instance-of p1, v6, Lzc/k2;

    if-eqz p1, :cond_aa

    check-cast v6, Lzc/k2;

    goto :goto_ab

    :cond_aa
    const/4 v6, 0x0

    :goto_ab
    if-eqz v6, :cond_b2

    add-int p1, v2, v8

    invoke-interface {v6, p2, p1}, Lzc/k2;->b(Led/x;I)V

    :cond_b2
    iget-wide p1, p2, Led/x;->c:J

    mul-long p1, p1, v9

    int-to-long v1, v2

    add-long/2addr p1, v1

    invoke-virtual {p0, p1, p2}, Lbd/b;->o(J)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_be
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_c1
    invoke-virtual {p2}, Led/d;->b()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

.method public final b(Lgc/d;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    const/4 p1, 0x1

    invoke-virtual {p0, p2, p1}, Lbd/p;->K(Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object p1

    instance-of p1, p1, Lbd/k$a;

    if-nez p1, :cond_c

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_c
    invoke-virtual {p0}, Lbd/b;->t()Ljava/lang/Throwable;

    move-result-object p1

    throw p1
.end method

.method public final e(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lbd/p;->K(Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final y()Z
    .registers 3

    iget-object v0, p0, Lbd/p;->k:Lbd/a;

    sget-object v1, Lbd/a;->b:Lbd/a;

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method
