###### Class a1.p (a1.p)
.class public final La1/p;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "androidx.datastore.core.SimpleActor$offer$2"
    f = "SimpleActor.kt"
    l = {
        0x7a,
        0x7a
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:La1/u;

.field public b:I

.field public final synthetic c:La1/q;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "La1/q<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(La1/q;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "La1/q<",
            "Ljava/lang/Object;",
            ">;",
            "Lgc/d<",
            "-",
            "La1/p;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, La1/p;->c:La1/q;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "*>;)",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    new-instance p1, La1/p;

    iget-object v0, p0, La1/p;->c:La1/q;

    invoke-direct {p1, v0, p2}, La1/p;-><init>(La1/q;Lgc/d;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, La1/p;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, La1/p;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, La1/p;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 20

    move-object/from16 v1, p0

    iget-object v0, v1, La1/p;->c:La1/q;

    iget-object v2, v0, La1/q;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    iget v3, v1, La1/p;->b:I

    const/4 v5, 0x2

    const/4 v6, 0x1

    sget-object v7, Lhc/a;->a:Lhc/a;

    if-eqz v3, :cond_2e

    if-eq v3, v6, :cond_22

    if-ne v3, v5, :cond_1a

    invoke-static/range {p1 .. p1}, Lcc/l;->a(Ljava/lang/Object;)V

    move-object v3, v2

    const/4 v5, 0x0

    const/4 v6, 0x2

    goto/16 :goto_154

    :cond_1a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_22
    iget-object v3, v1, La1/p;->a:La1/u;

    invoke-static/range {p1 .. p1}, Lcc/l;->a(Ljava/lang/Object;)V

    move-object v4, v3

    move-object v3, v2

    move-object/from16 v2, p1

    :goto_2b
    const/4 v5, 0x0

    goto/16 :goto_148

    :cond_2e
    invoke-static/range {p1 .. p1}, Lcc/l;->a(Ljava/lang/Object;)V

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    if-lez v3, :cond_16f

    :goto_37
    iget-object v3, v0, La1/q;->a:Led/e;

    invoke-virtual {v3}, Led/e;->getCoroutineContext()Lgc/f;

    move-result-object v3

    invoke-static {v3}, La1/h;->i(Lgc/f;)V

    iget-object v3, v0, La1/q;->b:La1/u;

    iget-object v8, v0, La1/q;->c:Lbd/b;

    iput-object v3, v1, La1/p;->a:La1/u;

    iput v6, v1, La1/p;->b:I

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v14, Lbd/b;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    sget-object v15, Lbd/b;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v15, v8}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lbd/l;

    :goto_55
    invoke-virtual {v8}, Lbd/b;->x()Z

    move-result v10

    if-nez v10, :cond_168

    invoke-virtual {v14, v8}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    move-result-wide v11

    sget v10, Lbd/f;->b:I

    int-to-long v5, v10

    move-wide/from16 v16, v5

    div-long v4, v11, v16

    move-object v6, v2

    move-object/from16 p1, v3

    rem-long v2, v11, v16

    long-to-int v10, v2

    iget-wide v2, v9, Led/x;->c:J

    cmp-long v13, v2, v4

    if-eqz v13, :cond_7f

    invoke-virtual {v8, v4, v5, v9}, Lbd/b;->q(JLbd/l;)Lbd/l;

    move-result-object v2

    if-nez v2, :cond_7e

    :cond_78
    :goto_78
    move-object/from16 v3, p1

    move-object v2, v6

    const/4 v5, 0x2

    const/4 v6, 0x1

    goto :goto_55

    :cond_7e
    move-object v9, v2

    :cond_7f
    const/4 v13, 0x0

    invoke-virtual/range {v8 .. v13}, Lbd/b;->H(Lbd/l;IJLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    sget-object v3, Lbd/f;->m:Led/z;

    const-string v4, "unexpected"

    if-eq v2, v3, :cond_162

    sget-object v5, Lbd/f;->o:Led/z;

    if-ne v2, v5, :cond_9a

    invoke-virtual {v8}, Lbd/b;->u()J

    move-result-wide v2

    cmp-long v4, v11, v2

    if-gez v4, :cond_78

    invoke-virtual {v9}, Led/d;->b()V

    goto :goto_78

    :cond_9a
    sget-object v13, Lbd/f;->n:Led/z;

    if-ne v2, v13, :cond_13d

    invoke-static {v1}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object v2

    invoke-static {v2}, Lcc/f;->e(Lgc/d;)Lzc/i;

    move-result-object v13

    :try_start_a6
    invoke-virtual/range {v8 .. v13}, Lbd/b;->H(Lbd/l;IJLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v3, :cond_b5

    invoke-virtual {v13, v9, v10}, Lzc/i;->b(Led/x;I)V

    :goto_af
    move-object v3, v6

    goto/16 :goto_134

    :catchall_b2
    move-exception v0

    goto/16 :goto_139

    :cond_b5
    if-ne v2, v5, :cond_12e

    invoke-virtual {v8}, Lbd/b;->u()J

    move-result-wide v2

    cmp-long v5, v11, v2

    if-gez v5, :cond_c2

    invoke-virtual {v9}, Led/d;->b()V

    :cond_c2
    invoke-virtual {v15, v8}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lbd/l;

    :goto_c8
    invoke-virtual {v8}, Lbd/b;->x()Z

    move-result v3

    if-eqz v3, :cond_db

    invoke-virtual {v8}, Lbd/b;->s()Ljava/lang/Throwable;

    move-result-object v2

    new-instance v3, Lcc/k$a;

    invoke-direct {v3, v2}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {v13, v3}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    goto :goto_af

    :cond_db
    invoke-virtual {v14, v8}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    move-result-wide v11

    sget v3, Lbd/f;->b:I

    int-to-long v9, v3

    move-object v3, v6

    div-long v5, v11, v9

    rem-long v9, v11, v9

    long-to-int v10, v9

    move v15, v10

    iget-wide v9, v2, Led/x;->c:J

    cmp-long v16, v9, v5

    if-eqz v16, :cond_fa

    invoke-virtual {v8, v5, v6, v2}, Lbd/b;->q(JLbd/l;)Lbd/l;

    move-result-object v5

    if-nez v5, :cond_f7

    move-object v6, v3

    goto :goto_c8

    :cond_f7
    move-object v9, v5

    :goto_f8
    move v10, v15

    goto :goto_fc

    :cond_fa
    move-object v9, v2

    goto :goto_f8

    :goto_fc
    invoke-virtual/range {v8 .. v13}, Lbd/b;->H(Lbd/l;IJLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v5, v9

    move v15, v10

    sget-object v6, Lbd/f;->m:Led/z;

    if-ne v2, v6, :cond_10a

    invoke-virtual {v13, v5, v15}, Lzc/i;->b(Led/x;I)V

    goto :goto_134

    :cond_10a
    sget-object v6, Lbd/f;->o:Led/z;

    if-ne v2, v6, :cond_11c

    invoke-virtual {v8}, Lbd/b;->u()J

    move-result-wide v9

    cmp-long v2, v11, v9

    if-gez v2, :cond_119

    invoke-virtual {v5}, Led/d;->b()V

    :cond_119
    move-object v6, v3

    move-object v2, v5

    goto :goto_c8

    :cond_11c
    sget-object v6, Lbd/f;->n:Led/z;

    if-eq v2, v6, :cond_128

    invoke-virtual {v5}, Led/d;->b()V

    const/4 v4, 0x0

    :goto_124
    invoke-virtual {v13, v4, v2}, Lzc/i;->k(Lpc/l;Ljava/lang/Object;)V

    goto :goto_134

    :cond_128
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_12e
    move-object v3, v6

    invoke-virtual {v9}, Led/d;->b()V
    :try_end_132
    .catchall {:try_start_a6 .. :try_end_132} :catchall_b2

    const/4 v4, 0x0

    goto :goto_124

    :goto_134
    invoke-virtual {v13}, Lzc/i;->r()Ljava/lang/Object;

    move-result-object v2

    goto :goto_141

    :goto_139
    invoke-virtual {v13}, Lzc/i;->z()V

    throw v0

    :cond_13d
    move-object v3, v6

    invoke-virtual {v9}, Led/d;->b()V

    :goto_141
    if-ne v2, v7, :cond_144

    goto :goto_153

    :cond_144
    move-object/from16 v4, p1

    goto/16 :goto_2b

    :goto_148
    iput-object v5, v1, La1/p;->a:La1/u;

    const/4 v6, 0x2

    iput v6, v1, La1/p;->b:I

    invoke-interface {v4, v2, v1}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v7, :cond_154

    :goto_153
    return-object v7

    :cond_154
    :goto_154
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v2

    if-nez v2, :cond_15d

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :cond_15d
    move-object v2, v3

    const/4 v5, 0x2

    const/4 v6, 0x1

    goto/16 :goto_37

    :cond_162
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_168
    invoke-virtual {v8}, Lbd/b;->s()Ljava/lang/Throwable;

    move-result-object v0

    sget v2, Led/y;->a:I

    throw v0

    :cond_16f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Check failed."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
