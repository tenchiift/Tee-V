###### Class c5.m0 (c5.m0)
.class public final Lc5/m0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Handler$Callback;
.implements Lg6/o$a;
.implements Lc5/h1$a;


# instance fields
.field public A:Z

.field public B:Z

.field public C:Z

.field public D:I

.field public E:Z

.field public F:Z

.field public G:Z

.field public H:Z

.field public I:I

.field public J:Lc5/m0$f;

.field public K:J

.field public L:I

.field public M:Z

.field public N:Lc5/m;

.field public final a:[Lc5/j1;

.field public final b:[Lc5/k1;

.field public final c:Lb7/h;

.field public final d:Lb7/i;

.field public final e:Lc5/j;

.field public final f:Lc7/d;

.field public final g:Ld7/k;

.field public final h:Landroid/os/HandlerThread;

.field public final i:Landroid/os/Looper;

.field public final j:Lc5/q1$c;

.field public final k:Lc5/q1$b;

.field public final l:J

.field public final m:Z

.field public final n:Lc5/k;

.field public final o:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lc5/m0$c;",
            ">;"
        }
    .end annotation
.end field

.field public final p:Ld7/b;

.field public final q:Lc5/v;

.field public final r:Lc5/y0;

.field public final s:Lc5/b1;

.field public final t:Lc5/s0;

.field public final u:J

.field public v:Lc5/m1;

.field public w:Lc5/e1;

.field public x:Lc5/m0$d;

.field public y:Z

.field public z:Z


# direct methods
.method public constructor <init>([Lc5/j1;Lb7/h;Lb7/i;Lc5/j;Lc7/d;IZLd5/a;Lc5/m1;Lc5/s0;JLandroid/os/Looper;Ld7/b;Lc5/v;)V
    .registers 20

    move-object/from16 v0, p14

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object/from16 v1, p15

    iput-object v1, p0, Lc5/m0;->q:Lc5/v;

    iput-object p1, p0, Lc5/m0;->a:[Lc5/j1;

    iput-object p2, p0, Lc5/m0;->c:Lb7/h;

    iput-object p3, p0, Lc5/m0;->d:Lb7/i;

    iput-object p4, p0, Lc5/m0;->e:Lc5/j;

    iput-object p5, p0, Lc5/m0;->f:Lc7/d;

    iput p6, p0, Lc5/m0;->D:I

    iput-boolean p7, p0, Lc5/m0;->E:Z

    iput-object p9, p0, Lc5/m0;->v:Lc5/m1;

    iput-object p10, p0, Lc5/m0;->t:Lc5/s0;

    move-wide v1, p11

    iput-wide v1, p0, Lc5/m0;->u:J

    const/4 v1, 0x0

    iput-boolean v1, p0, Lc5/m0;->z:Z

    iput-object v0, p0, Lc5/m0;->p:Ld7/b;

    iget-wide v2, p4, Lc5/j;->g:J

    iput-wide v2, p0, Lc5/m0;->l:J

    const/4 p4, 0x0

    iput-boolean p4, p0, Lc5/m0;->m:Z

    invoke-static {p3}, Lc5/e1;->i(Lb7/i;)Lc5/e1;

    move-result-object p3

    iput-object p3, p0, Lc5/m0;->w:Lc5/e1;

    new-instance p4, Lc5/m0$d;

    invoke-direct {p4, p3}, Lc5/m0$d;-><init>(Lc5/e1;)V

    iput-object p4, p0, Lc5/m0;->x:Lc5/m0$d;

    array-length p3, p1

    new-array p3, p3, [Lc5/k1;

    iput-object p3, p0, Lc5/m0;->b:[Lc5/k1;

    :goto_3c
    array-length p3, p1

    if-ge v1, p3, :cond_51

    aget-object p3, p1, v1

    invoke-interface {p3, v1}, Lc5/j1;->setIndex(I)V

    iget-object p3, p0, Lc5/m0;->b:[Lc5/k1;

    aget-object p4, p1, v1

    invoke-interface {p4}, Lc5/j1;->getCapabilities()Lc5/k1;

    move-result-object p4

    aput-object p4, p3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3c

    :cond_51
    new-instance p1, Lc5/k;

    invoke-direct {p1, p0, v0}, Lc5/k;-><init>(Lc5/m0;Ld7/b;)V

    iput-object p1, p0, Lc5/m0;->n:Lc5/k;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lc5/m0;->o:Ljava/util/ArrayList;

    new-instance p1, Lc5/q1$c;

    invoke-direct {p1}, Lc5/q1$c;-><init>()V

    iput-object p1, p0, Lc5/m0;->j:Lc5/q1$c;

    new-instance p1, Lc5/q1$b;

    invoke-direct {p1}, Lc5/q1$b;-><init>()V

    iput-object p1, p0, Lc5/m0;->k:Lc5/q1$b;

    iput-object p0, p2, Lb7/h;->a:Lc5/m0;

    iput-object p5, p2, Lb7/h;->b:Lc7/d;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lc5/m0;->M:Z

    new-instance p1, Landroid/os/Handler;

    move-object/from16 p2, p13

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p2, Lc5/y0;

    invoke-direct {p2, p8, p1}, Lc5/y0;-><init>(Ld5/a;Landroid/os/Handler;)V

    iput-object p2, p0, Lc5/m0;->r:Lc5/y0;

    new-instance p2, Lc5/b1;

    invoke-direct {p2, p0, p8, p1}, Lc5/b1;-><init>(Lc5/m0;Ld5/a;Landroid/os/Handler;)V

    iput-object p2, p0, Lc5/m0;->s:Lc5/b1;

    new-instance p1, Landroid/os/HandlerThread;

    const-string p2, "ExoPlayer:Playback"

    const/16 p3, -0x10

    invoke-direct {p1, p2, p3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object p1, p0, Lc5/m0;->h:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    iput-object p1, p0, Lc5/m0;->i:Landroid/os/Looper;

    invoke-interface {v0, p1, p0}, Ld7/b;->b(Landroid/os/Looper;Landroid/os/Handler$Callback;)Ld7/e0;

    move-result-object p1

    iput-object p1, p0, Lc5/m0;->g:Ld7/k;

    return-void
.end method

.method public static G(Lc5/q1;Lc5/m0$f;ZIZLc5/q1$c;Lc5/q1$b;)Landroid/util/Pair;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc5/q1;",
            "Lc5/m0$f;",
            "ZIZ",
            "Lc5/q1$c;",
            "Lc5/q1$b;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Object;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    iget-object v0, p1, Lc5/m0$f;->a:Lc5/q1;

    invoke-virtual {p0}, Lc5/q1;->p()Z

    move-result v1

    if-eqz v1, :cond_a

    goto/16 :goto_7e

    :cond_a
    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v1

    if-eqz v1, :cond_12

    move-object v2, p0

    goto :goto_13

    :cond_12
    move-object v2, v0

    :goto_13
    :try_start_13
    iget v5, p1, Lc5/m0$f;->b:I

    iget-wide v6, p1, Lc5/m0$f;->c:J

    move-object v3, p5

    move-object v4, p6

    invoke-virtual/range {v2 .. v7}, Lc5/q1;->i(Lc5/q1$c;Lc5/q1$b;IJ)Landroid/util/Pair;

    move-result-object p5
    :try_end_1d
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_13 .. :try_end_1d} :catch_7e

    move-object v5, v4

    move-object v4, v3

    invoke-virtual {p0, v2}, Lc5/q1;->equals(Ljava/lang/Object;)Z

    move-result p6

    if-eqz p6, :cond_26

    goto :goto_5b

    :cond_26
    iget-object p6, p5, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {p0, p6}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result p6

    const/4 v0, -0x1

    if-eq p6, v0, :cond_5c

    iget-object p2, p5, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v2, p2, v5}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object p2

    iget-boolean p2, p2, Lc5/q1$b;->f:Z

    if-eqz p2, :cond_5b

    iget p2, v5, Lc5/q1$b;->c:I

    const-wide/16 p3, 0x0

    invoke-virtual {v2, p2, v4, p3, p4}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object p2

    iget p2, p2, Lc5/q1$c;->o:I

    iget-object p3, p5, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v2, p3}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result p3

    if-ne p2, p3, :cond_5b

    iget-object p2, p5, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {p0, p2, v5}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object p2

    iget v6, p2, Lc5/q1$b;->c:I

    iget-wide v7, p1, Lc5/m0$f;->c:J

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Lc5/q1;->i(Lc5/q1$c;Lc5/q1$b;IJ)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    :cond_5b
    :goto_5b
    return-object p5

    :cond_5c
    move-object v3, p0

    if-eqz p2, :cond_7e

    iget-object p0, p5, Landroid/util/Pair;->first:Ljava/lang/Object;

    move p2, p3

    move p3, p4

    move-object p5, v2

    move-object p6, v3

    move-object p1, v5

    move-object p4, p0

    move-object p0, v4

    invoke-static/range {p0 .. p6}, Lc5/m0;->H(Lc5/q1$c;Lc5/q1$b;IZLjava/lang/Object;Lc5/q1;Lc5/q1;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_7e

    invoke-virtual {v3, p2, v5}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object p0

    iget v6, p0, Lc5/q1$b;->c:I

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    invoke-virtual/range {v3 .. v8}, Lc5/q1;->i(Lc5/q1$c;Lc5/q1$b;IJ)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    :catch_7e
    :cond_7e
    :goto_7e
    const/4 p0, 0x0

    return-object p0
.end method

.method public static H(Lc5/q1$c;Lc5/q1$b;IZLjava/lang/Object;Lc5/q1;Lc5/q1;)Ljava/lang/Object;
    .registers 16

    invoke-virtual {p5, p4}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result p4

    invoke-virtual {p5}, Lc5/q1;->h()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    move v4, p4

    const/4 p4, -0x1

    :goto_c
    if-ge v2, v0, :cond_2c

    if-ne p4, v1, :cond_2c

    move-object v6, p0

    move-object v5, p1

    move v7, p2

    move v8, p3

    move-object v3, p5

    invoke-virtual/range {v3 .. v8}, Lc5/q1;->d(ILc5/q1$b;Lc5/q1$c;IZ)I

    move-result v4

    if-ne v4, v1, :cond_1c

    goto :goto_2c

    :cond_1c
    invoke-virtual {v3, v4}, Lc5/q1;->l(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p6, p0}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result p4

    add-int/lit8 v2, v2, 0x1

    move-object p5, v3

    move-object p1, v5

    move-object p0, v6

    move p2, v7

    move p3, v8

    goto :goto_c

    :cond_2c
    :goto_2c
    if-ne p4, v1, :cond_30

    const/4 p0, 0x0

    return-object p0

    :cond_30
    invoke-virtual {p6, p4}, Lc5/q1;->l(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static N(Lc5/j1;J)V
    .registers 4

    invoke-interface {p0}, Lc5/j1;->setCurrentStreamFinal()V

    instance-of v0, p0, Lr6/k;

    if-eqz v0, :cond_12

    check-cast p0, Lr6/k;

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->isCurrentStreamFinal()Z

    move-result v0

    invoke-static {v0}, Ld7/a;->d(Z)V

    iput-wide p1, p0, Lr6/k;->o:J

    :cond_12
    return-void
.end method

.method public static r(Lc5/j1;)Z
    .registers 1

    invoke-interface {p0}, Lc5/j1;->getState()I

    move-result p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final A(IILg6/c0;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-object v0, p0, Lc5/m0;->x:Lc5/m0$d;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lc5/m0$d;->a(I)V

    iget-object v0, p0, Lc5/m0;->s:Lc5/b1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    if-ltz p1, :cond_19

    if-gt p1, p2, :cond_19

    iget-object v3, v0, Lc5/b1;->a:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-gt p2, v3, :cond_19

    goto :goto_1a

    :cond_19
    const/4 v1, 0x0

    :goto_1a
    invoke-static {v1}, Ld7/a;->b(Z)V

    iput-object p3, v0, Lc5/b1;->i:Lg6/c0;

    invoke-virtual {v0, p1, p2}, Lc5/b1;->g(II)V

    invoke-virtual {v0}, Lc5/b1;->b()Lc5/q1;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Lc5/m0;->m(Lc5/q1;Z)V

    return-void
.end method

.method public final B()V
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Lc5/m0;->n:Lc5/k;

    invoke-virtual {v1}, Lc5/k;->getPlaybackParameters()Lc5/f1;

    move-result-object v1

    iget v1, v1, Lc5/f1;->a:F

    iget-object v2, v0, Lc5/m0;->r:Lc5/y0;

    iget-object v3, v2, Lc5/y0;->h:Lc5/v0;

    iget-object v2, v2, Lc5/y0;->i:Lc5/v0;

    const/4 v10, 0x1

    move-object v4, v3

    const/4 v3, 0x1

    :goto_13
    if-eqz v4, :cond_f0

    iget-boolean v5, v4, Lc5/v0;->d:Z

    if-nez v5, :cond_1b

    goto/16 :goto_f0

    :cond_1b
    iget-object v5, v0, Lc5/m0;->w:Lc5/e1;

    iget-object v5, v5, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v4, v1, v5}, Lc5/v0;->g(FLc5/q1;)Lb7/i;

    move-result-object v5

    iget-object v6, v4, Lc5/v0;->n:Lb7/i;

    iget-object v7, v5, Lb7/i;->c:[Lcom/google/android/exoplayer2/trackselection/b;

    const/16 v17, 0x0

    if-eqz v6, :cond_46

    iget-object v8, v6, Lb7/i;->c:[Lcom/google/android/exoplayer2/trackselection/b;

    array-length v8, v8

    array-length v9, v7

    if-eq v8, v9, :cond_32

    goto :goto_46

    :cond_32
    const/4 v8, 0x0

    :goto_33
    array-length v9, v7

    if-ge v8, v9, :cond_40

    invoke-virtual {v5, v6, v8}, Lb7/i;->a(Lb7/i;I)Z

    move-result v9

    if-nez v9, :cond_3d

    goto :goto_46

    :cond_3d
    add-int/lit8 v8, v8, 0x1

    goto :goto_33

    :cond_40
    if-ne v4, v2, :cond_43

    const/4 v3, 0x0

    :cond_43
    iget-object v4, v4, Lc5/v0;->l:Lc5/v0;

    goto :goto_13

    :cond_46
    :goto_46
    const/4 v1, 0x4

    if-eqz v3, :cond_bb

    iget-object v2, v0, Lc5/m0;->r:Lc5/y0;

    iget-object v11, v2, Lc5/y0;->h:Lc5/v0;

    invoke-virtual {v2, v11}, Lc5/y0;->k(Lc5/v0;)Z

    move-result v15

    iget-object v2, v0, Lc5/m0;->a:[Lc5/j1;

    array-length v2, v2

    new-array v2, v2, [Z

    iget-object v3, v0, Lc5/m0;->w:Lc5/e1;

    iget-wide v13, v3, Lc5/e1;->s:J

    move-object/from16 v16, v2

    move-object v12, v5

    invoke-virtual/range {v11 .. v16}, Lc5/v0;->a(Lb7/i;JZ[Z)J

    move-result-wide v2

    iget-object v4, v0, Lc5/m0;->w:Lc5/e1;

    iget v5, v4, Lc5/e1;->e:I

    if-eq v5, v1, :cond_6f

    iget-wide v4, v4, Lc5/e1;->s:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_6f

    const/4 v8, 0x1

    goto :goto_70

    :cond_6f
    const/4 v8, 0x0

    :goto_70
    iget-object v4, v0, Lc5/m0;->w:Lc5/e1;

    const/4 v5, 0x4

    iget-object v1, v4, Lc5/e1;->b:Lg6/q$a;

    iget-wide v6, v4, Lc5/e1;->c:J

    iget-wide v12, v4, Lc5/e1;->d:J

    const/4 v9, 0x5

    move-wide v4, v6

    move-wide v6, v12

    const/4 v12, 0x4

    invoke-virtual/range {v0 .. v9}, Lc5/m0;->p(Lg6/q$a;JJJZI)Lc5/e1;

    move-result-object v1

    iput-object v1, v0, Lc5/m0;->w:Lc5/e1;

    if-eqz v8, :cond_88

    invoke-virtual {v0, v2, v3}, Lc5/m0;->E(J)V

    :cond_88
    iget-object v1, v0, Lc5/m0;->a:[Lc5/j1;

    array-length v1, v1

    new-array v1, v1, [Z

    const/4 v2, 0x0

    :goto_8e
    iget-object v3, v0, Lc5/m0;->a:[Lc5/j1;

    array-length v4, v3

    if-ge v2, v4, :cond_b7

    aget-object v3, v3, v2

    invoke-static {v3}, Lc5/m0;->r(Lc5/j1;)Z

    move-result v4

    aput-boolean v4, v1, v2

    iget-object v5, v11, Lc5/v0;->c:[Lg6/a0;

    aget-object v5, v5, v2

    if-eqz v4, :cond_b4

    invoke-interface {v3}, Lc5/j1;->getStream()Lg6/a0;

    move-result-object v4

    if-eq v5, v4, :cond_ab

    invoke-virtual {v0, v3}, Lc5/m0;->c(Lc5/j1;)V

    goto :goto_b4

    :cond_ab
    aget-boolean v4, v16, v2

    if-eqz v4, :cond_b4

    iget-wide v4, v0, Lc5/m0;->K:J

    invoke-interface {v3, v4, v5}, Lc5/j1;->resetPosition(J)V

    :cond_b4
    :goto_b4
    add-int/lit8 v2, v2, 0x1

    goto :goto_8e

    :cond_b7
    invoke-virtual {v0, v1}, Lc5/m0;->f([Z)V

    goto :goto_db

    :cond_bb
    const/4 v12, 0x4

    iget-object v1, v0, Lc5/m0;->r:Lc5/y0;

    invoke-virtual {v1, v4}, Lc5/y0;->k(Lc5/v0;)Z

    iget-boolean v1, v4, Lc5/v0;->d:Z

    if-eqz v1, :cond_db

    iget-object v1, v4, Lc5/v0;->f:Lc5/w0;

    iget-wide v1, v1, Lc5/w0;->b:J

    iget-wide v6, v0, Lc5/m0;->K:J

    iget-wide v8, v4, Lc5/v0;->o:J

    sub-long/2addr v6, v8

    invoke-static {v1, v2, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    iget-object v1, v4, Lc5/v0;->i:[Lc5/k1;

    array-length v1, v1

    new-array v9, v1, [Z

    const/4 v8, 0x0

    invoke-virtual/range {v4 .. v9}, Lc5/v0;->a(Lb7/i;JZ[Z)J

    :cond_db
    :goto_db
    invoke-virtual {v0, v10}, Lc5/m0;->l(Z)V

    iget-object v1, v0, Lc5/m0;->w:Lc5/e1;

    iget v1, v1, Lc5/e1;->e:I

    if-eq v1, v12, :cond_f0

    invoke-virtual {v0}, Lc5/m0;->t()V

    invoke-virtual {v0}, Lc5/m0;->f0()V

    iget-object v1, v0, Lc5/m0;->g:Ld7/k;

    const/4 v2, 0x2

    invoke-interface {v1, v2}, Ld7/k;->k(I)Z

    :cond_f0
    :goto_f0
    return-void
.end method

.method public final C(ZZZZ)V
    .registers 34

    move-object/from16 v1, p0

    iget-object v0, v1, Lc5/m0;->g:Ld7/k;

    invoke-interface {v0}, Ld7/k;->h()V

    const/4 v2, 0x0

    iput-object v2, v1, Lc5/m0;->N:Lc5/m;

    const/4 v3, 0x0

    iput-boolean v3, v1, Lc5/m0;->B:Z

    iget-object v0, v1, Lc5/m0;->n:Lc5/k;

    iput-boolean v3, v0, Lc5/k;->f:Z

    iget-object v0, v0, Lc5/k;->a:Ld7/c0;

    iget-boolean v4, v0, Ld7/c0;->b:Z

    if-eqz v4, :cond_20

    invoke-virtual {v0}, Ld7/c0;->getPositionUs()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ld7/c0;->a(J)V

    iput-boolean v3, v0, Ld7/c0;->b:Z

    :cond_20
    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lc5/m0;->K:J

    iget-object v4, v1, Lc5/m0;->a:[Lc5/j1;

    array-length v5, v4

    const/4 v6, 0x0

    :goto_28
    const-string v7, "ExoPlayerImplInternal"

    if-ge v6, v5, :cond_3d

    aget-object v0, v4, v6

    :try_start_2e
    invoke-virtual {v1, v0}, Lc5/m0;->c(Lc5/j1;)V
    :try_end_31
    .catch Lc5/m; {:try_start_2e .. :try_end_31} :catch_34
    .catch Ljava/lang/RuntimeException; {:try_start_2e .. :try_end_31} :catch_32

    goto :goto_3a

    :catch_32
    move-exception v0

    goto :goto_35

    :catch_34
    move-exception v0

    :goto_35
    const-string v8, "Disable failed."

    invoke-static {v7, v8, v0}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_3a
    add-int/lit8 v6, v6, 0x1

    goto :goto_28

    :cond_3d
    if-eqz p1, :cond_54

    iget-object v4, v1, Lc5/m0;->a:[Lc5/j1;

    array-length v5, v4

    const/4 v6, 0x0

    :goto_43
    if-ge v6, v5, :cond_54

    aget-object v0, v4, v6

    :try_start_47
    invoke-interface {v0}, Lc5/j1;->reset()V
    :try_end_4a
    .catch Ljava/lang/RuntimeException; {:try_start_47 .. :try_end_4a} :catch_4b

    goto :goto_51

    :catch_4b
    move-exception v0

    const-string v8, "Reset failed."

    invoke-static {v7, v8, v0}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_51
    add-int/lit8 v6, v6, 0x1

    goto :goto_43

    :cond_54
    iput v3, v1, Lc5/m0;->I:I

    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v4, v0, Lc5/e1;->b:Lg6/q$a;

    iget-wide v5, v0, Lc5/e1;->s:J

    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v0}, Lg6/p;->a()Z

    move-result v0

    if-nez v0, :cond_84

    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v7, v1, Lc5/m0;->k:Lc5/q1$b;

    iget-object v8, v0, Lc5/e1;->b:Lg6/q$a;

    iget-object v0, v0, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v9

    if-nez v9, :cond_84

    iget-object v8, v8, Lg6/p;->a:Ljava/lang/Object;

    invoke-virtual {v0, v8, v7}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object v0

    iget-boolean v0, v0, Lc5/q1$b;->f:Z

    if-eqz v0, :cond_7f

    goto :goto_84

    :cond_7f
    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-wide v7, v0, Lc5/e1;->s:J

    goto :goto_88

    :cond_84
    :goto_84
    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-wide v7, v0, Lc5/e1;->c:J

    :goto_88
    if-eqz p2, :cond_b3

    iput-object v2, v1, Lc5/m0;->J:Lc5/m0$f;

    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v1, v0}, Lc5/m0;->i(Lc5/q1;)Landroid/util/Pair;

    move-result-object v0

    iget-object v4, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Lg6/q$a;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v4, v0}, Lg6/p;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    if-nez v0, :cond_b3

    const/4 v0, 0x1

    move-wide v9, v5

    :goto_b1
    move-object v6, v4

    goto :goto_b6

    :cond_b3
    move-wide v9, v5

    const/4 v0, 0x0

    goto :goto_b1

    :goto_b6
    iget-object v4, v1, Lc5/m0;->r:Lc5/y0;

    invoke-virtual {v4}, Lc5/y0;->b()V

    iput-boolean v3, v1, Lc5/m0;->C:Z

    new-instance v4, Lc5/e1;

    iget-object v5, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v11, v5, Lc5/e1;->a:Lc5/q1;

    move-object v12, v11

    iget v11, v5, Lc5/e1;->e:I

    if-eqz p4, :cond_c9

    goto :goto_cb

    :cond_c9
    iget-object v2, v5, Lc5/e1;->f:Lc5/m;

    :goto_cb
    if-eqz v0, :cond_d1

    sget-object v13, Lcom/google/android/exoplayer2/source/TrackGroupArray;->d:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    :goto_cf
    move-object v14, v13

    goto :goto_d4

    :cond_d1
    iget-object v13, v5, Lc5/e1;->h:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    goto :goto_cf

    :goto_d4
    if-eqz v0, :cond_da

    iget-object v13, v1, Lc5/m0;->d:Lb7/i;

    :goto_d8
    move-object v15, v13

    goto :goto_dd

    :cond_da
    iget-object v13, v5, Lc5/e1;->i:Lb7/i;

    goto :goto_d8

    :goto_dd
    if-eqz v0, :cond_e6

    sget-object v0, Lq9/r;->b:Lq9/r$b;

    sget-object v0, Lq9/l0;->e:Lq9/l0;

    :goto_e3
    move-object/from16 v16, v0

    goto :goto_e9

    :cond_e6
    iget-object v0, v5, Lc5/e1;->j:Ljava/util/List;

    goto :goto_e3

    :goto_e9
    iget-boolean v0, v5, Lc5/e1;->l:Z

    iget v13, v5, Lc5/e1;->m:I

    iget-object v5, v5, Lc5/e1;->n:Lc5/f1;

    iget-boolean v3, v1, Lc5/m0;->H:Z

    const/16 v28, 0x0

    move/from16 v19, v13

    const/4 v13, 0x0

    const-wide/16 v23, 0x0

    move-object/from16 v17, v6

    move-wide/from16 v21, v9

    move-wide/from16 v25, v9

    move/from16 v18, v0

    move/from16 v27, v3

    move-object/from16 v20, v5

    move-object v5, v12

    move-object v12, v2

    invoke-direct/range {v4 .. v28}, Lc5/e1;-><init>(Lc5/q1;Lg6/q$a;JJILc5/m;ZLcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/i;Ljava/util/List;Lg6/q$a;ZILc5/f1;JJJZZ)V

    iput-object v4, v1, Lc5/m0;->w:Lc5/e1;

    if-eqz p3, :cond_14e

    iget-object v2, v1, Lc5/m0;->s:Lc5/b1;

    iget-object v3, v2, Lc5/b1;->g:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_119
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_143

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lc5/b1$b;

    :try_start_126
    iget-object v0, v5, Lc5/b1$b;->a:Lg6/q;

    iget-object v6, v5, Lc5/b1$b;->b:Lc5/a1;

    invoke-interface {v0, v6}, Lg6/q;->f(Lg6/q$b;)V
    :try_end_12d
    .catch Ljava/lang/RuntimeException; {:try_start_126 .. :try_end_12d} :catch_12e

    goto :goto_136

    :catch_12e
    move-exception v0

    const-string v6, "MediaSourceList"

    const-string v7, "Failed to release child source."

    invoke-static {v6, v7, v0}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_136
    iget-object v0, v5, Lc5/b1$b;->a:Lg6/q;

    iget-object v6, v5, Lc5/b1$b;->c:Lc5/b1$a;

    invoke-interface {v0, v6}, Lg6/q;->b(Lg6/u;)V

    iget-object v0, v5, Lc5/b1$b;->a:Lg6/q;

    invoke-interface {v0, v6}, Lg6/q;->j(Lcom/google/android/exoplayer2/drm/d;)V

    goto :goto_119

    :cond_143
    invoke-virtual {v3}, Ljava/util/HashMap;->clear()V

    iget-object v0, v2, Lc5/b1;->h:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    const/4 v3, 0x0

    iput-boolean v3, v2, Lc5/b1;->j:Z

    :cond_14e
    return-void
.end method

.method public final D()V
    .registers 2

    iget-object v0, p0, Lc5/m0;->r:Lc5/y0;

    iget-object v0, v0, Lc5/y0;->h:Lc5/v0;

    if-eqz v0, :cond_12

    iget-object v0, v0, Lc5/v0;->f:Lc5/w0;

    iget-boolean v0, v0, Lc5/w0;->h:Z

    if-eqz v0, :cond_12

    iget-boolean v0, p0, Lc5/m0;->z:Z

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    iput-boolean v0, p0, Lc5/m0;->A:Z

    return-void
.end method

.method public final E(J)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-object v0, p0, Lc5/m0;->r:Lc5/y0;

    iget-object v1, v0, Lc5/y0;->h:Lc5/v0;

    if-nez v1, :cond_7

    goto :goto_a

    :cond_7
    iget-wide v1, v1, Lc5/v0;->o:J

    add-long/2addr p1, v1

    :goto_a
    iput-wide p1, p0, Lc5/m0;->K:J

    iget-object v1, p0, Lc5/m0;->n:Lc5/k;

    iget-object v1, v1, Lc5/k;->a:Ld7/c0;

    invoke-virtual {v1, p1, p2}, Ld7/c0;->a(J)V

    iget-object p1, p0, Lc5/m0;->a:[Lc5/j1;

    array-length p2, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_18
    if-ge v2, p2, :cond_2a

    aget-object v3, p1, v2

    invoke-static {v3}, Lc5/m0;->r(Lc5/j1;)Z

    move-result v4

    if-eqz v4, :cond_27

    iget-wide v4, p0, Lc5/m0;->K:J

    invoke-interface {v3, v4, v5}, Lc5/j1;->resetPosition(J)V

    :cond_27
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    :cond_2a
    iget-object p1, v0, Lc5/y0;->h:Lc5/v0;

    :goto_2c
    if-eqz p1, :cond_3e

    iget-object p2, p1, Lc5/v0;->n:Lb7/i;

    iget-object p2, p2, Lb7/i;->c:[Lcom/google/android/exoplayer2/trackselection/b;

    array-length v0, p2

    const/4 v2, 0x0

    :goto_34
    if-ge v2, v0, :cond_3b

    aget-object v3, p2, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_34

    :cond_3b
    iget-object p1, p1, Lc5/v0;->l:Lc5/v0;

    goto :goto_2c

    :cond_3e
    return-void
.end method

.method public final F(Lc5/q1;Lc5/q1;)V
    .registers 3

    invoke-virtual {p1}, Lc5/q1;->p()Z

    move-result p1

    if-eqz p1, :cond_d

    invoke-virtual {p2}, Lc5/q1;->p()Z

    move-result p1

    if-eqz p1, :cond_d

    return-void

    :cond_d
    iget-object p1, p0, Lc5/m0;->o:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    if-gez p2, :cond_1b

    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    return-void

    :cond_1b
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lc5/m0$c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    throw p1
.end method

.method public final I(Z)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-object v0, p0, Lc5/m0;->r:Lc5/y0;

    iget-object v0, v0, Lc5/y0;->h:Lc5/v0;

    iget-object v0, v0, Lc5/v0;->f:Lc5/w0;

    iget-object v2, v0, Lc5/w0;->a:Lg6/q$a;

    iget-object v0, p0, Lc5/m0;->w:Lc5/e1;

    iget-wide v3, v0, Lc5/e1;->s:J

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lc5/m0;->K(Lg6/q$a;JZZ)J

    move-result-wide v3

    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-wide v5, v0, Lc5/e1;->s:J

    cmp-long v0, v3, v5

    if-eqz v0, :cond_29

    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-wide v5, v0, Lc5/e1;->c:J

    iget-wide v7, v0, Lc5/e1;->d:J

    const/4 v10, 0x5

    move v9, p1

    invoke-virtual/range {v1 .. v10}, Lc5/m0;->p(Lg6/q$a;JJJZI)Lc5/e1;

    move-result-object p1

    iput-object p1, v1, Lc5/m0;->w:Lc5/e1;

    :cond_29
    return-void
.end method

.method public final J(Lc5/m0$f;)V
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    move-object/from16 v1, p0

    iget-object v0, v1, Lc5/m0;->x:Lc5/m0$d;

    const/4 v9, 0x1

    invoke-virtual {v0, v9}, Lc5/m0$d;->a(I)V

    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v2, v0, Lc5/e1;->a:Lc5/q1;

    iget v5, v1, Lc5/m0;->D:I

    iget-boolean v6, v1, Lc5/m0;->E:Z

    iget-object v7, v1, Lc5/m0;->j:Lc5/q1$c;

    iget-object v8, v1, Lc5/m0;->k:Lc5/q1$b;

    const/4 v4, 0x1

    move-object/from16 v3, p1

    invoke-static/range {v2 .. v8}, Lc5/m0;->G(Lc5/q1;Lc5/m0$f;ZIZLc5/q1$c;Lc5/q1$b;)Landroid/util/Pair;

    move-result-object v0

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v8, 0x0

    if-nez v0, :cond_44

    iget-object v2, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v2, v2, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v1, v2}, Lc5/m0;->i(Lc5/q1;)Landroid/util/Pair;

    move-result-object v2

    iget-object v10, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v10, Lg6/q$a;

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    iget-object v2, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v2, v2, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v2}, Lc5/q1;->p()Z

    move-result v2

    xor-int/2addr v2, v9

    move-wide v5, v6

    :goto_41
    const-wide/16 v15, 0x0

    goto :goto_96

    :cond_44
    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    iget-object v10, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v10, Ljava/lang/Long;

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    iget-wide v13, v3, Lc5/m0$f;->c:J

    cmp-long v10, v13, v6

    if-nez v10, :cond_56

    move-wide v13, v6

    goto :goto_57

    :cond_56
    move-wide v13, v11

    :goto_57
    iget-object v10, v1, Lc5/m0;->r:Lc5/y0;

    iget-object v15, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v15, v15, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v10, v15, v2, v11, v12}, Lc5/y0;->l(Lc5/q1;Ljava/lang/Object;J)Lg6/q$a;

    move-result-object v10

    invoke-virtual {v10}, Lg6/p;->a()Z

    move-result v2

    if-eqz v2, :cond_8a

    iget-object v2, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v2, v2, Lc5/e1;->a:Lc5/q1;

    iget-object v6, v10, Lg6/p;->a:Ljava/lang/Object;

    iget-object v7, v1, Lc5/m0;->k:Lc5/q1$b;

    invoke-virtual {v2, v6, v7}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    iget-object v2, v1, Lc5/m0;->k:Lc5/q1$b;

    iget v6, v10, Lg6/p;->b:I

    invoke-virtual {v2, v6}, Lc5/q1$b;->c(I)I

    move-result v2

    iget v6, v10, Lg6/p;->c:I

    if-ne v2, v6, :cond_85

    iget-object v2, v1, Lc5/m0;->k:Lc5/q1$b;

    iget-object v2, v2, Lc5/q1$b;->g:Lh6/a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_85
    move-wide v5, v13

    const/4 v2, 0x1

    const-wide/16 v11, 0x0

    goto :goto_41

    :cond_8a
    const-wide/16 v15, 0x0

    iget-wide v4, v3, Lc5/m0$f;->c:J

    cmp-long v2, v4, v6

    if-nez v2, :cond_94

    const/4 v2, 0x1

    goto :goto_95

    :cond_94
    const/4 v2, 0x0

    :goto_95
    move-wide v5, v13

    :goto_96
    :try_start_96
    iget-object v4, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v4, v4, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v4}, Lc5/q1;->p()Z

    move-result v4

    if-eqz v4, :cond_a9

    iput-object v3, v1, Lc5/m0;->J:Lc5/m0$f;

    goto :goto_b8

    :catchall_a3
    move-exception v0

    move v9, v2

    :goto_a5
    move-object v2, v10

    :goto_a6
    move-wide v3, v11

    goto/16 :goto_15d

    :cond_a9
    const/4 v3, 0x4

    if-nez v0, :cond_bd

    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget v0, v0, Lc5/e1;->e:I

    if-eq v0, v9, :cond_b5

    invoke-virtual {v1, v3}, Lc5/m0;->X(I)V

    :cond_b5
    invoke-virtual {v1, v8, v9, v8, v9}, Lc5/m0;->C(ZZZZ)V

    :goto_b8
    move v9, v2

    move-object v2, v10

    move-wide v3, v11

    goto/16 :goto_148

    :cond_bd
    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v10, v0}, Lg6/p;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_c5
    .catchall {:try_start_96 .. :try_end_c5} :catchall_a3

    if-eqz v0, :cond_10f

    :try_start_c7
    iget-object v0, v1, Lc5/m0;->r:Lc5/y0;

    iget-object v0, v0, Lc5/y0;->h:Lc5/v0;
    :try_end_cb
    .catchall {:try_start_c7 .. :try_end_cb} :catchall_10b

    if-eqz v0, :cond_de

    :try_start_cd
    iget-boolean v4, v0, Lc5/v0;->d:Z

    if-eqz v4, :cond_de

    cmp-long v4, v11, v15

    if-eqz v4, :cond_de

    iget-object v0, v0, Lc5/v0;->a:Ljava/lang/Object;

    iget-object v4, v1, Lc5/m0;->v:Lc5/m1;

    invoke-interface {v0, v11, v12, v4}, Lg6/o;->f(JLc5/m1;)J

    move-result-wide v13
    :try_end_dd
    .catchall {:try_start_cd .. :try_end_dd} :catchall_a3

    goto :goto_df

    :cond_de
    move-wide v13, v11

    :goto_df
    :try_start_df
    invoke-static {v13, v14}, Lc5/f;->c(J)J

    move-result-wide v15

    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-wide v8, v0, Lc5/e1;->s:J

    invoke-static {v8, v9}, Lc5/f;->c(J)J

    move-result-wide v8

    cmp-long v0, v15, v8

    if-nez v0, :cond_fa

    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget v4, v0, Lc5/e1;->e:I

    const/4 v8, 0x2

    if-eq v4, v8, :cond_fe

    const/4 v8, 0x3

    if-ne v4, v8, :cond_fa

    goto :goto_fe

    :cond_fa
    move v9, v2

    move-wide v15, v5

    move-object v2, v10

    goto :goto_113

    :cond_fe
    :goto_fe
    iget-wide v3, v0, Lc5/e1;->s:J
    :try_end_100
    .catchall {:try_start_df .. :try_end_100} :catchall_10b

    move v9, v2

    move-object v2, v10

    const/4 v10, 0x2

    move-wide v7, v3

    :goto_104
    invoke-virtual/range {v1 .. v10}, Lc5/m0;->p(Lg6/q$a;JJJZI)Lc5/e1;

    move-result-object v0

    iput-object v0, v1, Lc5/m0;->w:Lc5/e1;

    return-void

    :catchall_10b
    move-exception v0

    move v9, v2

    move-wide v15, v5

    goto :goto_a5

    :cond_10f
    move v9, v2

    move-wide v15, v5

    move-object v2, v10

    move-wide v13, v11

    :goto_113
    :try_start_113
    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget v0, v0, Lc5/e1;->e:I

    if-ne v0, v3, :cond_11b

    const/4 v6, 0x1

    goto :goto_11c

    :cond_11b
    const/4 v6, 0x0

    :goto_11c
    iget-object v0, v1, Lc5/m0;->r:Lc5/y0;

    iget-object v3, v0, Lc5/y0;->h:Lc5/v0;

    iget-object v0, v0, Lc5/y0;->i:Lc5/v0;

    if-eq v3, v0, :cond_127

    const/4 v5, 0x1

    :goto_125
    move-wide v3, v13

    goto :goto_129

    :cond_127
    const/4 v5, 0x0

    goto :goto_125

    :goto_129
    invoke-virtual/range {v1 .. v6}, Lc5/m0;->K(Lg6/q$a;JZZ)J

    move-result-wide v13
    :try_end_12d
    .catchall {:try_start_113 .. :try_end_12d} :catchall_159

    cmp-long v0, v11, v13

    if-eqz v0, :cond_134

    const/16 v17, 0x1

    goto :goto_136

    :cond_134
    const/16 v17, 0x0

    :goto_136
    or-int v8, v9, v17

    :try_start_138
    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;
    :try_end_13a
    .catchall {:try_start_138 .. :try_end_13a} :catchall_157

    move-object v3, v2

    :try_start_13b
    iget-object v2, v0, Lc5/e1;->a:Lc5/q1;

    iget-object v5, v0, Lc5/e1;->b:Lg6/q$a;
    :try_end_13f
    .catchall {:try_start_13b .. :try_end_13f} :catchall_153

    move-object v4, v2

    move-wide v6, v15

    :try_start_141
    invoke-virtual/range {v1 .. v7}, Lc5/m0;->e0(Lc5/q1;Lg6/q$a;Lc5/q1;Lg6/q$a;J)V
    :try_end_144
    .catchall {:try_start_141 .. :try_end_144} :catchall_14d

    move-object v2, v3

    move-wide v5, v6

    move v9, v8

    move-wide v3, v13

    :goto_148
    const/4 v10, 0x2

    move-wide v7, v3

    move-object/from16 v1, p0

    goto :goto_104

    :catchall_14d
    move-exception v0

    move-object v2, v3

    move-wide v5, v6

    :goto_150
    move v9, v8

    move-wide v3, v13

    goto :goto_15d

    :catchall_153
    move-exception v0

    move-object v2, v3

    :goto_155
    move-wide v5, v15

    goto :goto_150

    :catchall_157
    move-exception v0

    goto :goto_155

    :catchall_159
    move-exception v0

    move-wide v5, v15

    goto/16 :goto_a6

    :goto_15d
    const/4 v10, 0x2

    move-wide v7, v3

    invoke-virtual/range {v1 .. v10}, Lc5/m0;->p(Lg6/q$a;JJJZI)Lc5/e1;

    move-result-object v2

    iput-object v2, v1, Lc5/m0;->w:Lc5/e1;

    throw v0
.end method

.method public final K(Lg6/q$a;JZZ)J
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    invoke-virtual {p0}, Lc5/m0;->c0()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc5/m0;->B:Z

    const/4 v1, 0x2

    if-nez p5, :cond_10

    iget-object p5, p0, Lc5/m0;->w:Lc5/e1;

    iget p5, p5, Lc5/e1;->e:I

    const/4 v2, 0x3

    if-ne p5, v2, :cond_13

    :cond_10
    invoke-virtual {p0, v1}, Lc5/m0;->X(I)V

    :cond_13
    iget-object p5, p0, Lc5/m0;->r:Lc5/y0;

    iget-object v2, p5, Lc5/y0;->h:Lc5/v0;

    move-object v3, v2

    :goto_18
    if-eqz v3, :cond_28

    iget-object v4, v3, Lc5/v0;->f:Lc5/w0;

    iget-object v4, v4, Lc5/w0;->a:Lg6/q$a;

    invoke-virtual {p1, v4}, Lg6/p;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_25

    goto :goto_28

    :cond_25
    iget-object v3, v3, Lc5/v0;->l:Lc5/v0;

    goto :goto_18

    :cond_28
    :goto_28
    const-wide/16 v4, 0x0

    if-nez p4, :cond_37

    if-ne v2, v3, :cond_37

    if-eqz v3, :cond_5a

    iget-wide v6, v3, Lc5/v0;->o:J

    add-long/2addr v6, p2

    cmp-long p1, v6, v4

    if-gez p1, :cond_5a

    :cond_37
    iget-object p1, p0, Lc5/m0;->a:[Lc5/j1;

    array-length p4, p1

    const/4 v2, 0x0

    :goto_3b
    if-ge v2, p4, :cond_45

    aget-object v6, p1, v2

    invoke-virtual {p0, v6}, Lc5/m0;->c(Lc5/j1;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_3b

    :cond_45
    if-eqz v3, :cond_5a

    :goto_47
    iget-object p4, p5, Lc5/y0;->h:Lc5/v0;

    if-eq p4, v3, :cond_4f

    invoke-virtual {p5}, Lc5/y0;->a()Lc5/v0;

    goto :goto_47

    :cond_4f
    invoke-virtual {p5, v3}, Lc5/y0;->k(Lc5/v0;)Z

    iput-wide v4, v3, Lc5/v0;->o:J

    array-length p1, p1

    new-array p1, p1, [Z

    invoke-virtual {p0, p1}, Lc5/m0;->f([Z)V

    :cond_5a
    if-eqz v3, :cond_86

    iget-object p1, v3, Lc5/v0;->a:Ljava/lang/Object;

    invoke-virtual {p5, v3}, Lc5/y0;->k(Lc5/v0;)Z

    iget-boolean p4, v3, Lc5/v0;->d:Z

    if-nez p4, :cond_6e

    iget-object p1, v3, Lc5/v0;->f:Lc5/w0;

    invoke-virtual {p1, p2, p3}, Lc5/w0;->b(J)Lc5/w0;

    move-result-object p1

    iput-object p1, v3, Lc5/v0;->f:Lc5/w0;

    goto :goto_7f

    :cond_6e
    iget-boolean p4, v3, Lc5/v0;->e:Z

    if-eqz p4, :cond_7f

    invoke-interface {p1, p2, p3}, Lg6/o;->c(J)J

    move-result-wide p2

    iget-wide p4, p0, Lc5/m0;->l:J

    sub-long p4, p2, p4

    iget-boolean v2, p0, Lc5/m0;->m:Z

    invoke-interface {p1, p4, p5, v2}, Lg6/o;->s(JZ)V

    :cond_7f
    :goto_7f
    invoke-virtual {p0, p2, p3}, Lc5/m0;->E(J)V

    invoke-virtual {p0}, Lc5/m0;->t()V

    goto :goto_8c

    :cond_86
    invoke-virtual {p5}, Lc5/y0;->b()V

    invoke-virtual {p0, p2, p3}, Lc5/m0;->E(J)V

    :goto_8c
    invoke-virtual {p0, v0}, Lc5/m0;->l(Z)V

    iget-object p1, p0, Lc5/m0;->g:Ld7/k;

    invoke-interface {p1, v1}, Ld7/k;->k(I)Z

    return-wide p2
.end method

.method public final L(Lc5/h1;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-object v0, p0, Lc5/m0;->g:Ld7/k;

    iget-object v1, p1, Lc5/h1;->f:Landroid/os/Looper;

    iget-object v2, p0, Lc5/m0;->i:Landroid/os/Looper;

    if-ne v1, v2, :cond_2c

    monitor-enter p1

    monitor-exit p1

    const/4 v1, 0x1

    :try_start_b
    iget-object v2, p1, Lc5/h1;->a:Lc5/h1$b;

    iget v3, p1, Lc5/h1;->d:I

    iget-object v4, p1, Lc5/h1;->e:Ljava/lang/Object;

    invoke-interface {v2, v3, v4}, Lc5/h1$b;->handleMessage(ILjava/lang/Object;)V
    :try_end_14
    .catchall {:try_start_b .. :try_end_14} :catchall_27

    invoke-virtual {p1, v1}, Lc5/h1;->b(Z)V

    iget-object p1, p0, Lc5/m0;->w:Lc5/e1;

    iget p1, p1, Lc5/e1;->e:I

    const/4 v1, 0x3

    const/4 v2, 0x2

    if-eq p1, v1, :cond_23

    if-ne p1, v2, :cond_22

    goto :goto_23

    :cond_22
    return-void

    :cond_23
    :goto_23
    invoke-interface {v0, v2}, Ld7/k;->k(I)Z

    return-void

    :catchall_27
    move-exception v0

    invoke-virtual {p1, v1}, Lc5/h1;->b(Z)V

    throw v0

    :cond_2c
    const/16 v1, 0xf

    invoke-interface {v0, v1, p1}, Ld7/k;->d(ILjava/lang/Object;)Ld7/e0$a;

    move-result-object p1

    invoke-virtual {p1}, Ld7/e0$a;->b()V

    return-void
.end method

.method public final M(Lc5/h1;)V
    .registers 5

    iget-object v0, p1, Lc5/h1;->f:Landroid/os/Looper;

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->isAlive()Z

    move-result v1

    if-nez v1, :cond_18

    const-string v0, "TAG"

    const-string v1, "Trying to send message on a dead thread."

    invoke-static {v0, v1}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lc5/h1;->b(Z)V

    return-void

    :cond_18
    iget-object v1, p0, Lc5/m0;->p:Ld7/b;

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Ld7/b;->b(Landroid/os/Looper;Landroid/os/Handler$Callback;)Ld7/e0;

    move-result-object v0

    new-instance v1, Lc5/k0;

    invoke-direct {v1, p0, p1}, Lc5/k0;-><init>(Lc5/m0;Lc5/h1;)V

    invoke-virtual {v0, v1}, Ld7/e0;->i(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final O(ZLjava/util/concurrent/atomic/AtomicBoolean;)V
    .registers 7

    iget-boolean v0, p0, Lc5/m0;->F:Z

    if-eq v0, p1, :cond_1c

    iput-boolean p1, p0, Lc5/m0;->F:Z

    if-nez p1, :cond_1c

    iget-object p1, p0, Lc5/m0;->a:[Lc5/j1;

    array-length v0, p1

    const/4 v1, 0x0

    :goto_c
    if-ge v1, v0, :cond_1c

    aget-object v2, p1, v1

    invoke-static {v2}, Lc5/m0;->r(Lc5/j1;)Z

    move-result v3

    if-nez v3, :cond_19

    invoke-interface {v2}, Lc5/j1;->reset()V

    :cond_19
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_1c
    if-eqz p2, :cond_2b

    monitor-enter p0

    const/4 p1, 0x1

    :try_start_20
    invoke-virtual {p2, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p0

    return-void

    :catchall_28
    move-exception p1

    monitor-exit p0
    :try_end_2a
    .catchall {:try_start_20 .. :try_end_2a} :catchall_28

    throw p1

    :cond_2b
    return-void
.end method

.method public final P(Lc5/m0$a;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-object v0, p0, Lc5/m0;->x:Lc5/m0$d;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lc5/m0$d;->a(I)V

    iget v0, p1, Lc5/m0$a;->c:I

    iget-object v1, p1, Lc5/m0$a;->b:Lg6/c0;

    iget-object v2, p1, Lc5/m0$a;->a:Ljava/util/ArrayList;

    const/4 v3, -0x1

    if-eq v0, v3, :cond_1f

    new-instance v0, Lc5/m0$f;

    new-instance v3, Lc5/i1;

    invoke-direct {v3, v2, v1}, Lc5/i1;-><init>(Ljava/util/ArrayList;Lg6/c0;)V

    iget v4, p1, Lc5/m0$a;->c:I

    iget-wide v5, p1, Lc5/m0$a;->d:J

    invoke-direct {v0, v3, v4, v5, v6}, Lc5/m0$f;-><init>(Lc5/q1;IJ)V

    iput-object v0, p0, Lc5/m0;->J:Lc5/m0$f;

    :cond_1f
    iget-object p1, p0, Lc5/m0;->s:Lc5/b1;

    iget-object v0, p1, Lc5/b1;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p1, v4, v3}, Lc5/b1;->g(II)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p1, v0, v2, v1}, Lc5/b1;->a(ILjava/util/ArrayList;Lg6/c0;)Lc5/q1;

    move-result-object p1

    invoke-virtual {p0, p1, v4}, Lc5/m0;->m(Lc5/q1;Z)V

    return-void
.end method

.method public final Q(Z)V
    .registers 5

    iget-boolean v0, p0, Lc5/m0;->H:Z

    if-ne p1, v0, :cond_5

    return-void

    :cond_5
    iput-boolean p1, p0, Lc5/m0;->H:Z

    iget-object v0, p0, Lc5/m0;->w:Lc5/e1;

    iget v1, v0, Lc5/e1;->e:I

    if-nez p1, :cond_1b

    const/4 v2, 0x4

    if-eq v1, v2, :cond_1b

    const/4 v2, 0x1

    if-ne v1, v2, :cond_14

    goto :goto_1b

    :cond_14
    iget-object p1, p0, Lc5/m0;->g:Ld7/k;

    const/4 v0, 0x2

    invoke-interface {p1, v0}, Ld7/k;->k(I)Z

    return-void

    :cond_1b
    :goto_1b
    invoke-virtual {v0, p1}, Lc5/e1;->c(Z)Lc5/e1;

    move-result-object p1

    iput-object p1, p0, Lc5/m0;->w:Lc5/e1;

    return-void
.end method

.method public final R(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iput-boolean p1, p0, Lc5/m0;->z:Z

    invoke-virtual {p0}, Lc5/m0;->D()V

    iget-boolean p1, p0, Lc5/m0;->A:Z

    if-eqz p1, :cond_19

    iget-object p1, p0, Lc5/m0;->r:Lc5/y0;

    iget-object v0, p1, Lc5/y0;->i:Lc5/v0;

    iget-object p1, p1, Lc5/y0;->h:Lc5/v0;

    if-eq v0, p1, :cond_19

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lc5/m0;->I(Z)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lc5/m0;->l(Z)V

    :cond_19
    return-void
.end method

.method public final S(IIZZ)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-object v0, p0, Lc5/m0;->x:Lc5/m0$d;

    invoke-virtual {v0, p4}, Lc5/m0$d;->a(I)V

    iget-object p4, p0, Lc5/m0;->x:Lc5/m0$d;

    const/4 v0, 0x1

    iput-boolean v0, p4, Lc5/m0$d;->a:Z

    iput-boolean v0, p4, Lc5/m0$d;->f:Z

    iput p2, p4, Lc5/m0$d;->g:I

    iget-object p2, p0, Lc5/m0;->w:Lc5/e1;

    invoke-virtual {p2, p1, p3}, Lc5/e1;->d(IZ)Lc5/e1;

    move-result-object p1

    iput-object p1, p0, Lc5/m0;->w:Lc5/e1;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lc5/m0;->B:Z

    iget-object p2, p0, Lc5/m0;->r:Lc5/y0;

    iget-object p2, p2, Lc5/y0;->h:Lc5/v0;

    :goto_1d
    if-eqz p2, :cond_2f

    iget-object p3, p2, Lc5/v0;->n:Lb7/i;

    iget-object p3, p3, Lb7/i;->c:[Lcom/google/android/exoplayer2/trackselection/b;

    array-length p4, p3

    const/4 v0, 0x0

    :goto_25
    if-ge v0, p4, :cond_2c

    aget-object v1, p3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_25

    :cond_2c
    iget-object p2, p2, Lc5/v0;->l:Lc5/v0;

    goto :goto_1d

    :cond_2f
    invoke-virtual {p0}, Lc5/m0;->Y()Z

    move-result p1

    if-nez p1, :cond_3c

    invoke-virtual {p0}, Lc5/m0;->c0()V

    invoke-virtual {p0}, Lc5/m0;->f0()V

    return-void

    :cond_3c
    iget-object p1, p0, Lc5/m0;->w:Lc5/e1;

    iget p1, p1, Lc5/e1;->e:I

    const/4 p2, 0x3

    iget-object p3, p0, Lc5/m0;->g:Ld7/k;

    const/4 p4, 0x2

    if-ne p1, p2, :cond_4d

    invoke-virtual {p0}, Lc5/m0;->a0()V

    invoke-interface {p3, p4}, Ld7/k;->k(I)Z

    return-void

    :cond_4d
    if-ne p1, p4, :cond_52

    invoke-interface {p3, p4}, Ld7/k;->k(I)Z

    :cond_52
    return-void
.end method

.method public final T(Lc5/f1;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-object v0, p0, Lc5/m0;->n:Lc5/k;

    invoke-virtual {v0, p1}, Lc5/k;->setPlaybackParameters(Lc5/f1;)V

    invoke-virtual {v0}, Lc5/k;->getPlaybackParameters()Lc5/f1;

    move-result-object p1

    const/4 v0, 0x1

    iget v1, p1, Lc5/f1;->a:F

    invoke-virtual {p0, p1, v1, v0, v0}, Lc5/m0;->o(Lc5/f1;FZZ)V

    return-void
.end method

.method public final U(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iput p1, p0, Lc5/m0;->D:I

    iget-object v0, p0, Lc5/m0;->w:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->a:Lc5/q1;

    iget-object v1, p0, Lc5/m0;->r:Lc5/y0;

    iput p1, v1, Lc5/y0;->f:I

    invoke-virtual {v1, v0}, Lc5/y0;->n(Lc5/q1;)Z

    move-result p1

    if-nez p1, :cond_14

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lc5/m0;->I(Z)V

    :cond_14
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lc5/m0;->l(Z)V

    return-void
.end method

.method public final V(Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iput-boolean p1, p0, Lc5/m0;->E:Z

    iget-object v0, p0, Lc5/m0;->w:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->a:Lc5/q1;

    iget-object v1, p0, Lc5/m0;->r:Lc5/y0;

    iput-boolean p1, v1, Lc5/y0;->g:Z

    invoke-virtual {v1, v0}, Lc5/y0;->n(Lc5/q1;)Z

    move-result p1

    if-nez p1, :cond_14

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lc5/m0;->I(Z)V

    :cond_14
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lc5/m0;->l(Z)V

    return-void
.end method

.method public final W(Lg6/c0;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-object v0, p0, Lc5/m0;->x:Lc5/m0$d;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lc5/m0$d;->a(I)V

    iget-object v0, p0, Lc5/m0;->s:Lc5/b1;

    iget-object v1, v0, Lc5/b1;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-interface {p1}, Lg6/c0;->getLength()I

    move-result v2

    if-eq v2, v1, :cond_1c

    invoke-interface {p1}, Lg6/c0;->e()Lg6/c0$a;

    move-result-object p1

    invoke-virtual {p1, v1}, Lg6/c0$a;->g(I)Lg6/c0$a;

    move-result-object p1

    :cond_1c
    iput-object p1, v0, Lc5/b1;->i:Lg6/c0;

    invoke-virtual {v0}, Lc5/b1;->b()Lc5/q1;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lc5/m0;->m(Lc5/q1;Z)V

    return-void
.end method

.method public final X(I)V
    .registers 4

    iget-object v0, p0, Lc5/m0;->w:Lc5/e1;

    iget v1, v0, Lc5/e1;->e:I

    if-eq v1, p1, :cond_c

    invoke-virtual {v0, p1}, Lc5/e1;->g(I)Lc5/e1;

    move-result-object p1

    iput-object p1, p0, Lc5/m0;->w:Lc5/e1;

    :cond_c
    return-void
.end method

.method public final Y()Z
    .registers 3

    iget-object v0, p0, Lc5/m0;->w:Lc5/e1;

    iget-boolean v1, v0, Lc5/e1;->l:Z

    if-eqz v1, :cond_c

    iget v0, v0, Lc5/e1;->m:I

    if-nez v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public final Z(Lc5/q1;Lg6/q$a;)Z
    .registers 6

    invoke-virtual {p2}, Lg6/p;->a()Z

    move-result v0

    if-nez v0, :cond_33

    invoke-virtual {p1}, Lc5/q1;->p()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_33

    :cond_d
    iget-object p2, p2, Lg6/p;->a:Ljava/lang/Object;

    iget-object v0, p0, Lc5/m0;->k:Lc5/q1$b;

    invoke-virtual {p1, p2, v0}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object p2

    iget p2, p2, Lc5/q1$b;->c:I

    iget-object v0, p0, Lc5/m0;->j:Lc5/q1$c;

    invoke-virtual {p1, p2, v0}, Lc5/q1;->n(ILc5/q1$c;)V

    invoke-virtual {v0}, Lc5/q1$c;->a()Z

    move-result p1

    if-eqz p1, :cond_33

    iget-boolean p1, v0, Lc5/q1$c;->i:Z

    if-eqz p1, :cond_33

    iget-wide p1, v0, Lc5/q1$c;->f:J

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, p1, v0

    if-eqz v2, :cond_33

    const/4 p1, 0x1

    return p1

    :cond_33
    :goto_33
    const/4 p1, 0x0

    return p1
.end method

.method public final a(Lg6/b0;)V
    .registers 4

    check-cast p1, Lg6/o;

    iget-object v0, p0, Lc5/m0;->g:Ld7/k;

    const/16 v1, 0x9

    invoke-interface {v0, v1, p1}, Ld7/k;->d(ILjava/lang/Object;)Ld7/e0$a;

    move-result-object p1

    invoke-virtual {p1}, Ld7/e0$a;->b()V

    return-void
.end method

.method public final a0()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc5/m0;->B:Z

    iget-object v1, p0, Lc5/m0;->n:Lc5/k;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lc5/k;->f:Z

    iget-object v1, v1, Lc5/k;->a:Ld7/c0;

    iget-boolean v3, v1, Ld7/c0;->b:Z

    if-nez v3, :cond_18

    iget-object v3, v1, Ld7/c0;->a:Ld7/b;

    invoke-interface {v3}, Ld7/b;->c()J

    move-result-wide v3

    iput-wide v3, v1, Ld7/c0;->d:J

    iput-boolean v2, v1, Ld7/c0;->b:Z

    :cond_18
    iget-object v1, p0, Lc5/m0;->a:[Lc5/j1;

    array-length v2, v1

    :goto_1b
    if-ge v0, v2, :cond_2b

    aget-object v3, v1, v0

    invoke-static {v3}, Lc5/m0;->r(Lc5/j1;)Z

    move-result v4

    if-eqz v4, :cond_28

    invoke-interface {v3}, Lc5/j1;->start()V

    :cond_28
    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    :cond_2b
    return-void
.end method

.method public final b(Lc5/m0$a;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-object v0, p0, Lc5/m0;->x:Lc5/m0$d;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lc5/m0$d;->a(I)V

    const/4 v0, -0x1

    iget-object v1, p0, Lc5/m0;->s:Lc5/b1;

    if-ne p2, v0, :cond_11

    iget-object p2, v1, Lc5/b1;->a:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    :cond_11
    iget-object v0, p1, Lc5/m0$a;->a:Ljava/util/ArrayList;

    iget-object p1, p1, Lc5/m0$a;->b:Lg6/c0;

    invoke-virtual {v1, p2, v0, p1}, Lc5/b1;->a(ILjava/util/ArrayList;Lg6/c0;)Lc5/q1;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lc5/m0;->m(Lc5/q1;Z)V

    return-void
.end method

.method public final b0(ZZ)V
    .registers 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_b

    iget-boolean p1, p0, Lc5/m0;->F:Z

    if-nez p1, :cond_9

    goto :goto_b

    :cond_9
    const/4 p1, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 p1, 0x1

    :goto_c
    invoke-virtual {p0, p1, v1, v0, v1}, Lc5/m0;->C(ZZZZ)V

    iget-object p1, p0, Lc5/m0;->x:Lc5/m0$d;

    invoke-virtual {p1, p2}, Lc5/m0$d;->a(I)V

    iget-object p1, p0, Lc5/m0;->e:Lc5/j;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lc5/j;->c(Z)V

    invoke-virtual {p0, v0}, Lc5/m0;->X(I)V

    return-void
.end method

.method public final c(Lc5/j1;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    invoke-static {p1}, Lc5/m0;->r(Lc5/j1;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Lc5/m0;->n:Lc5/k;

    iget-object v1, v0, Lc5/k;->c:Lc5/j1;

    const/4 v2, 0x1

    if-ne p1, v1, :cond_15

    const/4 v1, 0x0

    iput-object v1, v0, Lc5/k;->d:Ld7/r;

    iput-object v1, v0, Lc5/k;->c:Lc5/j1;

    iput-boolean v2, v0, Lc5/k;->e:Z

    :cond_15
    invoke-interface {p1}, Lc5/j1;->getState()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1f

    invoke-interface {p1}, Lc5/j1;->stop()V

    :cond_1f
    invoke-interface {p1}, Lc5/j1;->disable()V

    iget p1, p0, Lc5/m0;->I:I

    sub-int/2addr p1, v2

    iput p1, p0, Lc5/m0;->I:I

    return-void
.end method

.method public final c0()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-object v0, p0, Lc5/m0;->n:Lc5/k;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lc5/k;->f:Z

    iget-object v0, v0, Lc5/k;->a:Ld7/c0;

    iget-boolean v2, v0, Ld7/c0;->b:Z

    if-eqz v2, :cond_14

    invoke-virtual {v0}, Ld7/c0;->getPositionUs()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ld7/c0;->a(J)V

    iput-boolean v1, v0, Ld7/c0;->b:Z

    :cond_14
    iget-object v0, p0, Lc5/m0;->a:[Lc5/j1;

    array-length v2, v0

    :goto_17
    if-ge v1, v2, :cond_2e

    aget-object v3, v0, v1

    invoke-static {v3}, Lc5/m0;->r(Lc5/j1;)Z

    move-result v4

    if-eqz v4, :cond_2b

    invoke-interface {v3}, Lc5/j1;->getState()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_2b

    invoke-interface {v3}, Lc5/j1;->stop()V

    :cond_2b
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    :cond_2e
    return-void
.end method

.method public final d()V
    .registers 44
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;,
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    iget-object v0, v1, Lc5/m0;->p:Ld7/b;

    invoke-interface {v0}, Ld7/b;->a()J

    move-result-wide v11

    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v0

    const-wide/high16 v15, -0x8000000000000000L

    const/4 v2, 0x0

    if-nez v0, :cond_1b

    iget-object v0, v1, Lc5/m0;->s:Lc5/b1;

    iget-boolean v0, v0, Lc5/b1;->j:Z

    if-nez v0, :cond_29

    :cond_1b
    move-wide/from16 v21, v11

    move-wide/from16 v17, v15

    const/4 v0, 0x1

    const/4 v15, 0x0

    const-wide v19, -0x7fffffffffffffffL    # -4.9E-324

    move-object v12, v2

    goto/16 :goto_374

    :cond_29
    iget-object v0, v1, Lc5/m0;->r:Lc5/y0;

    iget-wide v7, v1, Lc5/m0;->K:J

    iget-object v0, v0, Lc5/y0;->j:Lc5/v0;

    if-eqz v0, :cond_4d

    iget-object v9, v0, Lc5/v0;->l:Lc5/v0;

    if-nez v9, :cond_37

    const/4 v9, 0x1

    goto :goto_38

    :cond_37
    const/4 v9, 0x0

    :goto_38
    invoke-static {v9}, Ld7/a;->d(Z)V

    iget-boolean v9, v0, Lc5/v0;->d:Z

    if-eqz v9, :cond_4d

    iget-object v9, v0, Lc5/v0;->a:Ljava/lang/Object;

    const-wide v17, -0x7fffffffffffffffL    # -4.9E-324

    iget-wide v3, v0, Lc5/v0;->o:J

    sub-long/2addr v7, v3

    invoke-interface {v9, v7, v8}, Lg6/b0;->t(J)V

    goto :goto_52

    :cond_4d
    const-wide v17, -0x7fffffffffffffffL    # -4.9E-324

    :goto_52
    iget-object v0, v1, Lc5/m0;->r:Lc5/y0;

    iget-object v3, v0, Lc5/y0;->j:Lc5/v0;

    if-eqz v3, :cond_86

    iget-object v4, v3, Lc5/v0;->f:Lc5/w0;

    iget-boolean v4, v4, Lc5/w0;->i:Z

    if-nez v4, :cond_81

    iget-boolean v4, v3, Lc5/v0;->d:Z

    if-eqz v4, :cond_81

    iget-boolean v4, v3, Lc5/v0;->e:Z

    if-eqz v4, :cond_70

    iget-object v3, v3, Lc5/v0;->a:Ljava/lang/Object;

    invoke-interface {v3}, Lg6/b0;->g()J

    move-result-wide v3

    cmp-long v7, v3, v15

    if-nez v7, :cond_81

    :cond_70
    iget-object v3, v0, Lc5/y0;->j:Lc5/v0;

    iget-object v3, v3, Lc5/v0;->f:Lc5/w0;

    iget-wide v3, v3, Lc5/w0;->e:J

    cmp-long v7, v3, v17

    if-eqz v7, :cond_81

    iget v0, v0, Lc5/y0;->k:I

    const/16 v3, 0x64

    if-ge v0, v3, :cond_81

    goto :goto_86

    :cond_81
    const/4 v0, 0x0

    const/16 v28, 0x1

    goto/16 :goto_136

    :cond_86
    :goto_86
    iget-object v0, v1, Lc5/m0;->r:Lc5/y0;

    iget-wide v3, v1, Lc5/m0;->K:J

    iget-object v7, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v8, v0, Lc5/y0;->j:Lc5/v0;

    if-nez v8, :cond_a8

    iget-object v3, v7, Lc5/e1;->a:Lc5/q1;

    iget-object v4, v7, Lc5/e1;->b:Lg6/q$a;

    iget-wide v8, v7, Lc5/e1;->c:J

    const/4 v10, 0x1

    iget-wide v6, v7, Lc5/e1;->s:J

    move-object/from16 v19, v0

    move-object/from16 v20, v3

    move-object/from16 v21, v4

    move-wide/from16 v24, v6

    move-wide/from16 v22, v8

    invoke-virtual/range {v19 .. v25}, Lc5/y0;->d(Lc5/q1;Lg6/q$a;JJ)Lc5/w0;

    move-result-object v0

    goto :goto_af

    :cond_a8
    const/4 v10, 0x1

    iget-object v6, v7, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v0, v6, v8, v3, v4}, Lc5/y0;->c(Lc5/q1;Lc5/v0;J)Lc5/w0;

    move-result-object v0

    :goto_af
    if-eqz v0, :cond_81

    iget-object v3, v1, Lc5/m0;->r:Lc5/y0;

    iget-object v4, v1, Lc5/m0;->b:[Lc5/k1;

    iget-object v6, v1, Lc5/m0;->c:Lb7/h;

    iget-object v7, v1, Lc5/m0;->e:Lc5/j;

    iget-object v7, v7, Lc5/j;->a:Lc7/m;

    iget-object v8, v1, Lc5/m0;->s:Lc5/b1;

    iget-object v9, v1, Lc5/m0;->d:Lb7/i;

    const/16 v28, 0x1

    iget-object v10, v3, Lc5/y0;->j:Lc5/v0;

    if-nez v10, :cond_dd

    iget-object v10, v0, Lc5/w0;->a:Lg6/q$a;

    invoke-virtual {v10}, Lg6/p;->a()Z

    move-result v10

    if-eqz v10, :cond_d8

    iget-wide v13, v0, Lc5/w0;->c:J

    cmp-long v10, v13, v17

    if-eqz v10, :cond_d8

    move-object/from16 v23, v6

    :goto_d5
    move-wide/from16 v21, v13

    goto :goto_ea

    :cond_d8
    move-object/from16 v23, v6

    const-wide/16 v21, 0x0

    goto :goto_ea

    :cond_dd
    iget-wide v13, v10, Lc5/v0;->o:J

    iget-object v10, v10, Lc5/v0;->f:Lc5/w0;

    move-object/from16 v23, v6

    iget-wide v5, v10, Lc5/w0;->e:J

    add-long/2addr v13, v5

    iget-wide v5, v0, Lc5/w0;->b:J

    sub-long/2addr v13, v5

    goto :goto_d5

    :goto_ea
    new-instance v19, Lc5/v0;

    move-object/from16 v26, v0

    move-object/from16 v20, v4

    move-object/from16 v24, v7

    move-object/from16 v25, v8

    move-object/from16 v27, v9

    invoke-direct/range {v19 .. v27}, Lc5/v0;-><init>([Lc5/k1;JLb7/h;Lc7/m;Lc5/b1;Lc5/w0;Lb7/i;)V

    move-object/from16 v4, v19

    iget-object v5, v3, Lc5/y0;->j:Lc5/v0;

    if-eqz v5, :cond_10d

    iget-object v6, v5, Lc5/v0;->l:Lc5/v0;

    if-ne v4, v6, :cond_104

    goto :goto_111

    :cond_104
    invoke-virtual {v5}, Lc5/v0;->b()V

    iput-object v4, v5, Lc5/v0;->l:Lc5/v0;

    invoke-virtual {v5}, Lc5/v0;->c()V

    goto :goto_111

    :cond_10d
    iput-object v4, v3, Lc5/y0;->h:Lc5/v0;

    iput-object v4, v3, Lc5/y0;->i:Lc5/v0;

    :goto_111
    iput-object v2, v3, Lc5/y0;->l:Ljava/lang/Object;

    iput-object v4, v3, Lc5/y0;->j:Lc5/v0;

    iget v5, v3, Lc5/y0;->k:I

    add-int/lit8 v5, v5, 0x1

    iput v5, v3, Lc5/y0;->k:I

    invoke-virtual {v3}, Lc5/y0;->j()V

    iget-object v3, v4, Lc5/v0;->a:Ljava/lang/Object;

    iget-wide v5, v0, Lc5/w0;->b:J

    invoke-interface {v3, v1, v5, v6}, Lg6/o;->h(Lg6/o$a;J)V

    iget-object v0, v1, Lc5/m0;->r:Lc5/y0;

    iget-object v0, v0, Lc5/y0;->h:Lc5/v0;

    if-ne v0, v4, :cond_132

    invoke-virtual {v4}, Lc5/v0;->e()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Lc5/m0;->E(J)V

    :cond_132
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Lc5/m0;->l(Z)V

    :goto_136
    iget-boolean v3, v1, Lc5/m0;->C:Z

    if-eqz v3, :cond_144

    invoke-virtual {v1}, Lc5/m0;->q()Z

    move-result v3

    iput-boolean v3, v1, Lc5/m0;->C:Z

    invoke-virtual {v1}, Lc5/m0;->d0()V

    goto :goto_147

    :cond_144
    invoke-virtual {v1}, Lc5/m0;->t()V

    :goto_147
    iget-object v3, v1, Lc5/m0;->a:[Lc5/j1;

    iget-object v4, v1, Lc5/m0;->r:Lc5/y0;

    iget-object v5, v4, Lc5/y0;->i:Lc5/v0;

    if-nez v5, :cond_151

    goto/16 :goto_267

    :cond_151
    iget-object v6, v5, Lc5/v0;->l:Lc5/v0;

    if-eqz v6, :cond_22d

    iget-boolean v6, v1, Lc5/m0;->A:Z

    if-eqz v6, :cond_15b

    goto/16 :goto_22d

    :cond_15b
    iget-boolean v6, v5, Lc5/v0;->d:Z

    if-nez v6, :cond_161

    goto/16 :goto_267

    :cond_161
    const/4 v6, 0x0

    :goto_162
    array-length v7, v3

    if-ge v6, v7, :cond_198

    aget-object v7, v3, v6

    iget-object v8, v5, Lc5/v0;->c:[Lg6/a0;

    aget-object v8, v8, v6

    invoke-interface {v7}, Lc5/j1;->getStream()Lg6/a0;

    move-result-object v9

    if-ne v9, v8, :cond_267

    if-eqz v8, :cond_195

    invoke-interface {v7}, Lc5/j1;->hasReadStreamToEnd()Z

    move-result v8

    if-nez v8, :cond_195

    iget-object v8, v5, Lc5/v0;->l:Lc5/v0;

    iget-object v9, v5, Lc5/v0;->f:Lc5/w0;

    iget-boolean v9, v9, Lc5/w0;->f:Z

    if-eqz v9, :cond_267

    iget-boolean v9, v8, Lc5/v0;->d:Z

    if-eqz v9, :cond_267

    instance-of v9, v7, Lr6/k;

    if-nez v9, :cond_195

    invoke-interface {v7}, Lc5/j1;->getReadingPositionUs()J

    move-result-wide v9

    invoke-virtual {v8}, Lc5/v0;->e()J

    move-result-wide v7

    cmp-long v13, v9, v7

    if-ltz v13, :cond_267

    :cond_195
    add-int/lit8 v6, v6, 0x1

    goto :goto_162

    :cond_198
    iget-object v6, v5, Lc5/v0;->l:Lc5/v0;

    iget-boolean v7, v6, Lc5/v0;->d:Z

    if-nez v7, :cond_1aa

    iget-wide v7, v1, Lc5/m0;->K:J

    invoke-virtual {v6}, Lc5/v0;->e()J

    move-result-wide v9

    cmp-long v6, v7, v9

    if-gez v6, :cond_1aa

    goto/16 :goto_267

    :cond_1aa
    iget-object v5, v5, Lc5/v0;->n:Lb7/i;

    iget-object v6, v4, Lc5/y0;->i:Lc5/v0;

    if-eqz v6, :cond_1b6

    iget-object v6, v6, Lc5/v0;->l:Lc5/v0;

    if-eqz v6, :cond_1b6

    const/4 v6, 0x1

    goto :goto_1b7

    :cond_1b6
    const/4 v6, 0x0

    :goto_1b7
    invoke-static {v6}, Ld7/a;->d(Z)V

    iget-object v6, v4, Lc5/y0;->i:Lc5/v0;

    iget-object v6, v6, Lc5/v0;->l:Lc5/v0;

    iput-object v6, v4, Lc5/y0;->i:Lc5/v0;

    invoke-virtual {v4}, Lc5/y0;->j()V

    iget-object v4, v4, Lc5/y0;->i:Lc5/v0;

    iget-object v6, v4, Lc5/v0;->n:Lb7/i;

    iget-boolean v7, v4, Lc5/v0;->d:Z

    if-eqz v7, :cond_1eb

    iget-object v7, v4, Lc5/v0;->a:Ljava/lang/Object;

    invoke-interface {v7}, Lg6/o;->k()J

    move-result-wide v7

    cmp-long v9, v7, v17

    if-eqz v9, :cond_1eb

    invoke-virtual {v4}, Lc5/v0;->e()J

    move-result-wide v4

    array-length v6, v3

    const/4 v7, 0x0

    :goto_1db
    if-ge v7, v6, :cond_267

    aget-object v8, v3, v7

    invoke-interface {v8}, Lc5/j1;->getStream()Lg6/a0;

    move-result-object v9

    if-eqz v9, :cond_1e8

    invoke-static {v8, v4, v5}, Lc5/m0;->N(Lc5/j1;J)V

    :cond_1e8
    add-int/lit8 v7, v7, 0x1

    goto :goto_1db

    :cond_1eb
    const/4 v7, 0x0

    :goto_1ec
    array-length v8, v3

    if-ge v7, v8, :cond_267

    invoke-virtual {v5, v7}, Lb7/i;->b(I)Z

    move-result v8

    invoke-virtual {v6, v7}, Lb7/i;->b(I)Z

    move-result v9

    if-eqz v8, :cond_22a

    aget-object v8, v3, v7

    invoke-interface {v8}, Lc5/j1;->isCurrentStreamFinal()Z

    move-result v8

    if-nez v8, :cond_22a

    iget-object v8, v1, Lc5/m0;->b:[Lc5/k1;

    aget-object v8, v8, v7

    invoke-interface {v8}, Lc5/k1;->getTrackType()I

    move-result v8

    const/4 v10, 0x7

    if-ne v8, v10, :cond_20e

    const/4 v8, 0x1

    goto :goto_20f

    :cond_20e
    const/4 v8, 0x0

    :goto_20f
    iget-object v10, v5, Lb7/i;->b:[Lc5/l1;

    aget-object v10, v10, v7

    iget-object v13, v6, Lb7/i;->b:[Lc5/l1;

    aget-object v13, v13, v7

    if-eqz v9, :cond_221

    invoke-virtual {v13, v10}, Lc5/l1;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_221

    if-eqz v8, :cond_22a

    :cond_221
    aget-object v8, v3, v7

    invoke-virtual {v4}, Lc5/v0;->e()J

    move-result-wide v9

    invoke-static {v8, v9, v10}, Lc5/m0;->N(Lc5/j1;J)V

    :cond_22a
    add-int/lit8 v7, v7, 0x1

    goto :goto_1ec

    :cond_22d
    :goto_22d
    iget-object v4, v5, Lc5/v0;->f:Lc5/w0;

    iget-boolean v4, v4, Lc5/w0;->i:Z

    if-nez v4, :cond_237

    iget-boolean v4, v1, Lc5/m0;->A:Z

    if-eqz v4, :cond_267

    :cond_237
    const/4 v4, 0x0

    :goto_238
    array-length v6, v3

    if-ge v4, v6, :cond_267

    aget-object v6, v3, v4

    iget-object v7, v5, Lc5/v0;->c:[Lg6/a0;

    aget-object v7, v7, v4

    if-eqz v7, :cond_264

    invoke-interface {v6}, Lc5/j1;->getStream()Lg6/a0;

    move-result-object v8

    if-ne v8, v7, :cond_264

    invoke-interface {v6}, Lc5/j1;->hasReadStreamToEnd()Z

    move-result v7

    if-eqz v7, :cond_264

    iget-object v7, v5, Lc5/v0;->f:Lc5/w0;

    iget-wide v7, v7, Lc5/w0;->e:J

    cmp-long v9, v7, v17

    if-eqz v9, :cond_25f

    cmp-long v9, v7, v15

    if-eqz v9, :cond_25f

    iget-wide v9, v5, Lc5/v0;->o:J

    add-long/2addr v9, v7

    goto :goto_261

    :cond_25f
    move-wide/from16 v9, v17

    :goto_261
    invoke-static {v6, v9, v10}, Lc5/m0;->N(Lc5/j1;J)V

    :cond_264
    add-int/lit8 v4, v4, 0x1

    goto :goto_238

    :cond_267
    :goto_267
    iget-object v3, v1, Lc5/m0;->r:Lc5/y0;

    iget-object v4, v3, Lc5/y0;->i:Lc5/v0;

    if-eqz v4, :cond_2e7

    iget-object v3, v3, Lc5/y0;->h:Lc5/v0;

    if-eq v3, v4, :cond_2e7

    iget-boolean v3, v4, Lc5/v0;->g:Z

    if-eqz v3, :cond_277

    goto/16 :goto_2e7

    :cond_277
    iget-object v3, v4, Lc5/v0;->n:Lb7/i;

    iget-object v5, v4, Lc5/v0;->c:[Lg6/a0;

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_27d
    iget-object v8, v1, Lc5/m0;->a:[Lc5/j1;

    array-length v9, v8

    if-ge v6, v9, :cond_2df

    aget-object v19, v8, v6

    invoke-static/range {v19 .. v19}, Lc5/m0;->r(Lc5/j1;)Z

    move-result v8

    if-nez v8, :cond_28b

    goto :goto_2dc

    :cond_28b
    invoke-interface/range {v19 .. v19}, Lc5/j1;->getStream()Lg6/a0;

    move-result-object v8

    aget-object v9, v5, v6

    if-eq v8, v9, :cond_295

    const/4 v8, 0x1

    goto :goto_296

    :cond_295
    const/4 v8, 0x0

    :goto_296
    invoke-virtual {v3, v6}, Lb7/i;->b(I)Z

    move-result v9

    if-eqz v9, :cond_29f

    if-nez v8, :cond_29f

    goto :goto_2dc

    :cond_29f
    invoke-interface/range {v19 .. v19}, Lc5/j1;->isCurrentStreamFinal()Z

    move-result v8

    if-nez v8, :cond_2cf

    iget-object v8, v3, Lb7/i;->c:[Lcom/google/android/exoplayer2/trackselection/b;

    aget-object v8, v8, v6

    if-eqz v8, :cond_2b0

    invoke-interface {v8}, Lb7/f;->length()I

    move-result v9

    goto :goto_2b1

    :cond_2b0
    const/4 v9, 0x0

    :goto_2b1
    new-array v10, v9, [Lcom/google/android/exoplayer2/Format;

    const/4 v13, 0x0

    :goto_2b4
    if-ge v13, v9, :cond_2bf

    invoke-interface {v8, v13}, Lb7/f;->b(I)Lcom/google/android/exoplayer2/Format;

    move-result-object v14

    aput-object v14, v10, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_2b4

    :cond_2bf
    aget-object v21, v5, v6

    invoke-virtual {v4}, Lc5/v0;->e()J

    move-result-wide v22

    iget-wide v8, v4, Lc5/v0;->o:J

    move-wide/from16 v24, v8

    move-object/from16 v20, v10

    invoke-interface/range {v19 .. v25}, Lc5/j1;->replaceStream([Lcom/google/android/exoplayer2/Format;Lg6/a0;JJ)V

    goto :goto_2dc

    :cond_2cf
    move-object/from16 v8, v19

    invoke-interface {v8}, Lc5/j1;->isEnded()Z

    move-result v9

    if-eqz v9, :cond_2db

    invoke-virtual {v1, v8}, Lc5/m0;->c(Lc5/j1;)V

    goto :goto_2dc

    :cond_2db
    const/4 v7, 0x1

    :goto_2dc
    add-int/lit8 v6, v6, 0x1

    goto :goto_27d

    :cond_2df
    if-nez v7, :cond_2e7

    array-length v3, v8

    new-array v3, v3, [Z

    invoke-virtual {v1, v3}, Lc5/m0;->f([Z)V

    :cond_2e7
    :goto_2e7
    iget-object v13, v1, Lc5/m0;->r:Lc5/y0;

    const/4 v3, 0x0

    :goto_2ea
    invoke-virtual {v1}, Lc5/m0;->Y()Z

    move-result v4

    if-nez v4, :cond_2fb

    :cond_2f0
    :goto_2f0
    move-wide/from16 v21, v11

    move-wide/from16 v19, v17

    const/4 v0, 0x1

    move-object v12, v2

    move-wide/from16 v17, v15

    const/4 v15, 0x0

    goto/16 :goto_374

    :cond_2fb
    iget-boolean v4, v1, Lc5/m0;->A:Z

    if-eqz v4, :cond_300

    goto :goto_2f0

    :cond_300
    iget-object v4, v13, Lc5/y0;->h:Lc5/v0;

    if-nez v4, :cond_305

    goto :goto_2f0

    :cond_305
    iget-object v4, v4, Lc5/v0;->l:Lc5/v0;

    if-eqz v4, :cond_2f0

    iget-wide v5, v1, Lc5/m0;->K:J

    invoke-virtual {v4}, Lc5/v0;->e()J

    move-result-wide v7

    cmp-long v9, v5, v7

    if-ltz v9, :cond_2f0

    iget-boolean v4, v4, Lc5/v0;->g:Z

    if-eqz v4, :cond_2f0

    if-eqz v3, :cond_31c

    invoke-virtual {v1}, Lc5/m0;->u()V

    :cond_31c
    iget-object v14, v13, Lc5/y0;->h:Lc5/v0;

    invoke-virtual {v13}, Lc5/y0;->a()Lc5/v0;

    move-result-object v3

    iget-object v4, v3, Lc5/v0;->f:Lc5/w0;

    move-object v5, v2

    iget-object v2, v4, Lc5/w0;->a:Lg6/q$a;

    iget-wide v6, v4, Lc5/w0;->b:J

    iget-wide v8, v4, Lc5/w0;->c:J

    move-wide/from16 v41, v6

    move-object v7, v3

    move-wide/from16 v3, v41

    move-wide/from16 v41, v8

    move-object v8, v5

    move-wide/from16 v5, v41

    const/4 v9, 0x1

    const/4 v10, 0x0

    move-object/from16 v19, v7

    move-object/from16 v20, v8

    move-wide v7, v3

    move-wide/from16 v21, v11

    move-object/from16 v11, v19

    move-object/from16 v12, v20

    const/4 v0, 0x1

    move-wide/from16 v19, v17

    move-wide/from16 v17, v15

    const/4 v15, 0x0

    invoke-virtual/range {v1 .. v10}, Lc5/m0;->p(Lg6/q$a;JJJZI)Lc5/e1;

    move-result-object v2

    iput-object v2, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v2, v2, Lc5/e1;->a:Lc5/q1;

    iget-object v3, v11, Lc5/v0;->f:Lc5/w0;

    iget-object v3, v3, Lc5/w0;->a:Lg6/q$a;

    iget-object v4, v14, Lc5/v0;->f:Lc5/w0;

    iget-object v5, v4, Lc5/w0;->a:Lg6/q$a;

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    move-object v4, v2

    invoke-virtual/range {v1 .. v7}, Lc5/m0;->e0(Lc5/q1;Lg6/q$a;Lc5/q1;Lg6/q$a;J)V

    invoke-virtual {v1}, Lc5/m0;->D()V

    invoke-virtual {v1}, Lc5/m0;->f0()V

    move-object v2, v12

    move-wide/from16 v15, v17

    move-wide/from16 v17, v19

    move-wide/from16 v11, v21

    const/4 v0, 0x0

    const/4 v3, 0x1

    const/16 v28, 0x1

    goto/16 :goto_2ea

    :goto_374
    iget-object v2, v1, Lc5/m0;->w:Lc5/e1;

    iget v2, v2, Lc5/e1;->e:I

    if-eq v2, v0, :cond_6af

    const/4 v3, 0x4

    if-ne v2, v3, :cond_37f

    goto/16 :goto_6af

    :cond_37f
    iget-object v2, v1, Lc5/m0;->r:Lc5/y0;

    iget-object v2, v2, Lc5/y0;->h:Lc5/v0;

    const-wide/16 v4, 0xa

    if-nez v2, :cond_392

    iget-object v0, v1, Lc5/m0;->g:Ld7/k;

    invoke-interface {v0}, Ld7/k;->h()V

    add-long v11, v21, v4

    invoke-interface {v0, v11, v12}, Ld7/k;->j(J)Z

    return-void

    :cond_392
    const-string v6, "doSomeWork"

    invoke-static {v6}, La4/c;->c(Ljava/lang/String;)V

    invoke-virtual {v1}, Lc5/m0;->f0()V

    iget-boolean v6, v2, Lc5/v0;->d:Z

    const-wide/16 v7, 0x3e8

    if-eqz v6, :cond_412

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    mul-long v9, v9, v7

    iget-object v6, v2, Lc5/v0;->a:Ljava/lang/Object;

    iget-object v11, v1, Lc5/m0;->w:Lc5/e1;

    iget-wide v13, v11, Lc5/e1;->s:J

    move-wide/from16 v23, v4

    iget-wide v4, v1, Lc5/m0;->l:J

    sub-long/2addr v13, v4

    iget-boolean v4, v1, Lc5/m0;->m:Z

    invoke-interface {v6, v13, v14, v4}, Lg6/o;->s(JZ)V

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x1

    :goto_3b9
    iget-object v11, v1, Lc5/m0;->a:[Lc5/j1;

    array-length v13, v11

    if-ge v5, v13, :cond_41b

    aget-object v11, v11, v5

    invoke-static {v11}, Lc5/m0;->r(Lc5/j1;)Z

    move-result v13

    if-nez v13, :cond_3c7

    goto :goto_40f

    :cond_3c7
    iget-wide v13, v1, Lc5/m0;->K:J

    invoke-interface {v11, v13, v14, v9, v10}, Lc5/j1;->render(JJ)V

    if-eqz v6, :cond_3d6

    invoke-interface {v11}, Lc5/j1;->isEnded()Z

    move-result v6

    if-eqz v6, :cond_3d6

    const/4 v6, 0x1

    goto :goto_3d7

    :cond_3d6
    const/4 v6, 0x0

    :goto_3d7
    iget-object v13, v2, Lc5/v0;->c:[Lg6/a0;

    aget-object v13, v13, v5

    invoke-interface {v11}, Lc5/j1;->getStream()Lg6/a0;

    move-result-object v14

    if-eq v13, v14, :cond_3e3

    const/4 v13, 0x1

    goto :goto_3e4

    :cond_3e3
    const/4 v13, 0x0

    :goto_3e4
    if-nez v13, :cond_3ee

    invoke-interface {v11}, Lc5/j1;->hasReadStreamToEnd()Z

    move-result v14

    if-eqz v14, :cond_3ee

    const/4 v14, 0x1

    goto :goto_3ef

    :cond_3ee
    const/4 v14, 0x0

    :goto_3ef
    if-nez v13, :cond_402

    if-nez v14, :cond_402

    invoke-interface {v11}, Lc5/j1;->isReady()Z

    move-result v13

    if-nez v13, :cond_402

    invoke-interface {v11}, Lc5/j1;->isEnded()Z

    move-result v13

    if-eqz v13, :cond_400

    goto :goto_402

    :cond_400
    const/4 v13, 0x0

    goto :goto_403

    :cond_402
    :goto_402
    const/4 v13, 0x1

    :goto_403
    if-eqz v4, :cond_409

    if-eqz v13, :cond_409

    const/4 v4, 0x1

    goto :goto_40a

    :cond_409
    const/4 v4, 0x0

    :goto_40a
    if-nez v13, :cond_40f

    invoke-interface {v11}, Lc5/j1;->maybeThrowStreamError()V

    :cond_40f
    :goto_40f
    add-int/lit8 v5, v5, 0x1

    goto :goto_3b9

    :cond_412
    move-wide/from16 v23, v4

    iget-object v4, v2, Lc5/v0;->a:Ljava/lang/Object;

    invoke-interface {v4}, Lg6/o;->n()V

    const/4 v4, 0x1

    const/4 v6, 0x1

    :cond_41b
    iget-object v5, v2, Lc5/v0;->f:Lc5/w0;

    iget-wide v9, v5, Lc5/w0;->e:J

    if-eqz v6, :cond_433

    iget-boolean v5, v2, Lc5/v0;->d:Z

    if-eqz v5, :cond_433

    cmp-long v5, v9, v19

    if-eqz v5, :cond_431

    iget-object v5, v1, Lc5/m0;->w:Lc5/e1;

    iget-wide v5, v5, Lc5/e1;->s:J

    cmp-long v11, v9, v5

    if-gtz v11, :cond_433

    :cond_431
    const/4 v5, 0x1

    goto :goto_434

    :cond_433
    const/4 v5, 0x0

    :goto_434
    if-eqz v5, :cond_444

    iget-boolean v6, v1, Lc5/m0;->A:Z

    if-eqz v6, :cond_444

    iput-boolean v15, v1, Lc5/m0;->A:Z

    iget-object v6, v1, Lc5/m0;->w:Lc5/e1;

    iget v6, v6, Lc5/e1;->m:I

    const/4 v9, 0x5

    invoke-virtual {v1, v6, v9, v15, v15}, Lc5/m0;->S(IIZZ)V

    :cond_444
    const/4 v6, 0x3

    const/4 v9, 0x2

    if-eqz v5, :cond_45a

    iget-object v5, v2, Lc5/v0;->f:Lc5/w0;

    iget-boolean v5, v5, Lc5/w0;->i:Z

    if-eqz v5, :cond_45a

    invoke-virtual {v1, v3}, Lc5/m0;->X(I)V

    invoke-virtual {v1}, Lc5/m0;->c0()V

    move-wide/from16 v16, v7

    const/16 v28, 0x1

    goto/16 :goto_5b5

    :cond_45a
    iget-object v5, v1, Lc5/m0;->w:Lc5/e1;

    iget v10, v5, Lc5/e1;->e:I

    if-ne v10, v9, :cond_556

    iget-object v10, v1, Lc5/m0;->r:Lc5/y0;

    iget v11, v1, Lc5/m0;->I:I

    if-nez v11, :cond_472

    invoke-virtual {v1}, Lc5/m0;->s()Z

    move-result v5

    move/from16 v25, v4

    move-wide/from16 v16, v7

    :goto_46e
    const/16 v28, 0x1

    goto/16 :goto_545

    :cond_472
    if-nez v4, :cond_47a

    move/from16 v25, v4

    move-wide/from16 v16, v7

    const/4 v5, 0x0

    goto :goto_46e

    :cond_47a
    iget-boolean v11, v5, Lc5/e1;->g:Z

    if-nez v11, :cond_484

    move/from16 v25, v4

    move-wide/from16 v16, v7

    const/4 v5, 0x1

    goto :goto_46e

    :cond_484
    iget-object v5, v5, Lc5/e1;->a:Lc5/q1;

    iget-object v11, v10, Lc5/y0;->h:Lc5/v0;

    iget-object v11, v11, Lc5/v0;->f:Lc5/w0;

    iget-object v11, v11, Lc5/w0;->a:Lg6/q$a;

    invoke-virtual {v1, v5, v11}, Lc5/m0;->Z(Lc5/q1;Lg6/q$a;)Z

    move-result v5

    if-eqz v5, :cond_499

    iget-object v5, v1, Lc5/m0;->t:Lc5/s0;

    check-cast v5, Lc5/i;

    iget-wide v13, v5, Lc5/i;->h:J

    goto :goto_49b

    :cond_499
    move-wide/from16 v13, v19

    :goto_49b
    iget-object v5, v10, Lc5/y0;->j:Lc5/v0;

    iget-boolean v10, v5, Lc5/v0;->d:Z

    if-eqz v10, :cond_4b7

    iget-boolean v10, v5, Lc5/v0;->e:Z

    if-eqz v10, :cond_4af

    iget-object v10, v5, Lc5/v0;->a:Ljava/lang/Object;

    invoke-interface {v10}, Lg6/b0;->g()J

    move-result-wide v10

    cmp-long v16, v10, v17

    if-nez v16, :cond_4b7

    :cond_4af
    iget-object v10, v5, Lc5/v0;->f:Lc5/w0;

    iget-boolean v10, v10, Lc5/w0;->i:Z

    if-eqz v10, :cond_4b7

    const/4 v10, 0x1

    goto :goto_4b8

    :cond_4b7
    const/4 v10, 0x0

    :goto_4b8
    iget-object v11, v5, Lc5/v0;->f:Lc5/w0;

    iget-object v11, v11, Lc5/w0;->a:Lg6/q$a;

    invoke-virtual {v11}, Lg6/p;->a()Z

    move-result v11

    if-eqz v11, :cond_4c8

    iget-boolean v5, v5, Lc5/v0;->d:Z

    if-nez v5, :cond_4c8

    const/4 v5, 0x1

    goto :goto_4c9

    :cond_4c8
    const/4 v5, 0x0

    :goto_4c9
    if-nez v10, :cond_53e

    if-nez v5, :cond_53e

    iget-object v5, v1, Lc5/m0;->e:Lc5/j;

    iget-object v10, v1, Lc5/m0;->w:Lc5/e1;

    iget-wide v10, v10, Lc5/e1;->q:J

    const/16 v28, 0x1

    iget-object v0, v1, Lc5/m0;->r:Lc5/y0;

    iget-object v0, v0, Lc5/y0;->j:Lc5/v0;

    if-nez v0, :cond_4e2

    move/from16 v25, v4

    move-wide/from16 v16, v7

    const-wide/16 v3, 0x0

    goto :goto_4f2

    :cond_4e2
    move-wide/from16 v16, v7

    iget-wide v7, v1, Lc5/m0;->K:J

    move/from16 v25, v4

    iget-wide v3, v0, Lc5/v0;->o:J

    sub-long/2addr v7, v3

    sub-long/2addr v10, v7

    const-wide/16 v3, 0x0

    invoke-static {v3, v4, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    :goto_4f2
    iget-object v0, v1, Lc5/m0;->n:Lc5/k;

    invoke-virtual {v0}, Lc5/k;->getPlaybackParameters()Lc5/f1;

    move-result-object v0

    iget v0, v0, Lc5/f1;->a:F

    iget-boolean v7, v1, Lc5/m0;->B:Z

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3, v4, v0}, Ld7/j0;->y(JF)J

    move-result-wide v3

    if-eqz v7, :cond_508

    iget-wide v7, v5, Lc5/j;->e:J

    goto :goto_50a

    :cond_508
    iget-wide v7, v5, Lc5/j;->d:J

    :goto_50a
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v13, v10

    if-eqz v0, :cond_51a

    const-wide/16 v10, 0x2

    div-long/2addr v13, v10

    invoke-static {v13, v14, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    :cond_51a
    const-wide/16 v10, 0x0

    cmp-long v0, v7, v10

    if-lez v0, :cond_538

    cmp-long v0, v3, v7

    if-gez v0, :cond_538

    iget-object v3, v5, Lc5/j;->a:Lc7/m;

    monitor-enter v3

    :try_start_527
    iget v0, v3, Lc7/m;->f:I

    iget v4, v3, Lc7/m;->b:I
    :try_end_52b
    .catchall {:try_start_527 .. :try_end_52b} :catchall_535

    mul-int v0, v0, v4

    monitor-exit v3

    iget v3, v5, Lc5/j;->h:I

    if-lt v0, v3, :cond_533

    goto :goto_538

    :cond_533
    const/4 v0, 0x0

    goto :goto_539

    :catchall_535
    move-exception v0

    :try_start_536
    monitor-exit v3
    :try_end_537
    .catchall {:try_start_536 .. :try_end_537} :catchall_535

    throw v0

    :cond_538
    :goto_538
    const/4 v0, 0x1

    :goto_539
    if-eqz v0, :cond_53c

    goto :goto_544

    :cond_53c
    const/4 v5, 0x0

    goto :goto_545

    :cond_53e
    move/from16 v25, v4

    move-wide/from16 v16, v7

    const/16 v28, 0x1

    :goto_544
    const/4 v5, 0x1

    :goto_545
    if-eqz v5, :cond_55c

    invoke-virtual {v1, v6}, Lc5/m0;->X(I)V

    iput-object v12, v1, Lc5/m0;->N:Lc5/m;

    invoke-virtual {v1}, Lc5/m0;->Y()Z

    move-result v0

    if-eqz v0, :cond_5b5

    invoke-virtual {v1}, Lc5/m0;->a0()V

    goto :goto_5b5

    :cond_556
    move/from16 v25, v4

    move-wide/from16 v16, v7

    const/16 v28, 0x1

    :cond_55c
    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget v0, v0, Lc5/e1;->e:I

    if-ne v0, v6, :cond_5b5

    iget v0, v1, Lc5/m0;->I:I

    if-nez v0, :cond_56d

    invoke-virtual {v1}, Lc5/m0;->s()Z

    move-result v0

    if-eqz v0, :cond_56f

    goto :goto_5b5

    :cond_56d
    if-nez v25, :cond_5b5

    :cond_56f
    invoke-virtual {v1}, Lc5/m0;->Y()Z

    move-result v0

    iput-boolean v0, v1, Lc5/m0;->B:Z

    invoke-virtual {v1, v9}, Lc5/m0;->X(I)V

    iget-boolean v0, v1, Lc5/m0;->B:Z

    if-eqz v0, :cond_5b2

    iget-object v0, v1, Lc5/m0;->r:Lc5/y0;

    iget-object v0, v0, Lc5/y0;->h:Lc5/v0;

    :goto_580
    if-eqz v0, :cond_592

    iget-object v3, v0, Lc5/v0;->n:Lb7/i;

    iget-object v3, v3, Lb7/i;->c:[Lcom/google/android/exoplayer2/trackselection/b;

    array-length v4, v3

    const/4 v5, 0x0

    :goto_588
    if-ge v5, v4, :cond_58f

    aget-object v7, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_588

    :cond_58f
    iget-object v0, v0, Lc5/v0;->l:Lc5/v0;

    goto :goto_580

    :cond_592
    iget-object v0, v1, Lc5/m0;->t:Lc5/s0;

    check-cast v0, Lc5/i;

    iget-wide v3, v0, Lc5/i;->h:J

    cmp-long v5, v3, v19

    if-nez v5, :cond_59d

    goto :goto_5b2

    :cond_59d
    iget-wide v7, v0, Lc5/i;->b:J

    add-long/2addr v3, v7

    iput-wide v3, v0, Lc5/i;->h:J

    iget-wide v7, v0, Lc5/i;->g:J

    cmp-long v5, v7, v19

    if-eqz v5, :cond_5ae

    cmp-long v5, v3, v7

    if-lez v5, :cond_5ae

    iput-wide v7, v0, Lc5/i;->h:J

    :cond_5ae
    move-wide/from16 v3, v19

    iput-wide v3, v0, Lc5/i;->l:J

    :cond_5b2
    :goto_5b2
    invoke-virtual {v1}, Lc5/m0;->c0()V

    :cond_5b5
    :goto_5b5
    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget v0, v0, Lc5/e1;->e:I

    if-ne v0, v9, :cond_5ff

    const/4 v5, 0x0

    :goto_5bc
    iget-object v0, v1, Lc5/m0;->a:[Lc5/j1;

    array-length v3, v0

    if-ge v5, v3, :cond_5e1

    aget-object v0, v0, v5

    invoke-static {v0}, Lc5/m0;->r(Lc5/j1;)Z

    move-result v0

    if-eqz v0, :cond_5de

    iget-object v0, v1, Lc5/m0;->a:[Lc5/j1;

    aget-object v0, v0, v5

    invoke-interface {v0}, Lc5/j1;->getStream()Lg6/a0;

    move-result-object v0

    iget-object v3, v2, Lc5/v0;->c:[Lg6/a0;

    aget-object v3, v3, v5

    if-ne v0, v3, :cond_5de

    iget-object v0, v1, Lc5/m0;->a:[Lc5/j1;

    aget-object v0, v0, v5

    invoke-interface {v0}, Lc5/j1;->maybeThrowStreamError()V

    :cond_5de
    add-int/lit8 v5, v5, 0x1

    goto :goto_5bc

    :cond_5e1
    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-boolean v2, v0, Lc5/e1;->g:Z

    if-nez v2, :cond_5ff

    iget-wide v2, v0, Lc5/e1;->r:J

    const-wide/32 v4, 0x7a120

    cmp-long v0, v2, v4

    if-gez v0, :cond_5ff

    invoke-virtual {v1}, Lc5/m0;->q()Z

    move-result v0

    if-nez v0, :cond_5f7

    goto :goto_5ff

    :cond_5f7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Playback stuck buffering and not loading"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5ff
    :goto_5ff
    iget-boolean v0, v1, Lc5/m0;->H:Z

    iget-object v2, v1, Lc5/m0;->w:Lc5/e1;

    iget-boolean v3, v2, Lc5/e1;->o:Z

    if-eq v0, v3, :cond_60d

    invoke-virtual {v2, v0}, Lc5/e1;->c(Z)Lc5/e1;

    move-result-object v0

    iput-object v0, v1, Lc5/m0;->w:Lc5/e1;

    :cond_60d
    invoke-virtual {v1}, Lc5/m0;->Y()Z

    move-result v0

    if-eqz v0, :cond_619

    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget v0, v0, Lc5/e1;->e:I

    if-eq v0, v6, :cond_61f

    :cond_619
    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget v0, v0, Lc5/e1;->e:I

    if-ne v0, v9, :cond_637

    :cond_61f
    iget-boolean v0, v1, Lc5/m0;->H:Z

    if-eqz v0, :cond_629

    iget-boolean v0, v1, Lc5/m0;->G:Z

    if-eqz v0, :cond_629

    const/4 v5, 0x0

    goto :goto_634

    :cond_629
    iget-object v0, v1, Lc5/m0;->g:Ld7/k;

    invoke-interface {v0}, Ld7/k;->h()V

    add-long v11, v21, v23

    invoke-interface {v0, v11, v12}, Ld7/k;->j(J)Z

    const/4 v5, 0x1

    :goto_634
    xor-int/lit8 v5, v5, 0x1

    goto :goto_64f

    :cond_637
    iget v2, v1, Lc5/m0;->I:I

    if-eqz v2, :cond_649

    const/4 v2, 0x4

    if-eq v0, v2, :cond_649

    iget-object v0, v1, Lc5/m0;->g:Ld7/k;

    invoke-interface {v0}, Ld7/k;->h()V

    add-long v11, v21, v16

    invoke-interface {v0, v11, v12}, Ld7/k;->j(J)Z

    goto :goto_64e

    :cond_649
    iget-object v0, v1, Lc5/m0;->g:Ld7/k;

    invoke-interface {v0}, Ld7/k;->h()V

    :goto_64e
    const/4 v5, 0x0

    :goto_64f
    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-boolean v2, v0, Lc5/e1;->p:Z

    if-eq v2, v5, :cond_6a9

    new-instance v16, Lc5/e1;

    iget-object v2, v0, Lc5/e1;->a:Lc5/q1;

    iget-object v3, v0, Lc5/e1;->b:Lg6/q$a;

    iget-wide v6, v0, Lc5/e1;->c:J

    iget-wide v8, v0, Lc5/e1;->d:J

    iget v4, v0, Lc5/e1;->e:I

    iget-object v10, v0, Lc5/e1;->f:Lc5/m;

    iget-boolean v11, v0, Lc5/e1;->g:Z

    iget-object v12, v0, Lc5/e1;->h:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v13, v0, Lc5/e1;->i:Lb7/i;

    iget-object v14, v0, Lc5/e1;->j:Ljava/util/List;

    iget-object v15, v0, Lc5/e1;->k:Lg6/q$a;

    move-object/from16 v17, v2

    iget-boolean v2, v0, Lc5/e1;->l:Z

    move/from16 v30, v2

    iget v2, v0, Lc5/e1;->m:I

    move/from16 v31, v2

    iget-object v2, v0, Lc5/e1;->n:Lc5/f1;

    move-object/from16 v32, v2

    move-object/from16 v18, v3

    iget-wide v2, v0, Lc5/e1;->q:J

    move-wide/from16 v33, v2

    iget-wide v2, v0, Lc5/e1;->r:J

    move-wide/from16 v35, v2

    iget-wide v2, v0, Lc5/e1;->s:J

    iget-boolean v0, v0, Lc5/e1;->o:Z

    move/from16 v39, v0

    move-wide/from16 v37, v2

    move/from16 v23, v4

    move/from16 v40, v5

    move-wide/from16 v19, v6

    move-wide/from16 v21, v8

    move-object/from16 v24, v10

    move/from16 v25, v11

    move-object/from16 v26, v12

    move-object/from16 v27, v13

    move-object/from16 v28, v14

    move-object/from16 v29, v15

    invoke-direct/range {v16 .. v40}, Lc5/e1;-><init>(Lc5/q1;Lg6/q$a;JJILc5/m;ZLcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/i;Ljava/util/List;Lg6/q$a;ZILc5/f1;JJJZZ)V

    move-object/from16 v0, v16

    iput-object v0, v1, Lc5/m0;->w:Lc5/e1;

    const/4 v15, 0x0

    :cond_6a9
    iput-boolean v15, v1, Lc5/m0;->G:Z

    invoke-static {}, La4/c;->h()V

    return-void

    :cond_6af
    :goto_6af
    iget-object v0, v1, Lc5/m0;->g:Ld7/k;

    invoke-interface {v0}, Ld7/k;->h()V

    return-void
.end method

.method public final d0()V
    .registers 30

    move-object/from16 v0, p0

    iget-object v1, v0, Lc5/m0;->r:Lc5/y0;

    iget-object v1, v1, Lc5/y0;->j:Lc5/v0;

    iget-boolean v2, v0, Lc5/m0;->C:Z

    if-nez v2, :cond_18

    if-eqz v1, :cond_15

    iget-object v1, v1, Lc5/v0;->a:Ljava/lang/Object;

    invoke-interface {v1}, Lg6/b0;->isLoading()Z

    move-result v1

    if-eqz v1, :cond_15

    goto :goto_18

    :cond_15
    const/4 v1, 0x0

    const/4 v11, 0x0

    goto :goto_1a

    :cond_18
    :goto_18
    const/4 v1, 0x1

    const/4 v11, 0x1

    :goto_1a
    iget-object v1, v0, Lc5/m0;->w:Lc5/e1;

    iget-boolean v2, v1, Lc5/e1;->g:Z

    if-eq v11, v2, :cond_71

    new-instance v2, Lc5/e1;

    iget-object v3, v1, Lc5/e1;->a:Lc5/q1;

    iget-object v4, v1, Lc5/e1;->b:Lg6/q$a;

    iget-wide v5, v1, Lc5/e1;->c:J

    iget-wide v7, v1, Lc5/e1;->d:J

    iget v9, v1, Lc5/e1;->e:I

    iget-object v10, v1, Lc5/e1;->f:Lc5/m;

    iget-object v12, v1, Lc5/e1;->h:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v13, v1, Lc5/e1;->i:Lb7/i;

    iget-object v14, v1, Lc5/e1;->j:Ljava/util/List;

    iget-object v15, v1, Lc5/e1;->k:Lg6/q$a;

    move-object/from16 v16, v2

    iget-boolean v2, v1, Lc5/e1;->l:Z

    move/from16 v17, v2

    iget v2, v1, Lc5/e1;->m:I

    move/from16 v18, v2

    iget-object v2, v1, Lc5/e1;->n:Lc5/f1;

    move-object/from16 v20, v2

    move-object/from16 v19, v3

    iget-wide v2, v1, Lc5/e1;->q:J

    move-wide/from16 v21, v2

    iget-wide v2, v1, Lc5/e1;->r:J

    move-wide/from16 v23, v2

    iget-wide v2, v1, Lc5/e1;->s:J

    move-wide/from16 v25, v2

    iget-boolean v2, v1, Lc5/e1;->o:Z

    iget-boolean v1, v1, Lc5/e1;->p:Z

    move-object/from16 v3, v19

    move-wide/from16 v27, v25

    move/from16 v26, v1

    move/from16 v25, v2

    move-object/from16 v2, v16

    move/from16 v16, v17

    move/from16 v17, v18

    move-object/from16 v18, v20

    move-wide/from16 v19, v21

    move-wide/from16 v21, v23

    move-wide/from16 v23, v27

    invoke-direct/range {v2 .. v26}, Lc5/e1;-><init>(Lc5/q1;Lg6/q$a;JJILc5/m;ZLcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/i;Ljava/util/List;Lg6/q$a;ZILc5/f1;JJJZZ)V

    iput-object v2, v0, Lc5/m0;->w:Lc5/e1;

    :cond_71
    return-void
.end method

.method public final e(Lg6/o;)V
    .registers 4

    iget-object v0, p0, Lc5/m0;->g:Ld7/k;

    const/16 v1, 0x8

    invoke-interface {v0, v1, p1}, Ld7/k;->d(ILjava/lang/Object;)Ld7/e0$a;

    move-result-object p1

    invoke-virtual {p1}, Ld7/e0$a;->b()V

    return-void
.end method

.method public final e0(Lc5/q1;Lg6/q$a;Lc5/q1;Lg6/q$a;J)V
    .registers 14

    invoke-virtual {p1}, Lc5/q1;->p()Z

    move-result v0

    if-nez v0, :cond_97

    invoke-virtual {p0, p1, p2}, Lc5/m0;->Z(Lc5/q1;Lg6/q$a;)Z

    move-result v0

    iget-object p2, p2, Lg6/p;->a:Ljava/lang/Object;

    if-nez v0, :cond_10

    goto/16 :goto_97

    :cond_10
    iget-object v0, p0, Lc5/m0;->k:Lc5/q1$b;

    invoke-virtual {p1, p2, v0}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object v1

    iget v1, v1, Lc5/q1$b;->c:I

    iget-object v2, p0, Lc5/m0;->j:Lc5/q1$c;

    invoke-virtual {p1, v1, v2}, Lc5/q1;->n(ILc5/q1$c;)V

    iget-object v1, v2, Lc5/q1$c;->k:Lc5/t0$e;

    sget v3, Ld7/j0;->a:I

    iget-object v3, p0, Lc5/m0;->t:Lc5/s0;

    check-cast v3, Lc5/i;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v4, v1, Lc5/t0$e;->a:J

    invoke-static {v4, v5}, Lc5/f;->b(J)J

    move-result-wide v4

    iput-wide v4, v3, Lc5/i;->c:J

    iget-wide v4, v1, Lc5/t0$e;->b:J

    invoke-static {v4, v5}, Lc5/f;->b(J)J

    move-result-wide v4

    iput-wide v4, v3, Lc5/i;->f:J

    iget-wide v4, v1, Lc5/t0$e;->c:J

    invoke-static {v4, v5}, Lc5/f;->b(J)J

    move-result-wide v4

    iput-wide v4, v3, Lc5/i;->g:J

    iget v4, v1, Lc5/t0$e;->d:F

    const v5, -0x800001

    cmpl-float v6, v4, v5

    if-eqz v6, :cond_4a

    goto :goto_4d

    :cond_4a
    const v4, 0x3f7851ec    # 0.97f

    :goto_4d
    iput v4, v3, Lc5/i;->j:F

    iget v1, v1, Lc5/t0$e;->e:F

    cmpl-float v4, v1, v5

    if-eqz v4, :cond_56

    goto :goto_59

    :cond_56
    const v1, 0x3f83d70a    # 1.03f

    :goto_59
    iput v1, v3, Lc5/i;->i:F

    invoke-virtual {v3}, Lc5/i;->a()V

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, p5, v4

    if-eqz v1, :cond_71

    invoke-virtual {p0, p1, p2, p5, p6}, Lc5/m0;->g(Lc5/q1;Ljava/lang/Object;J)J

    move-result-wide p1

    iput-wide p1, v3, Lc5/i;->d:J

    invoke-virtual {v3}, Lc5/i;->a()V

    return-void

    :cond_71
    iget-object p1, v2, Lc5/q1$c;->a:Ljava/lang/Object;

    invoke-virtual {p3}, Lc5/q1;->p()Z

    move-result p2

    if-nez p2, :cond_8a

    iget-object p2, p4, Lg6/p;->a:Ljava/lang/Object;

    invoke-virtual {p3, p2, v0}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object p2

    iget p2, p2, Lc5/q1$b;->c:I

    const-wide/16 p4, 0x0

    invoke-virtual {p3, p2, v2, p4, p5}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object p2

    iget-object p2, p2, Lc5/q1$c;->a:Ljava/lang/Object;

    goto :goto_8b

    :cond_8a
    const/4 p2, 0x0

    :goto_8b
    invoke-static {p2, p1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_ac

    iput-wide v4, v3, Lc5/i;->d:J

    invoke-virtual {v3}, Lc5/i;->a()V

    return-void

    :cond_97
    :goto_97
    iget-object p1, p0, Lc5/m0;->n:Lc5/k;

    invoke-virtual {p1}, Lc5/k;->getPlaybackParameters()Lc5/f1;

    move-result-object p2

    iget p2, p2, Lc5/f1;->a:F

    iget-object p3, p0, Lc5/m0;->w:Lc5/e1;

    iget-object p3, p3, Lc5/e1;->n:Lc5/f1;

    iget p4, p3, Lc5/f1;->a:F

    cmpl-float p2, p2, p4

    if-eqz p2, :cond_ac

    invoke-virtual {p1, p3}, Lc5/k;->setPlaybackParameters(Lc5/f1;)V

    :cond_ac
    return-void
.end method

.method public final f([Z)V
    .registers 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Lc5/m0;->r:Lc5/y0;

    iget-object v2, v1, Lc5/y0;->i:Lc5/v0;

    iget-object v3, v2, Lc5/v0;->n:Lb7/i;

    const/4 v5, 0x0

    :goto_9
    iget-object v6, v0, Lc5/m0;->a:[Lc5/j1;

    array-length v7, v6

    if-ge v5, v7, :cond_1c

    invoke-virtual {v3, v5}, Lb7/i;->b(I)Z

    move-result v7

    if-nez v7, :cond_19

    aget-object v6, v6, v5

    invoke-interface {v6}, Lc5/j1;->reset()V

    :cond_19
    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    :cond_1c
    const/4 v5, 0x0

    :goto_1d
    array-length v7, v6

    const/4 v8, 0x1

    if-ge v5, v7, :cond_d5

    invoke-virtual {v3, v5}, Lb7/i;->b(I)Z

    move-result v7

    if-eqz v7, :cond_cf

    aget-boolean v7, p1, v5

    aget-object v9, v6, v5

    invoke-static {v9}, Lc5/m0;->r(Lc5/j1;)Z

    move-result v10

    if-eqz v10, :cond_33

    goto/16 :goto_cf

    :cond_33
    iget-object v10, v1, Lc5/y0;->i:Lc5/v0;

    iget-object v11, v1, Lc5/y0;->h:Lc5/v0;

    if-ne v10, v11, :cond_3c

    const/16 v16, 0x1

    goto :goto_3e

    :cond_3c
    const/16 v16, 0x0

    :goto_3e
    iget-object v11, v10, Lc5/v0;->n:Lb7/i;

    iget-object v12, v11, Lb7/i;->b:[Lc5/l1;

    aget-object v12, v12, v5

    iget-object v11, v11, Lb7/i;->c:[Lcom/google/android/exoplayer2/trackselection/b;

    aget-object v11, v11, v5

    if-eqz v11, :cond_4f

    invoke-interface {v11}, Lb7/f;->length()I

    move-result v13

    goto :goto_50

    :cond_4f
    const/4 v13, 0x0

    :goto_50
    new-array v14, v13, [Lcom/google/android/exoplayer2/Format;

    const/4 v15, 0x0

    :goto_53
    if-ge v15, v13, :cond_5e

    invoke-interface {v11, v15}, Lb7/f;->b(I)Lcom/google/android/exoplayer2/Format;

    move-result-object v17

    aput-object v17, v14, v15

    add-int/lit8 v15, v15, 0x1

    goto :goto_53

    :cond_5e
    invoke-virtual {v0}, Lc5/m0;->Y()Z

    move-result v11

    if-eqz v11, :cond_6e

    iget-object v11, v0, Lc5/m0;->w:Lc5/e1;

    iget v11, v11, Lc5/e1;->e:I

    const/4 v13, 0x3

    if-ne v11, v13, :cond_6e

    const/16 v21, 0x1

    goto :goto_70

    :cond_6e
    const/16 v21, 0x0

    :goto_70
    if-nez v7, :cond_76

    if-eqz v21, :cond_76

    const/4 v15, 0x1

    goto :goto_77

    :cond_76
    const/4 v15, 0x0

    :goto_77
    iget v7, v0, Lc5/m0;->I:I

    add-int/2addr v7, v8

    iput v7, v0, Lc5/m0;->I:I

    iget-object v7, v10, Lc5/v0;->c:[Lg6/a0;

    aget-object v7, v7, v5

    move-object v11, v14

    iget-wide v13, v0, Lc5/m0;->K:J

    invoke-virtual {v10}, Lc5/v0;->e()J

    move-result-wide v17

    move/from16 v22, v5

    iget-wide v4, v10, Lc5/v0;->o:J

    move-wide/from16 v19, v4

    move-object v10, v12

    move-object v12, v7

    invoke-interface/range {v9 .. v20}, Lc5/j1;->enable(Lc5/l1;[Lcom/google/android/exoplayer2/Format;Lg6/a0;JZZJJ)V

    new-instance v4, Lc5/l0;

    invoke-direct {v4, v0}, Lc5/l0;-><init>(Lc5/m0;)V

    const/16 v5, 0x67

    invoke-interface {v9, v5, v4}, Lc5/h1$b;->handleMessage(ILjava/lang/Object;)V

    iget-object v4, v0, Lc5/m0;->n:Lc5/k;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v9}, Lc5/j1;->getMediaClock()Ld7/r;

    move-result-object v5

    if-eqz v5, :cond_c9

    iget-object v7, v4, Lc5/k;->d:Ld7/r;

    if-eq v5, v7, :cond_c9

    if-nez v7, :cond_b9

    iput-object v5, v4, Lc5/k;->d:Ld7/r;

    iput-object v9, v4, Lc5/k;->c:Lc5/j1;

    iget-object v4, v4, Lc5/k;->a:Ld7/c0;

    iget-object v4, v4, Ld7/c0;->e:Lc5/f1;

    invoke-interface {v5, v4}, Ld7/r;->setPlaybackParameters(Lc5/f1;)V

    goto :goto_c9

    :cond_b9
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Multiple renderer media clocks enabled."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    new-instance v2, Lc5/m;

    const/4 v3, 0x2

    const/16 v4, 0x3e8

    invoke-direct {v2, v3, v1, v4}, Lc5/m;-><init>(ILjava/lang/Exception;I)V

    throw v2

    :cond_c9
    :goto_c9
    if-eqz v21, :cond_d1

    invoke-interface {v9}, Lc5/j1;->start()V

    goto :goto_d1

    :cond_cf
    :goto_cf
    move/from16 v22, v5

    :cond_d1
    :goto_d1
    add-int/lit8 v5, v22, 0x1

    goto/16 :goto_1d

    :cond_d5
    iput-boolean v8, v2, Lc5/v0;->g:Z

    return-void
.end method

.method public final f0()V
    .registers 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Lc5/m0;->r:Lc5/y0;

    iget-object v1, v1, Lc5/y0;->h:Lc5/v0;

    if-nez v1, :cond_a

    goto/16 :goto_2db

    :cond_a
    iget-boolean v2, v1, Lc5/v0;->d:Z

    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v2, :cond_1a

    iget-object v2, v1, Lc5/v0;->a:Ljava/lang/Object;

    invoke-interface {v2}, Lg6/o;->k()J

    move-result-wide v2

    goto :goto_1b

    :cond_1a
    move-wide v2, v10

    :goto_1b
    const-wide/16 v12, 0x0

    const/4 v14, 0x1

    const/4 v15, 0x0

    cmp-long v4, v2, v10

    if-eqz v4, :cond_41

    invoke-virtual {v0, v2, v3}, Lc5/m0;->E(J)V

    iget-object v1, v0, Lc5/m0;->w:Lc5/e1;

    iget-wide v4, v1, Lc5/e1;->s:J

    cmp-long v1, v2, v4

    if-eqz v1, :cond_15c

    iget-object v1, v0, Lc5/m0;->w:Lc5/e1;

    iget-object v4, v1, Lc5/e1;->b:Lg6/q$a;

    iget-wide v5, v1, Lc5/e1;->c:J

    const/4 v8, 0x1

    const/4 v9, 0x5

    move-object v1, v4

    move-wide v4, v5

    move-wide v6, v2

    invoke-virtual/range {v0 .. v9}, Lc5/m0;->p(Lg6/q$a;JJJZI)Lc5/e1;

    move-result-object v1

    iput-object v1, v0, Lc5/m0;->w:Lc5/e1;

    goto/16 :goto_15c

    :cond_41
    iget-object v2, v0, Lc5/m0;->n:Lc5/k;

    iget-object v3, v0, Lc5/m0;->r:Lc5/y0;

    iget-object v3, v3, Lc5/y0;->i:Lc5/v0;

    if-eq v1, v3, :cond_4b

    const/4 v3, 0x1

    goto :goto_4c

    :cond_4b
    const/4 v3, 0x0

    :goto_4c
    iget-object v4, v2, Lc5/k;->a:Ld7/c0;

    iget-object v5, v2, Lc5/k;->c:Lc5/j1;

    if-eqz v5, :cond_c2

    invoke-interface {v5}, Lc5/j1;->isEnded()Z

    move-result v5

    if-nez v5, :cond_c2

    iget-object v5, v2, Lc5/k;->c:Lc5/j1;

    invoke-interface {v5}, Lc5/j1;->isReady()Z

    move-result v5

    if-nez v5, :cond_6b

    if-nez v3, :cond_c2

    iget-object v3, v2, Lc5/k;->c:Lc5/j1;

    invoke-interface {v3}, Lc5/j1;->hasReadStreamToEnd()Z

    move-result v3

    if-eqz v3, :cond_6b

    goto :goto_c2

    :cond_6b
    iget-object v3, v2, Lc5/k;->d:Ld7/r;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v3}, Ld7/r;->getPositionUs()J

    move-result-wide v5

    iget-boolean v7, v2, Lc5/k;->e:Z

    if-eqz v7, :cond_a2

    invoke-virtual {v4}, Ld7/c0;->getPositionUs()J

    move-result-wide v7

    cmp-long v9, v5, v7

    if-gez v9, :cond_8e

    iget-boolean v3, v4, Ld7/c0;->b:Z

    if-eqz v3, :cond_d6

    invoke-virtual {v4}, Ld7/c0;->getPositionUs()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ld7/c0;->a(J)V

    iput-boolean v15, v4, Ld7/c0;->b:Z

    goto :goto_d6

    :cond_8e
    iput-boolean v15, v2, Lc5/k;->e:Z

    iget-boolean v7, v2, Lc5/k;->f:Z

    if-eqz v7, :cond_a2

    iget-boolean v7, v4, Ld7/c0;->b:Z

    if-nez v7, :cond_a2

    iget-object v7, v4, Ld7/c0;->a:Ld7/b;

    invoke-interface {v7}, Ld7/b;->c()J

    move-result-wide v7

    iput-wide v7, v4, Ld7/c0;->d:J

    iput-boolean v14, v4, Ld7/c0;->b:Z

    :cond_a2
    invoke-virtual {v4, v5, v6}, Ld7/c0;->a(J)V

    invoke-interface {v3}, Ld7/r;->getPlaybackParameters()Lc5/f1;

    move-result-object v3

    iget-object v5, v4, Ld7/c0;->e:Lc5/f1;

    invoke-virtual {v3, v5}, Lc5/f1;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d6

    invoke-virtual {v4, v3}, Ld7/c0;->setPlaybackParameters(Lc5/f1;)V

    iget-object v4, v2, Lc5/k;->b:Lc5/m0;

    iget-object v4, v4, Lc5/m0;->g:Ld7/k;

    const/16 v5, 0x10

    invoke-interface {v4, v5, v3}, Ld7/k;->d(ILjava/lang/Object;)Ld7/e0$a;

    move-result-object v3

    invoke-virtual {v3}, Ld7/e0$a;->b()V

    goto :goto_d6

    :cond_c2
    :goto_c2
    iput-boolean v14, v2, Lc5/k;->e:Z

    iget-boolean v3, v2, Lc5/k;->f:Z

    if-eqz v3, :cond_d6

    iget-boolean v3, v4, Ld7/c0;->b:Z

    if-nez v3, :cond_d6

    iget-object v3, v4, Ld7/c0;->a:Ld7/b;

    invoke-interface {v3}, Ld7/b;->c()J

    move-result-wide v5

    iput-wide v5, v4, Ld7/c0;->d:J

    iput-boolean v14, v4, Ld7/c0;->b:Z

    :cond_d6
    :goto_d6
    invoke-virtual {v2}, Lc5/k;->getPositionUs()J

    move-result-wide v2

    iput-wide v2, v0, Lc5/m0;->K:J

    iget-wide v4, v1, Lc5/v0;->o:J

    sub-long/2addr v2, v4

    iget-object v1, v0, Lc5/m0;->w:Lc5/e1;

    iget-wide v4, v1, Lc5/e1;->s:J

    iget-object v1, v0, Lc5/m0;->o:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_158

    iget-object v1, v0, Lc5/m0;->w:Lc5/e1;

    iget-object v1, v1, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v1}, Lg6/p;->a()Z

    move-result v1

    if-eqz v1, :cond_f6

    goto :goto_158

    :cond_f6
    iget-boolean v1, v0, Lc5/m0;->M:Z

    if-eqz v1, :cond_ff

    const-wide/16 v6, 0x1

    sub-long/2addr v4, v6

    iput-boolean v15, v0, Lc5/m0;->M:Z

    :cond_ff
    iget-object v1, v0, Lc5/m0;->w:Lc5/e1;

    iget-object v6, v1, Lc5/e1;->a:Lc5/q1;

    iget-object v1, v1, Lc5/e1;->b:Lg6/q$a;

    iget-object v1, v1, Lg6/p;->a:Ljava/lang/Object;

    invoke-virtual {v6, v1}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result v1

    iget v6, v0, Lc5/m0;->L:I

    iget-object v7, v0, Lc5/m0;->o:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    const/4 v7, 0x0

    if-lez v6, :cond_125

    iget-object v8, v0, Lc5/m0;->o:Ljava/util/ArrayList;

    add-int/lit8 v9, v6, -0x1

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lc5/m0$c;

    goto :goto_126

    :cond_125
    move-object v8, v7

    :goto_126
    if-eqz v8, :cond_146

    if-ltz v1, :cond_130

    if-nez v1, :cond_146

    cmp-long v8, v12, v4

    if-lez v8, :cond_146

    :cond_130
    add-int/lit8 v8, v6, -0x1

    if-lez v8, :cond_13f

    iget-object v9, v0, Lc5/m0;->o:Ljava/util/ArrayList;

    add-int/lit8 v6, v6, -0x2

    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lc5/m0$c;

    goto :goto_140

    :cond_13f
    move-object v6, v7

    :goto_140
    move/from16 v25, v8

    move-object v8, v6

    move/from16 v6, v25

    goto :goto_126

    :cond_146
    iget-object v1, v0, Lc5/m0;->o:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v6, v1, :cond_156

    iget-object v1, v0, Lc5/m0;->o:Ljava/util/ArrayList;

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc5/m0$c;

    :cond_156
    iput v6, v0, Lc5/m0;->L:I

    :cond_158
    :goto_158
    iget-object v1, v0, Lc5/m0;->w:Lc5/e1;

    iput-wide v2, v1, Lc5/e1;->s:J

    :cond_15c
    :goto_15c
    iget-object v1, v0, Lc5/m0;->r:Lc5/y0;

    iget-object v1, v1, Lc5/y0;->j:Lc5/v0;

    iget-object v2, v0, Lc5/m0;->w:Lc5/e1;

    invoke-virtual {v1}, Lc5/v0;->d()J

    move-result-wide v3

    iput-wide v3, v2, Lc5/e1;->q:J

    iget-object v1, v0, Lc5/m0;->w:Lc5/e1;

    iget-wide v2, v1, Lc5/e1;->q:J

    iget-object v4, v0, Lc5/m0;->r:Lc5/y0;

    iget-object v4, v4, Lc5/y0;->j:Lc5/v0;

    if-nez v4, :cond_174

    move-wide v2, v12

    goto :goto_17e

    :cond_174
    iget-wide v5, v0, Lc5/m0;->K:J

    iget-wide v7, v4, Lc5/v0;->o:J

    sub-long/2addr v5, v7

    sub-long/2addr v2, v5

    invoke-static {v12, v13, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    :goto_17e
    iput-wide v2, v1, Lc5/e1;->r:J

    iget-object v1, v0, Lc5/m0;->w:Lc5/e1;

    iget-boolean v2, v1, Lc5/e1;->l:Z

    if-eqz v2, :cond_2db

    iget v2, v1, Lc5/e1;->e:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_2db

    iget-object v2, v1, Lc5/e1;->a:Lc5/q1;

    iget-object v1, v1, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v0, v2, v1}, Lc5/m0;->Z(Lc5/q1;Lg6/q$a;)Z

    move-result v1

    if-eqz v1, :cond_2db

    iget-object v1, v0, Lc5/m0;->w:Lc5/e1;

    iget-object v2, v1, Lc5/e1;->n:Lc5/f1;

    iget v2, v2, Lc5/f1;->a:F

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v2, v2, v4

    if-nez v2, :cond_2db

    iget-object v2, v0, Lc5/m0;->t:Lc5/s0;

    iget-object v5, v1, Lc5/e1;->a:Lc5/q1;

    iget-object v6, v1, Lc5/e1;->b:Lg6/q$a;

    iget-object v6, v6, Lg6/p;->a:Ljava/lang/Object;

    iget-wide v7, v1, Lc5/e1;->s:J

    invoke-virtual {v0, v5, v6, v7, v8}, Lc5/m0;->g(Lc5/q1;Ljava/lang/Object;J)J

    move-result-wide v5

    iget-object v1, v0, Lc5/m0;->w:Lc5/e1;

    iget-wide v7, v1, Lc5/e1;->q:J

    iget-object v1, v0, Lc5/m0;->r:Lc5/y0;

    iget-object v1, v1, Lc5/y0;->j:Lc5/v0;

    if-nez v1, :cond_1c0

    move-wide/from16 v16, v10

    move-wide v7, v12

    const/4 v9, 0x1

    const/16 v18, 0x0

    goto :goto_1cf

    :cond_1c0
    move-wide/from16 v16, v10

    iget-wide v10, v0, Lc5/m0;->K:J

    const/4 v9, 0x1

    const/16 v18, 0x0

    iget-wide v14, v1, Lc5/v0;->o:J

    sub-long/2addr v10, v14

    sub-long/2addr v7, v10

    invoke-static {v12, v13, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    :goto_1cf
    check-cast v2, Lc5/i;

    iget-wide v10, v2, Lc5/i;->c:J

    cmp-long v1, v10, v16

    if-nez v1, :cond_1d9

    goto/16 :goto_2af

    :cond_1d9
    sub-long v7, v5, v7

    iget-wide v10, v2, Lc5/i;->m:J

    cmp-long v1, v10, v16

    if-nez v1, :cond_1e6

    iput-wide v7, v2, Lc5/i;->m:J

    iput-wide v12, v2, Lc5/i;->n:J

    goto :goto_20b

    :cond_1e6
    long-to-float v1, v10

    const v10, 0x3f7fbe77    # 0.999f

    mul-float v1, v1, v10

    long-to-float v11, v7

    const v12, 0x3a831200    # 9.999871E-4f

    mul-float v11, v11, v12

    add-float/2addr v11, v1

    float-to-long v13, v11

    invoke-static {v7, v8, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v13

    iput-wide v13, v2, Lc5/i;->m:J

    sub-long/2addr v7, v13

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(J)J

    move-result-wide v7

    iget-wide v13, v2, Lc5/i;->n:J

    long-to-float v1, v13

    mul-float v10, v10, v1

    long-to-float v1, v7

    mul-float v12, v12, v1

    add-float/2addr v12, v10

    float-to-long v7, v12

    iput-wide v7, v2, Lc5/i;->n:J

    :goto_20b
    iget-wide v7, v2, Lc5/i;->l:J

    const-wide/16 v10, 0x3e8

    cmp-long v1, v7, v16

    if-eqz v1, :cond_222

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    iget-wide v12, v2, Lc5/i;->l:J

    sub-long/2addr v7, v12

    cmp-long v1, v7, v10

    if-gez v1, :cond_222

    iget v4, v2, Lc5/i;->k:F

    goto/16 :goto_2af

    :cond_222
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    iput-wide v7, v2, Lc5/i;->l:J

    iget-wide v7, v2, Lc5/i;->m:J

    const-wide/16 v12, 0x3

    iget-wide v14, v2, Lc5/i;->n:J

    mul-long v14, v14, v12

    add-long v23, v14, v7

    iget-wide v7, v2, Lc5/i;->h:J

    const v1, 0x33d6bf95    # 1.0E-7f

    cmp-long v12, v7, v23

    if-lez v12, :cond_26d

    invoke-static {v10, v11}, Lc5/f;->b(J)J

    move-result-wide v7

    iget v10, v2, Lc5/i;->k:F

    sub-float/2addr v10, v4

    long-to-float v7, v7

    mul-float v10, v10, v7

    float-to-long v10, v10

    iget v8, v2, Lc5/i;->i:F

    sub-float/2addr v8, v4

    mul-float v8, v8, v7

    float-to-long v7, v8

    add-long/2addr v10, v7

    iget-wide v7, v2, Lc5/i;->e:J

    iget-wide v12, v2, Lc5/i;->h:J

    sub-long/2addr v12, v10

    new-array v10, v3, [J

    aput-wide v23, v10, v18

    aput-wide v7, v10, v9

    const/4 v7, 0x2

    aput-wide v12, v10, v7

    aget-wide v7, v10, v18

    const/4 v14, 0x1

    :goto_25e
    if-ge v14, v3, :cond_26a

    aget-wide v11, v10, v14

    cmp-long v9, v11, v7

    if-lez v9, :cond_267

    move-wide v7, v11

    :cond_267
    add-int/lit8 v14, v14, 0x1

    goto :goto_25e

    :cond_26a
    iput-wide v7, v2, Lc5/i;->h:J

    goto :goto_28f

    :cond_26d
    iget v3, v2, Lc5/i;->k:F

    sub-float/2addr v3, v4

    const/4 v7, 0x0

    invoke-static {v7, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v3, v1

    float-to-long v7, v3

    sub-long v19, v5, v7

    iget-wide v7, v2, Lc5/i;->h:J

    move-wide/from16 v21, v7

    invoke-static/range {v19 .. v24}, Ld7/j0;->l(JJJ)J

    move-result-wide v7

    iput-wide v7, v2, Lc5/i;->h:J

    iget-wide v9, v2, Lc5/i;->g:J

    cmp-long v3, v9, v16

    if-eqz v3, :cond_28f

    cmp-long v3, v7, v9

    if-lez v3, :cond_28f

    iput-wide v9, v2, Lc5/i;->h:J

    :cond_28f
    :goto_28f
    iget-wide v7, v2, Lc5/i;->h:J

    sub-long/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    move-result-wide v7

    iget-wide v9, v2, Lc5/i;->a:J

    cmp-long v3, v7, v9

    if-gez v3, :cond_29f

    iput v4, v2, Lc5/i;->k:F

    goto :goto_2ad

    :cond_29f
    long-to-float v3, v5

    mul-float v1, v1, v3

    add-float/2addr v1, v4

    iget v3, v2, Lc5/i;->j:F

    iget v4, v2, Lc5/i;->i:F

    invoke-static {v1, v3, v4}, Ld7/j0;->j(FFF)F

    move-result v1

    iput v1, v2, Lc5/i;->k:F

    :goto_2ad
    iget v4, v2, Lc5/i;->k:F

    :goto_2af
    iget-object v1, v0, Lc5/m0;->n:Lc5/k;

    invoke-virtual {v1}, Lc5/k;->getPlaybackParameters()Lc5/f1;

    move-result-object v1

    iget v1, v1, Lc5/f1;->a:F

    cmpl-float v1, v1, v4

    if-eqz v1, :cond_2db

    iget-object v1, v0, Lc5/m0;->n:Lc5/k;

    iget-object v2, v0, Lc5/m0;->w:Lc5/e1;

    iget-object v2, v2, Lc5/e1;->n:Lc5/f1;

    new-instance v3, Lc5/f1;

    iget v2, v2, Lc5/f1;->b:F

    invoke-direct {v3, v4, v2}, Lc5/f1;-><init>(FF)V

    invoke-virtual {v1, v3}, Lc5/k;->setPlaybackParameters(Lc5/f1;)V

    iget-object v1, v0, Lc5/m0;->w:Lc5/e1;

    iget-object v1, v1, Lc5/e1;->n:Lc5/f1;

    iget-object v2, v0, Lc5/m0;->n:Lc5/k;

    invoke-virtual {v2}, Lc5/k;->getPlaybackParameters()Lc5/f1;

    move-result-object v2

    iget v2, v2, Lc5/f1;->a:F

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v3}, Lc5/m0;->o(Lc5/f1;FZZ)V

    :cond_2db
    :goto_2db
    return-void
.end method

.method public final g(Lc5/q1;Ljava/lang/Object;J)J
    .registers 10

    iget-object v0, p0, Lc5/m0;->k:Lc5/q1$b;

    invoke-virtual {p1, p2, v0}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object p2

    iget p2, p2, Lc5/q1$b;->c:I

    iget-object v1, p0, Lc5/m0;->j:Lc5/q1$c;

    invoke-virtual {p1, p2, v1}, Lc5/q1;->n(ILc5/q1$c;)V

    iget-wide p1, v1, Lc5/q1$c;->f:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, p1, v2

    if-eqz v4, :cond_35

    invoke-virtual {v1}, Lc5/q1$c;->a()Z

    move-result p1

    if-eqz p1, :cond_35

    iget-boolean p1, v1, Lc5/q1$c;->i:Z

    if-nez p1, :cond_23

    goto :goto_35

    :cond_23
    iget-wide p1, v1, Lc5/q1$c;->g:J

    invoke-static {p1, p2}, Ld7/j0;->u(J)J

    move-result-wide p1

    iget-wide v1, v1, Lc5/q1$c;->f:J

    sub-long/2addr p1, v1

    invoke-static {p1, p2}, Lc5/f;->b(J)J

    move-result-wide p1

    iget-wide v0, v0, Lc5/q1$b;->e:J

    add-long/2addr p3, v0

    sub-long/2addr p1, p3

    return-wide p1

    :cond_35
    :goto_35
    return-wide v2
.end method

.method public final declared-synchronized g0(Lc5/j0;J)V
    .registers 10

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lc5/m0;->p:Ld7/b;

    invoke-interface {v0}, Ld7/b;->c()J

    move-result-wide v0

    add-long/2addr v0, p2

    const/4 v2, 0x0

    :goto_9
    iget-object v3, p1, Lc5/j0;->a:Ljava/lang/Object;

    check-cast v3, Lc5/m0;

    iget-boolean v3, v3, Lc5/m0;->y:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_28

    if-nez v3, :cond_35

    const-wide/16 v3, 0x0

    cmp-long v5, p2, v3

    if-lez v5, :cond_35

    :try_start_1f
    iget-object v3, p0, Lc5/m0;->p:Ld7/b;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0, p2, p3}, Ljava/lang/Object;->wait(J)V
    :try_end_27
    .catch Ljava/lang/InterruptedException; {:try_start_1f .. :try_end_27} :catch_2a
    .catchall {:try_start_1f .. :try_end_27} :catchall_28

    goto :goto_2c

    :catchall_28
    move-exception p1

    goto :goto_40

    :catch_2a
    const/4 p2, 0x1

    const/4 v2, 0x1

    :goto_2c
    :try_start_2c
    iget-object p2, p0, Lc5/m0;->p:Ld7/b;

    invoke-interface {p2}, Ld7/b;->c()J

    move-result-wide p2

    sub-long p2, v0, p2

    goto :goto_9

    :cond_35
    if-eqz v2, :cond_3e

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V
    :try_end_3e
    .catchall {:try_start_2c .. :try_end_3e} :catchall_28

    :cond_3e
    monitor-exit p0

    return-void

    :goto_40
    :try_start_40
    monitor-exit p0
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_28

    throw p1
.end method

.method public final h()J
    .registers 10

    iget-object v0, p0, Lc5/m0;->r:Lc5/y0;

    iget-object v0, v0, Lc5/y0;->i:Lc5/v0;

    if-nez v0, :cond_9

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_9
    iget-wide v1, v0, Lc5/v0;->o:J

    iget-boolean v3, v0, Lc5/v0;->d:Z

    if-nez v3, :cond_10

    return-wide v1

    :cond_10
    const/4 v3, 0x0

    :goto_11
    iget-object v4, p0, Lc5/m0;->a:[Lc5/j1;

    array-length v5, v4

    if-ge v3, v5, :cond_3f

    aget-object v5, v4, v3

    invoke-static {v5}, Lc5/m0;->r(Lc5/j1;)Z

    move-result v5

    if-eqz v5, :cond_3c

    aget-object v5, v4, v3

    invoke-interface {v5}, Lc5/j1;->getStream()Lg6/a0;

    move-result-object v5

    iget-object v6, v0, Lc5/v0;->c:[Lg6/a0;

    aget-object v6, v6, v3

    if-eq v5, v6, :cond_2b

    goto :goto_3c

    :cond_2b
    aget-object v4, v4, v3

    invoke-interface {v4}, Lc5/j1;->getReadingPositionUs()J

    move-result-wide v4

    const-wide/high16 v6, -0x8000000000000000L

    cmp-long v8, v4, v6

    if-nez v8, :cond_38

    return-wide v6

    :cond_38
    invoke-static {v4, v5, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    :cond_3c
    :goto_3c
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    :cond_3f
    return-wide v1
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .registers 9

    const-string v0, "Playback error"

    const-string v1, "ExoPlayerImplInternal"

    const/16 v2, 0x3e8

    const/4 v3, 0x0

    const/4 v4, 0x1

    :try_start_8
    iget v5, p1, Landroid/os/Message;->what:I

    packed-switch v5, :pswitch_data_1b4

    return v3

    :pswitch_e
    invoke-virtual {p0, v4}, Lc5/m0;->I(Z)V

    goto/16 :goto_1b0

    :catch_13
    move-exception p1

    goto/16 :goto_10d

    :catch_16
    move-exception p1

    goto/16 :goto_12d

    :catch_19
    move-exception p1

    goto/16 :goto_134

    :catch_1c
    move-exception p1

    goto/16 :goto_13b

    :catch_1f
    move-exception p1

    goto/16 :goto_142

    :catch_22
    move-exception p1

    goto/16 :goto_166

    :catch_25
    move-exception p1

    goto/16 :goto_16c

    :pswitch_28
    iget p1, p1, Landroid/os/Message;->arg1:I

    if-ne p1, v4, :cond_2e

    const/4 p1, 0x1

    goto :goto_2f

    :cond_2e
    const/4 p1, 0x0

    :goto_2f
    invoke-virtual {p0, p1}, Lc5/m0;->Q(Z)V

    goto/16 :goto_1b0

    :pswitch_34
    iget p1, p1, Landroid/os/Message;->arg1:I

    if-eqz p1, :cond_3a

    const/4 p1, 0x1

    goto :goto_3b

    :cond_3a
    const/4 p1, 0x0

    :goto_3b
    invoke-virtual {p0, p1}, Lc5/m0;->R(Z)V

    goto/16 :goto_1b0

    :pswitch_40
    invoke-virtual {p0}, Lc5/m0;->v()V

    goto/16 :goto_1b0

    :pswitch_45
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lg6/c0;

    invoke-virtual {p0, p1}, Lc5/m0;->W(Lg6/c0;)V

    goto/16 :goto_1b0

    :pswitch_4e
    iget v5, p1, Landroid/os/Message;->arg1:I

    iget v6, p1, Landroid/os/Message;->arg2:I

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lg6/c0;

    invoke-virtual {p0, v5, v6, p1}, Lc5/m0;->A(IILg6/c0;)V

    goto/16 :goto_1b0

    :pswitch_5b
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lc5/m0$b;

    invoke-virtual {p0, p1}, Lc5/m0;->w(Lc5/m0$b;)V

    goto/16 :goto_1b0

    :pswitch_64
    iget-object v5, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v5, Lc5/m0$a;

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {p0, v5, p1}, Lc5/m0;->b(Lc5/m0$a;I)V

    goto/16 :goto_1b0

    :pswitch_6f
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lc5/m0$a;

    invoke-virtual {p0, p1}, Lc5/m0;->P(Lc5/m0$a;)V

    goto/16 :goto_1b0

    :pswitch_78
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lc5/f1;

    iget v5, p1, Lc5/f1;->a:F

    invoke-virtual {p0, p1, v5, v4, v3}, Lc5/m0;->o(Lc5/f1;FZZ)V

    goto/16 :goto_1b0

    :pswitch_83
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lc5/h1;

    invoke-virtual {p0, p1}, Lc5/m0;->M(Lc5/h1;)V

    goto/16 :goto_1b0

    :pswitch_8c
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lc5/h1;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0, p1}, Lc5/m0;->L(Lc5/h1;)V

    goto/16 :goto_1b0

    :pswitch_98
    iget v5, p1, Landroid/os/Message;->arg1:I

    if-eqz v5, :cond_9e

    const/4 v5, 0x1

    goto :goto_9f

    :cond_9e
    const/4 v5, 0x0

    :goto_9f
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v5, p1}, Lc5/m0;->O(ZLjava/util/concurrent/atomic/AtomicBoolean;)V

    goto/16 :goto_1b0

    :pswitch_a8
    iget p1, p1, Landroid/os/Message;->arg1:I

    if-eqz p1, :cond_ae

    const/4 p1, 0x1

    goto :goto_af

    :cond_ae
    const/4 p1, 0x0

    :goto_af
    invoke-virtual {p0, p1}, Lc5/m0;->V(Z)V

    goto/16 :goto_1b0

    :pswitch_b4
    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {p0, p1}, Lc5/m0;->U(I)V

    goto/16 :goto_1b0

    :pswitch_bb
    invoke-virtual {p0}, Lc5/m0;->B()V

    goto/16 :goto_1b0

    :pswitch_c0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lg6/o;

    invoke-virtual {p0, p1}, Lc5/m0;->j(Lg6/o;)V

    goto/16 :goto_1b0

    :pswitch_c9
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lg6/o;

    invoke-virtual {p0, p1}, Lc5/m0;->n(Lg6/o;)V

    goto/16 :goto_1b0

    :pswitch_d2
    invoke-virtual {p0}, Lc5/m0;->z()V

    return v4

    :pswitch_d6
    invoke-virtual {p0, v3, v4}, Lc5/m0;->b0(ZZ)V

    goto/16 :goto_1b0

    :pswitch_db
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lc5/m1;

    iput-object p1, p0, Lc5/m0;->v:Lc5/m1;

    goto/16 :goto_1b0

    :pswitch_e3
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lc5/f1;

    invoke-virtual {p0, p1}, Lc5/m0;->T(Lc5/f1;)V

    goto/16 :goto_1b0

    :pswitch_ec
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lc5/m0$f;

    invoke-virtual {p0, p1}, Lc5/m0;->J(Lc5/m0$f;)V

    goto/16 :goto_1b0

    :pswitch_f5
    invoke-virtual {p0}, Lc5/m0;->d()V

    goto/16 :goto_1b0

    :pswitch_fa
    iget v5, p1, Landroid/os/Message;->arg1:I

    if-eqz v5, :cond_100

    const/4 v5, 0x1

    goto :goto_101

    :cond_100
    const/4 v5, 0x0

    :goto_101
    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {p0, p1, v4, v5, v4}, Lc5/m0;->S(IIZZ)V

    goto/16 :goto_1b0

    :pswitch_108
    invoke-virtual {p0}, Lc5/m0;->x()V
    :try_end_10b
    .catch Lc5/m; {:try_start_8 .. :try_end_10b} :catch_25
    .catch Lcom/google/android/exoplayer2/drm/c$a; {:try_start_8 .. :try_end_10b} :catch_22
    .catch Lc5/c1; {:try_start_8 .. :try_end_10b} :catch_1f
    .catch Lc7/j; {:try_start_8 .. :try_end_10b} :catch_1c
    .catch Lg6/b; {:try_start_8 .. :try_end_10b} :catch_19
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_10b} :catch_16
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_10b} :catch_13

    goto/16 :goto_1b0

    :goto_10d
    instance-of v5, p1, Ljava/lang/IllegalStateException;

    if-nez v5, :cond_115

    instance-of v5, p1, Ljava/lang/IllegalArgumentException;

    if-eqz v5, :cond_117

    :cond_115
    const/16 v2, 0x3ec

    :cond_117
    new-instance v5, Lc5/m;

    const/4 v6, 0x2

    invoke-direct {v5, v6, p1, v2}, Lc5/m;-><init>(ILjava/lang/Exception;I)V

    invoke-static {v1, v0, v5}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v4, v3}, Lc5/m0;->b0(ZZ)V

    iget-object p1, p0, Lc5/m0;->w:Lc5/e1;

    invoke-virtual {p1, v5}, Lc5/e1;->e(Lc5/m;)Lc5/e1;

    move-result-object p1

    iput-object p1, p0, Lc5/m0;->w:Lc5/e1;

    goto/16 :goto_1b0

    :goto_12d
    const/16 v0, 0x7d0

    invoke-virtual {p0, v0, p1}, Lc5/m0;->k(ILjava/io/IOException;)V

    goto/16 :goto_1b0

    :goto_134
    const/16 v0, 0x3ea

    invoke-virtual {p0, v0, p1}, Lc5/m0;->k(ILjava/io/IOException;)V

    goto/16 :goto_1b0

    :goto_13b
    iget v0, p1, Lc7/j;->a:I

    invoke-virtual {p0, v0, p1}, Lc5/m0;->k(ILjava/io/IOException;)V

    goto/16 :goto_1b0

    :goto_142
    iget-boolean v0, p1, Lc5/c1;->a:Z

    iget v1, p1, Lc5/c1;->b:I

    if-ne v1, v4, :cond_154

    if-eqz v0, :cond_14f

    const/16 v0, 0xbb9

    const/16 v2, 0xbb9

    goto :goto_162

    :cond_14f
    const/16 v0, 0xbbb

    const/16 v2, 0xbbb

    goto :goto_162

    :cond_154
    const/4 v3, 0x4

    if-ne v1, v3, :cond_162

    if-eqz v0, :cond_15e

    const/16 v0, 0xbba

    const/16 v2, 0xbba

    goto :goto_162

    :cond_15e
    const/16 v0, 0xbbc

    const/16 v2, 0xbbc

    :cond_162
    :goto_162
    invoke-virtual {p0, v2, p1}, Lc5/m0;->k(ILjava/io/IOException;)V

    goto :goto_1b0

    :goto_166
    iget v0, p1, Lcom/google/android/exoplayer2/drm/c$a;->a:I

    invoke-virtual {p0, v0, p1}, Lc5/m0;->k(ILjava/io/IOException;)V

    goto :goto_1b0

    :goto_16c
    iget v2, p1, Lc5/m;->c:I

    if-ne v2, v4, :cond_17e

    iget-object v2, p0, Lc5/m0;->r:Lc5/y0;

    iget-object v2, v2, Lc5/y0;->i:Lc5/v0;

    if-eqz v2, :cond_17e

    iget-object v2, v2, Lc5/v0;->f:Lc5/w0;

    iget-object v2, v2, Lc5/w0;->a:Lg6/q$a;

    invoke-virtual {p1, v2}, Lc5/m;->a(Lg6/p;)Lc5/m;

    move-result-object p1

    :cond_17e
    iget-boolean v2, p1, Lc5/m;->i:Z

    if-eqz v2, :cond_199

    iget-object v2, p0, Lc5/m0;->N:Lc5/m;

    if-nez v2, :cond_199

    const-string v0, "Recoverable renderer error"

    invoke-static {p1, v1, v0}, Ld7/p;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lc5/m0;->N:Lc5/m;

    const/16 v0, 0x19

    iget-object v1, p0, Lc5/m0;->g:Ld7/k;

    invoke-interface {v1, v0, p1}, Ld7/k;->d(ILjava/lang/Object;)Ld7/e0$a;

    move-result-object p1

    invoke-interface {v1, p1}, Ld7/k;->g(Ld7/k$a;)Z

    goto :goto_1b0

    :cond_199
    iget-object v2, p0, Lc5/m0;->N:Lc5/m;

    if-eqz v2, :cond_1a2

    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    iget-object p1, p0, Lc5/m0;->N:Lc5/m;

    :cond_1a2
    invoke-static {v1, v0, p1}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v4, v3}, Lc5/m0;->b0(ZZ)V

    iget-object v0, p0, Lc5/m0;->w:Lc5/e1;

    invoke-virtual {v0, p1}, Lc5/e1;->e(Lc5/m;)Lc5/e1;

    move-result-object p1

    iput-object p1, p0, Lc5/m0;->w:Lc5/e1;

    :goto_1b0
    invoke-virtual {p0}, Lc5/m0;->u()V

    return v4

    :pswitch_data_1b4
    .packed-switch 0x0
        :pswitch_108
        :pswitch_fa
        :pswitch_f5
        :pswitch_ec
        :pswitch_e3
        :pswitch_db
        :pswitch_d6
        :pswitch_d2
        :pswitch_c9
        :pswitch_c0
        :pswitch_bb
        :pswitch_b4
        :pswitch_a8
        :pswitch_98
        :pswitch_8c
        :pswitch_83
        :pswitch_78
        :pswitch_6f
        :pswitch_64
        :pswitch_5b
        :pswitch_4e
        :pswitch_45
        :pswitch_40
        :pswitch_34
        :pswitch_28
        :pswitch_e
    .end packed-switch
.end method

.method public final i(Lc5/q1;)Landroid/util/Pair;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc5/q1;",
            ")",
            "Landroid/util/Pair<",
            "Lg6/q$a;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    invoke-virtual {p1}, Lc5/q1;->p()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_13

    sget-object p1, Lc5/e1;->t:Lg6/q$a;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    return-object p1

    :cond_13
    iget-boolean v0, p0, Lc5/m0;->E:Z

    invoke-virtual {p1, v0}, Lc5/q1;->a(Z)I

    move-result v6

    iget-object v5, p0, Lc5/m0;->k:Lc5/q1$b;

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    iget-object v4, p0, Lc5/m0;->j:Lc5/q1$c;

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Lc5/q1;->i(Lc5/q1$c;Lc5/q1$b;IJ)Landroid/util/Pair;

    move-result-object p1

    iget-object v0, p0, Lc5/m0;->r:Lc5/y0;

    iget-object v4, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v0, v3, v4, v1, v2}, Lc5/y0;->l(Lc5/q1;Ljava/lang/Object;J)Lg6/q$a;

    move-result-object v0

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-virtual {v0}, Lg6/p;->a()Z

    move-result p1

    if-eqz p1, :cond_54

    iget-object p1, v0, Lg6/p;->a:Ljava/lang/Object;

    iget-object v4, p0, Lc5/m0;->k:Lc5/q1$b;

    invoke-virtual {v3, p1, v4}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    iget p1, v0, Lg6/p;->c:I

    iget v3, v0, Lg6/p;->b:I

    invoke-virtual {v4, v3}, Lc5/q1$b;->c(I)I

    move-result v3

    if-ne p1, v3, :cond_55

    iget-object p1, v4, Lc5/q1$b;->g:Lh6/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_55

    :cond_54
    move-wide v1, v4

    :cond_55
    :goto_55
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    return-object p1
.end method

.method public final j(Lg6/o;)V
    .registers 7

    iget-object v0, p0, Lc5/m0;->r:Lc5/y0;

    iget-object v0, v0, Lc5/y0;->j:Lc5/v0;

    if-eqz v0, :cond_27

    iget-object v1, v0, Lc5/v0;->a:Ljava/lang/Object;

    if-ne v1, p1, :cond_27

    iget-wide v1, p0, Lc5/m0;->K:J

    if-eqz v0, :cond_24

    iget-object p1, v0, Lc5/v0;->l:Lc5/v0;

    if-nez p1, :cond_14

    const/4 p1, 0x1

    goto :goto_15

    :cond_14
    const/4 p1, 0x0

    :goto_15
    invoke-static {p1}, Ld7/a;->d(Z)V

    iget-boolean p1, v0, Lc5/v0;->d:Z

    if-eqz p1, :cond_24

    iget-object p1, v0, Lc5/v0;->a:Ljava/lang/Object;

    iget-wide v3, v0, Lc5/v0;->o:J

    sub-long/2addr v1, v3

    invoke-interface {p1, v1, v2}, Lg6/b0;->t(J)V

    :cond_24
    invoke-virtual {p0}, Lc5/m0;->t()V

    :cond_27
    return-void
.end method

.method public final k(ILjava/io/IOException;)V
    .registers 5

    new-instance v0, Lc5/m;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p2, p1}, Lc5/m;-><init>(ILjava/lang/Exception;I)V

    iget-object p1, p0, Lc5/m0;->r:Lc5/y0;

    iget-object p1, p1, Lc5/y0;->h:Lc5/v0;

    if-eqz p1, :cond_14

    iget-object p1, p1, Lc5/v0;->f:Lc5/w0;

    iget-object p1, p1, Lc5/w0;->a:Lg6/q$a;

    invoke-virtual {v0, p1}, Lc5/m;->a(Lg6/p;)Lc5/m;

    move-result-object v0

    :cond_14
    const-string p1, "ExoPlayerImplInternal"

    const-string p2, "Playback error"

    invoke-static {p1, p2, v0}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v1, v1}, Lc5/m0;->b0(ZZ)V

    iget-object p1, p0, Lc5/m0;->w:Lc5/e1;

    invoke-virtual {p1, v0}, Lc5/e1;->e(Lc5/m;)Lc5/e1;

    move-result-object p1

    iput-object p1, p0, Lc5/m0;->w:Lc5/e1;

    return-void
.end method

.method public final l(Z)V
    .registers 14

    iget-object v0, p0, Lc5/m0;->r:Lc5/y0;

    iget-object v0, v0, Lc5/y0;->j:Lc5/v0;

    if-nez v0, :cond_b

    iget-object v1, p0, Lc5/m0;->w:Lc5/e1;

    iget-object v1, v1, Lc5/e1;->b:Lg6/q$a;

    goto :goto_f

    :cond_b
    iget-object v1, v0, Lc5/v0;->f:Lc5/w0;

    iget-object v1, v1, Lc5/w0;->a:Lg6/q$a;

    :goto_f
    iget-object v2, p0, Lc5/m0;->w:Lc5/e1;

    iget-object v2, v2, Lc5/e1;->k:Lg6/q$a;

    invoke-virtual {v2, v1}, Lg6/p;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_21

    iget-object v3, p0, Lc5/m0;->w:Lc5/e1;

    invoke-virtual {v3, v1}, Lc5/e1;->a(Lg6/q$a;)Lc5/e1;

    move-result-object v1

    iput-object v1, p0, Lc5/m0;->w:Lc5/e1;

    :cond_21
    iget-object v1, p0, Lc5/m0;->w:Lc5/e1;

    if-nez v0, :cond_28

    iget-wide v3, v1, Lc5/e1;->s:J

    goto :goto_2c

    :cond_28
    invoke-virtual {v0}, Lc5/v0;->d()J

    move-result-wide v3

    :goto_2c
    iput-wide v3, v1, Lc5/e1;->q:J

    iget-object v1, p0, Lc5/m0;->w:Lc5/e1;

    iget-wide v3, v1, Lc5/e1;->q:J

    iget-object v5, p0, Lc5/m0;->r:Lc5/y0;

    iget-object v5, v5, Lc5/y0;->j:Lc5/v0;

    const-wide/16 v6, 0x0

    if-nez v5, :cond_3b

    goto :goto_45

    :cond_3b
    iget-wide v8, p0, Lc5/m0;->K:J

    iget-wide v10, v5, Lc5/v0;->o:J

    sub-long/2addr v8, v10

    sub-long/2addr v3, v8

    invoke-static {v6, v7, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    :goto_45
    iput-wide v6, v1, Lc5/e1;->r:J

    if-eqz v2, :cond_4b

    if-eqz p1, :cond_5c

    :cond_4b
    if-eqz v0, :cond_5c

    iget-boolean p1, v0, Lc5/v0;->d:Z

    if-eqz p1, :cond_5c

    iget-object p1, v0, Lc5/v0;->n:Lb7/i;

    iget-object v0, p0, Lc5/m0;->e:Lc5/j;

    iget-object v1, p0, Lc5/m0;->a:[Lc5/j1;

    iget-object p1, p1, Lb7/i;->c:[Lcom/google/android/exoplayer2/trackselection/b;

    invoke-virtual {v0, v1, p1}, Lc5/j;->b([Lc5/j1;[Lcom/google/android/exoplayer2/trackselection/b;)V

    :cond_5c
    return-void
.end method

.method public final m(Lc5/q1;Z)V
    .registers 36
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    move-object/from16 v1, p0

    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v3, v1, Lc5/m0;->J:Lc5/m0$f;

    iget-object v9, v1, Lc5/m0;->r:Lc5/y0;

    iget v4, v1, Lc5/m0;->D:I

    iget-boolean v5, v1, Lc5/m0;->E:Z

    iget-object v2, v1, Lc5/m0;->j:Lc5/q1$c;

    iget-object v8, v1, Lc5/m0;->k:Lc5/q1$b;

    invoke-virtual/range {p1 .. p1}, Lc5/q1;->p()Z

    move-result v6

    const/4 v10, 0x4

    if-eqz v6, :cond_36

    new-instance v16, Lc5/m0$e;

    sget-object v17, Lc5/e1;->t:Lg6/q$a;

    const/16 v23, 0x1

    const/16 v24, 0x0

    const-wide/16 v18, 0x0

    const-wide v20, -0x7fffffffffffffffL    # -4.9E-324

    const/16 v22, 0x0

    invoke-direct/range {v16 .. v24}, Lc5/m0$e;-><init>(Lg6/q$a;JJZZZ)V

    move-object/from16 v2, p1

    move-object/from16 v8, v16

    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    goto/16 :goto_219

    :cond_36
    iget-object v6, v0, Lc5/e1;->b:Lg6/q$a;

    iget-object v7, v6, Lg6/p;->a:Ljava/lang/Object;

    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    iget-object v11, v0, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v11}, Lc5/q1;->p()Z

    move-result v12

    if-nez v12, :cond_54

    iget-object v12, v6, Lg6/p;->a:Ljava/lang/Object;

    invoke-virtual {v11, v12, v8}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object v11

    iget-boolean v11, v11, Lc5/q1$b;->f:Z

    if-eqz v11, :cond_52

    goto :goto_54

    :cond_52
    const/4 v11, 0x0

    goto :goto_55

    :cond_54
    :goto_54
    const/4 v11, 0x1

    :goto_55
    iget-object v12, v0, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v12}, Lg6/p;->a()Z

    move-result v12

    if-nez v12, :cond_63

    if-eqz v11, :cond_60

    goto :goto_63

    :cond_60
    iget-wide v14, v0, Lc5/e1;->s:J

    goto :goto_65

    :cond_63
    :goto_63
    iget-wide v14, v0, Lc5/e1;->c:J

    :goto_65
    if-eqz v3, :cond_be

    move-object/from16 v21, v6

    move v6, v5

    move v5, v4

    const/4 v4, 0x1

    move-object v13, v7

    move-object/from16 v12, v21

    move-object v7, v2

    move-object/from16 v2, p1

    invoke-static/range {v2 .. v8}, Lc5/m0;->G(Lc5/q1;Lc5/m0$f;ZIZLc5/q1$c;Lc5/q1$b;)Landroid/util/Pair;

    move-result-object v4

    if-nez v4, :cond_84

    invoke-virtual {v2, v6}, Lc5/q1;->a(Z)I

    move-result v3

    move/from16 v24, v3

    move-wide v4, v14

    const/4 v3, 0x0

    const/4 v6, 0x1

    const/16 v21, 0x0

    goto :goto_af

    :cond_84
    iget-wide v5, v3, Lc5/m0$f;->c:J

    cmp-long v3, v5, v16

    if-nez v3, :cond_97

    iget-object v3, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v2, v3, v8}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object v3

    iget v3, v3, Lc5/q1$b;->c:I

    move v6, v3

    move-wide v4, v14

    const/16 v21, 0x0

    goto :goto_a5

    :cond_97
    iget-object v3, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    iget-object v4, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    move-object v13, v3

    const/4 v6, -0x1

    const/16 v21, 0x1

    :goto_a5
    iget v3, v0, Lc5/e1;->e:I

    if-ne v3, v10, :cond_ab

    const/4 v3, 0x1

    goto :goto_ac

    :cond_ab
    const/4 v3, 0x0

    :goto_ac
    move/from16 v24, v6

    const/4 v6, 0x0

    :goto_af
    move/from16 v30, v3

    move/from16 v31, v6

    move-object v3, v7

    move-object v7, v13

    move/from16 v32, v21

    move/from16 v2, v24

    const/4 v13, -0x1

    const-wide/16 v22, 0x0

    goto/16 :goto_174

    :cond_be
    move-object v12, v6

    move-object v13, v7

    move-object v7, v2

    move v6, v5

    move-object/from16 v2, p1

    move v5, v4

    iget-object v3, v0, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v3}, Lc5/q1;->p()Z

    move-result v3

    if-eqz v3, :cond_e0

    invoke-virtual {v2, v6}, Lc5/q1;->a(Z)I

    move-result v3

    move v2, v3

    move-object v3, v7

    :goto_d3
    move-object v7, v13

    move-wide v4, v14

    const/4 v13, -0x1

    const-wide/16 v22, 0x0

    :goto_d8
    const/16 v30, 0x0

    const/16 v31, 0x0

    :goto_dc
    const/16 v32, 0x0

    goto/16 :goto_174

    :cond_e0
    invoke-virtual {v2, v13}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_117

    move-object v3, v7

    iget-object v7, v0, Lc5/e1;->a:Lc5/q1;

    move-object v4, v8

    move-object v8, v2

    move-object v2, v3

    move-object v3, v4

    move v4, v5

    move v5, v6

    move-object v6, v13

    invoke-static/range {v2 .. v8}, Lc5/m0;->H(Lc5/q1$c;Lc5/q1$b;IZLjava/lang/Object;Lc5/q1;Lc5/q1;)Ljava/lang/Object;

    move-result-object v4

    move-object v13, v3

    move-object v3, v2

    move-object v2, v8

    move-object v8, v13

    move-object v13, v6

    move v6, v5

    if-nez v4, :cond_104

    invoke-virtual {v2, v6}, Lc5/q1;->a(Z)I

    move-result v4

    move v5, v4

    const/4 v4, 0x1

    goto :goto_10c

    :cond_104
    invoke-virtual {v2, v4, v8}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object v4

    iget v4, v4, Lc5/q1$b;->c:I

    move v5, v4

    const/4 v4, 0x0

    :goto_10c
    move/from16 v31, v4

    move v2, v5

    move-object v7, v13

    move-wide v4, v14

    const/4 v13, -0x1

    const-wide/16 v22, 0x0

    const/16 v30, 0x0

    goto :goto_dc

    :cond_117
    move-object v3, v7

    cmp-long v4, v14, v16

    if-nez v4, :cond_124

    invoke-virtual {v2, v13, v8}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object v4

    iget v4, v4, Lc5/q1$b;->c:I

    move v2, v4

    goto :goto_d3

    :cond_124
    if-eqz v11, :cond_16c

    iget-object v4, v0, Lc5/e1;->a:Lc5/q1;

    iget-object v5, v12, Lg6/p;->a:Ljava/lang/Object;

    invoke-virtual {v4, v5, v8}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    iget-object v4, v0, Lc5/e1;->a:Lc5/q1;

    iget v5, v8, Lc5/q1$b;->c:I

    const-wide/16 v6, 0x0

    invoke-virtual {v4, v5, v3, v6, v7}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object v4

    iget v4, v4, Lc5/q1$c;->o:I

    iget-object v5, v0, Lc5/e1;->a:Lc5/q1;

    iget-object v6, v12, Lg6/p;->a:Ljava/lang/Object;

    invoke-virtual {v5, v6}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result v5

    if-ne v4, v5, :cond_15f

    iget-wide v4, v8, Lc5/q1$b;->e:J

    add-long v6, v14, v4

    invoke-virtual {v2, v13, v8}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object v4

    iget v5, v4, Lc5/q1$b;->c:I

    move-object v4, v8

    const-wide/16 v22, 0x0

    invoke-virtual/range {v2 .. v7}, Lc5/q1;->i(Lc5/q1$c;Lc5/q1$b;IJ)Landroid/util/Pair;

    move-result-object v5

    iget-object v7, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    iget-object v2, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    goto :goto_163

    :cond_15f
    const-wide/16 v22, 0x0

    move-object v7, v13

    move-wide v4, v14

    :goto_163
    const/4 v2, -0x1

    const/4 v13, -0x1

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x1

    goto :goto_174

    :cond_16c
    const-wide/16 v22, 0x0

    move-object v7, v13

    move-wide v4, v14

    const/4 v2, -0x1

    const/4 v13, -0x1

    goto/16 :goto_d8

    :goto_174
    if-eq v2, v13, :cond_190

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    move v5, v2

    move-object v4, v8

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Lc5/q1;->i(Lc5/q1$c;Lc5/q1$b;IJ)Landroid/util/Pair;

    move-result-object v3

    iget-object v7, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    move-wide/from16 v28, v16

    goto :goto_194

    :cond_190
    move-object/from16 v2, p1

    move-wide/from16 v28, v4

    :goto_194
    invoke-virtual {v9, v2, v7, v4, v5}, Lc5/y0;->l(Lc5/q1;Ljava/lang/Object;J)Lg6/q$a;

    move-result-object v6

    iget v3, v6, Lg6/p;->e:I

    if-eq v3, v13, :cond_1a7

    iget v3, v12, Lg6/p;->e:I

    if-eq v3, v13, :cond_1a5

    iget v9, v6, Lg6/p;->b:I

    if-lt v9, v3, :cond_1a5

    goto :goto_1a7

    :cond_1a5
    const/4 v3, 0x0

    goto :goto_1a8

    :cond_1a7
    :goto_1a7
    const/4 v3, 0x1

    :goto_1a8
    iget-object v9, v12, Lg6/p;->a:Ljava/lang/Object;

    invoke-virtual {v9, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1c0

    invoke-virtual {v12}, Lg6/p;->a()Z

    move-result v13

    if-nez v13, :cond_1c0

    invoke-virtual {v6}, Lg6/p;->a()Z

    move-result v13

    if-nez v13, :cond_1c0

    if-eqz v3, :cond_1c0

    const/4 v3, 0x1

    goto :goto_1c1

    :cond_1c0
    const/4 v3, 0x0

    :goto_1c1
    invoke-virtual {v2, v7, v8}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    if-eqz v9, :cond_1e2

    if-nez v11, :cond_1e2

    cmp-long v7, v14, v28

    if-nez v7, :cond_1e2

    invoke-virtual {v6}, Lg6/p;->a()Z

    move-result v7

    if-eqz v7, :cond_1d7

    iget v7, v6, Lg6/p;->b:I

    invoke-virtual {v8, v7}, Lc5/q1$b;->d(I)Z

    :cond_1d7
    invoke-virtual {v12}, Lg6/p;->a()Z

    move-result v7

    if-eqz v7, :cond_1e2

    iget v7, v12, Lg6/p;->b:I

    invoke-virtual {v8, v7}, Lc5/q1$b;->d(I)Z

    :cond_1e2
    if-nez v3, :cond_1e5

    goto :goto_1e6

    :cond_1e5
    move-object v6, v12

    :goto_1e6
    invoke-virtual {v6}, Lg6/p;->a()Z

    move-result v3

    if-eqz v3, :cond_20e

    invoke-virtual {v6, v12}, Lg6/p;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1f7

    iget-wide v12, v0, Lc5/e1;->s:J

    move-wide/from16 v26, v12

    goto :goto_210

    :cond_1f7
    iget-object v0, v6, Lg6/p;->a:Ljava/lang/Object;

    invoke-virtual {v2, v0, v8}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    iget v0, v6, Lg6/p;->c:I

    iget v3, v6, Lg6/p;->b:I

    invoke-virtual {v8, v3}, Lc5/q1$b;->c(I)I

    move-result v3

    if-ne v0, v3, :cond_20b

    iget-object v0, v8, Lc5/q1$b;->g:Lh6/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_20b
    move-wide/from16 v26, v22

    goto :goto_210

    :cond_20e
    move-wide/from16 v26, v4

    :goto_210
    new-instance v24, Lc5/m0$e;

    move-object/from16 v25, v6

    invoke-direct/range {v24 .. v32}, Lc5/m0$e;-><init>(Lg6/q$a;JJZZZ)V

    move-object/from16 v8, v24

    :goto_219
    iget-object v9, v8, Lc5/m0$e;->a:Lg6/q$a;

    iget-wide v13, v8, Lc5/m0$e;->c:J

    iget-boolean v6, v8, Lc5/m0$e;->d:Z

    iget-wide v3, v8, Lc5/m0$e;->b:J

    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v0, v9}, Lg6/p;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_236

    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-wide v11, v0, Lc5/e1;->s:J

    cmp-long v0, v3, v11

    if-eqz v0, :cond_234

    goto :goto_236

    :cond_234
    const/4 v11, 0x0

    goto :goto_237

    :cond_236
    :goto_236
    const/4 v11, 0x1

    :goto_237
    const/4 v15, 0x0

    const/16 v21, 0x3

    :try_start_23a
    iget-boolean v0, v8, Lc5/m0$e;->e:Z
    :try_end_23c
    .catchall {:try_start_23a .. :try_end_23c} :catchall_24a

    if-eqz v0, :cond_25c

    :try_start_23e
    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget v0, v0, Lc5/e1;->e:I
    :try_end_242
    .catchall {:try_start_23e .. :try_end_242} :catchall_259

    const/4 v5, 0x1

    if-eq v0, v5, :cond_248

    :try_start_245
    invoke-virtual {v1, v10}, Lc5/m0;->X(I)V

    :cond_248
    const/4 v12, 0x0

    goto :goto_255

    :catchall_24a
    move-exception v0

    :goto_24b
    move-wide/from16 v22, v3

    move-wide/from16 v24, v13

    const/16 v18, 0x1

    move-object v13, v2

    move-object v2, v9

    goto/16 :goto_357

    :goto_255
    invoke-virtual {v1, v12, v12, v12, v5}, Lc5/m0;->C(ZZZZ)V
    :try_end_258
    .catchall {:try_start_245 .. :try_end_258} :catchall_24a

    goto :goto_25d

    :catchall_259
    move-exception v0

    const/4 v5, 0x1

    goto :goto_24b

    :cond_25c
    const/4 v5, 0x1

    :goto_25d
    if-nez v11, :cond_296

    :try_start_25f
    iget-object v2, v1, Lc5/m0;->r:Lc5/y0;
    :try_end_261
    .catchall {:try_start_25f .. :try_end_261} :catchall_28e

    move-wide v6, v3

    const/16 v18, 0x1

    :try_start_264
    iget-wide v4, v1, Lc5/m0;->K:J
    :try_end_266
    .catchall {:try_start_264 .. :try_end_266} :catchall_28a

    move-wide/from16 v22, v6

    :try_start_268
    invoke-virtual {v1}, Lc5/m0;->h()J

    move-result-wide v6
    :try_end_26c
    .catchall {:try_start_268 .. :try_end_26c} :catchall_286

    move-object/from16 v3, p1

    :try_start_26e
    invoke-virtual/range {v2 .. v7}, Lc5/y0;->o(Lc5/q1;JJ)Z

    move-result v0
    :try_end_272
    .catchall {:try_start_26e .. :try_end_272} :catchall_283

    move-object v7, v3

    if-nez v0, :cond_279

    const/4 v12, 0x0

    :try_start_276
    invoke-virtual {v1, v12}, Lc5/m0;->I(Z)V

    :cond_279
    move-object v2, v9

    goto/16 :goto_2dd

    :catchall_27c
    move-exception v0

    :goto_27d
    move-object v2, v9

    :goto_27e
    move-wide/from16 v24, v13

    move-object v13, v7

    goto/16 :goto_357

    :catchall_283
    move-exception v0

    move-object v7, v3

    goto :goto_27d

    :catchall_286
    move-exception v0

    :goto_287
    move-object/from16 v7, p1

    goto :goto_27d

    :catchall_28a
    move-exception v0

    move-wide/from16 v22, v6

    goto :goto_287

    :catchall_28e
    move-exception v0

    move-object/from16 v7, p1

    move-wide/from16 v22, v3

    const/16 v18, 0x1

    goto :goto_27d

    :cond_296
    move-object v7, v2

    move-wide/from16 v22, v3

    const/16 v18, 0x1

    invoke-virtual {v7}, Lc5/q1;->p()Z

    move-result v0

    if-nez v0, :cond_279

    iget-object v0, v1, Lc5/m0;->r:Lc5/y0;

    iget-object v0, v0, Lc5/y0;->h:Lc5/v0;

    :goto_2a5
    if-eqz v0, :cond_2c1

    iget-object v2, v0, Lc5/v0;->f:Lc5/w0;

    iget-object v2, v2, Lc5/w0;->a:Lg6/q$a;

    invoke-virtual {v2, v9}, Lg6/p;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2be

    iget-object v2, v1, Lc5/m0;->r:Lc5/y0;

    iget-object v3, v0, Lc5/v0;->f:Lc5/w0;

    invoke-virtual {v2, v7, v3}, Lc5/y0;->g(Lc5/q1;Lc5/w0;)Lc5/w0;

    move-result-object v2

    iput-object v2, v0, Lc5/v0;->f:Lc5/w0;

    invoke-virtual {v0}, Lc5/v0;->h()V

    :cond_2be
    iget-object v0, v0, Lc5/v0;->l:Lc5/v0;
    :try_end_2c0
    .catchall {:try_start_276 .. :try_end_2c0} :catchall_27c

    goto :goto_2a5

    :cond_2c1
    :try_start_2c1
    iget-object v0, v1, Lc5/m0;->r:Lc5/y0;

    iget-object v2, v0, Lc5/y0;->h:Lc5/v0;

    iget-object v0, v0, Lc5/y0;->i:Lc5/v0;
    :try_end_2c7
    .catchall {:try_start_2c1 .. :try_end_2c7} :catchall_2db

    if-eq v2, v0, :cond_2ce

    const/4 v5, 0x1

    :goto_2ca
    move-object v2, v9

    move-wide/from16 v3, v22

    goto :goto_2d0

    :cond_2ce
    const/4 v5, 0x0

    goto :goto_2ca

    :goto_2d0
    :try_start_2d0
    invoke-virtual/range {v1 .. v6}, Lc5/m0;->K(Lg6/q$a;JZZ)J

    move-result-wide v3
    :try_end_2d4
    .catchall {:try_start_2d0 .. :try_end_2d4} :catchall_2d7

    move-wide/from16 v22, v3

    goto :goto_2dd

    :catchall_2d7
    move-exception v0

    move-wide/from16 v22, v3

    goto :goto_27e

    :catchall_2db
    move-exception v0

    goto :goto_27d

    :goto_2dd
    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v4, v0, Lc5/e1;->a:Lc5/q1;

    iget-object v5, v0, Lc5/e1;->b:Lg6/q$a;

    iget-boolean v0, v8, Lc5/m0$e;->f:Z

    if-eqz v0, :cond_2ec

    move-object v3, v2

    move-object v2, v7

    move-wide/from16 v6, v22

    goto :goto_2f0

    :cond_2ec
    move-object v3, v2

    move-object v2, v7

    move-wide/from16 v6, v16

    :goto_2f0
    invoke-virtual/range {v1 .. v7}, Lc5/m0;->e0(Lc5/q1;Lg6/q$a;Lc5/q1;Lg6/q$a;J)V

    if-nez v11, :cond_300

    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-wide v4, v0, Lc5/e1;->c:J

    cmp-long v0, v13, v4

    if-eqz v0, :cond_2fe

    goto :goto_300

    :cond_2fe
    move-object v13, v2

    goto :goto_338

    :cond_300
    :goto_300
    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v4, v0, Lc5/e1;->b:Lg6/q$a;

    iget-object v4, v4, Lg6/p;->a:Ljava/lang/Object;

    iget-object v0, v0, Lc5/e1;->a:Lc5/q1;

    if-eqz v11, :cond_31e

    if-eqz p2, :cond_31e

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v5

    if-nez v5, :cond_31e

    iget-object v5, v1, Lc5/m0;->k:Lc5/q1$b;

    invoke-virtual {v0, v4, v5}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object v0

    iget-boolean v0, v0, Lc5/q1$b;->f:Z

    if-nez v0, :cond_31e

    const/4 v9, 0x1

    goto :goto_31f

    :cond_31e
    const/4 v9, 0x0

    :goto_31f
    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-wide v7, v0, Lc5/e1;->d:J

    invoke-virtual {v2, v4}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result v0

    const/4 v4, -0x1

    if-ne v0, v4, :cond_330

    :goto_32a
    move-wide v5, v13

    move-object v13, v2

    move-object v2, v3

    move-wide/from16 v3, v22

    goto :goto_332

    :cond_330
    const/4 v10, 0x3

    goto :goto_32a

    :goto_332
    invoke-virtual/range {v1 .. v10}, Lc5/m0;->p(Lg6/q$a;JJJZI)Lc5/e1;

    move-result-object v0

    iput-object v0, v1, Lc5/m0;->w:Lc5/e1;

    :goto_338
    invoke-virtual {v1}, Lc5/m0;->D()V

    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v1, v13, v0}, Lc5/m0;->F(Lc5/q1;Lc5/q1;)V

    iget-object v0, v1, Lc5/m0;->w:Lc5/e1;

    invoke-virtual {v0, v13}, Lc5/e1;->h(Lc5/q1;)Lc5/e1;

    move-result-object v0

    iput-object v0, v1, Lc5/m0;->w:Lc5/e1;

    invoke-virtual {v13}, Lc5/q1;->p()Z

    move-result v0

    if-nez v0, :cond_352

    iput-object v15, v1, Lc5/m0;->J:Lc5/m0$f;

    :cond_352
    const/4 v12, 0x0

    invoke-virtual {v1, v12}, Lc5/m0;->l(Z)V

    return-void

    :goto_357
    iget-object v3, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v4, v3, Lc5/e1;->a:Lc5/q1;

    iget-object v5, v3, Lc5/e1;->b:Lg6/q$a;

    iget-boolean v3, v8, Lc5/m0$e;->f:Z

    if-eqz v3, :cond_366

    move-wide/from16 v6, v22

    :goto_363
    move-object v3, v2

    move-object v2, v13

    goto :goto_369

    :cond_366
    move-wide/from16 v6, v16

    goto :goto_363

    :goto_369
    invoke-virtual/range {v1 .. v7}, Lc5/m0;->e0(Lc5/q1;Lg6/q$a;Lc5/q1;Lg6/q$a;J)V

    move-object v13, v2

    move-object v2, v3

    if-nez v11, :cond_378

    iget-object v3, v1, Lc5/m0;->w:Lc5/e1;

    iget-wide v3, v3, Lc5/e1;->c:J

    cmp-long v5, v24, v3

    if-eqz v5, :cond_3af

    :cond_378
    iget-object v3, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v4, v3, Lc5/e1;->b:Lg6/q$a;

    iget-object v4, v4, Lg6/p;->a:Ljava/lang/Object;

    iget-object v3, v3, Lc5/e1;->a:Lc5/q1;

    if-eqz v11, :cond_396

    if-eqz p2, :cond_396

    invoke-virtual {v3}, Lc5/q1;->p()Z

    move-result v5

    if-nez v5, :cond_396

    iget-object v5, v1, Lc5/m0;->k:Lc5/q1$b;

    invoke-virtual {v3, v4, v5}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object v3

    iget-boolean v3, v3, Lc5/q1$b;->f:Z

    if-nez v3, :cond_396

    const/4 v9, 0x1

    goto :goto_397

    :cond_396
    const/4 v9, 0x0

    :goto_397
    iget-object v3, v1, Lc5/m0;->w:Lc5/e1;

    iget-wide v7, v3, Lc5/e1;->d:J

    invoke-virtual {v13, v4}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_3a7

    :goto_3a2
    move-wide/from16 v3, v22

    move-wide/from16 v5, v24

    goto :goto_3a9

    :cond_3a7
    const/4 v10, 0x3

    goto :goto_3a2

    :goto_3a9
    invoke-virtual/range {v1 .. v10}, Lc5/m0;->p(Lg6/q$a;JJJZI)Lc5/e1;

    move-result-object v2

    iput-object v2, v1, Lc5/m0;->w:Lc5/e1;

    :cond_3af
    invoke-virtual {v1}, Lc5/m0;->D()V

    iget-object v2, v1, Lc5/m0;->w:Lc5/e1;

    iget-object v2, v2, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v1, v13, v2}, Lc5/m0;->F(Lc5/q1;Lc5/q1;)V

    iget-object v2, v1, Lc5/m0;->w:Lc5/e1;

    invoke-virtual {v2, v13}, Lc5/e1;->h(Lc5/q1;)Lc5/e1;

    move-result-object v2

    iput-object v2, v1, Lc5/m0;->w:Lc5/e1;

    invoke-virtual {v13}, Lc5/q1;->p()Z

    move-result v2

    if-nez v2, :cond_3c9

    iput-object v15, v1, Lc5/m0;->J:Lc5/m0$f;

    :cond_3c9
    const/4 v12, 0x0

    invoke-virtual {v1, v12}, Lc5/m0;->l(Z)V

    throw v0
.end method

.method public final n(Lg6/o;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-object v0, p0, Lc5/m0;->r:Lc5/y0;

    iget-object v1, v0, Lc5/y0;->j:Lc5/v0;

    if-eqz v1, :cond_91

    iget-object v2, v1, Lc5/v0;->a:Ljava/lang/Object;

    if-ne v2, p1, :cond_91

    iget-object p1, p0, Lc5/m0;->n:Lc5/k;

    invoke-virtual {p1}, Lc5/k;->getPlaybackParameters()Lc5/f1;

    move-result-object p1

    iget p1, p1, Lc5/f1;->a:F

    iget-object v2, p0, Lc5/m0;->w:Lc5/e1;

    iget-object v2, v2, Lc5/e1;->a:Lc5/q1;

    const/4 v3, 0x1

    iput-boolean v3, v1, Lc5/v0;->d:Z

    iget-object v3, v1, Lc5/v0;->a:Ljava/lang/Object;

    invoke-interface {v3}, Lg6/o;->q()Lcom/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v3

    iput-object v3, v1, Lc5/v0;->m:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    invoke-virtual {v1, p1, v2}, Lc5/v0;->g(FLc5/q1;)Lb7/i;

    move-result-object v2

    iget-object p1, v1, Lc5/v0;->f:Lc5/w0;

    iget-wide v3, p1, Lc5/w0;->b:J

    iget-wide v5, p1, Lc5/w0;->e:J

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p1, v5, v7

    if-eqz p1, :cond_41

    cmp-long p1, v3, v5

    if-ltz p1, :cond_41

    const-wide/16 v3, 0x1

    sub-long/2addr v5, v3

    const-wide/16 v3, 0x0

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    :cond_41
    iget-object p1, v1, Lc5/v0;->i:[Lc5/k1;

    array-length p1, p1

    new-array v6, p1, [Z

    const/4 v5, 0x0

    invoke-virtual/range {v1 .. v6}, Lc5/v0;->a(Lb7/i;JZ[Z)J

    move-result-wide v2

    iget-wide v4, v1, Lc5/v0;->o:J

    iget-object p1, v1, Lc5/v0;->f:Lc5/w0;

    iget-wide v6, p1, Lc5/w0;->b:J

    sub-long/2addr v6, v2

    add-long/2addr v6, v4

    iput-wide v6, v1, Lc5/v0;->o:J

    invoke-virtual {p1, v2, v3}, Lc5/w0;->b(J)Lc5/w0;

    move-result-object p1

    iput-object p1, v1, Lc5/v0;->f:Lc5/w0;

    iget-object p1, v1, Lc5/v0;->n:Lb7/i;

    iget-object v2, p0, Lc5/m0;->e:Lc5/j;

    iget-object p1, p1, Lb7/i;->c:[Lcom/google/android/exoplayer2/trackselection/b;

    iget-object v3, p0, Lc5/m0;->a:[Lc5/j1;

    invoke-virtual {v2, v3, p1}, Lc5/j;->b([Lc5/j1;[Lcom/google/android/exoplayer2/trackselection/b;)V

    iget-object p1, v0, Lc5/y0;->h:Lc5/v0;

    if-ne v1, p1, :cond_8c

    iget-object p1, v1, Lc5/v0;->f:Lc5/w0;

    iget-wide v4, p1, Lc5/w0;->b:J

    invoke-virtual {p0, v4, v5}, Lc5/m0;->E(J)V

    array-length p1, v3

    new-array p1, p1, [Z

    invoke-virtual {p0, p1}, Lc5/m0;->f([Z)V

    iget-object p1, p0, Lc5/m0;->w:Lc5/e1;

    iget-object v3, p1, Lc5/e1;->b:Lg6/q$a;

    iget-object v0, v1, Lc5/v0;->f:Lc5/w0;

    iget-wide v4, v0, Lc5/w0;->b:J

    iget-wide v6, p1, Lc5/e1;->c:J

    const/4 v10, 0x0

    const/4 v11, 0x5

    move-wide v8, v4

    move-object v2, p0

    invoke-virtual/range {v2 .. v11}, Lc5/m0;->p(Lg6/q$a;JJJZI)Lc5/e1;

    move-result-object p1

    iput-object p1, v2, Lc5/m0;->w:Lc5/e1;

    goto :goto_8d

    :cond_8c
    move-object v2, p0

    :goto_8d
    invoke-virtual {p0}, Lc5/m0;->t()V

    return-void

    :cond_91
    move-object v2, p0

    return-void
.end method

.method public final o(Lc5/f1;FZZ)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    if-eqz p3, :cond_12

    if-eqz p4, :cond_a

    iget-object p3, p0, Lc5/m0;->x:Lc5/m0$d;

    const/4 p4, 0x1

    invoke-virtual {p3, p4}, Lc5/m0$d;->a(I)V

    :cond_a
    iget-object p3, p0, Lc5/m0;->w:Lc5/e1;

    invoke-virtual {p3, p1}, Lc5/e1;->f(Lc5/f1;)Lc5/e1;

    move-result-object p3

    iput-object p3, p0, Lc5/m0;->w:Lc5/e1;

    :cond_12
    iget p3, p1, Lc5/f1;->a:F

    iget-object p4, p0, Lc5/m0;->r:Lc5/y0;

    iget-object p4, p4, Lc5/y0;->h:Lc5/v0;

    :goto_18
    const/4 v0, 0x0

    if-eqz p4, :cond_2f

    iget-object v1, p4, Lc5/v0;->n:Lb7/i;

    iget-object v1, v1, Lb7/i;->c:[Lcom/google/android/exoplayer2/trackselection/b;

    array-length v2, v1

    :goto_20
    if-ge v0, v2, :cond_2c

    aget-object v3, v1, v0

    if-eqz v3, :cond_29

    invoke-interface {v3, p3}, Lcom/google/android/exoplayer2/trackselection/b;->f(F)V

    :cond_29
    add-int/lit8 v0, v0, 0x1

    goto :goto_20

    :cond_2c
    iget-object p4, p4, Lc5/v0;->l:Lc5/v0;

    goto :goto_18

    :cond_2f
    iget-object p3, p0, Lc5/m0;->a:[Lc5/j1;

    array-length p4, p3

    :goto_32
    if-ge v0, p4, :cond_40

    aget-object v1, p3, v0

    if-eqz v1, :cond_3d

    iget v2, p1, Lc5/f1;->a:F

    invoke-interface {v1, p2, v2}, Lc5/j1;->setPlaybackSpeed(FF)V

    :cond_3d
    add-int/lit8 v0, v0, 0x1

    goto :goto_32

    :cond_40
    return-void
.end method

.method public final p(Lg6/q$a;JJJZI)Lc5/e1;
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-wide/from16 v5, p4

    move/from16 v1, p9

    iget-boolean v3, v0, Lc5/m0;->M:Z

    const/4 v7, 0x0

    if-nez v3, :cond_22

    iget-object v3, v0, Lc5/m0;->w:Lc5/e1;

    iget-wide v8, v3, Lc5/e1;->s:J

    cmp-long v3, p2, v8

    if-nez v3, :cond_22

    iget-object v3, v0, Lc5/m0;->w:Lc5/e1;

    iget-object v3, v3, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v2, v3}, Lg6/p;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_20

    goto :goto_22

    :cond_20
    const/4 v3, 0x0

    goto :goto_23

    :cond_22
    :goto_22
    const/4 v3, 0x1

    :goto_23
    iput-boolean v3, v0, Lc5/m0;->M:Z

    invoke-virtual {v0}, Lc5/m0;->D()V

    iget-object v3, v0, Lc5/m0;->w:Lc5/e1;

    iget-object v8, v3, Lc5/e1;->h:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v9, v3, Lc5/e1;->i:Lb7/i;

    iget-object v10, v3, Lc5/e1;->j:Ljava/util/List;

    iget-object v11, v0, Lc5/m0;->s:Lc5/b1;

    iget-boolean v11, v11, Lc5/b1;->j:Z

    if-eqz v11, :cond_93

    iget-object v3, v0, Lc5/m0;->r:Lc5/y0;

    iget-object v3, v3, Lc5/y0;->h:Lc5/v0;

    if-nez v3, :cond_3f

    sget-object v8, Lcom/google/android/exoplayer2/source/TrackGroupArray;->d:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    goto :goto_41

    :cond_3f
    iget-object v8, v3, Lc5/v0;->m:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    :goto_41
    if-nez v3, :cond_46

    iget-object v9, v0, Lc5/m0;->d:Lb7/i;

    goto :goto_48

    :cond_46
    iget-object v9, v3, Lc5/v0;->n:Lb7/i;

    :goto_48
    iget-object v10, v9, Lb7/i;->c:[Lcom/google/android/exoplayer2/trackselection/b;

    new-instance v11, Lq9/r$a;

    invoke-direct {v11}, Lq9/r$a;-><init>()V

    array-length v12, v10

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_52
    if-ge v13, v12, :cond_72

    aget-object v15, v10, v13

    if-eqz v15, :cond_6f

    invoke-interface {v15, v7}, Lb7/f;->b(I)Lcom/google/android/exoplayer2/Format;

    move-result-object v15

    iget-object v15, v15, Lcom/google/android/exoplayer2/Format;->j:Lcom/google/android/exoplayer2/metadata/Metadata;

    if-nez v15, :cond_6b

    new-instance v15, Lcom/google/android/exoplayer2/metadata/Metadata;

    new-array v4, v7, [Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    invoke-direct {v15, v4}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>([Lcom/google/android/exoplayer2/metadata/Metadata$Entry;)V

    invoke-virtual {v11, v15}, Lq9/r$a;->b(Ljava/lang/Object;)V

    goto :goto_6f

    :cond_6b
    invoke-virtual {v11, v15}, Lq9/r$a;->b(Ljava/lang/Object;)V

    const/4 v14, 0x1

    :cond_6f
    :goto_6f
    add-int/lit8 v13, v13, 0x1

    goto :goto_52

    :cond_72
    if-eqz v14, :cond_7a

    invoke-virtual {v11}, Lq9/r$a;->c()Lq9/l0;

    move-result-object v4

    :goto_78
    move-object v10, v4

    goto :goto_7f

    :cond_7a
    sget-object v4, Lq9/r;->b:Lq9/r$b;

    sget-object v4, Lq9/l0;->e:Lq9/l0;

    goto :goto_78

    :goto_7f
    if-eqz v3, :cond_8f

    iget-object v4, v3, Lc5/v0;->f:Lc5/w0;

    iget-wide v11, v4, Lc5/w0;->c:J

    cmp-long v13, v11, v5

    if-eqz v13, :cond_8f

    invoke-virtual {v4, v5, v6}, Lc5/w0;->a(J)Lc5/w0;

    move-result-object v4

    iput-object v4, v3, Lc5/v0;->f:Lc5/w0;

    :cond_8f
    :goto_8f
    move-object v11, v8

    move-object v12, v9

    move-object v13, v10

    goto :goto_a4

    :cond_93
    iget-object v3, v3, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v2, v3}, Lg6/p;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8f

    sget-object v8, Lcom/google/android/exoplayer2/source/TrackGroupArray;->d:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v9, v0, Lc5/m0;->d:Lb7/i;

    sget-object v3, Lq9/r;->b:Lq9/r$b;

    sget-object v10, Lq9/l0;->e:Lq9/l0;

    goto :goto_8f

    :goto_a4
    if-eqz p8, :cond_c1

    iget-object v3, v0, Lc5/m0;->x:Lc5/m0$d;

    iget-boolean v4, v3, Lc5/m0$d;->d:Z

    if-eqz v4, :cond_ba

    iget v4, v3, Lc5/m0$d;->e:I

    const/4 v8, 0x5

    if-eq v4, v8, :cond_ba

    if-ne v1, v8, :cond_b5

    const/4 v4, 0x1

    goto :goto_b6

    :cond_b5
    const/4 v4, 0x0

    :goto_b6
    invoke-static {v4}, Ld7/a;->b(Z)V

    goto :goto_c1

    :cond_ba
    const/4 v4, 0x1

    iput-boolean v4, v3, Lc5/m0$d;->a:Z

    iput-boolean v4, v3, Lc5/m0$d;->d:Z

    iput v1, v3, Lc5/m0$d;->e:I

    :cond_c1
    :goto_c1
    iget-object v1, v0, Lc5/m0;->w:Lc5/e1;

    iget-wide v3, v1, Lc5/e1;->q:J

    iget-object v7, v0, Lc5/m0;->r:Lc5/y0;

    iget-object v7, v7, Lc5/y0;->j:Lc5/v0;

    if-nez v7, :cond_d2

    const-wide/16 v9, 0x0

    :goto_cd
    move-wide/from16 v3, p2

    move-wide/from16 v7, p6

    goto :goto_e0

    :cond_d2
    iget-wide v14, v0, Lc5/m0;->K:J

    iget-wide v8, v7, Lc5/v0;->o:J

    sub-long/2addr v14, v8

    sub-long/2addr v3, v14

    const-wide/16 v7, 0x0

    invoke-static {v7, v8, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    move-wide v9, v8

    goto :goto_cd

    :goto_e0
    invoke-virtual/range {v1 .. v13}, Lc5/e1;->b(Lg6/q$a;JJJJLcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/i;Ljava/util/List;)Lc5/e1;

    move-result-object v1

    return-object v1
.end method

.method public final q()Z
    .registers 6

    iget-object v0, p0, Lc5/m0;->r:Lc5/y0;

    iget-object v0, v0, Lc5/y0;->j:Lc5/v0;

    if-nez v0, :cond_7

    goto :goto_1a

    :cond_7
    iget-boolean v1, v0, Lc5/v0;->d:Z

    if-nez v1, :cond_e

    const-wide/16 v0, 0x0

    goto :goto_14

    :cond_e
    iget-object v0, v0, Lc5/v0;->a:Ljava/lang/Object;

    invoke-interface {v0}, Lg6/b0;->i()J

    move-result-wide v0

    :goto_14
    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v4, v0, v2

    if-nez v4, :cond_1c

    :goto_1a
    const/4 v0, 0x0

    return v0

    :cond_1c
    const/4 v0, 0x1

    return v0
.end method

.method public final s()Z
    .registers 6

    iget-object v0, p0, Lc5/m0;->r:Lc5/y0;

    iget-object v0, v0, Lc5/y0;->h:Lc5/v0;

    iget-object v1, v0, Lc5/v0;->f:Lc5/w0;

    iget-wide v1, v1, Lc5/w0;->e:J

    iget-boolean v0, v0, Lc5/v0;->d:Z

    if-eqz v0, :cond_25

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v1, v3

    if-eqz v0, :cond_23

    iget-object v0, p0, Lc5/m0;->w:Lc5/e1;

    iget-wide v3, v0, Lc5/e1;->s:J

    cmp-long v0, v3, v1

    if-ltz v0, :cond_23

    invoke-virtual {p0}, Lc5/m0;->Y()Z

    move-result v0

    if-nez v0, :cond_25

    :cond_23
    const/4 v0, 0x1

    return v0

    :cond_25
    const/4 v0, 0x0

    return v0
.end method

.method public final t()V
    .registers 16

    iget-object v0, p0, Lc5/m0;->r:Lc5/y0;

    invoke-virtual {p0}, Lc5/m0;->q()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_c

    const/4 v1, 0x0

    goto/16 :goto_80

    :cond_c
    iget-object v1, v0, Lc5/y0;->j:Lc5/v0;

    iget-boolean v3, v1, Lc5/v0;->d:Z

    const-wide/16 v4, 0x0

    if-nez v3, :cond_16

    move-wide v6, v4

    goto :goto_1c

    :cond_16
    iget-object v1, v1, Lc5/v0;->a:Ljava/lang/Object;

    invoke-interface {v1}, Lg6/b0;->i()J

    move-result-wide v6

    :goto_1c
    iget-object v1, v0, Lc5/y0;->j:Lc5/v0;

    if-nez v1, :cond_21

    goto :goto_2b

    :cond_21
    iget-wide v8, p0, Lc5/m0;->K:J

    iget-wide v10, v1, Lc5/v0;->o:J

    sub-long/2addr v8, v10

    sub-long/2addr v6, v8

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    :goto_2b
    iget-object v1, p0, Lc5/m0;->e:Lc5/j;

    iget-object v3, p0, Lc5/m0;->n:Lc5/k;

    invoke-virtual {v3}, Lc5/k;->getPlaybackParameters()Lc5/f1;

    move-result-object v3

    iget v3, v3, Lc5/f1;->a:F

    iget-wide v6, v1, Lc5/j;->c:J

    iget-object v8, v1, Lc5/j;->a:Lc7/m;

    monitor-enter v8

    :try_start_3a
    iget v9, v8, Lc7/m;->f:I

    iget v10, v8, Lc7/m;->b:I
    :try_end_3e
    .catchall {:try_start_3a .. :try_end_3e} :catchall_9c

    mul-int v9, v9, v10

    monitor-exit v8

    iget v8, v1, Lc5/j;->h:I

    const/4 v10, 0x0

    if-lt v9, v8, :cond_48

    const/4 v8, 0x1

    goto :goto_49

    :cond_48
    const/4 v8, 0x0

    :goto_49
    iget-wide v11, v1, Lc5/j;->b:J

    const/high16 v9, 0x3f800000    # 1.0f

    cmpl-float v9, v3, v9

    if-lez v9, :cond_59

    invoke-static {v11, v12, v3}, Ld7/j0;->t(JF)J

    move-result-wide v11

    invoke-static {v11, v12, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v11

    :cond_59
    const-wide/32 v13, 0x7a120

    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    cmp-long v3, v4, v11

    if-gez v3, :cond_76

    xor-int/lit8 v3, v8, 0x1

    iput-boolean v3, v1, Lc5/j;->i:Z

    if-eqz v8, :cond_7e

    cmp-long v3, v4, v13

    if-gez v3, :cond_7e

    const-string v3, "DefaultLoadControl"

    const-string v4, "Target buffer size reached with less than 500ms of buffered media data."

    invoke-static {v3, v4}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7e

    :cond_76
    cmp-long v3, v4, v6

    if-gez v3, :cond_7c

    if-eqz v8, :cond_7e

    :cond_7c
    iput-boolean v10, v1, Lc5/j;->i:Z

    :cond_7e
    :goto_7e
    iget-boolean v1, v1, Lc5/j;->i:Z

    :goto_80
    iput-boolean v1, p0, Lc5/m0;->C:Z

    if-eqz v1, :cond_98

    iget-object v0, v0, Lc5/y0;->j:Lc5/v0;

    iget-wide v3, p0, Lc5/m0;->K:J

    iget-object v1, v0, Lc5/v0;->l:Lc5/v0;

    if-nez v1, :cond_8d

    const/4 v2, 0x1

    :cond_8d
    invoke-static {v2}, Ld7/a;->d(Z)V

    iget-wide v1, v0, Lc5/v0;->o:J

    sub-long/2addr v3, v1

    iget-object v0, v0, Lc5/v0;->a:Ljava/lang/Object;

    invoke-interface {v0, v3, v4}, Lg6/b0;->o(J)Z

    :cond_98
    invoke-virtual {p0}, Lc5/m0;->d0()V

    return-void

    :catchall_9c
    move-exception v0

    :try_start_9d
    monitor-exit v8
    :try_end_9e
    .catchall {:try_start_9d .. :try_end_9e} :catchall_9c

    throw v0
.end method

.method public final u()V
    .registers 6

    iget-object v0, p0, Lc5/m0;->x:Lc5/m0$d;

    iget-object v1, p0, Lc5/m0;->w:Lc5/e1;

    iget-boolean v2, v0, Lc5/m0$d;->a:Z

    iget-object v3, v0, Lc5/m0$d;->b:Lc5/e1;

    if-eq v3, v1, :cond_c

    const/4 v3, 0x1

    goto :goto_d

    :cond_c
    const/4 v3, 0x0

    :goto_d
    or-int/2addr v2, v3

    iput-boolean v2, v0, Lc5/m0$d;->a:Z

    iput-object v1, v0, Lc5/m0$d;->b:Lc5/e1;

    if-eqz v2, :cond_2e

    iget-object v1, p0, Lc5/m0;->q:Lc5/v;

    iget-object v1, v1, Lc5/v;->a:Ljava/lang/Object;

    check-cast v1, Lc5/i0;

    iget-object v2, v1, Lc5/i0;->f:Ld7/k;

    new-instance v3, Lc5/z;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v1, v0}, Lc5/z;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v2, v3}, Ld7/k;->i(Ljava/lang/Runnable;)Z

    new-instance v0, Lc5/m0$d;

    iget-object v1, p0, Lc5/m0;->w:Lc5/e1;

    invoke-direct {v0, v1}, Lc5/m0$d;-><init>(Lc5/e1;)V

    iput-object v0, p0, Lc5/m0;->x:Lc5/m0$d;

    :cond_2e
    return-void
.end method

.method public final v()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-object v0, p0, Lc5/m0;->s:Lc5/b1;

    invoke-virtual {v0}, Lc5/b1;->b()Lc5/q1;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lc5/m0;->m(Lc5/q1;Z)V

    return-void
.end method

.method public final w(Lc5/m0$b;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-object v0, p0, Lc5/m0;->x:Lc5/m0$d;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lc5/m0$d;->a(I)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, Lc5/m0;->s:Lc5/b1;

    iget-object v0, p1, Lc5/b1;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    if-ltz v0, :cond_15

    goto :goto_16

    :cond_15
    const/4 v1, 0x0

    :goto_16
    invoke-static {v1}, Ld7/a;->b(Z)V

    const/4 v0, 0x0

    iput-object v0, p1, Lc5/b1;->i:Lg6/c0;

    invoke-virtual {p1}, Lc5/b1;->b()Lc5/q1;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Lc5/m0;->m(Lc5/q1;Z)V

    return-void
.end method

.method public final x()V
    .registers 8

    iget-object v0, p0, Lc5/m0;->x:Lc5/m0$d;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lc5/m0$d;->a(I)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0, v0, v1}, Lc5/m0;->C(ZZZZ)V

    iget-object v2, p0, Lc5/m0;->e:Lc5/j;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lc5/j;->c(Z)V

    iget-object v2, p0, Lc5/m0;->w:Lc5/e1;

    iget-object v2, v2, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v2}, Lc5/q1;->p()Z

    move-result v2

    const/4 v3, 0x2

    if-eqz v2, :cond_1d

    const/4 v2, 0x4

    goto :goto_1e

    :cond_1d
    const/4 v2, 0x2

    :goto_1e
    invoke-virtual {p0, v2}, Lc5/m0;->X(I)V

    iget-object v2, p0, Lc5/m0;->f:Lc7/d;

    invoke-interface {v2}, Lc7/d;->a()Lc7/o;

    move-result-object v2

    iget-object v4, p0, Lc5/m0;->s:Lc5/b1;

    iget-object v5, v4, Lc5/b1;->a:Ljava/util/ArrayList;

    iget-boolean v6, v4, Lc5/b1;->j:Z

    xor-int/2addr v6, v1

    invoke-static {v6}, Ld7/a;->d(Z)V

    iput-object v2, v4, Lc5/b1;->k:Lc7/c0;

    :goto_33
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_4a

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc5/b1$c;

    invoke-virtual {v4, v2}, Lc5/b1;->e(Lc5/b1$c;)V

    iget-object v6, v4, Lc5/b1;->h:Ljava/util/HashSet;

    invoke-virtual {v6, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_33

    :cond_4a
    iput-boolean v1, v4, Lc5/b1;->j:Z

    iget-object v0, p0, Lc5/m0;->g:Ld7/k;

    invoke-interface {v0, v3}, Ld7/k;->k(I)Z

    return-void
.end method

.method public final declared-synchronized y()Z
    .registers 4

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lc5/m0;->y:Z

    if-nez v0, :cond_24

    iget-object v0, p0, Lc5/m0;->h:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_24

    :cond_e
    iget-object v0, p0, Lc5/m0;->g:Ld7/k;

    const/4 v1, 0x7

    invoke-interface {v0, v1}, Ld7/k;->k(I)Z

    new-instance v0, Lc5/j0;

    invoke-direct {v0, p0}, Lc5/j0;-><init>(Ljava/lang/Object;)V

    iget-wide v1, p0, Lc5/m0;->u:J

    invoke-virtual {p0, v0, v1, v2}, Lc5/m0;->g0(Lc5/j0;J)V

    iget-boolean v0, p0, Lc5/m0;->y:Z
    :try_end_20
    .catchall {:try_start_1 .. :try_end_20} :catchall_22

    monitor-exit p0

    return v0

    :catchall_22
    move-exception v0

    goto :goto_27

    :cond_24
    :goto_24
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    :goto_27
    :try_start_27
    monitor-exit p0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_22

    throw v0
.end method

.method public final z()V
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0, v1, v0}, Lc5/m0;->C(ZZZZ)V

    iget-object v0, p0, Lc5/m0;->e:Lc5/j;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lc5/j;->c(Z)V

    invoke-virtual {p0, v1}, Lc5/m0;->X(I)V

    iget-object v0, p0, Lc5/m0;->h:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    monitor-enter p0

    :try_start_14
    iput-boolean v1, p0, Lc5/m0;->y:Z

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p0

    return-void

    :catchall_1b
    move-exception v0

    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_14 .. :try_end_1d} :catchall_1b

    throw v0
.end method

###### Class c5.m0.a (c5.m0$a)
.class public final Lc5/m0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public final b:Lg6/c0;

.field public final c:I

.field public final d:J


# direct methods
.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Ljava/util/ArrayList;Lg6/c0;IJ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/m0$a;->a:Ljava/util/ArrayList;

    iput-object p2, p0, Lc5/m0$a;->b:Lg6/c0;

    iput p3, p0, Lc5/m0$a;->c:I

    iput-wide p4, p0, Lc5/m0$a;->d:J

    return-void
.end method

###### Class c5.m0.b (c5.m0$b)
.class public final Lc5/m0$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation

###### Class c5.m0.c (c5.m0$c)
.class public final Lc5/m0$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lc5/m0$c;",
        ">;"
    }
.end annotation


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .registers 2

    check-cast p1, Lc5/m0$c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    return p1
.end method

###### Class c5.m0.d (c5.m0$d)
.class public final Lc5/m0$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public a:Z

.field public b:Lc5/e1;

.field public c:I

.field public d:Z

.field public e:I

.field public f:Z

.field public g:I


# direct methods
.method public constructor <init>(Lc5/e1;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/m0$d;->b:Lc5/e1;

    return-void
.end method


# virtual methods
.method public final a(I)V
    .registers 4

    iget-boolean v0, p0, Lc5/m0$d;->a:Z

    if-lez p1, :cond_6

    const/4 v1, 0x1

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    or-int/2addr v0, v1

    iput-boolean v0, p0, Lc5/m0$d;->a:Z

    iget v0, p0, Lc5/m0$d;->c:I

    add-int/2addr v0, p1

    iput v0, p0, Lc5/m0$d;->c:I

    return-void
.end method

###### Class c5.m0.e (c5.m0$e)
.class public final Lc5/m0$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# instance fields
.field public final a:Lg6/q$a;

.field public final b:J

.field public final c:J

.field public final d:Z

.field public final e:Z

.field public final f:Z


# direct methods
.method public constructor <init>(Lg6/q$a;JJZZZ)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/m0$e;->a:Lg6/q$a;

    iput-wide p2, p0, Lc5/m0$e;->b:J

    iput-wide p4, p0, Lc5/m0$e;->c:J

    iput-boolean p6, p0, Lc5/m0$e;->d:Z

    iput-boolean p7, p0, Lc5/m0$e;->e:Z

    iput-boolean p8, p0, Lc5/m0$e;->f:Z

    return-void
.end method

###### Class c5.m0.f (c5.m0$f)
.class public final Lc5/m0$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "f"
.end annotation


# instance fields
.field public final a:Lc5/q1;

.field public final b:I

.field public final c:J


# direct methods
.method public constructor <init>(Lc5/q1;IJ)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/m0$f;->a:Lc5/q1;

    iput p2, p0, Lc5/m0$f;->b:I

    iput-wide p3, p0, Lc5/m0$f;->c:J

    return-void
.end method
