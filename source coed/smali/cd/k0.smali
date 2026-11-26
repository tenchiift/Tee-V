###### Class cd.k0 (cd.k0)
.class public Lcd/k0;
.super Ldd/b;

# interfaces
.implements Lcd/f0;
.implements Lcd/d;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ldd/b<",
        "Lcd/n0;",
        ">;",
        "Lcd/f0<",
        "TT;>;",
        "Lcd/d;"
    }
.end annotation


# instance fields
.field public final d:I

.field public final e:I

.field public final f:Lbd/a;

.field public g:[Ljava/lang/Object;

.field public h:J

.field public i:J

.field public j:I

.field public k:I


# direct methods
.method public constructor <init>(IILbd/a;)V
    .registers 4

    invoke-direct {p0}, Ldd/b;-><init>()V

    iput p1, p0, Lcd/k0;->d:I

    iput p2, p0, Lcd/k0;->e:I

    iput-object p3, p0, Lcd/k0;->f:Lbd/a;

    return-void
.end method

.method public static i(Lcd/k0;Lcd/e;Lgc/d;)V
    .registers 11

    instance-of v0, p2, Lcd/l0;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lcd/l0;

    iget v1, v0, Lcd/l0;->g:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/l0;->g:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/l0;

    invoke-direct {v0, p0, p2}, Lcd/l0;-><init>(Lcd/k0;Lgc/d;)V

    :goto_18
    iget-object p2, v0, Lcd/l0;->e:Ljava/lang/Object;

    iget v1, v0, Lcd/l0;->g:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    sget-object v5, Lhc/a;->a:Lhc/a;

    if-eqz v1, :cond_5d

    if-eq v1, v4, :cond_4d

    if-eq v1, v3, :cond_40

    if-ne v1, v2, :cond_38

    iget-object p0, v0, Lcd/l0;->d:Lzc/j1;

    iget-object p1, v0, Lcd/l0;->c:Lcd/n0;

    iget-object v1, v0, Lcd/l0;->b:Lcd/e;

    iget-object v4, v0, Lcd/l0;->a:Lcd/k0;

    :goto_31
    :try_start_31
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_35

    goto :goto_49

    :catchall_35
    move-exception p0

    goto/16 :goto_cc

    :cond_38
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_40
    iget-object p0, v0, Lcd/l0;->d:Lzc/j1;

    iget-object p1, v0, Lcd/l0;->c:Lcd/n0;

    iget-object v1, v0, Lcd/l0;->b:Lcd/e;

    iget-object v4, v0, Lcd/l0;->a:Lcd/k0;

    goto :goto_31

    :goto_49
    move-object p2, v1

    move-object v1, p0

    move-object p0, v4

    goto :goto_90

    :cond_4d
    iget-object p1, v0, Lcd/l0;->c:Lcd/n0;

    iget-object p0, v0, Lcd/l0;->b:Lcd/e;

    iget-object v1, v0, Lcd/l0;->a:Lcd/k0;

    :try_start_53
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_56
    .catchall {:try_start_53 .. :try_end_56} :catchall_59

    move-object p2, p0

    move-object p0, v1

    goto :goto_84

    :catchall_59
    move-exception p0

    move-object v4, v1

    goto/16 :goto_cc

    :cond_5d
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    invoke-virtual {p0}, Ldd/b;->a()Ldd/d;

    move-result-object p2

    check-cast p2, Lcd/n0;

    :try_start_66
    instance-of v1, p1, Lcd/w0;

    if-eqz v1, :cond_81

    move-object v1, p1

    check-cast v1, Lcd/w0;

    iput-object p0, v0, Lcd/l0;->a:Lcd/k0;

    iput-object p1, v0, Lcd/l0;->b:Lcd/e;

    iput-object p2, v0, Lcd/l0;->c:Lcd/n0;

    iput v4, v0, Lcd/l0;->g:I

    invoke-virtual {v1, v0}, Lcd/w0;->a(Lic/c;)Ljava/lang/Object;

    move-result-object v1
    :try_end_79
    .catchall {:try_start_66 .. :try_end_79} :catchall_7c

    if-ne v1, v5, :cond_81

    goto :goto_cb

    :catchall_7c
    move-exception p1

    move-object v4, p0

    move-object p0, p1

    move-object p1, p2

    goto :goto_cc

    :cond_81
    move-object v7, p2

    move-object p2, p1

    move-object p1, v7

    :goto_84
    :try_start_84
    invoke-interface {v0}, Lgc/d;->getContext()Lgc/f;

    move-result-object v1

    sget-object v4, Lzc/j1$a;->a:Lzc/j1$a;

    invoke-interface {v1, v4}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v1

    check-cast v1, Lzc/j1;

    :cond_90
    :goto_90
    invoke-virtual {p0, p1}, Lcd/k0;->q(Lcd/n0;)Ljava/lang/Object;

    move-result-object v4

    sget-object v6, Lcd/m0;->a:Led/z;

    if-ne v4, v6, :cond_ad

    iput-object p0, v0, Lcd/l0;->a:Lcd/k0;

    iput-object p2, v0, Lcd/l0;->b:Lcd/e;

    iput-object p1, v0, Lcd/l0;->c:Lcd/n0;

    iput-object v1, v0, Lcd/l0;->d:Lzc/j1;

    iput v3, v0, Lcd/l0;->g:I

    invoke-virtual {p0, p1, v0}, Lcd/k0;->g(Lcd/n0;Lcd/l0;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v5, :cond_90

    goto :goto_cb

    :catchall_a9
    move-exception p2

    move-object v4, p0

    move-object p0, p2

    goto :goto_cc

    :cond_ad
    if-eqz v1, :cond_bb

    invoke-interface {v1}, Lzc/j1;->isActive()Z

    move-result v6

    if-eqz v6, :cond_b6

    goto :goto_bb

    :cond_b6
    invoke-interface {v1}, Lzc/j1;->q()Ljava/util/concurrent/CancellationException;

    move-result-object p2

    throw p2

    :cond_bb
    :goto_bb
    iput-object p0, v0, Lcd/l0;->a:Lcd/k0;

    iput-object p2, v0, Lcd/l0;->b:Lcd/e;

    iput-object p1, v0, Lcd/l0;->c:Lcd/n0;

    iput-object v1, v0, Lcd/l0;->d:Lzc/j1;

    iput v2, v0, Lcd/l0;->g:I

    invoke-interface {p2, v4, v0}, Lcd/e;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object v4
    :try_end_c9
    .catchall {:try_start_84 .. :try_end_c9} :catchall_a9

    if-ne v4, v5, :cond_90

    :goto_cb
    return-void

    :goto_cc
    invoke-virtual {v4, p1}, Ldd/b;->e(Ldd/d;)V

    throw p0
.end method


# virtual methods
.method public final b()Ldd/d;
    .registers 2

    new-instance v0, Lcd/n0;

    invoke-direct {v0}, Lcd/n0;-><init>()V

    return-object v0
.end method

.method public final c(Ljava/lang/Object;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    sget-object v0, Ldd/c;->a:[Lgc/d;

    monitor-enter p0

    :try_start_3
    invoke-virtual {p0, p1}, Lcd/k0;->o(Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_12

    invoke-virtual {p0, v0}, Lcd/k0;->l([Lgc/d;)[Lgc/d;

    move-result-object v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_10

    const/4 p1, 0x1

    goto :goto_13

    :catchall_10
    move-exception p1

    goto :goto_24

    :cond_12
    const/4 p1, 0x0

    :goto_13
    monitor-exit p0

    array-length v2, v0

    :goto_15
    if-ge v1, v2, :cond_23

    aget-object v3, v0, v1

    if-eqz v3, :cond_20

    sget-object v4, Lcc/r;->a:Lcc/r;

    invoke-interface {v3, v4}, Lgc/d;->resumeWith(Ljava/lang/Object;)V

    :cond_20
    add-int/lit8 v1, v1, 0x1

    goto :goto_15

    :cond_23
    return p1

    :goto_24
    monitor-exit p0

    throw p1
.end method

.method public final collect(Lcd/e;Lgc/d;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/e<",
            "-TT;>;",
            "Lgc/d<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-static {p0, p1, p2}, Lcd/k0;->i(Lcd/k0;Lcd/e;Lgc/d;)V

    sget-object p1, Lhc/a;->a:Lhc/a;

    return-object p1
.end method

.method public final d()[Ldd/d;
    .registers 2

    const/4 v0, 0x2

    new-array v0, v0, [Lcd/n0;

    return-object v0
.end method

.method public final emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcd/k0;->c(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_9
    new-instance v5, Lzc/i;

    invoke-static {p2}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object p2

    const/4 v6, 0x1

    invoke-direct {v5, v6, p2}, Lzc/i;-><init>(ILgc/d;)V

    invoke-virtual {v5}, Lzc/i;->s()V

    sget-object p2, Ldd/c;->a:[Lgc/d;

    monitor-enter p0

    :try_start_19
    invoke-virtual {p0, p1}, Lcd/k0;->o(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1d
    .catchall {:try_start_19 .. :try_end_1d} :catchall_84

    if-eqz v0, :cond_2f

    :try_start_1f
    sget-object p1, Lcc/r;->a:Lcc/r;

    invoke-virtual {v5, p1}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Lcd/k0;->l([Lgc/d;)[Lgc/d;

    move-result-object p1
    :try_end_28
    .catchall {:try_start_1f .. :try_end_28} :catchall_2b

    const/4 p2, 0x0

    move-object v1, p0

    goto :goto_58

    :catchall_2b
    move-exception v0

    move-object p1, v0

    move-object v1, p0

    goto :goto_87

    :cond_2f
    :try_start_2f
    new-instance v0, Lcd/k0$a;

    invoke-virtual {p0}, Lcd/k0;->m()J

    move-result-wide v1

    iget v3, p0, Lcd/k0;->j:I

    iget v4, p0, Lcd/k0;->k:I
    :try_end_39
    .catchall {:try_start_2f .. :try_end_39} :catchall_84

    add-int/2addr v3, v4

    int-to-long v3, v3

    add-long/2addr v1, v3

    move-object v4, p1

    move-wide v2, v1

    move-object v1, p0

    :try_start_3f
    invoke-direct/range {v0 .. v5}, Lcd/k0$a;-><init>(Lcd/k0;JLjava/lang/Object;Lzc/i;)V

    invoke-virtual {p0, v0}, Lcd/k0;->k(Ljava/lang/Object;)V

    iget p1, v1, Lcd/k0;->k:I

    add-int/2addr p1, v6

    iput p1, v1, Lcd/k0;->k:I

    iget p1, v1, Lcd/k0;->e:I

    if-nez p1, :cond_56

    invoke-virtual {p0, p2}, Lcd/k0;->l([Lgc/d;)[Lgc/d;

    move-result-object p2
    :try_end_52
    .catchall {:try_start_3f .. :try_end_52} :catchall_53

    goto :goto_56

    :catchall_53
    move-exception v0

    :goto_54
    move-object p1, v0

    goto :goto_87

    :cond_56
    :goto_56
    move-object p1, p2

    move-object p2, v0

    :goto_58
    monitor-exit p0

    if-eqz p2, :cond_63

    new-instance v0, Lzc/t0;

    invoke-direct {v0, p2}, Lzc/t0;-><init>(Lzc/s0;)V

    invoke-virtual {v5, v0}, Lzc/i;->v(Lzc/v1;)V

    :cond_63
    array-length p2, p1

    const/4 v0, 0x0

    :goto_65
    if-ge v0, p2, :cond_73

    aget-object v2, p1, v0

    if-eqz v2, :cond_70

    sget-object v3, Lcc/r;->a:Lcc/r;

    invoke-interface {v2, v3}, Lgc/d;->resumeWith(Ljava/lang/Object;)V

    :cond_70
    add-int/lit8 v0, v0, 0x1

    goto :goto_65

    :cond_73
    invoke-virtual {v5}, Lzc/i;->r()Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lhc/a;->a:Lhc/a;

    if-ne p1, p2, :cond_7c

    goto :goto_7e

    :cond_7c
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_7e
    if-ne p1, p2, :cond_81

    return-object p1

    :cond_81
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_84
    move-exception v0

    move-object v1, p0

    goto :goto_54

    :goto_87
    monitor-exit p0

    throw p1
.end method

.method public final g(Lcd/n0;Lcd/l0;)Ljava/lang/Object;
    .registers 8

    new-instance v0, Lzc/i;

    invoke-static {p2}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object p2

    const/4 v1, 0x1

    invoke-direct {v0, v1, p2}, Lzc/i;-><init>(ILgc/d;)V

    invoke-virtual {v0}, Lzc/i;->s()V

    monitor-enter p0

    :try_start_e
    invoke-virtual {p0, p1}, Lcd/k0;->p(Lcd/n0;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p2, v1, v3

    if-gez p2, :cond_1d

    iput-object v0, p1, Lcd/n0;->b:Lzc/i;

    goto :goto_22

    :catchall_1b
    move-exception p1

    goto :goto_31

    :cond_1d
    sget-object p1, Lcc/r;->a:Lcc/r;

    invoke-virtual {v0, p1}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    :goto_22
    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_24
    .catchall {:try_start_e .. :try_end_24} :catchall_1b

    monitor-exit p0

    invoke-virtual {v0}, Lzc/i;->r()Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lhc/a;->a:Lhc/a;

    if-ne p1, p2, :cond_2e

    return-object p1

    :cond_2e
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :goto_31
    monitor-exit p0

    throw p1
.end method

.method public final h()V
    .registers 6

    iget v0, p0, Lcd/k0;->e:I

    if-nez v0, :cond_a

    iget v0, p0, Lcd/k0;->k:I

    const/4 v1, 0x1

    if-gt v0, v1, :cond_a

    goto :goto_3c

    :cond_a
    iget-object v0, p0, Lcd/k0;->g:[Ljava/lang/Object;

    :goto_c
    iget v1, p0, Lcd/k0;->k:I

    if-lez v1, :cond_3c

    invoke-virtual {p0}, Lcd/k0;->m()J

    move-result-wide v1

    iget v3, p0, Lcd/k0;->j:I

    iget v4, p0, Lcd/k0;->k:I

    add-int/2addr v3, v4

    int-to-long v3, v3

    add-long/2addr v1, v3

    const-wide/16 v3, 0x1

    sub-long/2addr v1, v3

    invoke-static {v0, v1, v2}, Lcd/m0;->c([Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lcd/m0;->a:Led/z;

    if-ne v1, v2, :cond_3c

    iget v1, p0, Lcd/k0;->k:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcd/k0;->k:I

    invoke-virtual {p0}, Lcd/k0;->m()J

    move-result-wide v1

    iget v3, p0, Lcd/k0;->j:I

    iget v4, p0, Lcd/k0;->k:I

    add-int/2addr v3, v4

    int-to-long v3, v3

    add-long/2addr v1, v3

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcd/m0;->d([Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_c

    :cond_3c
    :goto_3c
    return-void
.end method

.method public final j()V
    .registers 12

    iget-object v0, p0, Lcd/k0;->g:[Ljava/lang/Object;

    invoke-virtual {p0}, Lcd/k0;->m()J

    move-result-wide v1

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcd/m0;->d([Ljava/lang/Object;JLjava/lang/Object;)V

    iget v0, p0, Lcd/k0;->j:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcd/k0;->j:I

    invoke-virtual {p0}, Lcd/k0;->m()J

    move-result-wide v0

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iget-wide v2, p0, Lcd/k0;->h:J

    cmp-long v4, v2, v0

    if-gez v4, :cond_1f

    iput-wide v0, p0, Lcd/k0;->h:J

    :cond_1f
    iget-wide v2, p0, Lcd/k0;->i:J

    cmp-long v4, v2, v0

    if-gez v4, :cond_4a

    iget v2, p0, Ldd/b;->b:I

    if-eqz v2, :cond_48

    iget-object v2, p0, Ldd/b;->a:[Ldd/d;

    if-eqz v2, :cond_48

    array-length v3, v2

    const/4 v4, 0x0

    :goto_2f
    if-ge v4, v3, :cond_48

    aget-object v5, v2, v4

    if-eqz v5, :cond_45

    check-cast v5, Lcd/n0;

    iget-wide v6, v5, Lcd/n0;->a:J

    const-wide/16 v8, 0x0

    cmp-long v10, v6, v8

    if-ltz v10, :cond_45

    cmp-long v8, v6, v0

    if-gez v8, :cond_45

    iput-wide v0, v5, Lcd/n0;->a:J

    :cond_45
    add-int/lit8 v4, v4, 0x1

    goto :goto_2f

    :cond_48
    iput-wide v0, p0, Lcd/k0;->i:J

    :cond_4a
    return-void
.end method

.method public final k(Ljava/lang/Object;)V
    .registers 8

    iget v0, p0, Lcd/k0;->j:I

    iget v1, p0, Lcd/k0;->k:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcd/k0;->g:[Ljava/lang/Object;

    const/4 v2, 0x2

    if-nez v1, :cond_11

    const/4 v1, 0x0

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Lcd/k0;->n([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object v1

    goto :goto_1b

    :cond_11
    array-length v3, v1

    if-lt v0, v3, :cond_1b

    array-length v3, v1

    mul-int/lit8 v3, v3, 0x2

    invoke-virtual {p0, v1, v0, v3}, Lcd/k0;->n([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object v1

    :cond_1b
    :goto_1b
    invoke-virtual {p0}, Lcd/k0;->m()J

    move-result-wide v2

    int-to-long v4, v0

    add-long/2addr v2, v4

    invoke-static {v1, v2, v3, p1}, Lcd/m0;->d([Ljava/lang/Object;JLjava/lang/Object;)V

    return-void
.end method

.method public final l([Lgc/d;)[Lgc/d;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lgc/d<",
            "Lcc/r;",
            ">;)[",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    array-length v0, p1

    iget v1, p0, Ldd/b;->b:I

    if-eqz v1, :cond_3f

    iget-object v1, p0, Ldd/b;->a:[Ldd/d;

    if-eqz v1, :cond_3f

    array-length v2, v1

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v2, :cond_3f

    aget-object v4, v1, v3

    if-eqz v4, :cond_3c

    check-cast v4, Lcd/n0;

    iget-object v5, v4, Lcd/n0;->b:Lzc/i;

    if-nez v5, :cond_18

    goto :goto_3c

    :cond_18
    invoke-virtual {p0, v4}, Lcd/k0;->p(Lcd/n0;)J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v10, v6, v8

    if-ltz v10, :cond_3c

    array-length v6, p1

    if-lt v0, v6, :cond_31

    array-length v6, p1

    const/4 v7, 0x2

    mul-int/lit8 v6, v6, 0x2

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {p1, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    :cond_31
    move-object v6, p1

    check-cast v6, [Lgc/d;

    add-int/lit8 v7, v0, 0x1

    aput-object v5, v6, v0

    const/4 v0, 0x0

    iput-object v0, v4, Lcd/n0;->b:Lzc/i;

    move v0, v7

    :cond_3c
    :goto_3c
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_3f
    check-cast p1, [Lgc/d;

    return-object p1
.end method

.method public final m()J
    .registers 5

    iget-wide v0, p0, Lcd/k0;->i:J

    iget-wide v2, p0, Lcd/k0;->h:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public final n([Ljava/lang/Object;II)[Ljava/lang/Object;
    .registers 11

    if-lez p3, :cond_20

    new-array p3, p3, [Ljava/lang/Object;

    iput-object p3, p0, Lcd/k0;->g:[Ljava/lang/Object;

    if-nez p1, :cond_9

    goto :goto_1f

    :cond_9
    invoke-virtual {p0}, Lcd/k0;->m()J

    move-result-wide v0

    const/4 v2, 0x0

    :goto_e
    if-ge v2, p2, :cond_1f

    int-to-long v3, v2

    add-long/2addr v3, v0

    long-to-int v5, v3

    array-length v6, p1

    add-int/lit8 v6, v6, -0x1

    and-int/2addr v5, v6

    aget-object v5, p1, v5

    invoke-static {p3, v3, v4, v5}, Lcd/m0;->d([Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_1f
    :goto_1f
    return-object p3

    :cond_20
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Buffer size overflow"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final o(Ljava/lang/Object;)Z
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    iget v1, p0, Ldd/b;->b:I

    iget v2, p0, Lcd/k0;->d:I

    const/4 v9, 0x1

    if-nez v1, :cond_22

    if-nez v2, :cond_a

    goto :goto_76

    :cond_a
    invoke-virtual/range {p0 .. p1}, Lcd/k0;->k(Ljava/lang/Object;)V

    iget v1, p0, Lcd/k0;->j:I

    add-int/2addr v1, v9

    iput v1, p0, Lcd/k0;->j:I

    if-le v1, v2, :cond_17

    invoke-virtual {p0}, Lcd/k0;->j()V

    :cond_17
    invoke-virtual {p0}, Lcd/k0;->m()J

    move-result-wide v1

    iget v3, p0, Lcd/k0;->j:I

    int-to-long v3, v3

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcd/k0;->i:J

    return v9

    :cond_22
    iget v1, p0, Lcd/k0;->j:I

    iget v3, p0, Lcd/k0;->e:I

    if-lt v1, v3, :cond_3e

    iget-wide v4, p0, Lcd/k0;->i:J

    iget-wide v6, p0, Lcd/k0;->h:J

    cmp-long v1, v4, v6

    if-gtz v1, :cond_3e

    iget-object v1, p0, Lcd/k0;->f:Lbd/a;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-eqz v1, :cond_3c

    const/4 v4, 0x2

    if-eq v1, v4, :cond_76

    goto :goto_3e

    :cond_3c
    const/4 v1, 0x0

    return v1

    :cond_3e
    :goto_3e
    invoke-virtual/range {p0 .. p1}, Lcd/k0;->k(Ljava/lang/Object;)V

    iget v1, p0, Lcd/k0;->j:I

    add-int/2addr v1, v9

    iput v1, p0, Lcd/k0;->j:I

    if-le v1, v3, :cond_4b

    invoke-virtual {p0}, Lcd/k0;->j()V

    :cond_4b
    invoke-virtual {p0}, Lcd/k0;->m()J

    move-result-wide v3

    iget v1, p0, Lcd/k0;->j:I

    int-to-long v5, v1

    add-long/2addr v3, v5

    iget-wide v5, p0, Lcd/k0;->h:J

    sub-long/2addr v3, v5

    long-to-int v1, v3

    if-le v1, v2, :cond_76

    const-wide/16 v1, 0x1

    add-long/2addr v1, v5

    iget-wide v3, p0, Lcd/k0;->i:J

    invoke-virtual {p0}, Lcd/k0;->m()J

    move-result-wide v5

    iget v7, p0, Lcd/k0;->j:I

    int-to-long v7, v7

    add-long/2addr v5, v7

    invoke-virtual {p0}, Lcd/k0;->m()J

    move-result-wide v7

    iget v10, p0, Lcd/k0;->j:I

    int-to-long v10, v10

    add-long/2addr v7, v10

    iget v10, p0, Lcd/k0;->k:I

    int-to-long v10, v10

    add-long/2addr v7, v10

    move-object v0, p0

    invoke-virtual/range {v0 .. v8}, Lcd/k0;->r(JJJJ)V

    :cond_76
    :goto_76
    return v9
.end method

.method public final p(Lcd/n0;)J
    .registers 8

    iget-wide v0, p1, Lcd/n0;->a:J

    invoke-virtual {p0}, Lcd/k0;->m()J

    move-result-wide v2

    iget p1, p0, Lcd/k0;->j:I

    int-to-long v4, p1

    add-long/2addr v2, v4

    cmp-long p1, v0, v2

    if-gez p1, :cond_f

    goto :goto_23

    :cond_f
    iget p1, p0, Lcd/k0;->e:I

    if-lez p1, :cond_14

    goto :goto_21

    :cond_14
    invoke-virtual {p0}, Lcd/k0;->m()J

    move-result-wide v2

    cmp-long p1, v0, v2

    if-lez p1, :cond_1d

    goto :goto_21

    :cond_1d
    iget p1, p0, Lcd/k0;->k:I

    if-nez p1, :cond_23

    :goto_21
    const-wide/16 v0, -0x1

    :cond_23
    :goto_23
    return-wide v0
.end method

.method public final q(Lcd/n0;)Ljava/lang/Object;
    .registers 10

    sget-object v0, Ldd/c;->a:[Lgc/d;

    monitor-enter p0

    :try_start_3
    invoke-virtual {p0, p1}, Lcd/k0;->p(Lcd/n0;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gez v5, :cond_12

    sget-object p1, Lcd/m0;->a:Led/z;

    goto :goto_2e

    :catchall_10
    move-exception p1

    goto :goto_40

    :cond_12
    iget-wide v3, p1, Lcd/n0;->a:J

    iget-object v0, p0, Lcd/k0;->g:[Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcd/m0;->c([Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    instance-of v5, v0, Lcd/k0$a;

    if-eqz v5, :cond_22

    check-cast v0, Lcd/k0$a;

    iget-object v0, v0, Lcd/k0$a;->c:Ljava/lang/Object;

    :cond_22
    const-wide/16 v5, 0x1

    add-long/2addr v1, v5

    iput-wide v1, p1, Lcd/n0;->a:J

    invoke-virtual {p0, v3, v4}, Lcd/k0;->s(J)[Lgc/d;

    move-result-object p1
    :try_end_2b
    .catchall {:try_start_3 .. :try_end_2b} :catchall_10

    move-object v7, v0

    move-object v0, p1

    move-object p1, v7

    :goto_2e
    monitor-exit p0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_31
    if-ge v2, v1, :cond_3f

    aget-object v3, v0, v2

    if-eqz v3, :cond_3c

    sget-object v4, Lcc/r;->a:Lcc/r;

    invoke-interface {v3, v4}, Lgc/d;->resumeWith(Ljava/lang/Object;)V

    :cond_3c
    add-int/lit8 v2, v2, 0x1

    goto :goto_31

    :cond_3f
    return-object p1

    :goto_40
    monitor-exit p0

    throw p1
.end method

.method public final r(JJJJ)V
    .registers 15

    invoke-static {p3, p4, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    invoke-virtual {p0}, Lcd/k0;->m()J

    move-result-wide v2

    :goto_8
    cmp-long v4, v2, v0

    if-gez v4, :cond_16

    iget-object v4, p0, Lcd/k0;->g:[Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {v4, v2, v3, v5}, Lcd/m0;->d([Ljava/lang/Object;JLjava/lang/Object;)V

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    goto :goto_8

    :cond_16
    iput-wide p1, p0, Lcd/k0;->h:J

    iput-wide p3, p0, Lcd/k0;->i:J

    sub-long p1, p5, v0

    long-to-int p2, p1

    iput p2, p0, Lcd/k0;->j:I

    sub-long/2addr p7, p5

    long-to-int p1, p7

    iput p1, p0, Lcd/k0;->k:I

    return-void
.end method

.method public final s(J)[Lgc/d;
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)[",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    iget-wide v1, v0, Lcd/k0;->i:J

    sget-object v3, Ldd/c;->a:[Lgc/d;

    cmp-long v4, p1, v1

    if-lez v4, :cond_b

    goto :goto_47

    :cond_b
    invoke-virtual {v0}, Lcd/k0;->m()J

    move-result-wide v1

    iget v4, v0, Lcd/k0;->j:I

    int-to-long v4, v4

    add-long/2addr v4, v1

    iget v6, v0, Lcd/k0;->e:I

    const-wide/16 v7, 0x1

    if-nez v6, :cond_1e

    iget v9, v0, Lcd/k0;->k:I

    if-lez v9, :cond_1e

    add-long/2addr v4, v7

    :cond_1e
    iget v9, v0, Ldd/b;->b:I

    const/4 v10, 0x0

    if-eqz v9, :cond_41

    iget-object v9, v0, Ldd/b;->a:[Ldd/d;

    if-eqz v9, :cond_41

    array-length v11, v9

    const/4 v12, 0x0

    :goto_29
    if-ge v12, v11, :cond_41

    aget-object v13, v9, v12

    if-eqz v13, :cond_3e

    check-cast v13, Lcd/n0;

    iget-wide v13, v13, Lcd/n0;->a:J

    const-wide/16 v15, 0x0

    cmp-long v17, v13, v15

    if-ltz v17, :cond_3e

    cmp-long v15, v13, v4

    if-gez v15, :cond_3e

    move-wide v4, v13

    :cond_3e
    add-int/lit8 v12, v12, 0x1

    goto :goto_29

    :cond_41
    iget-wide v11, v0, Lcd/k0;->i:J

    cmp-long v9, v4, v11

    if-gtz v9, :cond_48

    :goto_47
    return-object v3

    :cond_48
    invoke-virtual {v0}, Lcd/k0;->m()J

    move-result-wide v11

    iget v9, v0, Lcd/k0;->j:I

    int-to-long v13, v9

    add-long/2addr v11, v13

    iget v9, v0, Ldd/b;->b:I

    if-lez v9, :cond_60

    sub-long v13, v11, v4

    long-to-int v9, v13

    iget v13, v0, Lcd/k0;->k:I

    sub-int v9, v6, v9

    invoke-static {v13, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    goto :goto_62

    :cond_60
    iget v9, v0, Lcd/k0;->k:I

    :goto_62
    iget v13, v0, Lcd/k0;->k:I

    int-to-long v13, v13

    add-long/2addr v13, v11

    sget-object v15, Lcd/m0;->a:Led/z;

    if-lez v9, :cond_ab

    new-array v3, v9, [Lgc/d;

    move-wide/from16 p1, v7

    iget-object v7, v0, Lcd/k0;->g:[Ljava/lang/Object;

    move-wide/from16 v16, v1

    move-wide v1, v11

    :goto_73
    cmp-long v8, v11, v13

    if-gez v8, :cond_a6

    invoke-static {v7, v11, v12}, Lcd/m0;->c([Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    if-eq v8, v15, :cond_9b

    check-cast v8, Lcd/k0$a;

    move-object/from16 v18, v3

    add-int/lit8 v3, v10, 0x1

    move-wide/from16 v19, v4

    iget-object v4, v8, Lcd/k0$a;->d:Lzc/i;

    aput-object v4, v18, v10

    invoke-static {v7, v11, v12, v15}, Lcd/m0;->d([Ljava/lang/Object;JLjava/lang/Object;)V

    iget-object v4, v8, Lcd/k0$a;->c:Ljava/lang/Object;

    invoke-static {v7, v1, v2, v4}, Lcd/m0;->d([Ljava/lang/Object;JLjava/lang/Object;)V

    add-long v1, v1, p1

    if-ge v3, v9, :cond_97

    move v10, v3

    goto :goto_9f

    :cond_97
    :goto_97
    move-wide v11, v1

    move-object/from16 v9, v18

    goto :goto_b2

    :cond_9b
    move-object/from16 v18, v3

    move-wide/from16 v19, v4

    :goto_9f
    add-long v11, v11, p1

    move-object/from16 v3, v18

    move-wide/from16 v4, v19

    goto :goto_73

    :cond_a6
    move-object/from16 v18, v3

    move-wide/from16 v19, v4

    goto :goto_97

    :cond_ab
    move-wide/from16 v16, v1

    move-wide/from16 v19, v4

    move-wide/from16 p1, v7

    move-object v9, v3

    :goto_b2
    sub-long v1, v11, v16

    long-to-int v2, v1

    iget v1, v0, Ldd/b;->b:I

    if-nez v1, :cond_bb

    move-wide v3, v11

    goto :goto_bd

    :cond_bb
    move-wide/from16 v3, v19

    :goto_bd
    iget-wide v7, v0, Lcd/k0;->h:J

    iget v1, v0, Lcd/k0;->d:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-long v1, v1

    sub-long v1, v11, v1

    invoke-static {v7, v8, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    if-nez v6, :cond_e2

    cmp-long v5, v1, v13

    if-gez v5, :cond_e2

    iget-object v5, v0, Lcd/k0;->g:[Ljava/lang/Object;

    invoke-static {v5, v1, v2}, Lcd/m0;->c([Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5, v15}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_e2

    add-long v11, v11, p1

    add-long v1, v1, p1

    :cond_e2
    move-wide v5, v11

    move-wide v7, v13

    invoke-virtual/range {v0 .. v8}, Lcd/k0;->r(JJJJ)V

    invoke-virtual {v0}, Lcd/k0;->h()V

    array-length v1, v9

    if-nez v1, :cond_ee

    return-object v9

    :cond_ee
    invoke-virtual {v0, v9}, Lcd/k0;->l([Lgc/d;)[Lgc/d;

    move-result-object v1

    return-object v1
.end method

###### Class cd.k0.a (cd.k0$a)
.class public final Lcd/k0$a;
.super Ljava/lang/Object;

# interfaces
.implements Lzc/s0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Lcd/k0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/k0<",
            "*>;"
        }
    .end annotation
.end field

.field public final b:J

.field public final c:Ljava/lang/Object;

.field public final d:Lzc/i;


# direct methods
.method public constructor <init>(Lcd/k0;JLjava/lang/Object;Lzc/i;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcd/k0$a;->a:Lcd/k0;

    iput-wide p2, p0, Lcd/k0$a;->b:J

    iput-object p4, p0, Lcd/k0$a;->c:Ljava/lang/Object;

    iput-object p5, p0, Lcd/k0$a;->d:Lzc/i;

    return-void
.end method


# virtual methods
.method public final d()V
    .registers 7

    iget-object v0, p0, Lcd/k0$a;->a:Lcd/k0;

    monitor-enter v0

    :try_start_3
    iget-wide v1, p0, Lcd/k0$a;->b:J

    invoke-virtual {v0}, Lcd/k0;->m()J

    move-result-wide v3
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_29

    cmp-long v5, v1, v3

    if-gez v5, :cond_f

    monitor-exit v0

    return-void

    :cond_f
    :try_start_f
    iget-object v1, v0, Lcd/k0;->g:[Ljava/lang/Object;

    iget-wide v2, p0, Lcd/k0$a;->b:J

    invoke-static {v1, v2, v3}, Lcd/m0;->c([Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2
    :try_end_17
    .catchall {:try_start_f .. :try_end_17} :catchall_29

    if-eq v2, p0, :cond_1b

    monitor-exit v0

    return-void

    :cond_1b
    :try_start_1b
    iget-wide v2, p0, Lcd/k0$a;->b:J

    sget-object v4, Lcd/m0;->a:Led/z;

    invoke-static {v1, v2, v3, v4}, Lcd/m0;->d([Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {v0}, Lcd/k0;->h()V

    sget-object v1, Lcc/r;->a:Lcc/r;
    :try_end_27
    .catchall {:try_start_1b .. :try_end_27} :catchall_29

    monitor-exit v0

    return-void

    :catchall_29
    move-exception v1

    monitor-exit v0

    throw v1
.end method
