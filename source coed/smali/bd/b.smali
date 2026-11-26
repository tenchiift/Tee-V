###### Class bd.b (bd.b)
.class public Lbd/b;
.super Ljava/lang/Object;

# interfaces
.implements Lbd/g;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lbd/g<",
        "TE;>;"
    }
.end annotation


# static fields
.field public static final synthetic b:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

.field public static final synthetic c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

.field public static final synthetic d:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

.field public static final synthetic e:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

.field public static final synthetic f:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

.field public static final synthetic g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

.field public static final synthetic h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

.field public static final synthetic i:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

.field public static final synthetic j:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;


# instance fields
.field private volatile synthetic _closeCause$volatile:Ljava/lang/Object;

.field public final a:I

.field private volatile synthetic bufferEnd$volatile:J

.field private volatile synthetic bufferEndSegment$volatile:Ljava/lang/Object;

.field private volatile synthetic closeHandler$volatile:Ljava/lang/Object;

.field private volatile synthetic completedExpandBuffersAndPauseFlag$volatile:J

.field private volatile synthetic receiveSegment$volatile:Ljava/lang/Object;

.field private volatile synthetic receivers$volatile:J

.field private volatile synthetic sendSegment$volatile:Ljava/lang/Object;

.field private volatile synthetic sendersAndCloseStatus$volatile:J


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-string v0, "sendersAndCloseStatus$volatile"

    const-class v1, Lbd/b;

    invoke-static {v1, v0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    move-result-object v0

    sput-object v0, Lbd/b;->b:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    const-string v0, "receivers$volatile"

    invoke-static {v1, v0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    move-result-object v0

    sput-object v0, Lbd/b;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    const-string v0, "bufferEnd$volatile"

    invoke-static {v1, v0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    move-result-object v0

    sput-object v0, Lbd/b;->d:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    const-string v0, "completedExpandBuffersAndPauseFlag$volatile"

    invoke-static {v1, v0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    move-result-object v0

    sput-object v0, Lbd/b;->e:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    const-string v0, "sendSegment$volatile"

    const-class v2, Ljava/lang/Object;

    invoke-static {v1, v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lbd/b;->f:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const-string v0, "receiveSegment$volatile"

    invoke-static {v1, v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lbd/b;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const-string v0, "bufferEndSegment$volatile"

    invoke-static {v1, v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lbd/b;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const-string v0, "_closeCause$volatile"

    invoke-static {v1, v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lbd/b;->i:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const-string v0, "closeHandler$volatile"

    invoke-static {v1, v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lbd/b;->j:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    return-void
.end method

.method public constructor <init>(I)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lbd/b;->a:I

    if-ltz p1, :cond_41

    sget-object v0, Lbd/f;->a:Lbd/l;

    if-eqz p1, :cond_18

    const v0, 0x7fffffff

    if-eq p1, v0, :cond_12

    int-to-long v0, p1

    goto :goto_1a

    :cond_12
    const-wide v0, 0x7fffffffffffffffL

    goto :goto_1a

    :cond_18
    const-wide/16 v0, 0x0

    :goto_1a
    iput-wide v0, p0, Lbd/b;->bufferEnd$volatile:J

    sget-object p1, Lbd/b;->d:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v0

    iput-wide v0, p0, Lbd/b;->completedExpandBuffersAndPauseFlag$volatile:J

    new-instance v2, Lbd/l;

    const/4 v5, 0x0

    const/4 v7, 0x3

    const-wide/16 v3, 0x0

    move-object v6, p0

    invoke-direct/range {v2 .. v7}, Lbd/l;-><init>(JLbd/l;Lbd/b;I)V

    iput-object v2, v6, Lbd/b;->sendSegment$volatile:Ljava/lang/Object;

    iput-object v2, v6, Lbd/b;->receiveSegment$volatile:Ljava/lang/Object;

    invoke-virtual {p0}, Lbd/b;->z()Z

    move-result p1

    if-eqz p1, :cond_3a

    sget-object v2, Lbd/f;->a:Lbd/l;

    :cond_3a
    iput-object v2, v6, Lbd/b;->bufferEndSegment$volatile:Ljava/lang/Object;

    sget-object p1, Lbd/f;->s:Led/z;

    iput-object p1, v6, Lbd/b;->_closeCause$volatile:Ljava/lang/Object;

    return-void

    :cond_41
    move-object v6, p0

    const-string v0, "Invalid channel capacity: "

    const-string v1, ", should be >=0"

    invoke-static {p1, v0, v1}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static C(Lbd/b;Lic/c;)Ljava/lang/Object;
    .registers 15

    instance-of v0, p1, Lbd/c;

    if-eqz v0, :cond_14

    move-object v0, p1

    check-cast v0, Lbd/c;

    iget v1, v0, Lbd/c;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_14

    sub-int/2addr v1, v2

    iput v1, v0, Lbd/c;->c:I

    :goto_12
    move-object v6, v0

    goto :goto_1a

    :cond_14
    new-instance v0, Lbd/c;

    invoke-direct {v0, p0, p1}, Lbd/c;-><init>(Lbd/b;Lic/c;)V

    goto :goto_12

    :goto_1a
    iget-object p1, v6, Lbd/c;->a:Ljava/lang/Object;

    iget v0, v6, Lbd/c;->c:I

    const/4 v1, 0x1

    if-eqz v0, :cond_33

    if-ne v0, v1, :cond_2b

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    check-cast p1, Lbd/k;

    iget-object p0, p1, Lbd/k;->a:Ljava/lang/Object;

    return-object p0

    :cond_2b
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_33
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    sget-object p1, Lbd/b;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lbd/l;

    :goto_3e
    invoke-virtual {p0}, Lbd/b;->x()Z

    move-result v0

    if-eqz v0, :cond_4e

    invoke-virtual {p0}, Lbd/b;->r()Ljava/lang/Throwable;

    move-result-object p0

    new-instance p1, Lbd/k$a;

    invoke-direct {p1, p0}, Lbd/k$a;-><init>(Ljava/lang/Throwable;)V

    return-object p1

    :cond_4e
    sget-object v0, Lbd/b;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    move-result-wide v4

    sget v0, Lbd/f;->b:I

    int-to-long v2, v0

    div-long v7, v4, v2

    rem-long v2, v4, v2

    long-to-int v3, v2

    iget-wide v9, p1, Led/x;->c:J

    cmp-long v0, v9, v7

    if-eqz v0, :cond_6b

    invoke-virtual {p0, v7, v8, p1}, Lbd/b;->q(JLbd/l;)Lbd/l;

    move-result-object v0

    if-nez v0, :cond_69

    goto :goto_3e

    :cond_69
    move-object v2, v0

    goto :goto_6c

    :cond_6b
    move-object v2, p1

    :goto_6c
    const/4 v12, 0x0

    move-object v7, p0

    move-object v8, v2

    move v9, v3

    move-wide v10, v4

    invoke-virtual/range {v7 .. v12}, Lbd/b;->H(Lbd/l;IJLjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    sget-object p1, Lbd/f;->m:Led/z;

    if-eq p0, p1, :cond_a0

    sget-object p1, Lbd/f;->o:Led/z;

    if-ne p0, p1, :cond_8b

    invoke-virtual {v7}, Lbd/b;->u()J

    move-result-wide p0

    cmp-long v0, v4, p0

    if-gez v0, :cond_88

    invoke-virtual {v2}, Led/d;->b()V

    :cond_88
    move-object p1, v2

    move-object p0, v7

    goto :goto_3e

    :cond_8b
    sget-object p1, Lbd/f;->n:Led/z;

    if-ne p0, p1, :cond_9c

    iput v1, v6, Lbd/c;->c:I

    move-object v1, v7

    invoke-virtual/range {v1 .. v6}, Lbd/b;->D(Lbd/l;IJLic/c;)Ljava/lang/Object;

    move-result-object p0

    sget-object p1, Lhc/a;->a:Lhc/a;

    if-ne p0, p1, :cond_9b

    return-object p1

    :cond_9b
    return-object p0

    :cond_9c
    invoke-virtual {v2}, Led/d;->b()V

    return-object p0

    :cond_a0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "unexpected"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final d(Lbd/b;JLbd/l;)Lbd/l;
    .registers 15

    sget-object v0, Lbd/f;->a:Lbd/l;

    sget-object v0, Lbd/e;->a:Lbd/e;

    :goto_4
    invoke-static {p3, p1, p2, v0}, Led/c;->a(Led/x;JLpc/p;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcc/f;->g(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4a

    invoke-static {v1}, Lcc/f;->f(Ljava/lang/Object;)Led/x;

    move-result-object v2

    :cond_12
    :goto_12
    sget-object v3, Lbd/b;->f:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v3, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Led/x;

    iget-wide v5, v4, Led/x;->c:J

    iget-wide v7, v2, Led/x;->c:J

    cmp-long v9, v5, v7

    if-ltz v9, :cond_23

    goto :goto_4a

    :cond_23
    invoke-virtual {v2}, Led/x;->j()Z

    move-result v5

    if-nez v5, :cond_2a

    goto :goto_4

    :cond_2a
    invoke-virtual {v3, p0, v4, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3a

    invoke-virtual {v4}, Led/x;->f()Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-virtual {v4}, Led/d;->e()V

    goto :goto_4a

    :cond_3a
    invoke-virtual {v3, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eq v5, v4, :cond_2a

    invoke-virtual {v2}, Led/x;->f()Z

    move-result v3

    if-eqz v3, :cond_12

    invoke-virtual {v2}, Led/d;->e()V

    goto :goto_12

    :cond_4a
    :goto_4a
    invoke-static {v1}, Lcc/f;->g(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    sget-object v3, Lbd/b;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    if-eqz v0, :cond_69

    invoke-virtual {p0}, Lbd/b;->n()Z

    iget-wide p1, p3, Led/x;->c:J

    sget v0, Lbd/f;->b:I

    int-to-long v0, v0

    mul-long p1, p1, v0

    invoke-virtual {v3, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v0

    cmp-long p0, p1, v0

    if-gez p0, :cond_ad

    invoke-virtual {p3}, Led/d;->b()V

    return-object v2

    :cond_69
    invoke-static {v1}, Lcc/f;->f(Ljava/lang/Object;)Led/x;

    move-result-object p3

    check-cast p3, Lbd/l;

    iget-wide v0, p3, Led/x;->c:J

    cmp-long v4, v0, p1

    if-lez v4, :cond_b0

    sget p1, Lbd/f;->b:I

    int-to-long p1, p1

    mul-long p1, p1, v0

    :goto_7a
    sget-object v4, Lbd/b;->b:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v4, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v7

    const-wide v4, 0xfffffffffffffffL

    and-long/2addr v4, v7

    cmp-long v6, v4, p1

    if-ltz v6, :cond_8c

    move-object v6, p0

    goto :goto_9d

    :cond_8c
    const/16 v6, 0x3c

    shr-long v9, v7, v6

    long-to-int v10, v9

    int-to-long v9, v10

    shl-long/2addr v9, v6

    add-long/2addr v9, v4

    sget-object v5, Lbd/b;->b:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    move-object v6, p0

    invoke-virtual/range {v5 .. v10}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->compareAndSet(Ljava/lang/Object;JJ)Z

    move-result p0

    if-eqz p0, :cond_ae

    :goto_9d
    sget p0, Lbd/f;->b:I

    int-to-long p0, p0

    mul-long v0, v0, p0

    invoke-virtual {v3, v6}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide p0

    cmp-long p2, v0, p0

    if-gez p2, :cond_ad

    invoke-virtual {p3}, Led/d;->b()V

    :cond_ad
    return-object v2

    :cond_ae
    move-object p0, v6

    goto :goto_7a

    :cond_b0
    return-object p3
.end method

.method public static final h(Lbd/b;Ljava/lang/Object;Lzc/i;)V
    .registers 3

    invoke-virtual {p0}, Lbd/b;->t()Ljava/lang/Throwable;

    move-result-object p0

    new-instance p1, Lcc/k$a;

    invoke-direct {p1, p0}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {p2, p1}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    return-void
.end method

.method public static final i(Lbd/b;Lbd/l;ILjava/lang/Object;JLjava/lang/Object;Z)I
    .registers 12

    invoke-virtual {p1, p2, p3}, Lbd/l;->n(ILjava/lang/Object;)V

    if-eqz p7, :cond_a

    invoke-virtual/range {p0 .. p7}, Lbd/b;->I(Lbd/l;ILjava/lang/Object;JLjava/lang/Object;Z)I

    move-result p0

    return p0

    :cond_a
    invoke-virtual {p1, p2}, Lbd/l;->l(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_2d

    invoke-virtual {p0, p4, p5}, Lbd/b;->k(J)Z

    move-result v0

    if-eqz v0, :cond_21

    sget-object v0, Lbd/f;->d:Led/z;

    invoke-virtual {p1, p2, v2, v0}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    return v1

    :cond_21
    if-nez p6, :cond_25

    const/4 p0, 0x3

    return p0

    :cond_25
    invoke-virtual {p1, p2, v2, p6}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    const/4 p0, 0x2

    return p0

    :cond_2d
    instance-of v3, v0, Lzc/k2;

    if-eqz v3, :cond_53

    invoke-virtual {p1, p2, v2}, Lbd/l;->n(ILjava/lang/Object;)V

    invoke-virtual {p0, v0, p3}, Lbd/b;->F(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_41

    sget-object p0, Lbd/f;->i:Led/z;

    invoke-virtual {p1, p2, p0}, Lbd/l;->o(ILjava/lang/Object;)V

    const/4 p0, 0x0

    return p0

    :cond_41
    sget-object p0, Lbd/f;->k:Led/z;

    iget-object p3, p1, Lbd/l;->f:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    mul-int/lit8 p4, p2, 0x2

    add-int/2addr p4, v1

    invoke-virtual {p3, p4, p0}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->getAndSet(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    if-eq p3, p0, :cond_51

    invoke-virtual {p1, p2, v1}, Lbd/l;->m(IZ)V

    :cond_51
    const/4 p0, 0x5

    return p0

    :cond_53
    invoke-virtual/range {p0 .. p7}, Lbd/b;->I(Lbd/l;ILjava/lang/Object;JLjava/lang/Object;Z)I

    move-result p0

    return p0
.end method

.method public static v(Lbd/b;)V
    .registers 9

    sget-object v0, Lbd/b;->e:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    const-wide/16 v1, 0x1

    invoke-virtual {v0, p0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->addAndGet(Ljava/lang/Object;J)J

    move-result-wide v1

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    and-long/2addr v1, v3

    const-wide/16 v5, 0x0

    cmp-long v7, v1, v5

    if-eqz v7, :cond_1b

    :goto_11
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v1

    and-long/2addr v1, v3

    cmp-long v7, v1, v5

    if-eqz v7, :cond_1b

    goto :goto_11

    :cond_1b
    return-void
.end method


# virtual methods
.method public final A(JLbd/l;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lbd/l<",
            "TE;>;)V"
        }
    .end annotation

    :goto_0
    iget-wide v0, p3, Led/x;->c:J

    cmp-long v2, v0, p1

    if-gez v2, :cond_11

    invoke-virtual {p3}, Led/d;->c()Led/d;

    move-result-object v0

    check-cast v0, Lbd/l;

    if-nez v0, :cond_f

    goto :goto_11

    :cond_f
    move-object p3, v0

    goto :goto_0

    :cond_11
    :goto_11
    invoke-virtual {p3}, Led/x;->d()Z

    move-result p1

    if-eqz p1, :cond_22

    invoke-virtual {p3}, Led/d;->c()Led/d;

    move-result-object p1

    check-cast p1, Lbd/l;

    if-nez p1, :cond_20

    goto :goto_22

    :cond_20
    move-object p3, p1

    goto :goto_11

    :cond_22
    :goto_22
    sget-object p1, Lbd/b;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Led/x;

    iget-wide v0, p2, Led/x;->c:J

    iget-wide v2, p3, Led/x;->c:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_33

    goto :goto_49

    :cond_33
    invoke-virtual {p3}, Led/x;->j()Z

    move-result v0

    if-nez v0, :cond_3a

    goto :goto_11

    :cond_3a
    invoke-virtual {p1, p0, p2, p3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-virtual {p2}, Led/x;->f()Z

    move-result p1

    if-eqz p1, :cond_49

    invoke-virtual {p2}, Led/d;->e()V

    :cond_49
    :goto_49
    return-void

    :cond_4a
    invoke-virtual {p1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p2, :cond_3a

    invoke-virtual {p3}, Led/x;->f()Z

    move-result p1

    if-eqz p1, :cond_22

    invoke-virtual {p3}, Led/d;->e()V

    goto :goto_22
.end method

.method public final B(Lgc/d;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    new-instance p2, Lzc/i;

    invoke-static {p1}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object p1

    const/4 v0, 0x1

    invoke-direct {p2, v0, p1}, Lzc/i;-><init>(ILgc/d;)V

    invoke-virtual {p2}, Lzc/i;->s()V

    invoke-virtual {p0}, Lbd/b;->t()Ljava/lang/Throwable;

    move-result-object p1

    new-instance v0, Lcc/k$a;

    invoke-direct {v0, p1}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {p2, v0}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    invoke-virtual {p2}, Lzc/i;->r()Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lhc/a;->a:Lhc/a;

    if-ne p1, p2, :cond_22

    return-object p1

    :cond_22
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

.method public final D(Lbd/l;IJLic/c;)Ljava/lang/Object;
    .registers 19

    move-object/from16 v0, p5

    instance-of v1, v0, Lbd/d;

    if-eqz v1, :cond_15

    move-object v1, v0

    check-cast v1, Lbd/d;

    iget v2, v1, Lbd/d;->c:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_15

    sub-int/2addr v2, v3

    iput v2, v1, Lbd/d;->c:I

    goto :goto_1a

    :cond_15
    new-instance v1, Lbd/d;

    invoke-direct {v1, p0, v0}, Lbd/d;-><init>(Lbd/b;Lic/c;)V

    :goto_1a
    iget-object v0, v1, Lbd/d;->a:Ljava/lang/Object;

    iget v2, v1, Lbd/d;->c:I

    const/4 v3, 0x1

    if-eqz v2, :cond_30

    if-ne v2, v3, :cond_28

    invoke-static {v0}, Lcc/l;->a(Ljava/lang/Object;)V

    goto/16 :goto_f3

    :cond_28
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_30
    invoke-static {v0}, Lcc/l;->a(Ljava/lang/Object;)V

    iput v3, v1, Lbd/d;->c:I

    invoke-static {v1}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object v0

    invoke-static {v0}, Lcc/f;->e(Lgc/d;)Lzc/i;

    move-result-object v1

    :try_start_3d
    new-instance v7, Lbd/v;

    invoke-direct {v7, v1}, Lbd/v;-><init>(Lzc/i;)V

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-wide/from16 v5, p3

    invoke-virtual/range {v2 .. v7}, Lbd/b;->H(Lbd/l;IJLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v5, Lbd/f;->m:Led/z;

    if-ne v0, v5, :cond_58

    invoke-virtual {v7, p1, p2}, Lbd/v;->b(Led/x;I)V

    goto/16 :goto_ea

    :catchall_54
    move-exception v0

    move-object p1, v0

    goto/16 :goto_f8

    :cond_58
    sget-object p2, Lbd/f;->o:Led/z;

    const/4 v8, 0x0

    if-ne v0, p2, :cond_df

    invoke-virtual {p0}, Lbd/b;->u()J

    move-result-wide v4

    cmp-long p2, p3, v4

    if-gez p2, :cond_68

    invoke-virtual {p1}, Led/d;->b()V

    :cond_68
    sget-object p1, Lbd/b;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lbd/l;

    :goto_70
    invoke-virtual {p0}, Lbd/b;->x()Z

    move-result p2

    if-eqz p2, :cond_89

    invoke-virtual {p0}, Lbd/b;->r()Ljava/lang/Throwable;

    move-result-object p1

    new-instance p2, Lbd/k$a;

    invoke-direct {p2, p1}, Lbd/k$a;-><init>(Ljava/lang/Throwable;)V

    new-instance p1, Lbd/k;

    invoke-direct {p1, p2}, Lbd/k;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, p1}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    goto/16 :goto_ea

    :cond_89
    sget-object p2, Lbd/b;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {p2, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    move-result-wide v5

    sget p2, Lbd/f;->b:I

    int-to-long v3, p2

    div-long v9, v5, v3

    rem-long v3, v5, v3

    long-to-int v4, v3

    iget-wide v11, p1, Led/x;->c:J

    cmp-long p2, v11, v9

    if-eqz p2, :cond_a7

    invoke-virtual {p0, v9, v10, p1}, Lbd/b;->q(JLbd/l;)Lbd/l;

    move-result-object p2

    if-nez p2, :cond_a4

    goto :goto_70

    :cond_a4
    move-object v3, p2

    :goto_a5
    move-object v2, p0

    goto :goto_a9

    :cond_a7
    move-object v3, p1

    goto :goto_a5

    :goto_a9
    invoke-virtual/range {v2 .. v7}, Lbd/b;->H(Lbd/l;IJLjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object p2, v3

    sget-object v0, Lbd/f;->m:Led/z;

    if-ne p1, v0, :cond_b6

    invoke-virtual {v7, p2, v4}, Lbd/v;->b(Led/x;I)V

    goto :goto_ea

    :cond_b6
    sget-object v0, Lbd/f;->o:Led/z;

    if-ne p1, v0, :cond_c7

    invoke-virtual {p0}, Lbd/b;->u()J

    move-result-wide v2

    cmp-long p1, v5, v2

    if-gez p1, :cond_c5

    invoke-virtual {p2}, Led/d;->b()V

    :cond_c5
    move-object p1, p2

    goto :goto_70

    :cond_c7
    sget-object v0, Lbd/f;->n:Led/z;

    if-eq p1, v0, :cond_d7

    invoke-virtual {p2}, Led/d;->b()V

    new-instance p2, Lbd/k;

    invoke-direct {p2, p1}, Lbd/k;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, v8, p2}, Lzc/i;->k(Lpc/l;Ljava/lang/Object;)V

    goto :goto_ea

    :cond_d7
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "unexpected"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_df
    invoke-virtual {p1}, Led/d;->b()V

    new-instance p1, Lbd/k;

    invoke-direct {p1, v0}, Lbd/k;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, v8, p1}, Lzc/i;->k(Lpc/l;Ljava/lang/Object;)V
    :try_end_ea
    .catchall {:try_start_3d .. :try_end_ea} :catchall_54

    :goto_ea
    invoke-virtual {v1}, Lzc/i;->r()Ljava/lang/Object;

    move-result-object v0

    sget-object p1, Lhc/a;->a:Lhc/a;

    if-ne v0, p1, :cond_f3

    return-object p1

    :cond_f3
    :goto_f3
    check-cast v0, Lbd/k;

    iget-object p1, v0, Lbd/k;->a:Ljava/lang/Object;

    return-object p1

    :goto_f8
    invoke-virtual {v1}, Lzc/i;->z()V

    throw p1
.end method

.method public final E(Lzc/k2;Z)V
    .registers 5

    instance-of v0, p1, Lbd/b$b;

    const/4 v1, 0x0

    if-nez v0, :cond_82

    instance-of v0, p1, Lzc/h;

    if-eqz v0, :cond_1f

    check-cast p1, Lgc/d;

    if-eqz p2, :cond_12

    invoke-virtual {p0}, Lbd/b;->s()Ljava/lang/Throwable;

    move-result-object p2

    goto :goto_16

    :cond_12
    invoke-virtual {p0}, Lbd/b;->t()Ljava/lang/Throwable;

    move-result-object p2

    :goto_16
    new-instance v0, Lcc/k$a;

    invoke-direct {v0, p2}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    invoke-interface {p1, v0}, Lgc/d;->resumeWith(Ljava/lang/Object;)V

    return-void

    :cond_1f
    instance-of p2, p1, Lbd/v;

    if-eqz p2, :cond_39

    check-cast p1, Lbd/v;

    iget-object p1, p1, Lbd/v;->a:Lzc/i;

    invoke-virtual {p0}, Lbd/b;->r()Ljava/lang/Throwable;

    move-result-object p2

    new-instance v0, Lbd/k$a;

    invoke-direct {v0, p2}, Lbd/k$a;-><init>(Ljava/lang/Throwable;)V

    new-instance p2, Lbd/k;

    invoke-direct {p2, v0}, Lbd/k;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, p2}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    return-void

    :cond_39
    instance-of p2, p1, Lbd/b$a;

    if-eqz p2, :cond_5e

    check-cast p1, Lbd/b$a;

    iget-object p2, p1, Lbd/b$a;->b:Lzc/i;

    iput-object v1, p1, Lbd/b$a;->b:Lzc/i;

    sget-object v0, Lbd/f;->l:Led/z;

    iput-object v0, p1, Lbd/b$a;->a:Ljava/lang/Object;

    iget-object p1, p1, Lbd/b$a;->c:Lbd/b;

    invoke-virtual {p1}, Lbd/b;->r()Ljava/lang/Throwable;

    move-result-object p1

    if-nez p1, :cond_55

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p2, p1}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    return-void

    :cond_55
    new-instance v0, Lcc/k$a;

    invoke-direct {v0, p1}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {p2, v0}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    return-void

    :cond_5e
    instance-of p2, p1, Lhd/b;

    if-eqz p2, :cond_6a

    check-cast p1, Lhd/b;

    sget-object p2, Lbd/f;->l:Led/z;

    invoke-interface {p1, p0, p2}, Lhd/b;->c(Ljava/lang/Object;Ljava/lang/Object;)Z

    return-void

    :cond_6a
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected waiter: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_82
    throw v1
.end method

.method public final F(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "TE;)Z"
        }
    .end annotation

    instance-of v0, p1, Lhd/b;

    if-eqz v0, :cond_b

    check-cast p1, Lhd/b;

    invoke-interface {p1, p0, p2}, Lhd/b;->c(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_b
    instance-of v0, p1, Lbd/v;

    const/4 v1, 0x0

    if-eqz v0, :cond_1e

    check-cast p1, Lbd/v;

    iget-object p1, p1, Lbd/v;->a:Lzc/i;

    new-instance v0, Lbd/k;

    invoke-direct {v0, p2}, Lbd/k;-><init>(Ljava/lang/Object;)V

    invoke-static {p1, v0, v1}, Lbd/f;->a(Lzc/h;Ljava/lang/Object;Led/s;)Z

    move-result p1

    return p1

    :cond_1e
    instance-of v0, p1, Lbd/b$a;

    if-eqz v0, :cond_31

    check-cast p1, Lbd/b$a;

    iget-object v0, p1, Lbd/b$a;->b:Lzc/i;

    iput-object v1, p1, Lbd/b$a;->b:Lzc/i;

    iput-object p2, p1, Lbd/b$a;->a:Ljava/lang/Object;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, p1, v1}, Lbd/f;->a(Lzc/h;Ljava/lang/Object;Led/s;)Z

    move-result p1

    return p1

    :cond_31
    instance-of v0, p1, Lzc/h;

    if-eqz v0, :cond_3c

    check-cast p1, Lzc/h;

    invoke-static {p1, p2, v1}, Lbd/f;->a(Lzc/h;Ljava/lang/Object;Led/s;)Z

    move-result p1

    return p1

    :cond_3c
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected receiver type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final G(Ljava/lang/Object;Lbd/l;I)Z
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lbd/l<",
            "TE;>;I)Z"
        }
    .end annotation

    instance-of v0, p1, Lzc/h;

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    check-cast p1, Lzc/h;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-static {p1, p2, v1}, Lbd/f;->a(Lzc/h;Ljava/lang/Object;Led/s;)Z

    move-result p1

    return p1

    :cond_e
    instance-of v0, p1, Lhd/b;

    if-eqz v0, :cond_54

    check-cast p1, Lhd/a;

    sget-object v0, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p0}, Lhd/a;->d(Ljava/lang/Object;)I

    move-result p1

    sget-object v0, Lhd/d;->a:Lhd/d;

    sget-object v2, Lhd/d;->b:Lhd/d;

    const/4 v3, 0x1

    if-eqz p1, :cond_49

    if-eq p1, v3, :cond_47

    const/4 v4, 0x2

    if-eq p1, v4, :cond_44

    const/4 v4, 0x3

    if-ne p1, v4, :cond_2c

    sget-object p1, Lhd/d;->d:Lhd/d;

    goto :goto_4a

    :cond_2c
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected internal result: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_44
    sget-object p1, Lhd/d;->c:Lhd/d;

    goto :goto_4a

    :cond_47
    move-object p1, v2

    goto :goto_4a

    :cond_49
    move-object p1, v0

    :goto_4a
    if-ne p1, v2, :cond_4f

    invoke-virtual {p2, p3, v1}, Lbd/l;->n(ILjava/lang/Object;)V

    :cond_4f
    if-ne p1, v0, :cond_52

    return v3

    :cond_52
    const/4 p1, 0x0

    return p1

    :cond_54
    instance-of p2, p1, Lbd/b$b;

    if-eqz p2, :cond_5e

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, p1, v1}, Lbd/f;->a(Lzc/h;Ljava/lang/Object;Led/s;)Z

    throw v1

    :cond_5e
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected waiter: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final H(Lbd/l;IJLjava/lang/Object;)Ljava/lang/Object;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lbd/l<",
            "TE;>;IJ",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p1, p2}, Lbd/l;->l(I)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p1, Lbd/l;->f:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    const/4 v2, 0x0

    const-wide v3, 0xfffffffffffffffL

    sget-object v5, Lbd/b;->b:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    if-nez v0, :cond_2a

    invoke-virtual {v5, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v6

    and-long/2addr v6, v3

    cmp-long v8, p3, v6

    if-ltz v8, :cond_43

    if-nez p5, :cond_1e

    sget-object p1, Lbd/f;->n:Led/z;

    return-object p1

    :cond_1e
    invoke-virtual {p1, p2, v0, p5}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    invoke-virtual {p0}, Lbd/b;->p()V

    sget-object p1, Lbd/f;->m:Led/z;

    return-object p1

    :cond_2a
    sget-object v6, Lbd/f;->d:Led/z;

    if-ne v0, v6, :cond_43

    sget-object v6, Lbd/f;->i:Led/z;

    invoke-virtual {p1, p2, v0, v6}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    invoke-virtual {p0}, Lbd/b;->p()V

    mul-int/lit8 p3, p2, 0x2

    invoke-virtual {v1, p3}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p1, p2, v2}, Lbd/l;->n(ILjava/lang/Object;)V

    return-object p3

    :cond_43
    invoke-virtual {p1, p2}, Lbd/l;->l(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_b9

    sget-object v6, Lbd/f;->e:Led/z;

    if-ne v0, v6, :cond_4e

    goto :goto_b9

    :cond_4e
    sget-object v6, Lbd/f;->d:Led/z;

    if-ne v0, v6, :cond_67

    sget-object v6, Lbd/f;->i:Led/z;

    invoke-virtual {p1, p2, v0, v6}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    invoke-virtual {p0}, Lbd/b;->p()V

    mul-int/lit8 p3, p2, 0x2

    invoke-virtual {v1, p3}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p1, p2, v2}, Lbd/l;->n(ILjava/lang/Object;)V

    return-object p3

    :cond_67
    sget-object v6, Lbd/f;->j:Led/z;

    if-ne v0, v6, :cond_6e

    sget-object p1, Lbd/f;->o:Led/z;

    return-object p1

    :cond_6e
    sget-object v7, Lbd/f;->h:Led/z;

    if-ne v0, v7, :cond_75

    sget-object p1, Lbd/f;->o:Led/z;

    return-object p1

    :cond_75
    sget-object v7, Lbd/f;->l:Led/z;

    if-ne v0, v7, :cond_7f

    invoke-virtual {p0}, Lbd/b;->p()V

    sget-object p1, Lbd/f;->o:Led/z;

    return-object p1

    :cond_7f
    sget-object v7, Lbd/f;->g:Led/z;

    if-eq v0, v7, :cond_43

    sget-object v7, Lbd/f;->f:Led/z;

    invoke-virtual {p1, p2, v0, v7}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_43

    instance-of p3, v0, Lbd/y;

    if-eqz p3, :cond_93

    check-cast v0, Lbd/y;

    iget-object v0, v0, Lbd/y;->a:Lzc/k2;

    :cond_93
    invoke-virtual {p0, v0, p1, p2}, Lbd/b;->G(Ljava/lang/Object;Lbd/l;I)Z

    move-result p4

    if-eqz p4, :cond_ab

    sget-object p3, Lbd/f;->i:Led/z;

    invoke-virtual {p1, p2, p3}, Lbd/l;->o(ILjava/lang/Object;)V

    invoke-virtual {p0}, Lbd/b;->p()V

    mul-int/lit8 p3, p2, 0x2

    invoke-virtual {v1, p3}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p1, p2, v2}, Lbd/l;->n(ILjava/lang/Object;)V

    return-object p3

    :cond_ab
    invoke-virtual {p1, p2, v6}, Lbd/l;->o(ILjava/lang/Object;)V

    invoke-virtual {p1}, Led/x;->i()V

    if-eqz p3, :cond_b6

    invoke-virtual {p0}, Lbd/b;->p()V

    :cond_b6
    sget-object p1, Lbd/f;->o:Led/z;

    return-object p1

    :cond_b9
    :goto_b9
    invoke-virtual {v5, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v6

    and-long/2addr v6, v3

    cmp-long v8, p3, v6

    if-gez v8, :cond_d0

    sget-object v6, Lbd/f;->h:Led/z;

    invoke-virtual {p1, p2, v0, v6}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    invoke-virtual {p0}, Lbd/b;->p()V

    sget-object p1, Lbd/f;->o:Led/z;

    return-object p1

    :cond_d0
    if-nez p5, :cond_d5

    sget-object p1, Lbd/f;->n:Led/z;

    return-object p1

    :cond_d5
    invoke-virtual {p1, p2, v0, p5}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    invoke-virtual {p0}, Lbd/b;->p()V

    sget-object p1, Lbd/f;->m:Led/z;

    return-object p1
.end method

.method public final I(Lbd/l;ILjava/lang/Object;JLjava/lang/Object;Z)I
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lbd/l<",
            "TE;>;ITE;J",
            "Ljava/lang/Object;",
            "Z)I"
        }
    .end annotation

    :cond_0
    invoke-virtual {p1, p2}, Lbd/l;->l(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x4

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_34

    invoke-virtual {p0, p4, p5}, Lbd/b;->k(J)Z

    move-result v0

    if-eqz v0, :cond_1a

    if-nez p7, :cond_1a

    sget-object v0, Lbd/f;->d:Led/z;

    invoke-virtual {p1, p2, v3, v0}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_40

    :cond_1a
    if-eqz p7, :cond_28

    sget-object v0, Lbd/f;->j:Led/z;

    invoke-virtual {p1, p2, v3, v0}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Led/x;->i()V

    return v1

    :cond_28
    if-nez p6, :cond_2c

    const/4 p1, 0x3

    return p1

    :cond_2c
    invoke-virtual {p1, p2, v3, p6}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x2

    return p1

    :cond_34
    sget-object v4, Lbd/f;->e:Led/z;

    if-ne v0, v4, :cond_41

    sget-object v1, Lbd/f;->d:Led/z;

    invoke-virtual {p1, p2, v0, v1}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_40
    return v2

    :cond_41
    sget-object p4, Lbd/f;->k:Led/z;

    const/4 p5, 0x5

    if-ne v0, p4, :cond_4a

    invoke-virtual {p1, p2, v3}, Lbd/l;->n(ILjava/lang/Object;)V

    return p5

    :cond_4a
    sget-object p6, Lbd/f;->h:Led/z;

    if-ne v0, p6, :cond_52

    invoke-virtual {p1, p2, v3}, Lbd/l;->n(ILjava/lang/Object;)V

    return p5

    :cond_52
    sget-object p6, Lbd/f;->l:Led/z;

    if-ne v0, p6, :cond_5d

    invoke-virtual {p1, p2, v3}, Lbd/l;->n(ILjava/lang/Object;)V

    invoke-virtual {p0}, Lbd/b;->n()Z

    return v1

    :cond_5d
    invoke-virtual {p1, p2, v3}, Lbd/l;->n(ILjava/lang/Object;)V

    instance-of p6, v0, Lbd/y;

    if-eqz p6, :cond_68

    check-cast v0, Lbd/y;

    iget-object v0, v0, Lbd/y;->a:Lzc/k2;

    :cond_68
    invoke-virtual {p0, v0, p3}, Lbd/b;->F(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_75

    sget-object p3, Lbd/f;->i:Led/z;

    invoke-virtual {p1, p2, p3}, Lbd/l;->o(ILjava/lang/Object;)V

    const/4 p1, 0x0

    return p1

    :cond_75
    iget-object p3, p1, Lbd/l;->f:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    mul-int/lit8 p6, p2, 0x2

    add-int/2addr p6, v2

    invoke-virtual {p3, p6, p4}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->getAndSet(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    if-eq p3, p4, :cond_83

    invoke-virtual {p1, p2, v2}, Lbd/l;->m(IZ)V

    :cond_83
    return p5
.end method

.method public final J(J)V
    .registers 22

    move-object/from16 v1, p0

    invoke-virtual {v1}, Lbd/b;->z()Z

    move-result v0

    if-eqz v0, :cond_a

    goto/16 :goto_78

    :cond_a
    :goto_a
    sget-object v6, Lbd/b;->d:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v6, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v2

    cmp-long v0, v2, p1

    if-lez v0, :cond_8c

    sget v0, Lbd/f;->c:I

    const/4 v7, 0x0

    const/4 v2, 0x0

    :goto_18
    sget-object v3, Lbd/b;->e:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    const-wide v8, 0x3fffffffffffffffL    # 1.9999999999999998

    if-ge v2, v0, :cond_3a

    invoke-virtual {v6, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v4

    invoke-virtual {v3, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v10

    and-long/2addr v8, v10

    cmp-long v3, v4, v8

    if-nez v3, :cond_37

    invoke-virtual {v6, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v8

    cmp-long v3, v4, v8

    if-nez v3, :cond_37

    goto :goto_78

    :cond_37
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    :cond_3a
    move-object v0, v3

    :goto_3b
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v2

    and-long v4, v2, v8

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    add-long/2addr v4, v10

    invoke-virtual/range {v0 .. v5}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->compareAndSet(Ljava/lang/Object;JJ)Z

    move-result v2

    if-eqz v2, :cond_89

    :goto_4a
    invoke-virtual {v6, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v2

    move-wide v4, v2

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v2

    and-long v12, v2, v8

    and-long v14, v2, v10

    const-wide/16 v16, 0x0

    cmp-long v18, v14, v16

    if-eqz v18, :cond_5f

    const/4 v14, 0x1

    goto :goto_60

    :cond_5f
    const/4 v14, 0x0

    :goto_60
    cmp-long v15, v4, v12

    if-nez v15, :cond_7c

    invoke-virtual {v6, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v15

    cmp-long v17, v4, v15

    if-nez v17, :cond_7c

    :goto_6c
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v2

    and-long v4, v2, v8

    invoke-virtual/range {v0 .. v5}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->compareAndSet(Ljava/lang/Object;JJ)Z

    move-result v2

    if-eqz v2, :cond_79

    :goto_78
    return-void

    :cond_79
    move-object/from16 v1, p0

    goto :goto_6c

    :cond_7c
    if-nez v14, :cond_86

    add-long v4, v10, v12

    move-object/from16 v1, p0

    invoke-virtual/range {v0 .. v5}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->compareAndSet(Ljava/lang/Object;JJ)Z

    goto :goto_4a

    :cond_86
    move-object/from16 v1, p0

    goto :goto_4a

    :cond_89
    move-object/from16 v1, p0

    goto :goto_3b

    :cond_8c
    move-object/from16 v1, p0

    goto/16 :goto_a
.end method

.method public final a(Ljava/util/concurrent/CancellationException;)V
    .registers 3

    if-nez p1, :cond_9

    new-instance p1, Ljava/util/concurrent/CancellationException;

    const-string v0, "Channel was cancelled"

    invoke-direct {p1, v0}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    :cond_9
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lbd/b;->l(Ljava/lang/Throwable;Z)Z

    return-void
.end method

.method public b(Lgc/d;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 26

    move-object/from16 v1, p0

    sget-object v0, Lbd/b;->f:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lbd/l;

    :cond_a
    :goto_a
    sget-object v9, Lbd/b;->b:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v9, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    move-result-wide v3

    const-wide v10, 0xfffffffffffffffL

    and-long v5, v3, v10

    const/4 v12, 0x0

    invoke-virtual {v1, v3, v4, v12}, Lbd/b;->w(JZ)Z

    move-result v8

    sget v13, Lbd/f;->b:I

    int-to-long v3, v13

    div-long v14, v5, v3

    rem-long v3, v5, v3

    long-to-int v3, v3

    move-wide/from16 v16, v10

    iget-wide v10, v2, Led/x;->c:J

    sget-object v4, Lhc/a;->a:Lhc/a;

    cmp-long v7, v10, v14

    if-eqz v7, :cond_3e

    invoke-static {v1, v14, v15, v2}, Lbd/b;->d(Lbd/b;JLbd/l;)Lbd/l;

    move-result-object v7

    if-nez v7, :cond_3d

    if-eqz v8, :cond_a

    invoke-virtual/range {p0 .. p2}, Lbd/b;->B(Lgc/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_15f

    return-object v0

    :cond_3d
    move-object v2, v7

    :cond_3e
    const/4 v7, 0x0

    move-object v10, v4

    move-object/from16 v4, p2

    invoke-static/range {v1 .. v8}, Lbd/b;->i(Lbd/b;Lbd/l;ILjava/lang/Object;JLjava/lang/Object;Z)I

    move-result v7

    if-eqz v7, :cond_15c

    const/4 v11, 0x1

    if-eq v7, v11, :cond_15f

    const/4 v14, 0x2

    if-eq v7, v14, :cond_14e

    sget-object v15, Lbd/b;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    const/4 v4, 0x5

    const/4 v8, 0x4

    const/4 v12, 0x3

    if-eq v7, v12, :cond_70

    if-eq v7, v8, :cond_5e

    if-eq v7, v4, :cond_5a

    goto :goto_a

    :cond_5a
    invoke-virtual {v2}, Led/d;->b()V

    goto :goto_a

    :cond_5e
    invoke-virtual {v15, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v3

    cmp-long v0, v5, v3

    if-gez v0, :cond_69

    invoke-virtual {v2}, Led/d;->b()V

    :cond_69
    invoke-virtual/range {p0 .. p2}, Lbd/b;->B(Lgc/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v10, :cond_15f

    return-object v0

    :cond_70
    invoke-static/range {p1 .. p1}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object v7

    invoke-static {v7}, Lcc/f;->e(Lgc/d;)Lzc/i;

    move-result-object v7

    const/16 v19, 0x4

    const/4 v8, 0x0

    move-object/from16 v4, p2

    const/4 v12, 0x4

    :try_start_7e
    invoke-static/range {v1 .. v8}, Lbd/b;->i(Lbd/b;Lbd/l;ILjava/lang/Object;JLjava/lang/Object;Z)I

    move-result v8
    :try_end_82
    .catchall {:try_start_7e .. :try_end_82} :catchall_c4

    if-eqz v8, :cond_13a

    if-eq v8, v11, :cond_117

    if-eq v8, v14, :cond_135

    if-eq v8, v12, :cond_128

    const-string v13, "unexpected"

    const/4 v3, 0x5

    if-ne v8, v3, :cond_121

    :try_start_8f
    invoke-virtual {v2}, Led/d;->b()V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lbd/l;

    :goto_98
    invoke-virtual {v9, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    move-result-wide v2

    and-long v5, v2, v16

    const/4 v8, 0x0

    invoke-virtual {v1, v2, v3, v8}, Lbd/b;->w(JZ)Z

    move-result v2

    sget v3, Lbd/f;->b:I

    move-object/from16 v18, v9

    int-to-long v8, v3

    move-object/from16 v20, v13

    div-long v12, v5, v8

    rem-long v8, v5, v8

    long-to-int v9, v8

    move-object/from16 v21, v15

    iget-wide v14, v0, Led/x;->c:J

    cmp-long v8, v14, v12

    if-eqz v8, :cond_d1

    invoke-static {v1, v12, v13, v0}, Lbd/b;->d(Lbd/b;JLbd/l;)Lbd/l;

    move-result-object v8

    if-nez v8, :cond_d0

    if-eqz v2, :cond_c7

    :cond_bf
    :goto_bf
    invoke-static {v1, v4, v7}, Lbd/b;->h(Lbd/b;Ljava/lang/Object;Lzc/i;)V

    goto/16 :goto_13e

    :catchall_c4
    move-exception v0

    goto/16 :goto_14a

    :cond_c7
    :goto_c7
    move-object/from16 v9, v18

    move-object/from16 v13, v20

    move-object/from16 v15, v21

    const/4 v12, 0x4

    const/4 v14, 0x2

    goto :goto_98

    :cond_d0
    move-object v0, v8

    :cond_d1
    move v8, v2

    move-object v2, v0

    move v0, v3

    move v3, v9

    const/4 v9, 0x0

    invoke-static/range {v1 .. v8}, Lbd/b;->i(Lbd/b;Lbd/l;ILjava/lang/Object;JLjava/lang/Object;Z)I

    move-result v12

    move/from16 v22, v8

    move-object v8, v2

    move/from16 v2, v22

    if-eqz v12, :cond_11d

    if-eq v12, v11, :cond_117

    const/4 v13, 0x2

    if-eq v12, v13, :cond_10b

    const/4 v14, 0x3

    if-eq v12, v14, :cond_103

    const/4 v0, 0x4

    if-eq v12, v0, :cond_f5

    const/4 v3, 0x5

    if-eq v12, v3, :cond_f0

    goto :goto_f3

    :cond_f0
    invoke-virtual {v8}, Led/d;->b()V

    :goto_f3
    move-object v0, v8

    goto :goto_c7

    :cond_f5
    move-object/from16 v0, v21

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v2

    cmp-long v0, v5, v2

    if-gez v0, :cond_bf

    invoke-virtual {v8}, Led/d;->b()V

    goto :goto_bf

    :cond_103
    new-instance v0, Ljava/lang/IllegalStateException;

    move-object/from16 v2, v20

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_10b
    if-eqz v2, :cond_111

    invoke-virtual {v8}, Led/x;->i()V

    goto :goto_bf

    :cond_111
    add-int v9, v3, v0

    invoke-virtual {v7, v8, v9}, Lzc/i;->b(Led/x;I)V

    goto :goto_13e

    :cond_117
    :goto_117
    sget-object v0, Lcc/r;->a:Lcc/r;

    invoke-virtual {v7, v0}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    goto :goto_13e

    :cond_11d
    invoke-virtual {v8}, Led/d;->b()V

    goto :goto_117

    :cond_121
    move-object v2, v13

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_128
    move-object v0, v15

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v8

    cmp-long v0, v5, v8

    if-gez v0, :cond_bf

    invoke-virtual {v2}, Led/d;->b()V

    goto :goto_bf

    :cond_135
    add-int/2addr v3, v13

    invoke-virtual {v7, v2, v3}, Lzc/i;->b(Led/x;I)V

    goto :goto_13e

    :cond_13a
    invoke-virtual {v2}, Led/d;->b()V
    :try_end_13d
    .catchall {:try_start_8f .. :try_end_13d} :catchall_c4

    goto :goto_117

    :goto_13e
    invoke-virtual {v7}, Lzc/i;->r()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v10, :cond_145

    goto :goto_147

    :cond_145
    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_147
    if-ne v0, v10, :cond_15f

    return-object v0

    :goto_14a
    invoke-virtual {v7}, Lzc/i;->z()V

    throw v0

    :cond_14e
    move-object/from16 v4, p2

    if-eqz v8, :cond_15f

    invoke-virtual {v2}, Led/x;->i()V

    invoke-virtual/range {p0 .. p2}, Lbd/b;->B(Lgc/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v10, :cond_15f

    return-object v0

    :cond_15c
    invoke-virtual {v2}, Led/d;->b()V

    :cond_15f
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

.method public final c(Lbd/r;)V
    .registers 6

    :cond_0
    sget-object v0, Lbd/b;->j:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    return-void

    :cond_a
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    :goto_10
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lbd/f;->q:Led/z;

    if-ne v1, v2, :cond_2f

    sget-object v3, Lbd/f;->r:Led/z;

    :cond_1a
    invoke-virtual {v0, p0, v2, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-virtual {p0}, Lbd/b;->r()Ljava/lang/Throwable;

    move-result-object v0

    invoke-virtual {p1, v0}, Lbd/r;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_28
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eq v1, v2, :cond_1a

    goto :goto_10

    :cond_2f
    sget-object p1, Lbd/f;->r:Led/z;

    if-ne v1, p1, :cond_3b

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Another handler was already registered and successfully invoked"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3b
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Another handler is already registered: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public e(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    sget-object v8, Lbd/b;->b:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v8, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v1

    const/4 v9, 0x0

    invoke-virtual {p0, v1, v2, v9}, Lbd/b;->w(JZ)Z

    move-result v3

    const/4 v10, 0x1

    const-wide v11, 0xfffffffffffffffL

    if-eqz v3, :cond_15

    const/4 v1, 0x0

    goto :goto_1b

    :cond_15
    and-long/2addr v1, v11

    invoke-virtual {p0, v1, v2}, Lbd/b;->k(J)Z

    move-result v1

    xor-int/2addr v1, v10

    :goto_1b
    sget-object v13, Lbd/k;->b:Lbd/k$b;

    if-eqz v1, :cond_20

    return-object v13

    :cond_20
    sget-object v6, Lbd/f;->j:Led/z;

    sget-object v1, Lbd/b;->f:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lbd/l;

    :goto_2a
    invoke-virtual {v8, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    move-result-wide v2

    and-long v4, v2, v11

    invoke-virtual {p0, v2, v3, v9}, Lbd/b;->w(JZ)Z

    move-result v7

    sget v14, Lbd/f;->b:I

    int-to-long v2, v14

    div-long v11, v4, v2

    rem-long v2, v4, v2

    long-to-int v2, v2

    iget-wide v9, v1, Led/x;->c:J

    cmp-long v3, v9, v11

    if-eqz v3, :cond_5d

    invoke-static {p0, v11, v12, v1}, Lbd/b;->d(Lbd/b;JLbd/l;)Lbd/l;

    move-result-object v3

    if-nez v3, :cond_5c

    if-eqz v7, :cond_54

    invoke-virtual {p0}, Lbd/b;->t()Ljava/lang/Throwable;

    move-result-object v1

    new-instance v2, Lbd/k$a;

    invoke-direct {v2, v1}, Lbd/k$a;-><init>(Ljava/lang/Throwable;)V

    return-object v2

    :cond_54
    :goto_54
    const/4 v9, 0x0

    const/4 v10, 0x1

    const-wide v11, 0xfffffffffffffffL

    goto :goto_2a

    :cond_5c
    move-object v1, v3

    :cond_5d
    move-object v0, p0

    move-object/from16 v3, p1

    invoke-static/range {v0 .. v7}, Lbd/b;->i(Lbd/b;Lbd/l;ILjava/lang/Object;JLjava/lang/Object;Z)I

    move-result v9

    if-eqz v9, :cond_bd

    const/4 v3, 0x1

    if-eq v9, v3, :cond_ba

    const/4 v10, 0x2

    if-eq v9, v10, :cond_99

    const/4 v2, 0x3

    if-eq v9, v2, :cond_91

    const/4 v2, 0x4

    if-eq v9, v2, :cond_7a

    const/4 v2, 0x5

    if-eq v9, v2, :cond_76

    goto :goto_54

    :cond_76
    invoke-virtual {v1}, Led/d;->b()V

    goto :goto_54

    :cond_7a
    sget-object v2, Lbd/b;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v2, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v2

    cmp-long v6, v4, v2

    if-gez v6, :cond_87

    invoke-virtual {v1}, Led/d;->b()V

    :cond_87
    invoke-virtual {p0}, Lbd/b;->t()Ljava/lang/Throwable;

    move-result-object v1

    new-instance v2, Lbd/k$a;

    invoke-direct {v2, v1}, Lbd/k$a;-><init>(Ljava/lang/Throwable;)V

    return-object v2

    :cond_91
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "unexpected"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_99
    if-eqz v7, :cond_a8

    invoke-virtual {v1}, Led/x;->i()V

    invoke-virtual {p0}, Lbd/b;->t()Ljava/lang/Throwable;

    move-result-object v1

    new-instance v2, Lbd/k$a;

    invoke-direct {v2, v1}, Lbd/k$a;-><init>(Ljava/lang/Throwable;)V

    return-object v2

    :cond_a8
    instance-of v3, v6, Lzc/k2;

    if-eqz v3, :cond_af

    check-cast v6, Lzc/k2;

    goto :goto_b0

    :cond_af
    const/4 v6, 0x0

    :goto_b0
    if-eqz v6, :cond_b6

    add-int/2addr v2, v14

    invoke-interface {v6, v1, v2}, Lzc/k2;->b(Led/x;I)V

    :cond_b6
    invoke-virtual {v1}, Led/x;->i()V

    return-object v13

    :cond_ba
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :cond_bd
    invoke-virtual {v1}, Led/d;->b()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1
.end method

.method public final f()Ljava/lang/Object;
    .registers 14

    sget-object v0, Lbd/b;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v1

    sget-object v3, Lbd/b;->b:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v3, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v3

    const/4 v5, 0x1

    invoke-virtual {p0, v3, v4, v5}, Lbd/b;->w(JZ)Z

    move-result v5

    if-eqz v5, :cond_1d

    invoke-virtual {p0}, Lbd/b;->r()Ljava/lang/Throwable;

    move-result-object v0

    new-instance v1, Lbd/k$a;

    invoke-direct {v1, v0}, Lbd/k$a;-><init>(Ljava/lang/Throwable;)V

    return-object v1

    :cond_1d
    const-wide v5, 0xfffffffffffffffL

    and-long/2addr v3, v5

    sget-object v5, Lbd/k;->b:Lbd/k$b;

    cmp-long v6, v1, v3

    if-ltz v6, :cond_2a

    return-object v5

    :cond_2a
    sget-object v12, Lbd/f;->k:Led/z;

    sget-object v1, Lbd/b;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lbd/l;

    :goto_34
    invoke-virtual {p0}, Lbd/b;->x()Z

    move-result v2

    if-eqz v2, :cond_44

    invoke-virtual {p0}, Lbd/b;->r()Ljava/lang/Throwable;

    move-result-object v0

    new-instance v1, Lbd/k$a;

    invoke-direct {v1, v0}, Lbd/k$a;-><init>(Ljava/lang/Throwable;)V

    return-object v1

    :cond_44
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    move-result-wide v10

    sget v2, Lbd/f;->b:I

    int-to-long v2, v2

    div-long v6, v10, v2

    rem-long v2, v10, v2

    long-to-int v9, v2

    iget-wide v2, v1, Led/x;->c:J

    cmp-long v4, v2, v6

    if-eqz v4, :cond_60

    invoke-virtual {p0, v6, v7, v1}, Lbd/b;->q(JLbd/l;)Lbd/l;

    move-result-object v2

    if-nez v2, :cond_5d

    goto :goto_34

    :cond_5d
    move-object v8, v2

    :goto_5e
    move-object v7, p0

    goto :goto_62

    :cond_60
    move-object v8, v1

    goto :goto_5e

    :goto_62
    invoke-virtual/range {v7 .. v12}, Lbd/b;->H(Lbd/l;IJLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v8

    sget-object v3, Lbd/f;->m:Led/z;

    if-ne v1, v3, :cond_7f

    instance-of v0, v12, Lzc/k2;

    if-eqz v0, :cond_72

    check-cast v12, Lzc/k2;

    goto :goto_73

    :cond_72
    const/4 v12, 0x0

    :goto_73
    if-eqz v12, :cond_78

    invoke-interface {v12, v2, v9}, Lzc/k2;->b(Led/x;I)V

    :cond_78
    invoke-virtual {p0, v10, v11}, Lbd/b;->J(J)V

    invoke-virtual {v2}, Led/x;->i()V

    return-object v5

    :cond_7f
    sget-object v3, Lbd/f;->o:Led/z;

    if-ne v1, v3, :cond_90

    invoke-virtual {p0}, Lbd/b;->u()J

    move-result-wide v3

    cmp-long v1, v10, v3

    if-gez v1, :cond_8e

    invoke-virtual {v2}, Led/d;->b()V

    :cond_8e
    move-object v1, v2

    goto :goto_34

    :cond_90
    sget-object v0, Lbd/f;->n:Led/z;

    if-eq v1, v0, :cond_98

    invoke-virtual {v2}, Led/d;->b()V

    return-object v1

    :cond_98
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "unexpected"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final g(Ljava/lang/Throwable;)Z
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lbd/b;->l(Ljava/lang/Throwable;Z)Z

    move-result p1

    return p1
.end method

.method public final j(Ldd/h;)Ljava/lang/Object;
    .registers 2

    invoke-static {p0, p1}, Lbd/b;->C(Lbd/b;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final k(J)Z
    .registers 7

    sget-object v0, Lbd/b;->d:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1b

    sget-object v0, Lbd/b;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v0

    iget v2, p0, Lbd/b;->a:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    cmp-long v2, p1, v0

    if-gez v2, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p1, 0x0

    return p1

    :cond_1b
    :goto_1b
    const/4 p1, 0x1

    return p1
.end method

.method public final l(Ljava/lang/Throwable;Z)Z
    .registers 15

    const/16 v0, 0x3c

    const-wide v1, 0xfffffffffffffffL

    sget-object v3, Lbd/b;->b:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    const/4 v9, 0x1

    if-eqz p2, :cond_24

    :cond_c
    invoke-virtual {v3, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v5

    shr-long v7, v5, v0

    long-to-int v4, v7

    if-nez v4, :cond_24

    and-long v7, v5, v1

    sget-object v4, Lbd/f;->a:Lbd/l;

    int-to-long v10, v9

    shl-long/2addr v10, v0

    add-long/2addr v7, v10

    move-object v4, p0

    invoke-virtual/range {v3 .. v8}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->compareAndSet(Ljava/lang/Object;JJ)Z

    move-result v5

    if-eqz v5, :cond_c

    goto :goto_25

    :cond_24
    move-object v4, p0

    :goto_25
    sget-object v5, Lbd/f;->s:Led/z;

    :cond_27
    sget-object v6, Lbd/b;->i:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v6, p0, v5, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_31

    const/4 v10, 0x1

    goto :goto_39

    :cond_31
    invoke-virtual {v6, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eq v6, v5, :cond_27

    const/4 p1, 0x0

    const/4 v10, 0x0

    :goto_39
    const/4 v11, 0x3

    if-eqz p2, :cond_4c

    :cond_3c
    invoke-virtual {v3, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v5

    and-long p1, v5, v1

    int-to-long v7, v11

    shl-long/2addr v7, v0

    add-long/2addr v7, p1

    invoke-virtual/range {v3 .. v8}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->compareAndSet(Ljava/lang/Object;JJ)Z

    move-result p1

    if-eqz p1, :cond_3c

    goto :goto_69

    :cond_4c
    invoke-virtual {v3, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v5

    shr-long p1, v5, v0

    long-to-int p2, p1

    if-eqz p2, :cond_5e

    if-eq p2, v9, :cond_58

    goto :goto_69

    :cond_58
    and-long p1, v5, v1

    int-to-long v7, v11

    :goto_5b
    shl-long/2addr v7, v0

    add-long/2addr v7, p1

    goto :goto_63

    :cond_5e
    and-long p1, v5, v1

    const/4 v7, 0x2

    int-to-long v7, v7

    goto :goto_5b

    :goto_63
    invoke-virtual/range {v3 .. v8}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->compareAndSet(Ljava/lang/Object;JJ)Z

    move-result p1

    if-eqz p1, :cond_4c

    :goto_69
    invoke-virtual {p0}, Lbd/b;->n()Z

    if-eqz v10, :cond_98

    :goto_6e
    sget-object p1, Lbd/b;->j:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_79

    sget-object v0, Lbd/f;->q:Led/z;

    goto :goto_7b

    :cond_79
    sget-object v0, Lbd/f;->r:Led/z;

    :cond_7b
    :goto_7b
    invoke-virtual {p1, p0, p2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_91

    if-nez p2, :cond_84

    goto :goto_98

    :cond_84
    invoke-static {v9, p2}, Lkotlin/jvm/internal/d0;->b(ILjava/lang/Object;)V

    check-cast p2, Lpc/l;

    invoke-virtual {p0}, Lbd/b;->r()Ljava/lang/Throwable;

    move-result-object p1

    invoke-interface {p2, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return v10

    :cond_91
    invoke-virtual {p1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eq v1, p2, :cond_7b

    goto :goto_6e

    :cond_98
    :goto_98
    return v10
.end method

.method public final m(J)Lbd/l;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Lbd/l<",
            "TE;>;"
        }
    .end annotation

    sget-object v0, Lbd/b;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lbd/b;->f:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lbd/l;

    iget-wide v2, v1, Led/x;->c:J

    move-object v4, v0

    check-cast v4, Lbd/l;

    iget-wide v4, v4, Led/x;->c:J

    cmp-long v6, v2, v4

    if-lez v6, :cond_1a

    move-object v0, v1

    :cond_1a
    sget-object v1, Lbd/b;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lbd/l;

    iget-wide v2, v1, Led/x;->c:J

    move-object v4, v0

    check-cast v4, Lbd/l;

    iget-wide v4, v4, Led/x;->c:J

    cmp-long v6, v2, v4

    if-lez v6, :cond_2e

    move-object v0, v1

    :cond_2e
    check-cast v0, Led/d;

    :goto_30
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Led/d;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    sget-object v4, Led/c;->a:Led/z;

    if-ne v2, v4, :cond_3f

    goto :goto_49

    :cond_3f
    check-cast v2, Led/d;

    if-nez v2, :cond_131

    :cond_43
    invoke-virtual {v1, v0, v3, v4}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_129

    :goto_49
    check-cast v0, Lbd/l;

    invoke-virtual {p0}, Lbd/b;->y()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v4, -0x1

    if-eqz v1, :cond_a2

    move-object v1, v0

    :cond_54
    sget v5, Lbd/f;->b:I

    sub-int/2addr v5, v2

    :goto_57
    const-wide/16 v6, -0x1

    if-ge v4, v5, :cond_8e

    iget-wide v8, v1, Led/x;->c:J

    sget v10, Lbd/f;->b:I

    int-to-long v10, v10

    mul-long v8, v8, v10

    int-to-long v10, v5

    add-long/2addr v8, v10

    sget-object v10, Lbd/b;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v10, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v10

    cmp-long v12, v8, v10

    if-gez v12, :cond_70

    :goto_6e
    move-wide v8, v6

    goto :goto_9b

    :cond_70
    invoke-virtual {v1, v5}, Lbd/l;->l(I)Ljava/lang/Object;

    move-result-object v10

    if-eqz v10, :cond_80

    sget-object v11, Lbd/f;->e:Led/z;

    if-ne v10, v11, :cond_7b

    goto :goto_80

    :cond_7b
    sget-object v11, Lbd/f;->d:Led/z;

    if-ne v10, v11, :cond_8b

    goto :goto_9b

    :cond_80
    :goto_80
    sget-object v11, Lbd/f;->l:Led/z;

    invoke-virtual {v1, v5, v10, v11}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_70

    invoke-virtual {v1}, Led/x;->i()V

    :cond_8b
    add-int/lit8 v5, v5, -0x1

    goto :goto_57

    :cond_8e
    sget-object v5, Led/d;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v5, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Led/d;

    check-cast v1, Lbd/l;

    if-nez v1, :cond_54

    goto :goto_6e

    :goto_9b
    cmp-long v1, v8, v6

    if-eqz v1, :cond_a2

    invoke-virtual {p0, v8, v9}, Lbd/b;->o(J)V

    :cond_a2
    move-object v1, v0

    :goto_a3
    if-eqz v1, :cond_107

    sget v5, Lbd/f;->b:I

    sub-int/2addr v5, v2

    :goto_a8
    if-ge v4, v5, :cond_fc

    iget-wide v6, v1, Led/x;->c:J

    sget v8, Lbd/f;->b:I

    int-to-long v8, v8

    mul-long v6, v6, v8

    int-to-long v8, v5

    add-long/2addr v6, v8

    cmp-long v8, v6, p1

    if-ltz v8, :cond_107

    :cond_b7
    invoke-virtual {v1, v5}, Lbd/l;->l(I)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_ee

    sget-object v7, Lbd/f;->e:Led/z;

    if-ne v6, v7, :cond_c2

    goto :goto_ee

    :cond_c2
    instance-of v7, v6, Lbd/y;

    if-eqz v7, :cond_da

    sget-object v7, Lbd/f;->l:Led/z;

    invoke-virtual {v1, v5, v6, v7}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b7

    check-cast v6, Lbd/y;

    iget-object v6, v6, Lbd/y;->a:Lzc/k2;

    invoke-static {v3, v6}, Led/j;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v5, v2}, Lbd/l;->m(IZ)V

    goto :goto_f9

    :cond_da
    instance-of v7, v6, Lzc/k2;

    if-eqz v7, :cond_f9

    sget-object v7, Lbd/f;->l:Led/z;

    invoke-virtual {v1, v5, v6, v7}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b7

    invoke-static {v3, v6}, Led/j;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v5, v2}, Lbd/l;->m(IZ)V

    goto :goto_f9

    :cond_ee
    :goto_ee
    sget-object v7, Lbd/f;->l:Led/z;

    invoke-virtual {v1, v5, v6, v7}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b7

    invoke-virtual {v1}, Led/x;->i()V

    :cond_f9
    :goto_f9
    add-int/lit8 v5, v5, -0x1

    goto :goto_a8

    :cond_fc
    sget-object v5, Led/d;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v5, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Led/d;

    check-cast v1, Lbd/l;

    goto :goto_a3

    :cond_107
    if-eqz v3, :cond_128

    instance-of p1, v3, Ljava/util/ArrayList;

    if-nez p1, :cond_113

    check-cast v3, Lzc/k2;

    invoke-virtual {p0, v3, v2}, Lbd/b;->E(Lzc/k2;Z)V

    return-object v0

    :cond_113
    check-cast v3, Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p1

    sub-int/2addr p1, v2

    :goto_11a
    if-ge v4, p1, :cond_128

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lzc/k2;

    invoke-virtual {p0, p2, v2}, Lbd/b;->E(Lzc/k2;Z)V

    add-int/lit8 p1, p1, -0x1

    goto :goto_11a

    :cond_128
    return-object v0

    :cond_129
    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_43

    goto/16 :goto_30

    :cond_131
    move-object v0, v2

    goto/16 :goto_30
.end method

.method public final n()Z
    .registers 4

    sget-object v0, Lbd/b;->b:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v0

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lbd/b;->w(JZ)Z

    move-result v0

    return v0
.end method

.method public final o(J)V
    .registers 13

    sget-object v0, Lbd/b;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lbd/l;

    :cond_8
    :goto_8
    sget-object v1, Lbd/b;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v3

    iget v2, p0, Lbd/b;->a:I

    int-to-long v5, v2

    add-long/2addr v5, v3

    sget-object v2, Lbd/b;->d:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v2, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v7

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    cmp-long v2, p1, v5

    if-gez v2, :cond_21

    return-void

    :cond_21
    const-wide/16 v5, 0x1

    add-long/2addr v5, v3

    move-object v2, p0

    invoke-virtual/range {v1 .. v6}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->compareAndSet(Ljava/lang/Object;JJ)Z

    move-result v1

    if-eqz v1, :cond_8

    sget v1, Lbd/f;->b:I

    int-to-long v5, v1

    div-long v7, v3, v5

    rem-long v5, v3, v5

    long-to-int v1, v5

    iget-wide v5, v0, Led/x;->c:J

    cmp-long v9, v5, v7

    if-eqz v9, :cond_41

    invoke-virtual {p0, v7, v8, v0}, Lbd/b;->q(JLbd/l;)Lbd/l;

    move-result-object v5

    if-nez v5, :cond_40

    goto :goto_8

    :cond_40
    move-object v0, v5

    :cond_41
    const/4 v7, 0x0

    move-wide v5, v3

    move-object v3, v0

    move v4, v1

    invoke-virtual/range {v2 .. v7}, Lbd/b;->H(Lbd/l;IJLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lbd/f;->o:Led/z;

    if-ne v0, v1, :cond_59

    invoke-virtual {p0}, Lbd/b;->u()J

    move-result-wide v0

    cmp-long v2, v5, v0

    if-gez v2, :cond_5c

    invoke-virtual {v3}, Led/d;->b()V

    goto :goto_5c

    :cond_59
    invoke-virtual {v3}, Led/d;->b()V

    :cond_5c
    :goto_5c
    move-object v0, v3

    goto :goto_8
.end method

.method public final p()V
    .registers 17

    move-object/from16 v1, p0

    invoke-virtual {v1}, Lbd/b;->z()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    sget-object v6, Lbd/b;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v6, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lbd/l;

    move-object v7, v0

    :goto_12
    sget-object v0, Lbd/b;->d:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    move-result-wide v8

    sget v0, Lbd/f;->b:I

    int-to-long v2, v0

    div-long v2, v8, v2

    invoke-virtual {v1}, Lbd/b;->u()J

    move-result-wide v4

    cmp-long v0, v4, v8

    if-gtz v0, :cond_38

    iget-wide v4, v7, Led/x;->c:J

    cmp-long v0, v4, v2

    if-gez v0, :cond_34

    invoke-virtual {v7}, Led/d;->c()Led/d;

    move-result-object v0

    if-eqz v0, :cond_34

    invoke-virtual {v1, v2, v3, v7}, Lbd/b;->A(JLbd/l;)V

    :cond_34
    invoke-static {v1}, Lbd/b;->v(Lbd/b;)V

    return-void

    :cond_38
    iget-wide v4, v7, Led/x;->c:J

    cmp-long v0, v4, v2

    if-eqz v0, :cond_d7

    sget-object v0, Lbd/e;->a:Lbd/e;

    :goto_40
    invoke-static {v7, v2, v3, v0}, Led/c;->a(Led/x;JLpc/p;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcc/f;->g(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_84

    invoke-static {v4}, Lcc/f;->f(Ljava/lang/Object;)Led/x;

    move-result-object v5

    :cond_4e
    :goto_4e
    invoke-virtual {v6, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Led/x;

    iget-wide v11, v10, Led/x;->c:J

    iget-wide v13, v5, Led/x;->c:J

    cmp-long v15, v11, v13

    if-ltz v15, :cond_5d

    goto :goto_84

    :cond_5d
    invoke-virtual {v5}, Led/x;->j()Z

    move-result v11

    if-nez v11, :cond_64

    goto :goto_40

    :cond_64
    invoke-virtual {v6, v1, v10, v5}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_74

    invoke-virtual {v10}, Led/x;->f()Z

    move-result v0

    if-eqz v0, :cond_84

    invoke-virtual {v10}, Led/d;->e()V

    goto :goto_84

    :cond_74
    invoke-virtual {v6, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    if-eq v11, v10, :cond_64

    invoke-virtual {v5}, Led/x;->f()Z

    move-result v10

    if-eqz v10, :cond_4e

    invoke-virtual {v5}, Led/d;->e()V

    goto :goto_4e

    :cond_84
    :goto_84
    invoke-static {v4}, Lcc/f;->g(Ljava/lang/Object;)Z

    move-result v0

    const/4 v10, 0x0

    if-eqz v0, :cond_95

    invoke-virtual {v1}, Lbd/b;->n()Z

    invoke-virtual {v1, v2, v3, v7}, Lbd/b;->A(JLbd/l;)V

    invoke-static {v1}, Lbd/b;->v(Lbd/b;)V

    goto :goto_d2

    :cond_95
    invoke-static {v4}, Lcc/f;->f(Ljava/lang/Object;)Led/x;

    move-result-object v0

    check-cast v0, Lbd/l;

    iget-wide v11, v0, Led/x;->c:J

    cmp-long v4, v11, v2

    if-lez v4, :cond_d1

    const-wide/16 v2, 0x1

    add-long/2addr v2, v8

    sget v0, Lbd/f;->b:I

    int-to-long v13, v0

    mul-long v4, v11, v13

    sget-object v0, Lbd/b;->d:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual/range {v0 .. v5}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->compareAndSet(Ljava/lang/Object;JJ)Z

    move-result v0

    if-eqz v0, :cond_cd

    mul-long v11, v11, v13

    sub-long/2addr v11, v8

    sget-object v0, Lbd/b;->e:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, v1, v11, v12}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->addAndGet(Ljava/lang/Object;J)J

    move-result-wide v2

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    and-long/2addr v2, v4

    const-wide/16 v11, 0x0

    cmp-long v13, v2, v11

    if-eqz v13, :cond_d2

    :goto_c3
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v2

    and-long/2addr v2, v4

    cmp-long v13, v2, v11

    if-eqz v13, :cond_d2

    goto :goto_c3

    :cond_cd
    invoke-static {v1}, Lbd/b;->v(Lbd/b;)V

    goto :goto_d2

    :cond_d1
    move-object v10, v0

    :cond_d2
    :goto_d2
    if-nez v10, :cond_d6

    goto/16 :goto_12

    :cond_d6
    move-object v7, v10

    :cond_d7
    sget v0, Lbd/f;->b:I

    int-to-long v2, v0

    rem-long v2, v8, v2

    long-to-int v0, v2

    invoke-virtual {v7, v0}, Lbd/l;->l(I)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lzc/k2;

    sget-object v4, Lbd/b;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    if-eqz v3, :cond_10d

    invoke-virtual {v4, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v10

    cmp-long v3, v8, v10

    if-ltz v3, :cond_10d

    sget-object v3, Lbd/f;->g:Led/z;

    invoke-virtual {v7, v0, v2, v3}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10d

    invoke-virtual {v1, v2, v7, v0}, Lbd/b;->G(Ljava/lang/Object;Lbd/l;I)Z

    move-result v2

    if-eqz v2, :cond_104

    sget-object v2, Lbd/f;->d:Led/z;

    invoke-virtual {v7, v0, v2}, Lbd/l;->o(ILjava/lang/Object;)V

    goto/16 :goto_192

    :cond_104
    sget-object v2, Lbd/f;->j:Led/z;

    invoke-virtual {v7, v0, v2}, Lbd/l;->o(ILjava/lang/Object;)V

    invoke-virtual {v7}, Led/x;->i()V

    goto :goto_14e

    :cond_10d
    :goto_10d
    invoke-virtual {v7, v0}, Lbd/l;->l(I)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lzc/k2;

    if-eqz v3, :cond_14a

    invoke-virtual {v4, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v10

    cmp-long v3, v8, v10

    if-gez v3, :cond_12d

    new-instance v3, Lbd/y;

    move-object v5, v2

    check-cast v5, Lzc/k2;

    invoke-direct {v3, v5}, Lbd/y;-><init>(Lzc/k2;)V

    invoke-virtual {v7, v0, v2, v3}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10d

    goto/16 :goto_192

    :cond_12d
    sget-object v3, Lbd/f;->g:Led/z;

    invoke-virtual {v7, v0, v2, v3}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10d

    invoke-virtual {v1, v2, v7, v0}, Lbd/b;->G(Ljava/lang/Object;Lbd/l;I)Z

    move-result v2

    if-eqz v2, :cond_141

    sget-object v2, Lbd/f;->d:Led/z;

    invoke-virtual {v7, v0, v2}, Lbd/l;->o(ILjava/lang/Object;)V

    goto :goto_192

    :cond_141
    sget-object v2, Lbd/f;->j:Led/z;

    invoke-virtual {v7, v0, v2}, Lbd/l;->o(ILjava/lang/Object;)V

    invoke-virtual {v7}, Led/x;->i()V

    goto :goto_14e

    :cond_14a
    sget-object v3, Lbd/f;->j:Led/z;

    if-ne v2, v3, :cond_153

    :goto_14e
    invoke-static {v1}, Lbd/b;->v(Lbd/b;)V

    goto/16 :goto_12

    :cond_153
    if-nez v2, :cond_15e

    sget-object v3, Lbd/f;->e:Led/z;

    invoke-virtual {v7, v0, v2, v3}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10d

    goto :goto_192

    :cond_15e
    sget-object v3, Lbd/f;->d:Led/z;

    if-ne v2, v3, :cond_163

    goto :goto_192

    :cond_163
    sget-object v3, Lbd/f;->h:Led/z;

    if-eq v2, v3, :cond_192

    sget-object v3, Lbd/f;->i:Led/z;

    if-eq v2, v3, :cond_192

    sget-object v3, Lbd/f;->k:Led/z;

    if-ne v2, v3, :cond_170

    goto :goto_192

    :cond_170
    sget-object v3, Lbd/f;->l:Led/z;

    if-ne v2, v3, :cond_175

    goto :goto_192

    :cond_175
    sget-object v3, Lbd/f;->f:Led/z;

    if-ne v2, v3, :cond_17a

    goto :goto_10d

    :cond_17a
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Unexpected cell state: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_192
    :goto_192
    invoke-static {v1}, Lbd/b;->v(Lbd/b;)V

    return-void
.end method

.method public final q(JLbd/l;)Lbd/l;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lbd/l<",
            "TE;>;)",
            "Lbd/l<",
            "TE;>;"
        }
    .end annotation

    sget-object v0, Lbd/f;->a:Lbd/l;

    sget-object v0, Lbd/e;->a:Lbd/e;

    :goto_4
    invoke-static {p3, p1, p2, v0}, Led/c;->a(Led/x;JLpc/p;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcc/f;->g(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4a

    invoke-static {v1}, Lcc/f;->f(Ljava/lang/Object;)Led/x;

    move-result-object v2

    :cond_12
    :goto_12
    sget-object v3, Lbd/b;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v3, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Led/x;

    iget-wide v5, v4, Led/x;->c:J

    iget-wide v7, v2, Led/x;->c:J

    cmp-long v9, v5, v7

    if-ltz v9, :cond_23

    goto :goto_4a

    :cond_23
    invoke-virtual {v2}, Led/x;->j()Z

    move-result v5

    if-nez v5, :cond_2a

    goto :goto_4

    :cond_2a
    invoke-virtual {v3, p0, v4, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3a

    invoke-virtual {v4}, Led/x;->f()Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-virtual {v4}, Led/d;->e()V

    goto :goto_4a

    :cond_3a
    invoke-virtual {v3, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eq v5, v4, :cond_2a

    invoke-virtual {v2}, Led/x;->f()Z

    move-result v3

    if-eqz v3, :cond_12

    invoke-virtual {v2}, Led/d;->e()V

    goto :goto_12

    :cond_4a
    :goto_4a
    invoke-static {v1}, Lcc/f;->g(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_67

    invoke-virtual {p0}, Lbd/b;->n()Z

    iget-wide p1, p3, Led/x;->c:J

    sget v0, Lbd/f;->b:I

    int-to-long v0, v0

    mul-long p1, p1, v0

    invoke-virtual {p0}, Lbd/b;->u()J

    move-result-wide v0

    cmp-long v3, p1, v0

    if-gez v3, :cond_e4

    invoke-virtual {p3}, Led/d;->b()V

    return-object v2

    :cond_67
    invoke-static {v1}, Lcc/f;->f(Ljava/lang/Object;)Led/x;

    move-result-object p3

    check-cast p3, Lbd/l;

    iget-wide v0, p3, Led/x;->c:J

    invoke-virtual {p0}, Lbd/b;->z()Z

    move-result v3

    if-nez v3, :cond_b7

    sget-object v3, Lbd/b;->d:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v3, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v3

    sget v5, Lbd/f;->b:I

    int-to-long v5, v5

    div-long/2addr v3, v5

    cmp-long v5, p1, v3

    if-gtz v5, :cond_b7

    :cond_83
    :goto_83
    sget-object v3, Lbd/b;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v3, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Led/x;

    iget-wide v5, v4, Led/x;->c:J

    cmp-long v7, v5, v0

    if-gez v7, :cond_b7

    invoke-virtual {p3}, Led/x;->j()Z

    move-result v5

    if-eqz v5, :cond_b7

    :cond_97
    invoke-virtual {v3, p0, v4, p3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a7

    invoke-virtual {v4}, Led/x;->f()Z

    move-result v3

    if-eqz v3, :cond_b7

    invoke-virtual {v4}, Led/d;->e()V

    goto :goto_b7

    :cond_a7
    invoke-virtual {v3, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eq v5, v4, :cond_97

    invoke-virtual {p3}, Led/x;->f()Z

    move-result v3

    if-eqz v3, :cond_83

    invoke-virtual {p3}, Led/d;->e()V

    goto :goto_83

    :cond_b7
    :goto_b7
    cmp-long v3, v0, p1

    if-lez v3, :cond_e5

    sget p1, Lbd/f;->b:I

    int-to-long p1, p1

    mul-long v7, v0, p1

    :cond_c0
    sget-object p1, Lbd/b;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v5

    cmp-long p1, v5, v7

    if-ltz p1, :cond_cb

    goto :goto_d4

    :cond_cb
    sget-object v3, Lbd/b;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    move-object v4, p0

    invoke-virtual/range {v3 .. v8}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->compareAndSet(Ljava/lang/Object;JJ)Z

    move-result p1

    if-eqz p1, :cond_c0

    :goto_d4
    sget p1, Lbd/f;->b:I

    int-to-long p1, p1

    mul-long v0, v0, p1

    invoke-virtual {p0}, Lbd/b;->u()J

    move-result-wide p1

    cmp-long v3, v0, p1

    if-gez v3, :cond_e4

    invoke-virtual {p3}, Led/d;->b()V

    :cond_e4
    return-object v2

    :cond_e5
    return-object p3
.end method

.method public final r()Ljava/lang/Throwable;
    .registers 2

    sget-object v0, Lbd/b;->i:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Throwable;

    return-object v0
.end method

.method public final s()Ljava/lang/Throwable;
    .registers 3

    invoke-virtual {p0}, Lbd/b;->r()Ljava/lang/Throwable;

    move-result-object v0

    if-nez v0, :cond_d

    new-instance v0, Lbd/n;

    const-string v1, "Channel was closed"

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    :cond_d
    return-object v0
.end method

.method public final t()Ljava/lang/Throwable;
    .registers 3

    invoke-virtual {p0}, Lbd/b;->r()Ljava/lang/Throwable;

    move-result-object v0

    if-nez v0, :cond_d

    new-instance v0, Lbd/o;

    const-string v1, "Channel was closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :cond_d
    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 18

    move-object/from16 v0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lbd/b;->b:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v2

    const/16 v4, 0x3c

    shr-long/2addr v2, v4

    long-to-int v3, v2

    const/4 v2, 0x3

    const/4 v4, 0x2

    if-eq v3, v4, :cond_1e

    if-eq v3, v2, :cond_18

    goto :goto_23

    :cond_18
    const-string v3, "cancelled,"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_23

    :cond_1e
    const-string v3, "closed,"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_23
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "capacity="

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, v0, Lbd/b;->a:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v5, 0x2c

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "data=["

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v2, v2, [Lbd/l;

    sget-object v3, Lbd/b;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v3, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const/4 v6, 0x0

    aput-object v3, v2, v6

    sget-object v3, Lbd/b;->f:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v3, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const/4 v7, 0x1

    aput-object v3, v2, v7

    sget-object v3, Lbd/b;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v3, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_6b
    :goto_6b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_80

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v8, v4

    check-cast v8, Lbd/l;

    sget-object v9, Lbd/f;->a:Lbd/l;

    if-eq v8, v9, :cond_6b

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6b

    :cond_80
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1f6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_95

    goto :goto_af

    :cond_95
    move-object v4, v3

    check-cast v4, Lbd/l;

    iget-wide v8, v4, Led/x;->c:J

    :cond_9a
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v10, v4

    check-cast v10, Lbd/l;

    iget-wide v10, v10, Led/x;->c:J

    cmp-long v12, v8, v10

    if-lez v12, :cond_a9

    move-object v3, v4

    move-wide v8, v10

    :cond_a9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_9a

    :goto_af
    check-cast v3, Lbd/l;

    sget-object v2, Lbd/b;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v10

    invoke-virtual {v0}, Lbd/b;->u()J

    move-result-wide v12

    :goto_bb
    sget v2, Lbd/f;->b:I

    const/4 v4, 0x0

    :goto_be
    if-ge v4, v2, :cond_1ce

    iget-wide v8, v3, Led/x;->c:J

    sget v14, Lbd/f;->b:I

    int-to-long v14, v14

    mul-long v8, v8, v14

    int-to-long v14, v4

    add-long/2addr v8, v14

    cmp-long v14, v8, v12

    if-ltz v14, :cond_d6

    cmp-long v15, v8, v10

    if-gez v15, :cond_d2

    goto :goto_d6

    :cond_d2
    const/16 v16, 0x1

    goto/16 :goto_1d9

    :cond_d6
    :goto_d6
    invoke-virtual {v3, v4}, Lbd/l;->l(I)Ljava/lang/Object;

    move-result-object v15

    iget-object v6, v3, Lbd/l;->f:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    const/16 v16, 0x1

    mul-int/lit8 v7, v4, 0x2

    invoke-virtual {v6, v7}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    instance-of v7, v15, Lzc/h;

    if-eqz v7, :cond_fe

    cmp-long v7, v8, v10

    if-gez v7, :cond_f2

    if-ltz v14, :cond_f2

    const-string v7, "receive"

    goto/16 :goto_197

    :cond_f2
    if-gez v14, :cond_fa

    if-ltz v7, :cond_fa

    const-string v7, "send"

    goto/16 :goto_197

    :cond_fa
    const-string v7, "cont"

    goto/16 :goto_197

    :cond_fe
    instance-of v7, v15, Lhd/b;

    if-eqz v7, :cond_118

    cmp-long v7, v8, v10

    if-gez v7, :cond_10c

    if-ltz v14, :cond_10c

    const-string v7, "onReceive"

    goto/16 :goto_197

    :cond_10c
    if-gez v14, :cond_114

    if-ltz v7, :cond_114

    const-string v7, "onSend"

    goto/16 :goto_197

    :cond_114
    const-string v7, "select"

    goto/16 :goto_197

    :cond_118
    instance-of v7, v15, Lbd/v;

    if-eqz v7, :cond_120

    const-string v7, "receiveCatching"

    goto/16 :goto_197

    :cond_120
    instance-of v7, v15, Lbd/b$b;

    if-eqz v7, :cond_128

    const-string v7, "sendBroadcast"

    goto/16 :goto_197

    :cond_128
    instance-of v7, v15, Lbd/y;

    if-eqz v7, :cond_140

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "EB("

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v8, 0x29

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_197

    :cond_140
    sget-object v7, Lbd/f;->f:Led/z;

    invoke-static {v15, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_14a

    const/4 v7, 0x1

    goto :goto_150

    :cond_14a
    sget-object v7, Lbd/f;->g:Led/z;

    invoke-static {v15, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    :goto_150
    if-eqz v7, :cond_155

    const-string v7, "resuming_sender"

    goto :goto_197

    :cond_155
    if-nez v15, :cond_159

    const/4 v7, 0x1

    goto :goto_15f

    :cond_159
    sget-object v7, Lbd/f;->e:Led/z;

    invoke-virtual {v15, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    :goto_15f
    if-eqz v7, :cond_163

    const/4 v7, 0x1

    goto :goto_169

    :cond_163
    sget-object v7, Lbd/f;->i:Led/z;

    invoke-static {v15, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    :goto_169
    if-eqz v7, :cond_16d

    const/4 v7, 0x1

    goto :goto_173

    :cond_16d
    sget-object v7, Lbd/f;->h:Led/z;

    invoke-static {v15, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    :goto_173
    if-eqz v7, :cond_177

    const/4 v7, 0x1

    goto :goto_17d

    :cond_177
    sget-object v7, Lbd/f;->k:Led/z;

    invoke-static {v15, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    :goto_17d
    if-eqz v7, :cond_181

    const/4 v7, 0x1

    goto :goto_187

    :cond_181
    sget-object v7, Lbd/f;->j:Led/z;

    invoke-static {v15, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    :goto_187
    if-eqz v7, :cond_18b

    const/4 v7, 0x1

    goto :goto_191

    :cond_18b
    sget-object v7, Lbd/f;->l:Led/z;

    invoke-static {v15, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    :goto_191
    if-nez v7, :cond_1c8

    invoke-virtual {v15}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_197
    if-eqz v6, :cond_1b6

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "("

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, "),"

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1c8

    :cond_1b6
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1c8
    :goto_1c8
    add-int/lit8 v4, v4, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x1

    goto/16 :goto_be

    :cond_1ce
    const/16 v16, 0x1

    invoke-virtual {v3}, Led/d;->c()Led/d;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lbd/l;

    if-nez v3, :cond_1f2

    :goto_1d9
    invoke-static {v1}, Lxc/o;->p0(Ljava/lang/CharSequence;)C

    move-result v2

    if-ne v2, v5, :cond_1e8

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    :cond_1e8
    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :cond_1f2
    const/4 v6, 0x0

    const/4 v7, 0x1

    goto/16 :goto_bb

    :cond_1f6
    new-instance v1, Ljava/util/NoSuchElementException;

    invoke-direct {v1}, Ljava/util/NoSuchElementException;-><init>()V

    throw v1
.end method

.method public final u()J
    .registers 5

    sget-object v0, Lbd/b;->b:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v0

    const-wide v2, 0xfffffffffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method public final w(JZ)Z
    .registers 18

    const/16 v0, 0x3c

    shr-long v0, p1, v0

    long-to-int v1, v0

    const/4 v0, 0x0

    if-eqz v1, :cond_171

    const/4 v2, 0x1

    if-eq v1, v2, :cond_171

    const/4 v3, 0x2

    sget-object v4, Lbd/b;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    const-wide v5, 0xfffffffffffffffL

    if-eq v1, v3, :cond_e2

    const/4 v3, 0x3

    if-ne v1, v3, :cond_d2

    and-long/2addr v5, p1

    invoke-virtual {p0, v5, v6}, Lbd/b;->m(J)Lbd/l;

    move-result-object v1

    const/4 v3, 0x0

    move-object v5, v3

    :cond_1f
    sget v6, Lbd/f;->b:I

    sub-int/2addr v6, v2

    :goto_22
    const/4 v7, -0x1

    if-ge v7, v6, :cond_a4

    iget-wide v8, v1, Led/x;->c:J

    sget v10, Lbd/f;->b:I

    int-to-long v10, v10

    mul-long v8, v8, v10

    int-to-long v10, v6

    add-long/2addr v8, v10

    :cond_2e
    invoke-virtual {v1, v6}, Lbd/l;->l(I)Ljava/lang/Object;

    move-result-object v10

    sget-object v11, Lbd/f;->i:Led/z;

    if-eq v10, v11, :cond_b0

    sget-object v11, Lbd/f;->d:Led/z;

    if-ne v10, v11, :cond_51

    invoke-virtual {v4, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v11

    cmp-long v13, v8, v11

    if-ltz v13, :cond_b0

    sget-object v11, Lbd/f;->l:Led/z;

    invoke-virtual {v1, v6, v10, v11}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2e

    invoke-virtual {v1, v6, v3}, Lbd/l;->n(ILjava/lang/Object;)V

    invoke-virtual {v1}, Led/x;->i()V

    goto :goto_a0

    :cond_51
    sget-object v11, Lbd/f;->e:Led/z;

    if-eq v10, v11, :cond_95

    if-nez v10, :cond_58

    goto :goto_95

    :cond_58
    instance-of v11, v10, Lzc/k2;

    if-nez v11, :cond_6d

    instance-of v11, v10, Lbd/y;

    if-eqz v11, :cond_61

    goto :goto_6d

    :cond_61
    sget-object v11, Lbd/f;->g:Led/z;

    if-eq v10, v11, :cond_b0

    sget-object v12, Lbd/f;->f:Led/z;

    if-ne v10, v12, :cond_6a

    goto :goto_b0

    :cond_6a
    if-eq v10, v11, :cond_2e

    goto :goto_a0

    :cond_6d
    :goto_6d
    invoke-virtual {v4, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v11

    cmp-long v13, v8, v11

    if-ltz v13, :cond_b0

    instance-of v11, v10, Lbd/y;

    if-eqz v11, :cond_7f

    move-object v11, v10

    check-cast v11, Lbd/y;

    iget-object v11, v11, Lbd/y;->a:Lzc/k2;

    goto :goto_82

    :cond_7f
    move-object v11, v10

    check-cast v11, Lzc/k2;

    :goto_82
    sget-object v12, Lbd/f;->l:Led/z;

    invoke-virtual {v1, v6, v10, v12}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2e

    invoke-static {v5, v11}, Led/j;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v6, v3}, Lbd/l;->n(ILjava/lang/Object;)V

    invoke-virtual {v1}, Led/x;->i()V

    goto :goto_a0

    :cond_95
    :goto_95
    sget-object v11, Lbd/f;->l:Led/z;

    invoke-virtual {v1, v6, v10, v11}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2e

    invoke-virtual {v1}, Led/x;->i()V

    :goto_a0
    add-int/lit8 v6, v6, -0x1

    goto/16 :goto_22

    :cond_a4
    sget-object v6, Led/d;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v6, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Led/d;

    check-cast v1, Lbd/l;

    if-nez v1, :cond_1f

    :cond_b0
    :goto_b0
    if-eqz v5, :cond_170

    instance-of v1, v5, Ljava/util/ArrayList;

    if-nez v1, :cond_bd

    check-cast v5, Lzc/k2;

    invoke-virtual {p0, v5, v0}, Lbd/b;->E(Lzc/k2;Z)V

    goto/16 :goto_170

    :cond_bd
    check-cast v5, Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v2

    :goto_c4
    if-ge v7, v1, :cond_170

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lzc/k2;

    invoke-virtual {p0, v3, v0}, Lbd/b;->E(Lzc/k2;Z)V

    add-int/lit8 v1, v1, -0x1

    goto :goto_c4

    :cond_d2
    const-string v0, "unexpected close status: "

    invoke-static {v1, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_e2
    and-long/2addr v5, p1

    invoke-virtual {p0, v5, v6}, Lbd/b;->m(J)Lbd/l;

    if-eqz p3, :cond_170

    :cond_e8
    :goto_e8
    sget-object v1, Lbd/b;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lbd/l;

    invoke-virtual {v4, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v7

    invoke-virtual {p0}, Lbd/b;->u()J

    move-result-wide v5

    cmp-long v9, v5, v7

    if-gtz v9, :cond_fe

    goto/16 :goto_170

    :cond_fe
    sget v5, Lbd/f;->b:I

    int-to-long v5, v5

    div-long v9, v7, v5

    iget-wide v11, v3, Led/x;->c:J

    cmp-long v13, v11, v9

    if-eqz v13, :cond_11c

    invoke-virtual {p0, v9, v10, v3}, Lbd/b;->q(JLbd/l;)Lbd/l;

    move-result-object v3

    if-nez v3, :cond_11c

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lbd/l;

    iget-wide v5, v1, Led/x;->c:J

    cmp-long v1, v5, v9

    if-gez v1, :cond_e8

    goto :goto_170

    :cond_11c
    invoke-virtual {v3}, Led/d;->b()V

    rem-long v5, v7, v5

    long-to-int v1, v5

    :cond_122
    invoke-virtual {v3, v1}, Lbd/l;->l(I)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_159

    sget-object v6, Lbd/f;->e:Led/z;

    if-ne v5, v6, :cond_12d

    goto :goto_159

    :cond_12d
    sget-object v1, Lbd/f;->d:Led/z;

    if-ne v5, v1, :cond_132

    goto :goto_171

    :cond_132
    sget-object v1, Lbd/f;->j:Led/z;

    if-ne v5, v1, :cond_137

    goto :goto_164

    :cond_137
    sget-object v1, Lbd/f;->l:Led/z;

    if-ne v5, v1, :cond_13c

    goto :goto_164

    :cond_13c
    sget-object v1, Lbd/f;->i:Led/z;

    if-ne v5, v1, :cond_141

    goto :goto_164

    :cond_141
    sget-object v1, Lbd/f;->h:Led/z;

    if-ne v5, v1, :cond_146

    goto :goto_164

    :cond_146
    sget-object v1, Lbd/f;->g:Led/z;

    if-ne v5, v1, :cond_14b

    goto :goto_171

    :cond_14b
    sget-object v1, Lbd/f;->f:Led/z;

    if-ne v5, v1, :cond_150

    goto :goto_164

    :cond_150
    invoke-virtual {v4, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v5

    cmp-long v1, v7, v5

    if-nez v1, :cond_164

    goto :goto_171

    :cond_159
    :goto_159
    sget-object v6, Lbd/f;->h:Led/z;

    invoke-virtual {v3, v1, v5, v6}, Lbd/l;->k(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_122

    invoke-virtual {p0}, Lbd/b;->p()V

    :cond_164
    :goto_164
    const-wide/16 v5, 0x1

    add-long v9, v7, v5

    sget-object v5, Lbd/b;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    move-object v6, p0

    invoke-virtual/range {v5 .. v10}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->compareAndSet(Ljava/lang/Object;JJ)Z

    goto/16 :goto_e8

    :cond_170
    :goto_170
    return v2

    :cond_171
    :goto_171
    return v0
.end method

.method public final x()Z
    .registers 4

    sget-object v0, Lbd/b;->b:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lbd/b;->w(JZ)Z

    move-result v0

    return v0
.end method

.method public y()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final z()Z
    .registers 6

    sget-object v0, Lbd/b;->d:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_18

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v4, v0, v2

    if-nez v4, :cond_16

    goto :goto_18

    :cond_16
    const/4 v0, 0x0

    return v0

    :cond_18
    :goto_18
    const/4 v0, 0x1

    return v0
.end method

###### Class bd.b.a (bd.b$a)
.class public final Lbd/b$a;
.super Ljava/lang/Object;

# interfaces
.implements Lbd/i;
.implements Lzc/k2;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lbd/i<",
        "TE;>;",
        "Lzc/k2;"
    }
.end annotation


# instance fields
.field public a:Ljava/lang/Object;

.field public b:Lzc/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lzc/i<",
            "-",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic c:Lbd/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lbd/b<",
            "TE;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lbd/b;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbd/b$a;->c:Lbd/b;

    sget-object p1, Lbd/f;->p:Led/z;

    iput-object p1, p0, Lbd/b$a;->a:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Lcd/g;)Ljava/lang/Object;
    .registers 14

    sget-object v0, Lbd/b;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    iget-object v1, p0, Lbd/b$a;->c:Lbd/b;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lbd/l;

    :goto_a
    invoke-virtual {v1}, Lbd/b;->x()Z

    move-result v2

    if-eqz v2, :cond_20

    sget-object p1, Lbd/f;->l:Led/z;

    iput-object p1, p0, Lbd/b$a;->a:Ljava/lang/Object;

    invoke-virtual {v1}, Lbd/b;->r()Ljava/lang/Throwable;

    move-result-object p1

    if-nez p1, :cond_1d

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :cond_1d
    sget v0, Led/y;->a:I

    throw p1

    :cond_20
    sget-object v2, Lbd/b;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    move-result-wide v4

    sget v2, Lbd/f;->b:I

    int-to-long v2, v2

    div-long v6, v4, v2

    rem-long v2, v4, v2

    long-to-int v3, v2

    iget-wide v8, v0, Led/x;->c:J

    cmp-long v2, v8, v6

    if-eqz v2, :cond_3b

    invoke-virtual {v1, v6, v7, v0}, Lbd/b;->q(JLbd/l;)Lbd/l;

    move-result-object v2

    if-nez v2, :cond_3c

    goto :goto_a

    :cond_3b
    move-object v2, v0

    :cond_3c
    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Lbd/b;->H(Lbd/l;IJLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v7, Lbd/f;->m:Led/z;

    if-eq v0, v7, :cond_11a

    sget-object v8, Lbd/f;->o:Led/z;

    if-ne v0, v8, :cond_56

    invoke-virtual {v1}, Lbd/b;->u()J

    move-result-wide v6

    cmp-long v0, v4, v6

    if-gez v0, :cond_54

    invoke-virtual {v2}, Led/d;->b()V

    :cond_54
    move-object v0, v2

    goto :goto_a

    :cond_56
    sget-object v6, Lbd/f;->n:Led/z;

    if-ne v0, v6, :cond_111

    invoke-static {p1}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object p1

    invoke-static {p1}, Lcc/f;->e(Lgc/d;)Lzc/i;

    move-result-object p1

    :try_start_62
    iput-object p1, p0, Lbd/b$a;->b:Lzc/i;
    :try_end_64
    .catchall {:try_start_62 .. :try_end_64} :catchall_10b

    move-object v6, p0

    :try_start_65
    invoke-virtual/range {v1 .. v6}, Lbd/b;->H(Lbd/l;IJLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v7, :cond_73

    invoke-virtual {p0, v2, v3}, Lbd/b$a;->b(Led/x;I)V

    goto/16 :goto_106

    :catchall_70
    move-exception v0

    goto/16 :goto_10d

    :cond_73
    const/4 v7, 0x0

    if-ne v0, v8, :cond_fe

    invoke-virtual {v1}, Lbd/b;->u()J

    move-result-wide v8

    cmp-long v0, v4, v8

    if-gez v0, :cond_81

    invoke-virtual {v2}, Led/d;->b()V

    :cond_81
    sget-object v0, Lbd/b;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lbd/l;

    :goto_89
    invoke-virtual {v1}, Lbd/b;->x()Z

    move-result v2

    if-eqz v2, :cond_ac

    iget-object v0, v6, Lbd/b$a;->b:Lzc/i;

    iput-object v7, v6, Lbd/b$a;->b:Lzc/i;

    sget-object v2, Lbd/f;->l:Led/z;

    iput-object v2, v6, Lbd/b$a;->a:Ljava/lang/Object;

    invoke-virtual {v1}, Lbd/b;->r()Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_a3

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    goto :goto_106

    :cond_a3
    new-instance v2, Lcc/k$a;

    invoke-direct {v2, v1}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {v0, v2}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    goto :goto_106

    :cond_ac
    sget-object v2, Lbd/b;->c:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    move-result-wide v4

    sget v2, Lbd/f;->b:I

    int-to-long v2, v2

    div-long v8, v4, v2

    rem-long v2, v4, v2

    long-to-int v3, v2

    iget-wide v10, v0, Led/x;->c:J

    cmp-long v2, v10, v8

    if-eqz v2, :cond_c7

    invoke-virtual {v1, v8, v9, v0}, Lbd/b;->q(JLbd/l;)Lbd/l;

    move-result-object v2

    if-nez v2, :cond_c8

    goto :goto_89

    :cond_c7
    move-object v2, v0

    :cond_c8
    invoke-virtual/range {v1 .. v6}, Lbd/b;->H(Lbd/l;IJLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v8, Lbd/f;->m:Led/z;

    if-ne v0, v8, :cond_d4

    invoke-virtual {p0, v2, v3}, Lbd/b$a;->b(Led/x;I)V

    goto :goto_106

    :cond_d4
    sget-object v3, Lbd/f;->o:Led/z;

    if-ne v0, v3, :cond_e5

    invoke-virtual {v1}, Lbd/b;->u()J

    move-result-wide v8

    cmp-long v0, v4, v8

    if-gez v0, :cond_e3

    invoke-virtual {v2}, Led/d;->b()V

    :cond_e3
    move-object v0, v2

    goto :goto_89

    :cond_e5
    sget-object v1, Lbd/f;->n:Led/z;

    if-eq v0, v1, :cond_f6

    invoke-virtual {v2}, Led/d;->b()V

    iput-object v0, v6, Lbd/b$a;->a:Ljava/lang/Object;

    iput-object v7, v6, Lbd/b$a;->b:Lzc/i;

    :goto_f0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, v7, v0}, Lzc/i;->k(Lpc/l;Ljava/lang/Object;)V

    goto :goto_106

    :cond_f6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "unexpected"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_fe
    invoke-virtual {v2}, Led/d;->b()V

    iput-object v0, v6, Lbd/b$a;->a:Ljava/lang/Object;

    iput-object v7, v6, Lbd/b$a;->b:Lzc/i;
    :try_end_105
    .catchall {:try_start_65 .. :try_end_105} :catchall_70

    goto :goto_f0

    :goto_106
    invoke-virtual {p1}, Lzc/i;->r()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :catchall_10b
    move-exception v0

    move-object v6, p0

    :goto_10d
    invoke-virtual {p1}, Lzc/i;->z()V

    throw v0

    :cond_111
    move-object v6, p0

    invoke-virtual {v2}, Led/d;->b()V

    iput-object v0, v6, Lbd/b$a;->a:Ljava/lang/Object;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_11a
    move-object v6, p0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "unreachable"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final b(Led/x;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Led/x<",
            "*>;I)V"
        }
    .end annotation

    iget-object v0, p0, Lbd/b$a;->b:Lzc/i;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1, p2}, Lzc/i;->b(Led/x;I)V

    :cond_7
    return-void
.end method

.method public final next()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    iget-object v0, p0, Lbd/b$a;->a:Ljava/lang/Object;

    sget-object v1, Lbd/f;->p:Led/z;

    if-eq v0, v1, :cond_18

    iput-object v1, p0, Lbd/b$a;->a:Ljava/lang/Object;

    sget-object v1, Lbd/f;->l:Led/z;

    if-eq v0, v1, :cond_d

    return-object v0

    :cond_d
    sget-object v0, Lbd/b;->b:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    iget-object v0, p0, Lbd/b$a;->c:Lbd/b;

    invoke-virtual {v0}, Lbd/b;->s()Ljava/lang/Throwable;

    move-result-object v0

    sget v1, Led/y;->a:I

    throw v0

    :cond_18
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "`hasNext()` has not been invoked"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class bd.b.C0049b (bd.b$b)
.class public final Lbd/b$b;
.super Ljava/lang/Object;

# interfaces
.implements Lzc/k2;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation
