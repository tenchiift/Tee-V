###### Class c5.i0 (c5.i0)
.class public final Lc5/i0;
.super Lc5/e;

# interfaces
.implements Lc5/n;


# instance fields
.field public A:Lc5/m1;

.field public B:Lg6/c0;

.field public C:Lc5/g1$a;

.field public D:Lc5/u0;

.field public E:Lc5/e1;

.field public F:I

.field public G:J

.field public final b:Lb7/i;

.field public final c:Lc5/g1$a;

.field public final d:[Lc5/j1;

.field public final e:Lb7/h;

.field public final f:Ld7/k;

.field public final g:Lc5/v;

.field public final h:Lc5/m0;

.field public final i:Ld7/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld7/o<",
            "Lc5/g1$b;",
            ">;"
        }
    .end annotation
.end field

.field public final j:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lc5/n$a;",
            ">;"
        }
    .end annotation
.end field

.field public final k:Lc5/q1$b;

.field public final l:Ljava/util/ArrayList;

.field public final m:Z

.field public final n:Lg6/v;

.field public final o:Ld5/a;

.field public final p:Landroid/os/Looper;

.field public final q:Lc7/d;

.field public final r:J

.field public final s:J

.field public final t:Ld7/b;

.field public u:I

.field public v:Z

.field public w:I

.field public x:I

.field public y:Z

.field public z:I


# direct methods
.method public constructor <init>([Lc5/j1;Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;Lg6/g;Lc5/j;Lc7/o;Ld5/a;ZLc5/m1;JJLc5/i;JLd7/d0;Landroid/os/Looper;Lc5/n1;Lc5/g1$a;)V
    .registers 38
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "HandlerLeak"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v6, p5

    move-object/from16 v9, p6

    move-object/from16 v15, p16

    move-object/from16 v14, p17

    move-object/from16 v1, p18

    invoke-direct {v0}, Lc5/e;-><init>()V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Init "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " [ExoPlayerLib/2.15.1] ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Ld7/j0;->e:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ExoPlayerImpl"

    invoke-static {v4, v3}, Ld7/p;->d(Ljava/lang/String;Ljava/lang/String;)V

    array-length v3, v2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-lez v3, :cond_42

    const/4 v3, 0x1

    goto :goto_43

    :cond_42
    const/4 v3, 0x0

    :goto_43
    invoke-static {v3}, Ld7/a;->d(Z)V

    move-object v3, v2

    check-cast v3, [Lc5/j1;

    iput-object v3, v0, Lc5/i0;->d:[Lc5/j1;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v3, p2

    iput-object v3, v0, Lc5/i0;->e:Lb7/h;

    move-object/from16 v7, p3

    iput-object v7, v0, Lc5/i0;->n:Lg6/v;

    iput-object v6, v0, Lc5/i0;->q:Lc7/d;

    iput-object v9, v0, Lc5/i0;->o:Ld5/a;

    move/from16 v7, p7

    iput-boolean v7, v0, Lc5/i0;->m:Z

    move-object/from16 v10, p8

    iput-object v10, v0, Lc5/i0;->A:Lc5/m1;

    move-wide/from16 v7, p9

    iput-wide v7, v0, Lc5/i0;->r:J

    move-wide/from16 v7, p11

    iput-wide v7, v0, Lc5/i0;->s:J

    iput-object v14, v0, Lc5/i0;->p:Landroid/os/Looper;

    iput-object v15, v0, Lc5/i0;->t:Ld7/b;

    iput v5, v0, Lc5/i0;->u:I

    new-instance v7, Ld7/o;

    new-instance v8, Lc5/u;

    invoke-direct {v8, v1}, Lc5/u;-><init>(Ljava/lang/Object;)V

    invoke-direct {v7, v14, v15, v8}, Ld7/o;-><init>(Landroid/os/Looper;Ld7/b;Ld7/o$b;)V

    iput-object v7, v0, Lc5/i0;->i:Ld7/o;

    new-instance v7, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v7}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v7, v0, Lc5/i0;->j:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iput-object v7, v0, Lc5/i0;->l:Ljava/util/ArrayList;

    new-instance v7, Lg6/c0$a;

    invoke-direct {v7}, Lg6/c0$a;-><init>()V

    iput-object v7, v0, Lc5/i0;->B:Lg6/c0;

    new-instance v7, Lb7/i;

    array-length v8, v2

    new-array v8, v8, [Lc5/l1;

    array-length v11, v2

    new-array v11, v11, [Lcom/google/android/exoplayer2/trackselection/b;

    const/4 v12, 0x0

    invoke-direct {v7, v8, v11, v12}, Lb7/i;-><init>([Lc5/l1;[Lcom/google/android/exoplayer2/trackselection/b;Lcom/google/android/exoplayer2/trackselection/c$a;)V

    iput-object v7, v0, Lc5/i0;->b:Lb7/i;

    new-instance v8, Lc5/q1$b;

    invoke-direct {v8}, Lc5/q1$b;-><init>()V

    iput-object v8, v0, Lc5/i0;->k:Lc5/q1$b;

    new-instance v8, Landroid/util/SparseBooleanArray;

    invoke-direct {v8}, Landroid/util/SparseBooleanArray;-><init>()V

    const/16 v11, 0xa

    new-array v13, v11, [I

    fill-array-data v13, :array_1d4

    :goto_b2
    if-ge v5, v11, :cond_c5

    aget v11, v13, v5

    const/16 v17, 0x0

    xor-int/lit8 v17, v17, 0x1

    invoke-static/range {v17 .. v17}, Ld7/a;->d(Z)V

    invoke-virtual {v8, v11, v4}, Landroid/util/SparseBooleanArray;->append(IZ)V

    add-int/lit8 v5, v5, 0x1

    const/16 v11, 0xa

    goto :goto_b2

    :cond_c5
    move-object/from16 v5, p19

    iget-object v5, v5, Lc5/g1$a;->a:Ld7/i;

    const/4 v11, 0x0

    :goto_ca
    iget-object v13, v5, Ld7/i;->a:Landroid/util/SparseBooleanArray;

    invoke-virtual {v13}, Landroid/util/SparseBooleanArray;->size()I

    move-result v13

    if-ge v11, v13, :cond_e3

    invoke-virtual {v5, v11}, Ld7/i;->a(I)I

    move-result v13

    const/16 v17, 0x0

    xor-int/lit8 v17, v17, 0x1

    invoke-static/range {v17 .. v17}, Ld7/a;->d(Z)V

    invoke-virtual {v8, v13, v4}, Landroid/util/SparseBooleanArray;->append(IZ)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_ca

    :cond_e3
    new-instance v5, Lc5/g1$a;

    const/4 v11, 0x0

    xor-int/2addr v11, v4

    invoke-static {v11}, Ld7/a;->d(Z)V

    new-instance v11, Ld7/i;

    invoke-direct {v11, v8}, Ld7/i;-><init>(Landroid/util/SparseBooleanArray;)V

    invoke-direct {v5, v11}, Lc5/g1$a;-><init>(Ld7/i;)V

    iput-object v5, v0, Lc5/i0;->c:Lc5/g1$a;

    new-instance v5, Landroid/util/SparseBooleanArray;

    invoke-direct {v5}, Landroid/util/SparseBooleanArray;-><init>()V

    const/4 v8, 0x0

    :goto_fa
    iget-object v13, v11, Ld7/i;->a:Landroid/util/SparseBooleanArray;

    invoke-virtual {v13}, Landroid/util/SparseBooleanArray;->size()I

    move-result v13

    if-ge v8, v13, :cond_113

    invoke-virtual {v11, v8}, Ld7/i;->a(I)I

    move-result v13

    const/16 v17, 0x0

    xor-int/lit8 v17, v17, 0x1

    invoke-static/range {v17 .. v17}, Ld7/a;->d(Z)V

    invoke-virtual {v5, v13, v4}, Landroid/util/SparseBooleanArray;->append(IZ)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_fa

    :cond_113
    const/4 v8, 0x0

    xor-int/2addr v8, v4

    invoke-static {v8}, Ld7/a;->d(Z)V

    const/4 v8, 0x3

    invoke-virtual {v5, v8, v4}, Landroid/util/SparseBooleanArray;->append(IZ)V

    const/4 v8, 0x0

    xor-int/2addr v8, v4

    invoke-static {v8}, Ld7/a;->d(Z)V

    const/16 v8, 0x9

    invoke-virtual {v5, v8, v4}, Landroid/util/SparseBooleanArray;->append(IZ)V

    new-instance v8, Lc5/g1$a;

    const/4 v11, 0x0

    xor-int/2addr v11, v4

    invoke-static {v11}, Ld7/a;->d(Z)V

    new-instance v11, Ld7/i;

    invoke-direct {v11, v5}, Ld7/i;-><init>(Landroid/util/SparseBooleanArray;)V

    invoke-direct {v8, v11}, Lc5/g1$a;-><init>(Ld7/i;)V

    iput-object v8, v0, Lc5/i0;->C:Lc5/g1$a;

    sget-object v5, Lc5/u0;->s:Lc5/u0;

    iput-object v5, v0, Lc5/i0;->D:Lc5/u0;

    const/4 v5, -0x1

    iput v5, v0, Lc5/i0;->F:I

    invoke-virtual {v15, v14, v12}, Ld7/d0;->b(Landroid/os/Looper;Landroid/os/Handler$Callback;)Ld7/e0;

    move-result-object v5

    iput-object v5, v0, Lc5/i0;->f:Ld7/k;

    new-instance v5, Lc5/v;

    invoke-direct {v5, v0}, Lc5/v;-><init>(Ljava/lang/Object;)V

    iput-object v5, v0, Lc5/i0;->g:Lc5/v;

    invoke-static {v7}, Lc5/e1;->i(Lb7/i;)Lc5/e1;

    move-result-object v8

    iput-object v8, v0, Lc5/i0;->E:Lc5/e1;

    if-eqz v9, :cond_1be

    iget-object v8, v9, Ld5/a;->f:Lc5/e;

    if-eqz v8, :cond_165

    iget-object v8, v9, Ld5/a;->c:Ld5/a$a;

    iget-object v8, v8, Ld5/a$a;->b:Lq9/r;

    invoke-virtual {v8}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_162

    goto :goto_165

    :cond_162
    const/16 v16, 0x0

    goto :goto_167

    :cond_165
    :goto_165
    const/16 v16, 0x1

    :goto_167
    invoke-static/range {v16 .. v16}, Ld7/a;->d(Z)V

    iput-object v1, v9, Ld5/a;->f:Lc5/e;

    new-instance v8, Ld7/e0;

    new-instance v11, Landroid/os/Handler;

    invoke-direct {v11, v14, v12}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    invoke-direct {v8, v11}, Ld7/e0;-><init>(Landroid/os/Handler;)V

    iput-object v8, v9, Ld5/a;->g:Ld7/k;

    iget-object v8, v9, Ld5/a;->e:Ld7/o;

    new-instance v11, Lc5/y;

    invoke-direct {v11, v9, v1}, Lc5/y;-><init>(Ld5/a;Lc5/e;)V

    new-instance v1, Ld7/o;

    iget-object v12, v8, Ld7/o;->d:Ljava/util/concurrent/CopyOnWriteArraySet;

    iget-object v8, v8, Ld7/o;->a:Ld7/b;

    invoke-direct {v1, v12, v14, v8, v11}, Ld7/o;-><init>(Ljava/util/concurrent/CopyOnWriteArraySet;Landroid/os/Looper;Ld7/b;Ld7/o$b;)V

    iput-object v1, v9, Ld5/a;->e:Ld7/o;

    invoke-virtual {v0, v9}, Lc5/i0;->T(Lc5/g1$b;)V

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v14}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v8, v6, Lc7/o;->b:Lc7/d$a$a;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v8, v8, Lc7/d$a$a;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v8}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_1a0
    :goto_1a0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_1b6

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lc7/d$a$a$a;

    iget-object v13, v12, Lc7/d$a$a$a;->b:Lc7/d$a;

    if-ne v13, v9, :cond_1a0

    iput-boolean v4, v12, Lc7/d$a$a$a;->c:Z

    invoke-virtual {v8, v12}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_1a0

    :cond_1b6
    new-instance v4, Lc7/d$a$a$a;

    invoke-direct {v4, v1, v9}, Lc7/d$a$a$a;-><init>(Landroid/os/Handler;Lc7/d$a;)V

    invoke-virtual {v8, v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :cond_1be
    new-instance v1, Lc5/m0;

    move-object v4, v7

    iget v7, v0, Lc5/i0;->u:I

    iget-boolean v8, v0, Lc5/i0;->v:Z

    move-object/from16 v11, p13

    move-wide/from16 v12, p14

    move-object/from16 v16, v5

    move-object/from16 v5, p4

    invoke-direct/range {v1 .. v16}, Lc5/m0;-><init>([Lc5/j1;Lb7/h;Lb7/i;Lc5/j;Lc7/d;IZLd5/a;Lc5/m1;Lc5/s0;JLandroid/os/Looper;Ld7/b;Lc5/v;)V

    iput-object v1, v0, Lc5/i0;->h:Lc5/m0;

    return-void

    nop

    :array_1d4
    .array-data 4
        0x1
        0x2
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x13
    .end array-data
.end method

.method public static Y(Lc5/e1;)J
    .registers 8

    new-instance v0, Lc5/q1$c;

    invoke-direct {v0}, Lc5/q1$c;-><init>()V

    new-instance v1, Lc5/q1$b;

    invoke-direct {v1}, Lc5/q1$b;-><init>()V

    iget-object v2, p0, Lc5/e1;->a:Lc5/q1;

    iget-object v3, p0, Lc5/e1;->b:Lg6/q$a;

    iget-object v3, v3, Lg6/p;->a:Ljava/lang/Object;

    invoke-virtual {v2, v3, v1}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    iget-wide v2, p0, Lc5/e1;->c:J

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v6, v2, v4

    if-nez v6, :cond_2b

    iget-object p0, p0, Lc5/e1;->a:Lc5/q1;

    iget v1, v1, Lc5/q1$b;->c:I

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v1, v0, v2, v3}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object p0

    iget-wide v0, p0, Lc5/q1$c;->m:J

    return-wide v0

    :cond_2b
    iget-wide v0, v1, Lc5/q1$b;->e:J

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public static Z(Lc5/e1;)Z
    .registers 3

    iget v0, p0, Lc5/e1;->e:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_f

    iget-boolean v0, p0, Lc5/e1;->l:Z

    if-eqz v0, :cond_f

    iget p0, p0, Lc5/e1;->m:I

    if-nez p0, :cond_f

    const/4 p0, 0x1

    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final A()Lc5/g1$a;
    .registers 2

    iget-object v0, p0, Lc5/i0;->C:Lc5/g1$a;

    return-object v0
.end method

.method public final B()Z
    .registers 2

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-boolean v0, v0, Lc5/e1;->l:Z

    return v0
.end method

.method public final C(Z)V
    .registers 5

    iget-boolean v0, p0, Lc5/i0;->v:Z

    if-eq v0, p1, :cond_26

    iput-boolean p1, p0, Lc5/i0;->v:Z

    iget-object v0, p0, Lc5/i0;->h:Lc5/m0;

    iget-object v0, v0, Lc5/m0;->g:Ld7/k;

    const/16 v1, 0xc

    const/4 v2, 0x0

    invoke-interface {v0, v1, p1, v2}, Ld7/k;->e(III)Ld7/e0$a;

    move-result-object v0

    invoke-virtual {v0}, Ld7/e0$a;->b()V

    new-instance v0, Lc5/a0;

    invoke-direct {v0, p1}, Lc5/a0;-><init>(Z)V

    iget-object p1, p0, Lc5/i0;->i:Ld7/o;

    const/16 v1, 0xa

    invoke-virtual {p1, v1, v0}, Ld7/o;->b(ILd7/o$a;)V

    invoke-virtual {p0}, Lc5/i0;->e0()V

    invoke-virtual {p1}, Ld7/o;->a()V

    :cond_26
    return-void
.end method

.method public final D(Z)V
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lc5/i0;->d0(ZLc5/m;)V

    return-void
.end method

.method public final E()V
    .registers 1

    return-void
.end method

.method public final F()I
    .registers 3

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    return v0

    :cond_c
    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v1, v0, Lc5/e1;->a:Lc5/q1;

    iget-object v0, v0, Lc5/e1;->b:Lg6/q$a;

    iget-object v0, v0, Lg6/p;->a:Ljava/lang/Object;

    invoke-virtual {v1, v0}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final G()Le7/q;
    .registers 2

    sget-object v0, Le7/q;->e:Le7/q;

    return-object v0
.end method

.method public final H()I
    .registers 2

    invoke-virtual {p0}, Lc5/i0;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->b:Lg6/q$a;

    iget v0, v0, Lg6/p;->c:I

    return v0

    :cond_d
    const/4 v0, -0x1

    return v0
.end method

.method public final I()J
    .registers 3

    iget-wide v0, p0, Lc5/i0;->s:J

    return-wide v0
.end method

.method public final J()J
    .registers 8

    invoke-virtual {p0}, Lc5/i0;->a()Z

    move-result v0

    if-eqz v0, :cond_45

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v1, v0, Lc5/e1;->a:Lc5/q1;

    iget-object v0, v0, Lc5/e1;->b:Lg6/q$a;

    iget-object v0, v0, Lg6/p;->a:Ljava/lang/Object;

    iget-object v2, p0, Lc5/i0;->k:Lc5/q1$b;

    invoke-virtual {v1, v0, v2}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-wide v3, v0, Lc5/e1;->c:J

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v3, v5

    if-nez v1, :cond_35

    iget-object v0, v0, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {p0}, Lc5/i0;->h()I

    move-result v1

    iget-object v2, p0, Lc5/e;->a:Lc5/q1$c;

    const-wide/16 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object v0

    iget-wide v0, v0, Lc5/q1$c;->m:J

    invoke-static {v0, v1}, Lc5/f;->c(J)J

    move-result-wide v0

    return-wide v0

    :cond_35
    iget-wide v0, v2, Lc5/q1$b;->e:J

    invoke-static {v0, v1}, Lc5/f;->c(J)J

    move-result-wide v0

    iget-object v2, p0, Lc5/i0;->E:Lc5/e1;

    iget-wide v2, v2, Lc5/e1;->c:J

    invoke-static {v2, v3}, Lc5/f;->c(J)J

    move-result-wide v2

    add-long/2addr v2, v0

    return-wide v2

    :cond_45
    invoke-virtual {p0}, Lc5/i0;->getCurrentPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public final K()J
    .registers 3

    invoke-virtual {p0}, Lc5/i0;->a()Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v1, v0, Lc5/e1;->k:Lg6/q$a;

    iget-object v0, v0, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v1, v0}, Lg6/p;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-wide v0, v0, Lc5/e1;->q:J

    invoke-static {v0, v1}, Lc5/f;->c(J)J

    move-result-wide v0

    return-wide v0

    :cond_1b
    invoke-virtual {p0}, Lc5/i0;->getDuration()J

    move-result-wide v0

    return-wide v0

    :cond_20
    invoke-virtual {p0}, Lc5/i0;->M()J

    move-result-wide v0

    return-wide v0
.end method

.method public final L()Z
    .registers 2

    iget-boolean v0, p0, Lc5/i0;->v:Z

    return v0
.end method

.method public final M()J
    .registers 9

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-wide v0, p0, Lc5/i0;->G:J

    return-wide v0

    :cond_d
    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v1, v0, Lc5/e1;->k:Lg6/q$a;

    iget-wide v1, v1, Lg6/p;->d:J

    iget-object v3, v0, Lc5/e1;->b:Lg6/q$a;

    iget-wide v3, v3, Lg6/p;->d:J

    const-wide/16 v5, 0x0

    cmp-long v7, v1, v3

    if-eqz v7, :cond_30

    iget-object v0, v0, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {p0}, Lc5/i0;->h()I

    move-result v1

    iget-object v2, p0, Lc5/e;->a:Lc5/q1$c;

    invoke-virtual {v0, v1, v2, v5, v6}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object v0

    iget-wide v0, v0, Lc5/q1$c;->n:J

    invoke-static {v0, v1}, Lc5/f;->c(J)J

    move-result-wide v0

    return-wide v0

    :cond_30
    iget-wide v0, v0, Lc5/e1;->q:J

    iget-object v2, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v2, v2, Lc5/e1;->k:Lg6/q$a;

    invoke-virtual {v2}, Lg6/p;->a()Z

    move-result v2

    if-eqz v2, :cond_5a

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v1, v0, Lc5/e1;->a:Lc5/q1;

    iget-object v0, v0, Lc5/e1;->k:Lg6/q$a;

    iget-object v0, v0, Lg6/p;->a:Ljava/lang/Object;

    iget-object v2, p0, Lc5/i0;->k:Lc5/q1$b;

    invoke-virtual {v1, v0, v2}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object v0

    iget-object v1, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v1, v1, Lc5/e1;->k:Lg6/q$a;

    iget v1, v1, Lg6/p;->b:I

    iget-object v0, v0, Lc5/q1$b;->g:Lh6/a;

    invoke-virtual {v0, v1}, Lh6/a;->a(I)Lh6/a$a;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_5b

    :cond_5a
    move-wide v5, v0

    :goto_5b
    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v1, v0, Lc5/e1;->a:Lc5/q1;

    iget-object v0, v0, Lc5/e1;->k:Lg6/q$a;

    iget-object v0, v0, Lg6/p;->a:Ljava/lang/Object;

    iget-object v2, p0, Lc5/i0;->k:Lc5/q1$b;

    invoke-virtual {v1, v0, v2}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    iget-wide v0, v2, Lc5/q1$b;->e:J

    add-long/2addr v5, v0

    invoke-static {v5, v6}, Lc5/f;->c(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public final P()Lc5/u0;
    .registers 2

    iget-object v0, p0, Lc5/i0;->D:Lc5/u0;

    return-object v0
.end method

.method public final Q()J
    .registers 3

    iget-wide v0, p0, Lc5/i0;->r:J

    return-wide v0
.end method

.method public final T(Lc5/g1$b;)V
    .registers 4

    iget-object v0, p0, Lc5/i0;->i:Ld7/o;

    iget-boolean v1, v0, Ld7/o;->g:Z

    if-eqz v1, :cond_7

    return-void

    :cond_7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, Ld7/o;->d:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v1, Ld7/o$c;

    invoke-direct {v1, p1}, Ld7/o$c;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final U(Lc5/h1$b;)Lc5/h1;
    .registers 9

    new-instance v0, Lc5/h1;

    iget-object v1, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v3, v1, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {p0}, Lc5/i0;->h()I

    move-result v4

    iget-object v1, p0, Lc5/i0;->h:Lc5/m0;

    iget-object v6, v1, Lc5/m0;->i:Landroid/os/Looper;

    iget-object v1, p0, Lc5/i0;->h:Lc5/m0;

    iget-object v5, p0, Lc5/i0;->t:Ld7/b;

    move-object v2, p1

    invoke-direct/range {v0 .. v6}, Lc5/h1;-><init>(Lc5/h1$a;Lc5/h1$b;Lc5/q1;ILd7/b;Landroid/os/Looper;)V

    return-object v0
.end method

.method public final V(Lc5/e1;)J
    .registers 6

    iget-object v0, p1, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-wide v0, p0, Lc5/i0;->G:J

    invoke-static {v0, v1}, Lc5/f;->b(J)J

    move-result-wide v0

    return-wide v0

    :cond_f
    iget-object v0, p1, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v0}, Lg6/p;->a()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-wide v0, p1, Lc5/e1;->s:J

    return-wide v0

    :cond_1a
    iget-object v0, p1, Lc5/e1;->a:Lc5/q1;

    iget-object v1, p1, Lc5/e1;->b:Lg6/q$a;

    iget-wide v2, p1, Lc5/e1;->s:J

    iget-object p1, v1, Lg6/p;->a:Ljava/lang/Object;

    iget-object v1, p0, Lc5/i0;->k:Lc5/q1$b;

    invoke-virtual {v0, p1, v1}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    iget-wide v0, v1, Lc5/q1$b;->e:J

    add-long/2addr v2, v0

    return-wide v2
.end method

.method public final W()I
    .registers 4

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v0

    if-eqz v0, :cond_d

    iget v0, p0, Lc5/i0;->F:I

    return v0

    :cond_d
    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v1, v0, Lc5/e1;->a:Lc5/q1;

    iget-object v0, v0, Lc5/e1;->b:Lg6/q$a;

    iget-object v0, v0, Lg6/p;->a:Ljava/lang/Object;

    iget-object v2, p0, Lc5/i0;->k:Lc5/q1$b;

    invoke-virtual {v1, v0, v2}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object v0

    iget v0, v0, Lc5/q1$b;->c:I

    return v0
.end method

.method public final X(Lc5/q1;IJ)Landroid/util/Pair;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc5/q1;",
            "IJ)",
            "Landroid/util/Pair<",
            "Ljava/lang/Object;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    invoke-virtual {p1}, Lc5/q1;->p()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_18

    iput p2, p0, Lc5/i0;->F:I

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, p3, p1

    if-nez v0, :cond_14

    move-wide p3, v1

    :cond_14
    iput-wide p3, p0, Lc5/i0;->G:J

    const/4 p1, 0x0

    return-object p1

    :cond_18
    const/4 v0, -0x1

    if-eq p2, v0, :cond_24

    invoke-virtual {p1}, Lc5/q1;->o()I

    move-result v0

    if-lt p2, v0, :cond_22

    goto :goto_24

    :cond_22
    :goto_22
    move v3, p2

    goto :goto_37

    :cond_24
    :goto_24
    iget-boolean p2, p0, Lc5/i0;->v:Z

    invoke-virtual {p1, p2}, Lc5/q1;->a(Z)I

    move-result p2

    iget-object p3, p0, Lc5/e;->a:Lc5/q1$c;

    invoke-virtual {p1, p2, p3, v1, v2}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object p3

    iget-wide p3, p3, Lc5/q1$c;->m:J

    invoke-static {p3, p4}, Lc5/f;->c(J)J

    move-result-wide p3

    goto :goto_22

    :goto_37
    iget-object v2, p0, Lc5/i0;->k:Lc5/q1$b;

    invoke-static {p3, p4}, Lc5/f;->b(J)J

    move-result-wide v4

    iget-object v1, p0, Lc5/e;->a:Lc5/q1$c;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Lc5/q1;->i(Lc5/q1$c;Lc5/q1$b;IJ)Landroid/util/Pair;

    move-result-object p1

    return-object p1
.end method

.method public final a()Z
    .registers 2

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v0}, Lg6/p;->a()Z

    move-result v0

    return v0
.end method

.method public final a0(Lc5/e1;Lc5/q1;Landroid/util/Pair;)Lc5/e1;
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc5/e1;",
            "Lc5/q1;",
            "Landroid/util/Pair<",
            "Ljava/lang/Object;",
            "Ljava/lang/Long;",
            ">;)",
            "Lc5/e1;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-virtual {v1}, Lc5/q1;->p()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v3, :cond_13

    if-eqz v2, :cond_11

    goto :goto_13

    :cond_11
    const/4 v3, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v3, 0x1

    :goto_14
    invoke-static {v3}, Ld7/a;->b(Z)V

    move-object/from16 v3, p1

    iget-object v6, v3, Lc5/e1;->a:Lc5/q1;

    invoke-virtual/range {p1 .. p2}, Lc5/e1;->h(Lc5/q1;)Lc5/e1;

    move-result-object v7

    invoke-virtual {v1}, Lc5/q1;->p()Z

    move-result v3

    if-eqz v3, :cond_48

    sget-object v8, Lc5/e1;->t:Lg6/q$a;

    iget-wide v1, v0, Lc5/i0;->G:J

    invoke-static {v1, v2}, Lc5/f;->b(J)J

    move-result-wide v9

    sget-object v17, Lcom/google/android/exoplayer2/source/TrackGroupArray;->d:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v1, v0, Lc5/i0;->b:Lb7/i;

    sget-object v2, Lq9/r;->b:Lq9/r$b;

    sget-object v19, Lq9/l0;->e:Lq9/l0;

    const-wide/16 v15, 0x0

    move-wide v11, v9

    move-wide v13, v9

    move-object/from16 v18, v1

    invoke-virtual/range {v7 .. v19}, Lc5/e1;->b(Lg6/q$a;JJJJLcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/i;Ljava/util/List;)Lc5/e1;

    move-result-object v1

    invoke-virtual {v1, v8}, Lc5/e1;->a(Lg6/q$a;)Lc5/e1;

    move-result-object v1

    iget-wide v2, v1, Lc5/e1;->s:J

    iput-wide v2, v1, Lc5/e1;->q:J

    return-object v1

    :cond_48
    iget-object v3, v7, Lc5/e1;->b:Lg6/q$a;

    iget-object v3, v3, Lg6/p;->a:Ljava/lang/Object;

    sget v8, Ld7/j0;->a:I

    iget-object v8, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v3, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_5e

    new-instance v9, Lg6/q$a;

    iget-object v10, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-direct {v9, v10}, Lg6/q$a;-><init>(Ljava/lang/Object;)V

    goto :goto_60

    :cond_5e
    iget-object v9, v7, Lc5/e1;->b:Lg6/q$a;

    :goto_60
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    invoke-virtual {v0}, Lc5/i0;->J()J

    move-result-wide v12

    invoke-static {v12, v13}, Lc5/f;->b(J)J

    move-result-wide v12

    invoke-virtual {v6}, Lc5/q1;->p()Z

    move-result v2

    if-nez v2, :cond_7f

    iget-object v2, v0, Lc5/i0;->k:Lc5/q1$b;

    invoke-virtual {v6, v3, v2}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object v2

    iget-wide v2, v2, Lc5/q1$b;->e:J

    sub-long/2addr v12, v2

    :cond_7f
    if-eqz v8, :cond_85

    cmp-long v2, v10, v12

    if-gez v2, :cond_8a

    :cond_85
    move v1, v8

    move-object v8, v9

    move-wide v9, v10

    goto/16 :goto_124

    :cond_8a
    if-nez v2, :cond_ec

    iget-object v2, v7, Lc5/e1;->k:Lg6/q$a;

    iget-object v2, v2, Lg6/p;->a:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_ad

    iget-object v3, v0, Lc5/i0;->k:Lc5/q1$b;

    invoke-virtual {v1, v2, v3, v4}, Lc5/q1;->f(ILc5/q1$b;Z)Lc5/q1$b;

    move-result-object v2

    iget v2, v2, Lc5/q1$b;->c:I

    iget-object v3, v9, Lg6/p;->a:Ljava/lang/Object;

    iget-object v4, v0, Lc5/i0;->k:Lc5/q1$b;

    invoke-virtual {v1, v3, v4}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object v3

    iget v3, v3, Lc5/q1$b;->c:I

    if-eq v2, v3, :cond_ac

    goto :goto_ad

    :cond_ac
    return-object v7

    :cond_ad
    :goto_ad
    iget-object v2, v9, Lg6/p;->a:Ljava/lang/Object;

    iget-object v3, v0, Lc5/i0;->k:Lc5/q1$b;

    invoke-virtual {v1, v2, v3}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    invoke-virtual {v9}, Lg6/p;->a()Z

    move-result v1

    if-eqz v1, :cond_c6

    iget-object v1, v0, Lc5/i0;->k:Lc5/q1$b;

    iget v2, v9, Lg6/p;->b:I

    iget v3, v9, Lg6/p;->c:I

    invoke-virtual {v1, v2, v3}, Lc5/q1$b;->a(II)J

    move-result-wide v1

    :goto_c4
    move-object v8, v9

    goto :goto_cb

    :cond_c6
    iget-object v1, v0, Lc5/i0;->k:Lc5/q1$b;

    iget-wide v1, v1, Lc5/q1$b;->d:J

    goto :goto_c4

    :goto_cb
    iget-wide v9, v7, Lc5/e1;->s:J

    iget-wide v11, v7, Lc5/e1;->s:J

    iget-wide v13, v7, Lc5/e1;->d:J

    iget-wide v3, v7, Lc5/e1;->s:J

    sub-long v15, v1, v3

    iget-object v3, v7, Lc5/e1;->h:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v4, v7, Lc5/e1;->i:Lb7/i;

    iget-object v5, v7, Lc5/e1;->j:Ljava/util/List;

    move-object/from16 v17, v3

    move-object/from16 v18, v4

    move-object/from16 v19, v5

    invoke-virtual/range {v7 .. v19}, Lc5/e1;->b(Lg6/q$a;JJJJLcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/i;Ljava/util/List;)Lc5/e1;

    move-result-object v3

    invoke-virtual {v3, v8}, Lc5/e1;->a(Lg6/q$a;)Lc5/e1;

    move-result-object v3

    iput-wide v1, v3, Lc5/e1;->q:J

    return-object v3

    :cond_ec
    move-object v8, v9

    invoke-virtual {v8}, Lg6/p;->a()Z

    move-result v1

    xor-int/2addr v1, v5

    invoke-static {v1}, Ld7/a;->d(Z)V

    iget-wide v1, v7, Lc5/e1;->r:J

    sub-long v3, v10, v12

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v15

    iget-wide v1, v7, Lc5/e1;->q:J

    iget-object v3, v7, Lc5/e1;->k:Lg6/q$a;

    iget-object v4, v7, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v3, v4}, Lg6/p;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10e

    add-long v1, v10, v15

    :cond_10e
    iget-object v3, v7, Lc5/e1;->h:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v4, v7, Lc5/e1;->i:Lb7/i;

    iget-object v5, v7, Lc5/e1;->j:Ljava/util/List;

    move-wide v9, v10

    move-wide v11, v9

    move-wide v13, v9

    move-object/from16 v17, v3

    move-object/from16 v18, v4

    move-object/from16 v19, v5

    invoke-virtual/range {v7 .. v19}, Lc5/e1;->b(Lg6/q$a;JJJJLcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/i;Ljava/util/List;)Lc5/e1;

    move-result-object v3

    iput-wide v1, v3, Lc5/e1;->q:J

    return-object v3

    :goto_124
    invoke-virtual {v8}, Lg6/p;->a()Z

    move-result v2

    xor-int/2addr v2, v5

    invoke-static {v2}, Ld7/a;->d(Z)V

    if-nez v1, :cond_133

    sget-object v2, Lcom/google/android/exoplayer2/source/TrackGroupArray;->d:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    :goto_130
    move-object/from16 v17, v2

    goto :goto_136

    :cond_133
    iget-object v2, v7, Lc5/e1;->h:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    goto :goto_130

    :goto_136
    if-nez v1, :cond_13d

    iget-object v2, v0, Lc5/i0;->b:Lb7/i;

    :goto_13a
    move-object/from16 v18, v2

    goto :goto_140

    :cond_13d
    iget-object v2, v7, Lc5/e1;->i:Lb7/i;

    goto :goto_13a

    :goto_140
    if-nez v1, :cond_149

    sget-object v1, Lq9/r;->b:Lq9/r$b;

    sget-object v1, Lq9/l0;->e:Lq9/l0;

    :goto_146
    move-object/from16 v19, v1

    goto :goto_14c

    :cond_149
    iget-object v1, v7, Lc5/e1;->j:Ljava/util/List;

    goto :goto_146

    :goto_14c
    const-wide/16 v15, 0x0

    move-wide v11, v9

    move-wide v13, v9

    invoke-virtual/range {v7 .. v19}, Lc5/e1;->b(Lg6/q$a;JJJJLcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/i;Ljava/util/List;)Lc5/e1;

    move-result-object v1

    invoke-virtual {v1, v8}, Lc5/e1;->a(Lg6/q$a;)Lc5/e1;

    move-result-object v1

    iput-wide v9, v1, Lc5/e1;->q:J

    return-object v1
.end method

.method public final b()J
    .registers 3

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-wide v0, v0, Lc5/e1;->r:J

    invoke-static {v0, v1}, Lc5/f;->c(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public final b0(Ljava/util/List;IJZ)V
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lg6/q;",
            ">;IJZ)V"
        }
    .end annotation

    move/from16 v1, p2

    invoke-virtual {p0}, Lc5/i0;->W()I

    move-result v2

    invoke-virtual {p0}, Lc5/i0;->getCurrentPosition()J

    move-result-wide v3

    iget v5, p0, Lc5/i0;->w:I

    const/4 v6, 0x1

    add-int/2addr v5, v6

    iput v5, p0, Lc5/i0;->w:I

    iget-object v5, p0, Lc5/i0;->l:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_2e

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v7

    add-int/lit8 v8, v7, -0x1

    :goto_1e
    if-ltz v8, :cond_26

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v8, v8, -0x1

    goto :goto_1e

    :cond_26
    iget-object v8, p0, Lc5/i0;->B:Lg6/c0;

    invoke-interface {v8, v7}, Lg6/c0;->a(I)Lg6/c0$a;

    move-result-object v7

    iput-object v7, p0, Lc5/i0;->B:Lg6/c0;

    :cond_2e
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_35
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v10

    if-ge v8, v10, :cond_5c

    new-instance v10, Lc5/b1$c;

    invoke-interface {p1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lg6/q;

    iget-boolean v13, p0, Lc5/i0;->m:Z

    invoke-direct {v10, v12, v13}, Lc5/b1$c;-><init>(Lg6/q;Z)V

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v12, Lc5/i0$a;

    iget-object v13, v10, Lc5/b1$c;->a:Lg6/m;

    iget-object v13, v13, Lg6/m;->n:Lg6/m$a;

    iget-object v10, v10, Lc5/b1$c;->b:Ljava/lang/Object;

    invoke-direct {v12, v10, v13}, Lc5/i0$a;-><init>(Ljava/lang/Object;Lc5/q1;)V

    invoke-virtual {v5, v8, v12}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_35

    :cond_5c
    iget-object v8, p0, Lc5/i0;->B:Lg6/c0;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v10

    invoke-interface {v8, v10}, Lg6/c0;->g(I)Lg6/c0$a;

    move-result-object v8

    iput-object v8, p0, Lc5/i0;->B:Lg6/c0;

    new-instance v8, Lc5/i1;

    iget-object v10, p0, Lc5/i0;->B:Lg6/c0;

    invoke-direct {v8, v5, v10}, Lc5/i1;-><init>(Ljava/util/ArrayList;Lg6/c0;)V

    invoke-virtual {v8}, Lc5/q1;->p()Z

    move-result v5

    iget v10, v8, Lc5/i1;->e:I

    if-nez v5, :cond_80

    if-ge v1, v10, :cond_7a

    goto :goto_80

    :cond_7a
    new-instance v1, Lc5/r0;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    :cond_80
    :goto_80
    const/4 v5, -0x1

    if-eqz p5, :cond_90

    iget-boolean v1, p0, Lc5/i0;->v:Z

    invoke-virtual {v8, v1}, Lc5/a;->a(Z)I

    move-result v1

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    :goto_8e
    move v11, v1

    goto :goto_98

    :cond_90
    if-ne v1, v5, :cond_95

    move v11, v2

    move-wide v2, v3

    goto :goto_98

    :cond_95
    move-wide/from16 v2, p3

    goto :goto_8e

    :goto_98
    iget-object v1, p0, Lc5/i0;->E:Lc5/e1;

    invoke-virtual {p0, v8, v11, v2, v3}, Lc5/i0;->X(Lc5/q1;IJ)Landroid/util/Pair;

    move-result-object v4

    invoke-virtual {p0, v1, v8, v4}, Lc5/i0;->a0(Lc5/e1;Lc5/q1;Landroid/util/Pair;)Lc5/e1;

    move-result-object v1

    iget v4, v1, Lc5/e1;->e:I

    if-eq v11, v5, :cond_b4

    if-eq v4, v6, :cond_b4

    invoke-virtual {v8}, Lc5/q1;->p()Z

    move-result v4

    if-nez v4, :cond_b3

    if-lt v11, v10, :cond_b1

    goto :goto_b3

    :cond_b1
    const/4 v4, 0x2

    goto :goto_b4

    :cond_b3
    :goto_b3
    const/4 v4, 0x4

    :cond_b4
    :goto_b4
    invoke-virtual {v1, v4}, Lc5/e1;->g(I)Lc5/e1;

    move-result-object v1

    invoke-static {v2, v3}, Lc5/f;->b(J)J

    move-result-wide v12

    iget-object v10, p0, Lc5/i0;->B:Lg6/c0;

    iget-object v2, p0, Lc5/i0;->h:Lc5/m0;

    iget-object v2, v2, Lc5/m0;->g:Ld7/k;

    new-instance v8, Lc5/m0$a;

    invoke-direct/range {v8 .. v13}, Lc5/m0$a;-><init>(Ljava/util/ArrayList;Lg6/c0;IJ)V

    const/16 v3, 0x11

    invoke-interface {v2, v3, v8}, Ld7/k;->d(ILjava/lang/Object;)Ld7/e0$a;

    move-result-object v2

    invoke-virtual {v2}, Ld7/e0$a;->b()V

    iget-object v2, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v2, v2, Lc5/e1;->b:Lg6/q$a;

    iget-object v2, v2, Lg6/p;->a:Ljava/lang/Object;

    iget-object v3, v1, Lc5/e1;->b:Lg6/q$a;

    iget-object v3, v3, Lg6/p;->a:Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_ec

    iget-object v2, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v2, v2, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v2}, Lc5/q1;->p()Z

    move-result v2

    if-nez v2, :cond_ec

    const/4 v5, 0x1

    goto :goto_ed

    :cond_ec
    const/4 v5, 0x0

    :goto_ed
    invoke-virtual {p0, v1}, Lc5/i0;->V(Lc5/e1;)J

    move-result-wide v7

    const/4 v9, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v6, 0x4

    move-object v0, p0

    invoke-virtual/range {v0 .. v9}, Lc5/i0;->f0(Lc5/e1;IIZZIJI)V

    return-void
.end method

.method public final c0(IIZ)V
    .registers 14

    iget-object v3, p0, Lc5/i0;->E:Lc5/e1;

    iget-boolean v4, v3, Lc5/e1;->l:Z

    if-ne v4, p3, :cond_b

    iget v4, v3, Lc5/e1;->m:I

    if-ne v4, p1, :cond_b

    return-void

    :cond_b
    iget v4, p0, Lc5/i0;->w:I

    const/4 v5, 0x1

    add-int/2addr v4, v5

    iput v4, p0, Lc5/i0;->w:I

    invoke-virtual {v3, p1, p3}, Lc5/e1;->d(IZ)Lc5/e1;

    move-result-object v3

    iget-object v4, p0, Lc5/i0;->h:Lc5/m0;

    iget-object v4, v4, Lc5/m0;->g:Ld7/k;

    invoke-interface {v4, v5, p3, p1}, Ld7/k;->e(III)Ld7/e0$a;

    move-result-object v1

    invoke-virtual {v1}, Ld7/e0$a;->b()V

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v9, -0x1

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x5

    move-object v0, p0

    move-object v1, v3

    move v3, p2

    invoke-virtual/range {v0 .. v9}, Lc5/i0;->f0(Lc5/e1;IIZZIJI)V

    return-void
.end method

.method public final d(Lc5/g1$d;)V
    .registers 2

    invoke-virtual {p0, p1}, Lc5/i0;->T(Lc5/g1$b;)V

    return-void
.end method

.method public final d0(ZLc5/m;)V
    .registers 24

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const-wide/16 v2, 0x0

    const/4 v5, 0x1

    if-eqz p1, :cond_11f

    iget-object v6, v0, Lc5/i0;->l:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    iget-object v7, v0, Lc5/i0;->l:Ljava/util/ArrayList;

    if-ltz v6, :cond_1b

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-gt v6, v8, :cond_1b

    const/4 v8, 0x1

    goto :goto_1c

    :cond_1b
    const/4 v8, 0x0

    :goto_1c
    invoke-static {v8}, Ld7/a;->b(Z)V

    invoke-virtual {v0}, Lc5/i0;->h()I

    move-result v8

    iget-object v9, v0, Lc5/i0;->E:Lc5/e1;

    iget-object v15, v9, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    iget v9, v0, Lc5/i0;->w:I

    add-int/2addr v9, v5

    iput v9, v0, Lc5/i0;->w:I

    add-int/lit8 v9, v6, -0x1

    :goto_32
    if-ltz v9, :cond_3c

    iget-object v10, v0, Lc5/i0;->l:Ljava/util/ArrayList;

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v9, v9, -0x1

    goto :goto_32

    :cond_3c
    iget-object v9, v0, Lc5/i0;->B:Lg6/c0;

    invoke-interface {v9, v6}, Lg6/c0;->a(I)Lg6/c0$a;

    move-result-object v9

    iput-object v9, v0, Lc5/i0;->B:Lg6/c0;

    new-instance v9, Lc5/i1;

    iget-object v10, v0, Lc5/i0;->l:Ljava/util/ArrayList;

    iget-object v11, v0, Lc5/i0;->B:Lg6/c0;

    invoke-direct {v9, v10, v11}, Lc5/i1;-><init>(Ljava/util/ArrayList;Lg6/c0;)V

    iget-object v10, v0, Lc5/i0;->E:Lc5/e1;

    iget-object v11, v0, Lc5/i0;->k:Lc5/q1$b;

    invoke-virtual {v0}, Lc5/i0;->J()J

    move-result-wide v12

    invoke-virtual {v15}, Lc5/q1;->p()Z

    move-result v14

    const/4 v4, -0x1

    move/from16 p1, v6

    if-nez v14, :cond_64

    invoke-virtual {v9}, Lc5/q1;->p()Z

    move-result v14

    if-eqz v14, :cond_6f

    :cond_64
    move-object/from16 v20, v10

    move-wide/from16 v17, v12

    move-object v10, v15

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    goto :goto_c9

    :cond_6f
    move-wide/from16 v17, v12

    invoke-virtual {v0}, Lc5/i0;->h()I

    move-result v13

    move-object v12, v11

    iget-object v11, v0, Lc5/e;->a:Lc5/q1$c;

    move-object v14, v12

    iget-object v12, v0, Lc5/i0;->k:Lc5/q1$b;

    move-object/from16 v16, v10

    move-object/from16 v19, v14

    move-object v10, v15

    invoke-static/range {v17 .. v18}, Lc5/f;->b(J)J

    move-result-wide v14

    move-object/from16 v20, v16

    move-object/from16 v5, v19

    invoke-virtual/range {v10 .. v15}, Lc5/q1;->i(Lc5/q1$c;Lc5/q1$b;IJ)Landroid/util/Pair;

    move-result-object v6

    sget v11, Ld7/j0;->a:I

    iget-object v14, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v9, v14}, Lc5/a;->b(Ljava/lang/Object;)I

    move-result v11

    if-eq v11, v4, :cond_99

    :goto_96
    move-object/from16 v2, v20

    goto :goto_ea

    :cond_99
    move-object v15, v10

    iget-object v10, v0, Lc5/e;->a:Lc5/q1$c;

    iget-object v11, v0, Lc5/i0;->k:Lc5/q1$b;

    iget v12, v0, Lc5/i0;->u:I

    iget-boolean v13, v0, Lc5/i0;->v:Z

    move-object/from16 v16, v9

    invoke-static/range {v10 .. v16}, Lc5/m0;->H(Lc5/q1$c;Lc5/q1$b;IZLjava/lang/Object;Lc5/q1;Lc5/q1;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_bf

    invoke-virtual {v9, v6, v5}, Lc5/a;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    iget v4, v5, Lc5/q1$b;->c:I

    iget-object v5, v0, Lc5/e;->a:Lc5/q1$c;

    invoke-virtual {v9, v4, v5, v2, v3}, Lc5/a;->m(ILc5/q1$c;J)Lc5/q1$c;

    iget-wide v2, v5, Lc5/q1$c;->m:J

    invoke-static {v2, v3}, Lc5/f;->c(J)J

    move-result-wide v2

    invoke-virtual {v0, v9, v4, v2, v3}, Lc5/i0;->X(Lc5/q1;IJ)Landroid/util/Pair;

    move-result-object v6

    goto :goto_96

    :cond_bf
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    invoke-virtual {v0, v9, v4, v2, v3}, Lc5/i0;->X(Lc5/q1;IJ)Landroid/util/Pair;

    move-result-object v6

    goto :goto_96

    :goto_c9
    invoke-virtual {v10}, Lc5/q1;->p()Z

    move-result v5

    if-nez v5, :cond_d7

    invoke-virtual {v9}, Lc5/q1;->p()Z

    move-result v5

    if-eqz v5, :cond_d7

    const/4 v5, 0x1

    goto :goto_d8

    :cond_d7
    const/4 v5, 0x0

    :goto_d8
    if-eqz v5, :cond_db

    goto :goto_df

    :cond_db
    invoke-virtual {v0}, Lc5/i0;->W()I

    move-result v4

    :goto_df
    if-eqz v5, :cond_e3

    move-wide v12, v2

    goto :goto_e5

    :cond_e3
    move-wide/from16 v12, v17

    :goto_e5
    invoke-virtual {v0, v9, v4, v12, v13}, Lc5/i0;->X(Lc5/q1;IJ)Landroid/util/Pair;

    move-result-object v6

    goto :goto_96

    :goto_ea
    invoke-virtual {v0, v2, v9, v6}, Lc5/i0;->a0(Lc5/e1;Lc5/q1;Landroid/util/Pair;)Lc5/e1;

    move-result-object v2

    iget v3, v2, Lc5/e1;->e:I

    const/4 v4, 0x1

    if-eq v3, v4, :cond_109

    const/4 v4, 0x4

    if-eq v3, v4, :cond_109

    if-lez p1, :cond_109

    move/from16 v3, p1

    if-ne v3, v7, :cond_10b

    iget-object v5, v2, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v5}, Lc5/q1;->o()I

    move-result v5

    if-lt v8, v5, :cond_10b

    invoke-virtual {v2, v4}, Lc5/e1;->g(I)Lc5/e1;

    move-result-object v2

    goto :goto_10b

    :cond_109
    move/from16 v3, p1

    :cond_10b
    :goto_10b
    iget-object v4, v0, Lc5/i0;->h:Lc5/m0;

    iget-object v5, v0, Lc5/i0;->B:Lg6/c0;

    iget-object v4, v4, Lc5/m0;->g:Ld7/k;

    invoke-interface {v4, v3, v5}, Ld7/k;->f(ILjava/lang/Object;)Ld7/e0$a;

    move-result-object v3

    invoke-virtual {v3}, Ld7/e0$a;->b()V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lc5/e1;->e(Lc5/m;)Lc5/e1;

    move-result-object v2

    :goto_11d
    const/4 v4, 0x1

    goto :goto_12f

    :cond_11f
    iget-object v4, v0, Lc5/i0;->E:Lc5/e1;

    iget-object v5, v4, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v4, v5}, Lc5/e1;->a(Lg6/q$a;)Lc5/e1;

    move-result-object v4

    iget-wide v5, v4, Lc5/e1;->s:J

    iput-wide v5, v4, Lc5/e1;->q:J

    iput-wide v2, v4, Lc5/e1;->r:J

    move-object v2, v4

    goto :goto_11d

    :goto_12f
    invoke-virtual {v2, v4}, Lc5/e1;->g(I)Lc5/e1;

    move-result-object v2

    if-eqz v1, :cond_139

    invoke-virtual {v2, v1}, Lc5/e1;->e(Lc5/m;)Lc5/e1;

    move-result-object v2

    :cond_139
    move-object v1, v2

    iget v2, v0, Lc5/i0;->w:I

    add-int/2addr v2, v4

    iput v2, v0, Lc5/i0;->w:I

    iget-object v2, v0, Lc5/i0;->h:Lc5/m0;

    iget-object v2, v2, Lc5/m0;->g:Ld7/k;

    const/4 v3, 0x6

    invoke-interface {v2, v3}, Ld7/k;->b(I)Ld7/e0$a;

    move-result-object v2

    invoke-virtual {v2}, Ld7/e0$a;->b()V

    iget-object v2, v1, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v2}, Lc5/q1;->p()Z

    move-result v2

    if-eqz v2, :cond_15f

    iget-object v2, v0, Lc5/i0;->E:Lc5/e1;

    iget-object v2, v2, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v2}, Lc5/q1;->p()Z

    move-result v2

    if-nez v2, :cond_15f

    const/4 v5, 0x1

    goto :goto_160

    :cond_15f
    const/4 v5, 0x0

    :goto_160
    invoke-virtual {v0, v1}, Lc5/i0;->V(Lc5/e1;)J

    move-result-wide v7

    const/4 v9, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v6, 0x4

    invoke-virtual/range {v0 .. v9}, Lc5/i0;->f0(Lc5/e1;IIZZIJI)V

    return-void
.end method

.method public final e()Lb7/h;
    .registers 2

    iget-object v0, p0, Lc5/i0;->e:Lb7/h;

    return-object v0
.end method

.method public final e0()V
    .registers 4

    iget-object v0, p0, Lc5/i0;->C:Lc5/g1$a;

    iget-object v1, p0, Lc5/i0;->c:Lc5/g1$a;

    invoke-virtual {p0, v1}, Lc5/e;->R(Lc5/g1$a;)Lc5/g1$a;

    move-result-object v1

    iput-object v1, p0, Lc5/i0;->C:Lc5/g1$a;

    invoke-virtual {v1, v0}, Lc5/g1$a;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    new-instance v0, Lah/o2;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lah/o2;-><init>(Ljava/lang/Object;I)V

    iget-object v1, p0, Lc5/i0;->i:Ld7/o;

    const/16 v2, 0xe

    invoke-virtual {v1, v2, v0}, Ld7/o;->b(ILd7/o$a;)V

    :cond_1d
    return-void
.end method

.method public final f0(Lc5/e1;IIZZIJI)V
    .registers 40

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p6

    iget-object v3, v0, Lc5/i0;->E:Lc5/e1;

    iput-object v1, v0, Lc5/i0;->E:Lc5/e1;

    iget-object v4, v3, Lc5/e1;->a:Lc5/q1;

    iget-object v5, v1, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v4, v5}, Lc5/q1;->equals(Ljava/lang/Object;)Z

    move-result v4

    iget-object v5, v0, Lc5/e;->a:Lc5/q1$c;

    iget-object v6, v0, Lc5/i0;->k:Lc5/q1$b;

    const/4 v7, -0x1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-object v9, v3, Lc5/e1;->a:Lc5/q1;

    iget-object v10, v3, Lc5/e1;->b:Lg6/q$a;

    iget-object v11, v1, Lc5/e1;->a:Lc5/q1;

    iget-object v12, v1, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v11}, Lc5/q1;->p()Z

    move-result v13

    const/16 v16, 0x0

    const-wide/16 v14, 0x0

    if-eqz v13, :cond_3e

    invoke-virtual {v9}, Lc5/q1;->p()Z

    move-result v13

    if-eqz v13, :cond_3e

    new-instance v4, Landroid/util/Pair;

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v4, v5, v8}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v17, 0x3

    goto/16 :goto_b9

    :cond_3e
    invoke-virtual {v11}, Lc5/q1;->p()Z

    move-result v13

    const/16 v17, 0x3

    invoke-virtual {v9}, Lc5/q1;->p()Z

    move-result v7

    if-eq v13, v7, :cond_56

    new-instance v4, Landroid/util/Pair;

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_b9

    :cond_56
    iget-object v7, v10, Lg6/p;->a:Ljava/lang/Object;

    invoke-virtual {v9, v7, v6}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object v7

    iget v7, v7, Lc5/q1$b;->c:I

    invoke-virtual {v9, v7, v5, v14, v15}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object v7

    iget-object v7, v7, Lc5/q1$c;->a:Ljava/lang/Object;

    iget-object v9, v12, Lg6/p;->a:Ljava/lang/Object;

    invoke-virtual {v11, v9, v6}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object v6

    iget v6, v6, Lc5/q1$b;->c:I

    invoke-virtual {v11, v6, v5, v14, v15}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object v5

    iget-object v5, v5, Lc5/q1$c;->a:Ljava/lang/Object;

    invoke-virtual {v7, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9a

    if-eqz p5, :cond_7e

    if-nez v2, :cond_7e

    const/4 v5, 0x1

    goto :goto_88

    :cond_7e
    if-eqz p5, :cond_85

    const/4 v5, 0x1

    if-ne v2, v5, :cond_85

    const/4 v5, 0x2

    goto :goto_88

    :cond_85
    if-nez v4, :cond_94

    const/4 v5, 0x3

    :goto_88
    new-instance v4, Landroid/util/Pair;

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v4, v6, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_b9

    :cond_94
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    :cond_9a
    if-eqz p5, :cond_b2

    if-nez v2, :cond_b2

    iget-wide v4, v10, Lg6/p;->d:J

    iget-wide v6, v12, Lg6/p;->d:J

    cmp-long v9, v4, v6

    if-gez v9, :cond_b2

    new-instance v4, Landroid/util/Pair;

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_b9

    :cond_b2
    new-instance v4, Landroid/util/Pair;

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v4, v5, v8}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_b9
    iget-object v5, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iget-object v4, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v6, v0, Lc5/i0;->D:Lc5/u0;

    if-eqz v5, :cond_fc

    iget-object v6, v1, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v6}, Lc5/q1;->p()Z

    move-result v6

    if-nez v6, :cond_ee

    iget-object v6, v1, Lc5/e1;->a:Lc5/q1;

    iget-object v8, v1, Lc5/e1;->b:Lg6/q$a;

    iget-object v8, v8, Lg6/p;->a:Ljava/lang/Object;

    iget-object v9, v0, Lc5/i0;->k:Lc5/q1$b;

    invoke-virtual {v6, v8, v9}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object v6

    iget v6, v6, Lc5/q1$b;->c:I

    iget-object v8, v1, Lc5/e1;->a:Lc5/q1;

    iget-object v9, v0, Lc5/e;->a:Lc5/q1$c;

    invoke-virtual {v8, v6, v9, v14, v15}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object v6

    iget-object v6, v6, Lc5/q1$c;->c:Lc5/t0;

    goto :goto_ef

    :cond_ee
    const/4 v6, 0x0

    :goto_ef
    if-eqz v6, :cond_f4

    iget-object v8, v6, Lc5/t0;->d:Lc5/u0;

    goto :goto_f6

    :cond_f4
    sget-object v8, Lc5/u0;->s:Lc5/u0;

    :goto_f6
    move-object/from16 v29, v8

    move-object v8, v6

    move-object/from16 v6, v29

    goto :goto_fd

    :cond_fc
    const/4 v8, 0x0

    :goto_fd
    iget-object v9, v3, Lc5/e1;->j:Ljava/util/List;

    iget-object v10, v1, Lc5/e1;->j:Ljava/util/List;

    invoke-interface {v9, v10}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_131

    invoke-virtual {v6}, Lc5/u0;->a()Lc5/u0$a;

    move-result-object v6

    iget-object v9, v1, Lc5/e1;->j:Ljava/util/List;

    const/4 v10, 0x0

    :goto_10e
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v11

    if-ge v10, v11, :cond_12b

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/google/android/exoplayer2/metadata/Metadata;

    const/4 v12, 0x0

    :goto_11b
    iget-object v13, v11, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length v7, v13

    if-ge v12, v7, :cond_128

    aget-object v7, v13, v12

    invoke-interface {v7, v6}, Lcom/google/android/exoplayer2/metadata/Metadata$Entry;->b(Lc5/u0$a;)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_11b

    :cond_128
    add-int/lit8 v10, v10, 0x1

    goto :goto_10e

    :cond_12b
    new-instance v7, Lc5/u0;

    invoke-direct {v7, v6}, Lc5/u0;-><init>(Lc5/u0$a;)V

    move-object v6, v7

    :cond_131
    iget-object v7, v0, Lc5/i0;->D:Lc5/u0;

    invoke-virtual {v6, v7}, Lc5/u0;->equals(Ljava/lang/Object;)Z

    move-result v7

    iput-object v6, v0, Lc5/i0;->D:Lc5/u0;

    iget-object v6, v3, Lc5/e1;->a:Lc5/q1;

    iget-object v9, v1, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v6, v9}, Lc5/q1;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_150

    iget-object v6, v0, Lc5/i0;->i:Ld7/o;

    new-instance v9, Lc5/x;

    move/from16 v10, p2

    invoke-direct {v9, v1, v10}, Lc5/x;-><init>(Lc5/e1;I)V

    const/4 v10, 0x0

    invoke-virtual {v6, v10, v9}, Ld7/o;->b(ILd7/o$a;)V

    :cond_150
    if-eqz p5, :cond_26a

    new-instance v6, Lc5/q1$b;

    invoke-direct {v6}, Lc5/q1$b;-><init>()V

    iget-object v9, v3, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v9}, Lc5/q1;->p()Z

    move-result v9

    if-nez v9, :cond_183

    iget-object v9, v3, Lc5/e1;->b:Lg6/q$a;

    iget-object v9, v9, Lg6/p;->a:Ljava/lang/Object;

    iget-object v10, v3, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v10, v9, v6}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    iget v10, v6, Lc5/q1$b;->c:I

    iget-object v11, v3, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v11, v9}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result v11

    iget-object v12, v3, Lc5/e1;->a:Lc5/q1;

    iget-object v13, v0, Lc5/e;->a:Lc5/q1$c;

    invoke-virtual {v12, v10, v13, v14, v15}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object v12

    iget-object v12, v12, Lc5/q1$c;->a:Ljava/lang/Object;

    move-object/from16 v21, v9

    move/from16 v20, v10

    move/from16 v22, v11

    move-object/from16 v19, v12

    goto :goto_18b

    :cond_183
    move/from16 v20, p9

    const/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, -0x1

    :goto_18b
    if-nez v2, :cond_1c2

    iget-wide v9, v6, Lc5/q1$b;->e:J

    iget-wide v11, v6, Lc5/q1$b;->d:J

    add-long/2addr v9, v11

    iget-object v11, v3, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v11}, Lg6/p;->a()Z

    move-result v11

    if-eqz v11, :cond_1a9

    iget-object v9, v3, Lc5/e1;->b:Lg6/q$a;

    iget v10, v9, Lg6/p;->b:I

    iget v9, v9, Lg6/p;->c:I

    invoke-virtual {v6, v10, v9}, Lc5/q1$b;->a(II)J

    move-result-wide v9

    invoke-static {v3}, Lc5/i0;->Y(Lc5/e1;)J

    move-result-wide v11

    goto :goto_1d7

    :cond_1a9
    iget-object v6, v3, Lc5/e1;->b:Lg6/q$a;

    iget v6, v6, Lg6/p;->e:I

    const/4 v11, -0x1

    if-eq v6, v11, :cond_1c0

    iget-object v6, v0, Lc5/i0;->E:Lc5/e1;

    iget-object v6, v6, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v6}, Lg6/p;->a()Z

    move-result v6

    if-eqz v6, :cond_1c0

    iget-object v6, v0, Lc5/i0;->E:Lc5/e1;

    invoke-static {v6}, Lc5/i0;->Y(Lc5/e1;)J

    move-result-wide v9

    :cond_1c0
    :goto_1c0
    move-wide v11, v9

    goto :goto_1d7

    :cond_1c2
    iget-object v9, v3, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v9}, Lg6/p;->a()Z

    move-result v9

    if-eqz v9, :cond_1d1

    iget-wide v9, v3, Lc5/e1;->s:J

    invoke-static {v3}, Lc5/i0;->Y(Lc5/e1;)J

    move-result-wide v11

    goto :goto_1d7

    :cond_1d1
    iget-wide v9, v6, Lc5/q1$b;->e:J

    iget-wide v11, v3, Lc5/e1;->s:J

    add-long/2addr v9, v11

    goto :goto_1c0

    :goto_1d7
    new-instance v18, Lc5/g1$e;

    invoke-static {v9, v10}, Lc5/f;->c(J)J

    move-result-wide v23

    invoke-static {v11, v12}, Lc5/f;->c(J)J

    move-result-wide v25

    iget-object v6, v3, Lc5/e1;->b:Lg6/q$a;

    iget v9, v6, Lg6/p;->b:I

    iget v6, v6, Lg6/p;->c:I

    move/from16 v28, v6

    move/from16 v27, v9

    invoke-direct/range {v18 .. v28}, Lc5/g1$e;-><init>(Ljava/lang/Object;ILjava/lang/Object;IJJII)V

    move-object/from16 v6, v18

    invoke-virtual {v0}, Lc5/i0;->h()I

    move-result v9

    iget-object v10, v0, Lc5/i0;->E:Lc5/e1;

    iget-object v10, v10, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v10}, Lc5/q1;->p()Z

    move-result v10

    if-nez v10, :cond_226

    iget-object v10, v0, Lc5/i0;->E:Lc5/e1;

    iget-object v11, v10, Lc5/e1;->b:Lg6/q$a;

    iget-object v11, v11, Lg6/p;->a:Ljava/lang/Object;

    iget-object v10, v10, Lc5/e1;->a:Lc5/q1;

    iget-object v12, v0, Lc5/i0;->k:Lc5/q1$b;

    invoke-virtual {v10, v11, v12}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    iget-object v10, v0, Lc5/i0;->E:Lc5/e1;

    iget-object v10, v10, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v10, v11}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result v10

    iget-object v12, v0, Lc5/i0;->E:Lc5/e1;

    iget-object v12, v12, Lc5/e1;->a:Lc5/q1;

    iget-object v13, v0, Lc5/e;->a:Lc5/q1$c;

    invoke-virtual {v12, v9, v13, v14, v15}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object v12

    iget-object v12, v12, Lc5/q1$c;->a:Ljava/lang/Object;

    move/from16 v22, v10

    move-object/from16 v21, v11

    move-object/from16 v19, v12

    goto :goto_22c

    :cond_226
    const/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, -0x1

    :goto_22c
    invoke-static/range {p7 .. p8}, Lc5/f;->c(J)J

    move-result-wide v23

    new-instance v18, Lc5/g1$e;

    iget-object v10, v0, Lc5/i0;->E:Lc5/e1;

    iget-object v10, v10, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v10}, Lg6/p;->a()Z

    move-result v10

    if-eqz v10, :cond_249

    iget-object v10, v0, Lc5/i0;->E:Lc5/e1;

    invoke-static {v10}, Lc5/i0;->Y(Lc5/e1;)J

    move-result-wide v10

    invoke-static {v10, v11}, Lc5/f;->c(J)J

    move-result-wide v10

    move-wide/from16 v25, v10

    goto :goto_24b

    :cond_249
    move-wide/from16 v25, v23

    :goto_24b
    iget-object v10, v0, Lc5/i0;->E:Lc5/e1;

    iget-object v10, v10, Lc5/e1;->b:Lg6/q$a;

    iget v11, v10, Lg6/p;->b:I

    iget v10, v10, Lg6/p;->c:I

    move/from16 v20, v9

    move/from16 v28, v10

    move/from16 v27, v11

    invoke-direct/range {v18 .. v28}, Lc5/g1$e;-><init>(Ljava/lang/Object;ILjava/lang/Object;IJJII)V

    move-object/from16 v9, v18

    iget-object v10, v0, Lc5/i0;->i:Ld7/o;

    new-instance v11, Lc5/g0;

    invoke-direct {v11, v2, v6, v9}, Lc5/g0;-><init>(ILc5/g1$e;Lc5/g1$e;)V

    const/16 v2, 0xc

    invoke-virtual {v10, v2, v11}, Ld7/o;->b(ILd7/o$a;)V

    :cond_26a
    if-eqz v5, :cond_277

    iget-object v2, v0, Lc5/i0;->i:Ld7/o;

    new-instance v5, Lc5/h0;

    invoke-direct {v5, v8, v4}, Lc5/h0;-><init>(Lc5/t0;I)V

    const/4 v4, 0x1

    invoke-virtual {v2, v4, v5}, Ld7/o;->b(ILd7/o$a;)V

    :cond_277
    iget-object v2, v3, Lc5/e1;->f:Lc5/m;

    iget-object v4, v1, Lc5/e1;->f:Lc5/m;

    if-eq v2, v4, :cond_298

    iget-object v2, v0, Lc5/i0;->i:Ld7/o;

    new-instance v4, Lc5/o;

    invoke-direct {v4, v1}, Lc5/o;-><init>(Ljava/lang/Object;)V

    const/16 v5, 0xb

    invoke-virtual {v2, v5, v4}, Ld7/o;->b(ILd7/o$a;)V

    iget-object v2, v1, Lc5/e1;->f:Lc5/m;

    if-eqz v2, :cond_298

    iget-object v2, v0, Lc5/i0;->i:Ld7/o;

    new-instance v4, Lc5/p;

    const/4 v6, 0x0

    invoke-direct {v4, v1, v6}, Lc5/p;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v2, v5, v4}, Ld7/o;->b(ILd7/o$a;)V

    :cond_298
    iget-object v2, v3, Lc5/e1;->i:Lb7/i;

    iget-object v4, v1, Lc5/e1;->i:Lb7/i;

    if-eq v2, v4, :cond_2b9

    iget-object v2, v0, Lc5/i0;->e:Lb7/h;

    iget-object v4, v4, Lb7/i;->d:Ljava/lang/Object;

    invoke-virtual {v2, v4}, Lb7/h;->a(Ljava/lang/Object;)V

    new-instance v2, Lb7/g;

    iget-object v4, v1, Lc5/e1;->i:Lb7/i;

    iget-object v4, v4, Lb7/i;->c:[Lcom/google/android/exoplayer2/trackselection/b;

    invoke-direct {v2, v4}, Lb7/g;-><init>([Lb7/f;)V

    iget-object v4, v0, Lc5/i0;->i:Ld7/o;

    new-instance v5, Lc5/q;

    invoke-direct {v5, v1, v2}, Lc5/q;-><init>(Lc5/e1;Lb7/g;)V

    const/4 v2, 0x2

    invoke-virtual {v4, v2, v5}, Ld7/o;->b(ILd7/o$a;)V

    :cond_2b9
    iget-object v2, v3, Lc5/e1;->j:Ljava/util/List;

    iget-object v4, v1, Lc5/e1;->j:Ljava/util/List;

    invoke-interface {v2, v4}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2ce

    iget-object v2, v0, Lc5/i0;->i:Ld7/o;

    new-instance v4, Lc5/r;

    invoke-direct {v4, v1}, Lc5/r;-><init>(Ljava/lang/Object;)V

    const/4 v5, 0x3

    invoke-virtual {v2, v5, v4}, Ld7/o;->b(ILd7/o$a;)V

    :cond_2ce
    if-nez v7, :cond_2de

    iget-object v2, v0, Lc5/i0;->D:Lc5/u0;

    iget-object v4, v0, Lc5/i0;->i:Ld7/o;

    new-instance v5, Lc5/s;

    invoke-direct {v5, v2}, Lc5/s;-><init>(Ljava/lang/Object;)V

    const/16 v2, 0xf

    invoke-virtual {v4, v2, v5}, Ld7/o;->b(ILd7/o$a;)V

    :cond_2de
    iget-boolean v2, v3, Lc5/e1;->g:Z

    iget-boolean v4, v1, Lc5/e1;->g:Z

    if-eq v2, v4, :cond_2ef

    iget-object v2, v0, Lc5/i0;->i:Ld7/o;

    new-instance v4, Landroidx/mediarouter/media/r0;

    invoke-direct {v4, v1}, Landroidx/mediarouter/media/r0;-><init>(Ljava/lang/Object;)V

    const/4 v5, 0x4

    invoke-virtual {v2, v5, v4}, Ld7/o;->b(ILd7/o$a;)V

    :cond_2ef
    iget v2, v3, Lc5/e1;->e:I

    iget v4, v1, Lc5/e1;->e:I

    if-ne v2, v4, :cond_2fb

    iget-boolean v2, v3, Lc5/e1;->l:Z

    iget-boolean v4, v1, Lc5/e1;->l:Z

    if-eq v2, v4, :cond_307

    :cond_2fb
    iget-object v2, v0, Lc5/i0;->i:Ld7/o;

    new-instance v4, Lc5/t;

    const/4 v5, 0x0

    invoke-direct {v4, v1, v5}, Lc5/t;-><init>(Ljava/lang/Object;I)V

    const/4 v11, -0x1

    invoke-virtual {v2, v11, v4}, Ld7/o;->b(ILd7/o$a;)V

    :cond_307
    iget v2, v3, Lc5/e1;->e:I

    iget v4, v1, Lc5/e1;->e:I

    if-eq v2, v4, :cond_318

    iget-object v2, v0, Lc5/i0;->i:Ld7/o;

    new-instance v4, Lc5/b0;

    invoke-direct {v4, v1}, Lc5/b0;-><init>(Ljava/lang/Object;)V

    const/4 v5, 0x5

    invoke-virtual {v2, v5, v4}, Ld7/o;->b(ILd7/o$a;)V

    :cond_318
    iget-boolean v2, v3, Lc5/e1;->l:Z

    iget-boolean v4, v1, Lc5/e1;->l:Z

    if-eq v2, v4, :cond_32b

    iget-object v2, v0, Lc5/i0;->i:Ld7/o;

    new-instance v4, Lc5/c0;

    move/from16 v5, p3

    invoke-direct {v4, v1, v5}, Lc5/c0;-><init>(Lc5/e1;I)V

    const/4 v5, 0x6

    invoke-virtual {v2, v5, v4}, Ld7/o;->b(ILd7/o$a;)V

    :cond_32b
    iget v2, v3, Lc5/e1;->m:I

    iget v4, v1, Lc5/e1;->m:I

    if-eq v2, v4, :cond_33d

    iget-object v2, v0, Lc5/i0;->i:Ld7/o;

    new-instance v4, Lc5/d0;

    const/4 v5, 0x0

    invoke-direct {v4, v1, v5}, Lc5/d0;-><init>(Ljava/lang/Object;I)V

    const/4 v5, 0x7

    invoke-virtual {v2, v5, v4}, Ld7/o;->b(ILd7/o$a;)V

    :cond_33d
    invoke-static {v3}, Lc5/i0;->Z(Lc5/e1;)Z

    move-result v2

    invoke-static {v1}, Lc5/i0;->Z(Lc5/e1;)Z

    move-result v4

    if-eq v2, v4, :cond_354

    iget-object v2, v0, Lc5/i0;->i:Ld7/o;

    new-instance v4, Lc5/e0;

    const/4 v5, 0x0

    invoke-direct {v4, v1, v5}, Lc5/e0;-><init>(Ljava/lang/Object;I)V

    const/16 v5, 0x8

    invoke-virtual {v2, v5, v4}, Ld7/o;->b(ILd7/o$a;)V

    :cond_354
    iget-object v2, v3, Lc5/e1;->n:Lc5/f1;

    iget-object v4, v1, Lc5/e1;->n:Lc5/f1;

    invoke-virtual {v2, v4}, Lc5/f1;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_36b

    iget-object v2, v0, Lc5/i0;->i:Ld7/o;

    new-instance v4, Lc5/f0;

    const/4 v5, 0x0

    invoke-direct {v4, v1, v5}, Lc5/f0;-><init>(Ljava/lang/Object;I)V

    const/16 v5, 0xd

    invoke-virtual {v2, v5, v4}, Ld7/o;->b(ILd7/o$a;)V

    :cond_36b
    if-eqz p4, :cond_379

    iget-object v2, v0, Lc5/i0;->i:Ld7/o;

    new-instance v4, Landroidx/mediarouter/media/x;

    const/4 v5, 0x2

    invoke-direct {v4, v5}, Landroidx/mediarouter/media/x;-><init>(I)V

    const/4 v11, -0x1

    invoke-virtual {v2, v11, v4}, Ld7/o;->b(ILd7/o$a;)V

    :cond_379
    invoke-virtual {v0}, Lc5/i0;->e0()V

    iget-object v2, v0, Lc5/i0;->i:Ld7/o;

    invoke-virtual {v2}, Ld7/o;->a()V

    iget-boolean v2, v3, Lc5/e1;->o:Z

    iget-boolean v4, v1, Lc5/e1;->o:Z

    if-eq v2, v4, :cond_39d

    iget-object v2, v0, Lc5/i0;->j:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_38d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_39d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lc5/n$a;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_38d

    :cond_39d
    iget-boolean v2, v3, Lc5/e1;->p:Z

    iget-boolean v1, v1, Lc5/e1;->p:Z

    if-eq v2, v1, :cond_3b9

    iget-object v1, v0, Lc5/i0;->j:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3a9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc5/n$a;

    invoke-interface {v2}, Lc5/n$a;->l()V

    goto :goto_3a9

    :cond_3b9
    return-void
.end method

.method public final getCurrentPosition()J
    .registers 3

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    invoke-virtual {p0, v0}, Lc5/i0;->V(Lc5/e1;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lc5/f;->c(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public final getDuration()J
    .registers 6

    invoke-virtual {p0}, Lc5/i0;->a()Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v1, v0, Lc5/e1;->b:Lg6/q$a;

    iget-object v0, v0, Lc5/e1;->a:Lc5/q1;

    iget-object v2, v1, Lg6/p;->a:Ljava/lang/Object;

    iget-object v3, p0, Lc5/i0;->k:Lc5/q1$b;

    invoke-virtual {v0, v2, v3}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    iget v0, v1, Lg6/p;->b:I

    iget v1, v1, Lg6/p;->c:I

    invoke-virtual {v3, v0, v1}, Lc5/q1$b;->a(II)J

    move-result-wide v0

    invoke-static {v0, v1}, Lc5/f;->c(J)J

    move-result-wide v0

    return-wide v0

    :cond_20
    invoke-virtual {p0}, Lc5/i0;->t()Lc5/q1;

    move-result-object v0

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v1

    if-eqz v1, :cond_30

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    return-wide v0

    :cond_30
    invoke-virtual {p0}, Lc5/i0;->h()I

    move-result v1

    iget-object v2, p0, Lc5/e;->a:Lc5/q1$c;

    const-wide/16 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object v0

    iget-wide v0, v0, Lc5/q1$c;->n:J

    invoke-static {v0, v1}, Lc5/f;->c(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public final getPlaybackParameters()Lc5/f1;
    .registers 2

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->n:Lc5/f1;

    return-object v0
.end method

.method public final h()I
    .registers 3

    invoke-virtual {p0}, Lc5/i0;->W()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_8

    const/4 v0, 0x0

    :cond_8
    return v0
.end method

.method public final j()V
    .registers 14

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget v1, v0, Lc5/e1;->e:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_8

    return-void

    :cond_8
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lc5/e1;->e(Lc5/m;)Lc5/e1;

    move-result-object v0

    iget-object v1, v0, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v1}, Lc5/q1;->p()Z

    move-result v1

    if-eqz v1, :cond_17

    const/4 v1, 0x4

    goto :goto_18

    :cond_17
    const/4 v1, 0x2

    :goto_18
    invoke-virtual {v0, v1}, Lc5/e1;->g(I)Lc5/e1;

    move-result-object v4

    iget v0, p0, Lc5/i0;->w:I

    add-int/2addr v0, v2

    iput v0, p0, Lc5/i0;->w:I

    iget-object v0, p0, Lc5/i0;->h:Lc5/m0;

    iget-object v0, v0, Lc5/m0;->g:Ld7/k;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ld7/k;->b(I)Ld7/e0$a;

    move-result-object v0

    invoke-virtual {v0}, Ld7/e0$a;->b()V

    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v12, -0x1

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x5

    move-object v3, p0

    invoke-virtual/range {v3 .. v12}, Lc5/i0;->f0(Lc5/e1;IIZZIJI)V

    return-void
.end method

.method public final k()I
    .registers 2

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget v0, v0, Lc5/e1;->e:I

    return v0
.end method

.method public final l()Lc5/d1;
    .registers 2

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->f:Lc5/m;

    return-object v0
.end method

.method public final m(Z)V
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1, p1}, Lc5/i0;->c0(IIZ)V

    return-void
.end method

.method public final n(Lc5/g1$d;)V
    .registers 3

    iget-object v0, p0, Lc5/i0;->i:Ld7/o;

    invoke-virtual {v0, p1}, Ld7/o;->c(Lc5/g1$d;)V

    return-void
.end method

.method public final o()I
    .registers 2

    invoke-virtual {p0}, Lc5/i0;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->b:Lg6/q$a;

    iget v0, v0, Lg6/p;->b:I

    return v0

    :cond_d
    const/4 v0, -0x1

    return v0
.end method

.method public final q()I
    .registers 2

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget v0, v0, Lc5/e1;->m:I

    return v0
.end method

.method public final r()Lcom/google/android/exoplayer2/source/TrackGroupArray;
    .registers 2

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->h:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    return-object v0
.end method

.method public final setPlaybackParameters(Lc5/f1;)V
    .registers 13

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->n:Lc5/f1;

    invoke-virtual {v0, p1}, Lc5/f1;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    :cond_b
    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    invoke-virtual {v0, p1}, Lc5/e1;->f(Lc5/f1;)Lc5/e1;

    move-result-object v2

    iget v0, p0, Lc5/i0;->w:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lc5/i0;->w:I

    iget-object v0, p0, Lc5/i0;->h:Lc5/m0;

    iget-object v0, v0, Lc5/m0;->g:Ld7/k;

    const/4 v1, 0x4

    invoke-interface {v0, v1, p1}, Ld7/k;->d(ILjava/lang/Object;)Ld7/e0$a;

    move-result-object p1

    invoke-virtual {p1}, Ld7/e0$a;->b()V

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v10, -0x1

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x5

    move-object v1, p0

    invoke-virtual/range {v1 .. v10}, Lc5/i0;->f0(Lc5/e1;IIZZIJI)V

    return-void
.end method

.method public final t()Lc5/q1;
    .registers 2

    iget-object v0, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->a:Lc5/q1;

    return-object v0
.end method

.method public final u(I)V
    .registers 5

    iget v0, p0, Lc5/i0;->u:I

    if-eq v0, p1, :cond_26

    iput p1, p0, Lc5/i0;->u:I

    iget-object v0, p0, Lc5/i0;->h:Lc5/m0;

    iget-object v0, v0, Lc5/m0;->g:Ld7/k;

    const/16 v1, 0xb

    const/4 v2, 0x0

    invoke-interface {v0, v1, p1, v2}, Ld7/k;->e(III)Ld7/e0$a;

    move-result-object v0

    invoke-virtual {v0}, Ld7/e0$a;->b()V

    new-instance v0, Lc5/w;

    invoke-direct {v0, p1}, Lc5/w;-><init>(I)V

    iget-object p1, p0, Lc5/i0;->i:Ld7/o;

    const/16 v1, 0x9

    invoke-virtual {p1, v1, v0}, Ld7/o;->b(ILd7/o$a;)V

    invoke-virtual {p0}, Lc5/i0;->e0()V

    invoke-virtual {p1}, Ld7/o;->a()V

    :cond_26
    return-void
.end method

.method public final v()Landroid/os/Looper;
    .registers 2

    iget-object v0, p0, Lc5/i0;->p:Landroid/os/Looper;

    return-object v0
.end method

.method public final w()I
    .registers 2

    iget v0, p0, Lc5/i0;->u:I

    return v0
.end method

.method public final y()Lb7/g;
    .registers 3

    new-instance v0, Lb7/g;

    iget-object v1, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v1, v1, Lc5/e1;->i:Lb7/i;

    iget-object v1, v1, Lb7/i;->c:[Lcom/google/android/exoplayer2/trackselection/b;

    invoke-direct {v0, v1}, Lb7/g;-><init>([Lb7/f;)V

    return-object v0
.end method

.method public final z(IJ)V
    .registers 14

    iget-object v2, p0, Lc5/i0;->E:Lc5/e1;

    iget-object v2, v2, Lc5/e1;->a:Lc5/q1;

    if-ltz p1, :cond_7f

    invoke-virtual {v2}, Lc5/q1;->p()Z

    move-result v3

    if-nez v3, :cond_12

    invoke-virtual {v2}, Lc5/q1;->o()I

    move-result v3

    if-ge p1, v3, :cond_7f

    :cond_12
    iget v3, p0, Lc5/i0;->w:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    iput v3, p0, Lc5/i0;->w:I

    invoke-virtual {p0}, Lc5/i0;->a()Z

    move-result v3

    if-eqz v3, :cond_41

    const-string v1, "ExoPlayerImpl"

    const-string v2, "seekTo ignored because an ad is playing"

    invoke-static {v1, v2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lc5/m0$d;

    iget-object v2, p0, Lc5/i0;->E:Lc5/e1;

    invoke-direct {v1, v2}, Lc5/m0$d;-><init>(Lc5/e1;)V

    invoke-virtual {v1, v4}, Lc5/m0$d;->a(I)V

    iget-object v2, p0, Lc5/i0;->g:Lc5/v;

    iget-object v2, v2, Lc5/v;->a:Ljava/lang/Object;

    check-cast v2, Lc5/i0;

    iget-object v3, v2, Lc5/i0;->f:Ld7/k;

    new-instance v4, Lc5/z;

    const/4 v5, 0x0

    invoke-direct {v4, v5, v2, v1}, Lc5/z;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v3, v4}, Ld7/k;->i(Ljava/lang/Runnable;)Z

    return-void

    :cond_41
    iget-object v3, p0, Lc5/i0;->E:Lc5/e1;

    iget v3, v3, Lc5/e1;->e:I

    if-ne v3, v4, :cond_48

    goto :goto_49

    :cond_48
    const/4 v4, 0x2

    :goto_49
    invoke-virtual {p0}, Lc5/i0;->h()I

    move-result v9

    iget-object v3, p0, Lc5/i0;->E:Lc5/e1;

    invoke-virtual {v3, v4}, Lc5/e1;->g(I)Lc5/e1;

    move-result-object v3

    invoke-virtual {p0, v2, p1, p2, p3}, Lc5/i0;->X(Lc5/q1;IJ)Landroid/util/Pair;

    move-result-object v6

    invoke-virtual {p0, v3, v2, v6}, Lc5/i0;->a0(Lc5/e1;Lc5/q1;Landroid/util/Pair;)Lc5/e1;

    move-result-object v3

    invoke-static {p2, p3}, Lc5/f;->b(J)J

    move-result-wide v4

    iget-object v6, p0, Lc5/i0;->h:Lc5/m0;

    iget-object v6, v6, Lc5/m0;->g:Ld7/k;

    new-instance v7, Lc5/m0$f;

    invoke-direct {v7, v2, p1, v4, v5}, Lc5/m0$f;-><init>(Lc5/q1;IJ)V

    const/4 v1, 0x3

    invoke-interface {v6, v1, v7}, Ld7/k;->d(ILjava/lang/Object;)Ld7/e0$a;

    move-result-object v1

    invoke-virtual {v1}, Ld7/e0$a;->b()V

    const/4 v6, 0x1

    invoke-virtual {p0, v3}, Lc5/i0;->V(Lc5/e1;)J

    move-result-wide v7

    const/4 v2, 0x0

    move-object v1, v3

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v9}, Lc5/i0;->f0(Lc5/e1;IIZZIJI)V

    return-void

    :cond_7f
    new-instance v0, Lc5/r0;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

###### Class c5.i0.a (c5.i0$a)
.class public final Lc5/i0$a;
.super Ljava/lang/Object;

# interfaces
.implements Lc5/z0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/Object;

.field public b:Lc5/q1;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Lc5/q1;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/i0$a;->a:Ljava/lang/Object;

    iput-object p2, p0, Lc5/i0$a;->b:Lc5/q1;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lc5/i0$a;->a:Ljava/lang/Object;

    return-object v0
.end method

.method public final b()Lc5/q1;
    .registers 2

    iget-object v0, p0, Lc5/i0$a;->b:Lc5/q1;

    return-object v0
.end method

###### Class c5.a0 (c5.a0)
.class public final synthetic Lc5/a0;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;


# instance fields
.field public final synthetic a:Z


# direct methods
.method public synthetic constructor <init>(Z)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lc5/a0;->a:Z

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)V
    .registers 3

    iget-boolean v0, p0, Lc5/a0;->a:Z

    check-cast p1, Lc5/g1$b;

    invoke-interface {p1, v0}, Lc5/g1$b;->p(Z)V

    return-void
.end method

###### Class c5.c0 (c5.c0)
.class public final synthetic Lc5/c0;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;


# instance fields
.field public final synthetic a:Lc5/e1;

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(Lc5/e1;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/c0;->a:Lc5/e1;

    iput p2, p0, Lc5/c0;->b:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)V
    .registers 4

    check-cast p1, Lc5/g1$b;

    iget-object v0, p0, Lc5/c0;->a:Lc5/e1;

    iget-boolean v0, v0, Lc5/e1;->l:Z

    iget v1, p0, Lc5/c0;->b:I

    invoke-interface {p1, v1, v0}, Lc5/g1$b;->L(IZ)V

    return-void
.end method

###### Class c5.g0 (c5.g0)
.class public final synthetic Lc5/g0;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lc5/g1$e;

.field public final synthetic c:Lc5/g1$e;


# direct methods
.method public synthetic constructor <init>(ILc5/g1$e;Lc5/g1$e;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lc5/g0;->a:I

    iput-object p2, p0, Lc5/g0;->b:Lc5/g1$e;

    iput-object p3, p0, Lc5/g0;->c:Lc5/g1$e;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)V
    .registers 5

    check-cast p1, Lc5/g1$b;

    iget v0, p0, Lc5/g0;->a:I

    invoke-interface {p1, v0}, Lc5/g1$b;->E(I)V

    iget-object v1, p0, Lc5/g0;->b:Lc5/g1$e;

    iget-object v2, p0, Lc5/g0;->c:Lc5/g1$e;

    invoke-interface {p1, v0, v1, v2}, Lc5/g1$b;->P(ILc5/g1$e;Lc5/g1$e;)V

    return-void
.end method

###### Class c5.h0 (c5.h0)
.class public final synthetic Lc5/h0;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;


# instance fields
.field public final synthetic a:Lc5/t0;

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(Lc5/t0;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/h0;->a:Lc5/t0;

    iput p2, p0, Lc5/h0;->b:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)V
    .registers 4

    iget v0, p0, Lc5/h0;->b:I

    check-cast p1, Lc5/g1$b;

    iget-object v1, p0, Lc5/h0;->a:Lc5/t0;

    invoke-interface {p1, v1, v0}, Lc5/g1$b;->R(Lc5/t0;I)V

    return-void
.end method

###### Class c5.q (c5.q)
.class public final synthetic Lc5/q;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;


# instance fields
.field public final synthetic a:Lc5/e1;

.field public final synthetic b:Lb7/g;


# direct methods
.method public synthetic constructor <init>(Lc5/e1;Lb7/g;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/q;->a:Lc5/e1;

    iput-object p2, p0, Lc5/q;->b:Lb7/g;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)V
    .registers 4

    check-cast p1, Lc5/g1$b;

    iget-object v0, p0, Lc5/q;->a:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->h:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v1, p0, Lc5/q;->b:Lb7/g;

    invoke-interface {p1, v0, v1}, Lc5/g1$b;->C(Lcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/g;)V

    return-void
.end method

###### Class c5.w (c5.w)
.class public final synthetic Lc5/w;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lc5/w;->a:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)V
    .registers 3

    iget v0, p0, Lc5/w;->a:I

    check-cast p1, Lc5/g1$b;

    invoke-interface {p1, v0}, Lc5/g1$b;->t(I)V

    return-void
.end method

###### Class c5.x (c5.x)
.class public final synthetic Lc5/x;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;


# instance fields
.field public final synthetic a:Lc5/e1;

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(Lc5/e1;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/x;->a:Lc5/e1;

    iput p2, p0, Lc5/x;->b:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)V
    .registers 4

    check-cast p1, Lc5/g1$b;

    iget-object v0, p0, Lc5/x;->a:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->a:Lc5/q1;

    iget v1, p0, Lc5/x;->b:I

    invoke-interface {p1, v0, v1}, Lc5/g1$b;->x(Lc5/q1;I)V

    return-void
.end method
