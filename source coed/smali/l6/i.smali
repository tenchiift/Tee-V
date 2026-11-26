###### Class l6.i (l6.i)
.class public final Ll6/i;
.super Li6/m;


# static fields
.field public static final L:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field public final A:Z

.field public final B:Z

.field public C:Ll6/b;

.field public D:Ll6/l;

.field public E:I

.field public F:Z

.field public volatile G:Z

.field public H:Z

.field public I:Lq9/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lq9/r<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public J:Z

.field public K:Z

.field public final k:I

.field public final l:I

.field public final m:Landroid/net/Uri;

.field public final n:Z

.field public final o:I

.field public final p:Lc7/i;

.field public final q:Lc7/l;

.field public final r:Ll6/b;

.field public final s:Z

.field public final t:Z

.field public final u:Ld7/g0;

.field public final v:Ll6/h;

.field public final w:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/Format;",
            ">;"
        }
    .end annotation
.end field

.field public final x:Lcom/google/android/exoplayer2/drm/DrmInitData;

.field public final y:Lc6/a;

.field public final z:Ld7/x;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Ll6/i;->L:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor <init>(Ll6/h;Lc7/i;Lc7/l;Lcom/google/android/exoplayer2/Format;ZLc7/i;Lc7/l;ZLandroid/net/Uri;Ljava/util/List;ILjava/lang/Object;JJJIZIZZLd7/g0;Lcom/google/android/exoplayer2/drm/DrmInitData;Ll6/b;Lc6/a;Ld7/x;Z)V
    .registers 43
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ll6/h;",
            "Lc7/i;",
            "Lc7/l;",
            "Lcom/google/android/exoplayer2/Format;",
            "Z",
            "Lc7/i;",
            "Lc7/l;",
            "Z",
            "Landroid/net/Uri;",
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/Format;",
            ">;I",
            "Ljava/lang/Object;",
            "JJJIZIZZ",
            "Ld7/g0;",
            "Lcom/google/android/exoplayer2/drm/DrmInitData;",
            "Ll6/b;",
            "Lc6/a;",
            "Ld7/x;",
            "Z)V"
        }
    .end annotation

    move-object/from16 v0, p7

    move-object v1, p0

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p11

    move-object/from16 v6, p12

    move-wide/from16 v7, p13

    move-wide/from16 v9, p15

    move-wide/from16 v11, p17

    invoke-direct/range {v1 .. v12}, Li6/m;-><init>(Lc7/i;Lc7/l;Lcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJJ)V

    move/from16 p2, p5

    iput-boolean p2, p0, Ll6/i;->A:Z

    move/from16 p2, p19

    iput p2, p0, Ll6/i;->o:I

    move/from16 p2, p20

    iput-boolean p2, p0, Ll6/i;->K:Z

    move/from16 p2, p21

    iput p2, p0, Ll6/i;->l:I

    iput-object v0, p0, Ll6/i;->q:Lc7/l;

    move-object/from16 p2, p6

    iput-object p2, p0, Ll6/i;->p:Lc7/i;

    if-eqz v0, :cond_2f

    const/4 p2, 0x1

    goto :goto_30

    :cond_2f
    const/4 p2, 0x0

    :goto_30
    iput-boolean p2, p0, Ll6/i;->F:Z

    move/from16 p2, p8

    iput-boolean p2, p0, Ll6/i;->B:Z

    move-object/from16 p2, p9

    iput-object p2, p0, Ll6/i;->m:Landroid/net/Uri;

    move/from16 p2, p23

    iput-boolean p2, p0, Ll6/i;->s:Z

    move-object/from16 p2, p24

    iput-object p2, p0, Ll6/i;->u:Ld7/g0;

    move/from16 p2, p22

    iput-boolean p2, p0, Ll6/i;->t:Z

    iput-object p1, p0, Ll6/i;->v:Ll6/h;

    move-object/from16 p1, p10

    iput-object p1, p0, Ll6/i;->w:Ljava/util/List;

    move-object/from16 p1, p25

    iput-object p1, p0, Ll6/i;->x:Lcom/google/android/exoplayer2/drm/DrmInitData;

    move-object/from16 p1, p26

    iput-object p1, p0, Ll6/i;->r:Ll6/b;

    move-object/from16 p1, p27

    iput-object p1, p0, Ll6/i;->y:Lc6/a;

    move-object/from16 p1, p28

    iput-object p1, p0, Ll6/i;->z:Ld7/x;

    move/from16 p1, p29

    iput-boolean p1, p0, Ll6/i;->n:Z

    sget-object p1, Lq9/r;->b:Lq9/r$b;

    sget-object p1, Lq9/l0;->e:Lq9/l0;

    iput-object p1, p0, Ll6/i;->I:Lq9/r;

    sget-object p1, Ll6/i;->L:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result p1

    iput p1, p0, Ll6/i;->k:I

    return-void
.end method

.method public static f(Ljava/lang/String;)[B
    .registers 5

    invoke-static {p0}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "0x"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_11
    new-instance v0, Ljava/math/BigInteger;

    const/16 v1, 0x10

    invoke-direct {v0, p0, v1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object p0

    new-array v0, v1, [B

    array-length v2, p0

    if-le v2, v1, :cond_24

    array-length v2, p0

    sub-int/2addr v2, v1

    goto :goto_25

    :cond_24
    const/4 v2, 0x0

    :goto_25
    array-length v3, p0

    sub-int/2addr v1, v3

    add-int/2addr v1, v2

    array-length v3, p0

    sub-int/2addr v3, v2

    invoke-static {p0, v2, v0, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method


# virtual methods
.method public final a()V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Ll6/i;->D:Ll6/l;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Ll6/i;->C:Ll6/b;

    const/4 v1, 0x0

    if-nez v0, :cond_1c

    iget-object v0, p0, Ll6/i;->r:Ll6/b;

    if-eqz v0, :cond_1c

    iget-object v2, v0, Ll6/b;->a:Ll5/h;

    instance-of v3, v2, Lv5/c0;

    if-nez v3, :cond_18

    instance-of v2, v2, Ls5/d;

    if-eqz v2, :cond_1c

    :cond_18
    iput-object v0, p0, Ll6/i;->C:Ll6/b;

    iput-boolean v1, p0, Ll6/i;->F:Z

    :cond_1c
    iget-object v0, p0, Ll6/i;->q:Lc7/l;

    iget-object v2, p0, Ll6/i;->p:Lc7/i;

    iget-boolean v3, p0, Ll6/i;->F:Z

    if-nez v3, :cond_25

    goto :goto_34

    :cond_25
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v3, p0, Ll6/i;->B:Z

    invoke-virtual {p0, v2, v0, v3}, Ll6/i;->e(Lc7/i;Lc7/l;Z)V

    iput v1, p0, Ll6/i;->E:I

    iput-boolean v1, p0, Ll6/i;->F:Z

    :goto_34
    iget-boolean v0, p0, Ll6/i;->G:Z

    if-nez v0, :cond_90

    iget-boolean v0, p0, Ll6/i;->t:Z

    const/4 v2, 0x1

    if-nez v0, :cond_8b

    :try_start_3d
    iget-object v0, p0, Ll6/i;->u:Ld7/g0;

    iget-boolean v3, p0, Ll6/i;->s:Z

    iget-wide v4, p0, Li6/e;->g:J

    monitor-enter v0
    :try_end_44
    .catch Ljava/lang/InterruptedException; {:try_start_3d .. :try_end_44} :catch_85

    :try_start_44
    iget-wide v6, v0, Ld7/g0;->a:J

    const-wide v8, 0x7ffffffffffffffeL

    cmp-long v10, v6, v8

    if-nez v10, :cond_50

    const/4 v1, 0x1

    :cond_50
    invoke-static {v1}, Ld7/a;->d(Z)V

    iget-wide v6, v0, Ld7/g0;->b:J
    :try_end_55
    .catchall {:try_start_44 .. :try_end_55} :catchall_6c

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v6, v8

    if-eqz v1, :cond_60

    :try_start_5e
    monitor-exit v0
    :try_end_5f
    .catch Ljava/lang/InterruptedException; {:try_start_5e .. :try_end_5f} :catch_85

    goto :goto_79

    :cond_60
    if-eqz v3, :cond_6e

    :try_start_62
    iget-object v1, v0, Ld7/g0;->d:Ljava/lang/ThreadLocal;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    goto :goto_78

    :catchall_6c
    move-exception v1

    goto :goto_83

    :cond_6e
    :goto_6e
    iget-wide v3, v0, Ld7/g0;->b:J

    cmp-long v1, v3, v8

    if-nez v1, :cond_78

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_77
    .catchall {:try_start_62 .. :try_end_77} :catchall_6c

    goto :goto_6e

    :cond_78
    :goto_78
    :try_start_78
    monitor-exit v0
    :try_end_79
    .catch Ljava/lang/InterruptedException; {:try_start_78 .. :try_end_79} :catch_85

    :goto_79
    iget-object v0, p0, Li6/e;->i:Lc7/b0;

    iget-object v1, p0, Li6/e;->b:Lc7/l;

    iget-boolean v3, p0, Ll6/i;->A:Z

    invoke-virtual {p0, v0, v1, v3}, Ll6/i;->e(Lc7/i;Lc7/l;Z)V

    goto :goto_8b

    :goto_83
    :try_start_83
    monitor-exit v0
    :try_end_84
    .catchall {:try_start_83 .. :try_end_84} :catchall_6c

    :try_start_84
    throw v1
    :try_end_85
    .catch Ljava/lang/InterruptedException; {:try_start_84 .. :try_end_85} :catch_85

    :catch_85
    new-instance v0, Ljava/io/InterruptedIOException;

    invoke-direct {v0}, Ljava/io/InterruptedIOException;-><init>()V

    throw v0

    :cond_8b
    :goto_8b
    iget-boolean v0, p0, Ll6/i;->G:Z

    xor-int/2addr v0, v2

    iput-boolean v0, p0, Ll6/i;->H:Z

    :cond_90
    return-void
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Ll6/i;->G:Z

    return-void
.end method

.method public final d()Z
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public final e(Lc7/i;Lc7/l;Z)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "output"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p3, :cond_a

    iget p3, p0, Ll6/i;->E:I

    if-eqz p3, :cond_8

    const/4 v0, 0x1

    :cond_8
    move-object p3, p2

    goto :goto_11

    :cond_a
    iget p3, p0, Ll6/i;->E:I

    int-to-long v1, p3

    invoke-virtual {p2, v1, v2}, Lc7/l;->b(J)Lc7/l;

    move-result-object p3

    :goto_11
    :try_start_11
    invoke-virtual {p0, p1, p3}, Ll6/i;->h(Lc7/i;Lc7/l;)Ll5/e;

    move-result-object p3

    if-eqz v0, :cond_21

    iget v0, p0, Ll6/i;->E:I

    invoke-virtual {p3, v0}, Ll5/e;->n(I)V
    :try_end_1c
    .catch Lc7/j; {:try_start_11 .. :try_end_1c} :catch_1f
    .catchall {:try_start_11 .. :try_end_1c} :catchall_1d

    goto :goto_21

    :catchall_1d
    move-exception p2

    goto :goto_7e

    :catch_1f
    move-exception p2

    goto :goto_61

    :cond_21
    :goto_21
    :try_start_21
    iget-boolean v0, p0, Ll6/i;->G:Z

    if-nez v0, :cond_36

    iget-object v0, p0, Ll6/i;->C:Ll6/b;

    iget-object v0, v0, Ll6/b;->a:Ll5/h;

    sget-object v1, Ll6/b;->d:Ll5/t;

    invoke-interface {v0, p3, v1}, Ll5/h;->i(Ll5/i;Ll5/t;)I

    move-result v0
    :try_end_2f
    .catch Ljava/io/EOFException; {:try_start_21 .. :try_end_2f} :catch_34
    .catchall {:try_start_21 .. :try_end_2f} :catchall_32

    if-nez v0, :cond_36

    goto :goto_21

    :catchall_32
    move-exception v0

    goto :goto_58

    :catch_34
    move-exception v0

    goto :goto_3b

    :cond_36
    :try_start_36
    iget-wide v0, p3, Ll5/e;->d:J

    :goto_38
    iget-wide p2, p2, Lc7/l;->e:J
    :try_end_3a
    .catch Lc7/j; {:try_start_36 .. :try_end_3a} :catch_1f
    .catchall {:try_start_36 .. :try_end_3a} :catchall_1d

    goto :goto_4f

    :goto_3b
    :try_start_3b
    iget-object v1, p0, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    iget v1, v1, Lcom/google/android/exoplayer2/Format;->e:I

    and-int/lit16 v1, v1, 0x4000

    if-eqz v1, :cond_57

    iget-object v0, p0, Ll6/i;->C:Ll6/b;

    iget-object v0, v0, Ll6/b;->a:Ll5/h;

    const-wide/16 v1, 0x0

    invoke-interface {v0, v1, v2, v1, v2}, Ll5/h;->b(JJ)V
    :try_end_4c
    .catchall {:try_start_3b .. :try_end_4c} :catchall_32

    :try_start_4c
    iget-wide v0, p3, Ll5/e;->d:J

    goto :goto_38

    :goto_4f
    sub-long/2addr v0, p2

    long-to-int p2, v0

    iput p2, p0, Ll6/i;->E:I
    :try_end_53
    .catch Lc7/j; {:try_start_4c .. :try_end_53} :catch_1f
    .catchall {:try_start_4c .. :try_end_53} :catchall_1d

    invoke-static {p1}, Ld7/j0;->h(Lc7/i;)V

    return-void

    :cond_57
    :try_start_57
    throw v0
    :try_end_58
    .catchall {:try_start_57 .. :try_end_58} :catchall_32

    :goto_58
    :try_start_58
    iget-wide v1, p3, Ll5/e;->d:J

    iget-wide p2, p2, Lc7/l;->e:J

    sub-long/2addr v1, p2

    long-to-int p2, v1

    iput p2, p0, Ll6/i;->E:I

    throw v0
    :try_end_61
    .catch Lc7/j; {:try_start_58 .. :try_end_61} :catch_1f
    .catchall {:try_start_58 .. :try_end_61} :catchall_1d

    :goto_61
    :try_start_61
    iget-object p3, p0, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    iget-object p3, p3, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-static {p3}, Ld7/s;->k(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_7d

    iget p3, p2, Lc7/j;->a:I
    :try_end_6d
    .catchall {:try_start_61 .. :try_end_6d} :catchall_1d

    const/16 v0, 0x7d4

    if-eq p3, v0, :cond_79

    const/16 v0, 0x7d6

    if-eq p3, v0, :cond_79

    const/16 v0, 0x7d5

    if-ne p3, v0, :cond_7d

    :cond_79
    invoke-static {p1}, Ld7/j0;->h(Lc7/i;)V

    return-void

    :cond_7d
    :try_start_7d
    throw p2
    :try_end_7e
    .catchall {:try_start_7d .. :try_end_7e} :catchall_1d

    :goto_7e
    invoke-static {p1}, Ld7/j0;->h(Lc7/i;)V

    throw p2
.end method

.method public final g(I)I
    .registers 3

    iget-boolean v0, p0, Ll6/i;->n:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ld7/a;->d(Z)V

    iget-object v0, p0, Ll6/i;->I:Lq9/r;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    if-lt p1, v0, :cond_11

    const/4 p1, 0x0

    return p1

    :cond_11
    iget-object v0, p0, Ll6/i;->I:Lq9/r;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public final h(Lc7/i;Lc7/l;)Ll5/e;
    .registers 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "extractor"
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "output"
        }
    .end annotation

    move-object/from16 v0, p2

    invoke-interface/range {p1 .. p2}, Lc7/i;->m(Lc7/l;)J

    move-result-wide v5

    new-instance v13, Ll5/e;

    iget-wide v3, v0, Lc7/l;->e:J

    move-object v2, p1

    move-object v1, v13

    invoke-direct/range {v1 .. v6}, Ll5/e;-><init>(Lc7/g;JJ)V

    iget-object v1, p0, Ll6/i;->C:Ll6/b;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_181

    iget-object v1, p0, Ll6/i;->z:Ld7/x;

    iput v3, v13, Ll5/e;->f:I

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    const/16 v6, 0xa

    :try_start_20
    invoke-virtual {v1, v6}, Ld7/x;->x(I)V

    iget-object v7, v1, Ld7/x;->a:[B

    invoke-virtual {v13, v7, v3, v6, v3}, Ll5/e;->b([BIIZ)Z
    :try_end_28
    .catch Ljava/io/EOFException; {:try_start_20 .. :try_end_28} :catch_8f

    invoke-virtual {v1}, Ld7/x;->s()I

    move-result v7

    const v8, 0x494433

    if-eq v7, v8, :cond_33

    :cond_31
    :goto_31
    move-wide v6, v4

    goto :goto_91

    :cond_33
    const/4 v7, 0x3

    invoke-virtual {v1, v7}, Ld7/x;->B(I)V

    invoke-virtual {v1}, Ld7/x;->p()I

    move-result v7

    add-int/lit8 v8, v7, 0xa

    iget-object v9, v1, Ld7/x;->a:[B

    array-length v10, v9

    if-le v8, v10, :cond_4a

    invoke-virtual {v1, v8}, Ld7/x;->x(I)V

    iget-object v8, v1, Ld7/x;->a:[B

    invoke-static {v9, v3, v8, v3, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_4a
    iget-object v8, v1, Ld7/x;->a:[B

    invoke-virtual {v13, v8, v6, v7, v3}, Ll5/e;->b([BIIZ)Z

    iget-object v6, p0, Ll6/i;->y:Lc6/a;

    iget-object v8, v1, Ld7/x;->a:[B

    invoke-virtual {v6, v7, v8}, Lc6/a;->s(I[B)Lcom/google/android/exoplayer2/metadata/Metadata;

    move-result-object v6

    if-nez v6, :cond_5a

    goto :goto_31

    :cond_5a
    iget-object v6, v6, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length v7, v6

    const/4 v8, 0x0

    :goto_5e
    if-ge v8, v7, :cond_31

    aget-object v9, v6, v8

    instance-of v10, v9, Lcom/google/android/exoplayer2/metadata/id3/PrivFrame;

    if-eqz v10, :cond_8c

    check-cast v9, Lcom/google/android/exoplayer2/metadata/id3/PrivFrame;

    const-string v10, "com.apple.streaming.transportStreamTimestamp"

    iget-object v11, v9, Lcom/google/android/exoplayer2/metadata/id3/PrivFrame;->b:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8c

    iget-object v6, v9, Lcom/google/android/exoplayer2/metadata/id3/PrivFrame;->c:[B

    iget-object v7, v1, Ld7/x;->a:[B

    const/16 v8, 0x8

    invoke-static {v6, v3, v7, v3, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {v1, v3}, Ld7/x;->A(I)V

    invoke-virtual {v1, v8}, Ld7/x;->z(I)V

    invoke-virtual {v1}, Ld7/x;->k()J

    move-result-wide v6

    const-wide v8, 0x1ffffffffL

    and-long/2addr v6, v8

    goto :goto_91

    :cond_8c
    add-int/lit8 v8, v8, 0x1

    goto :goto_5e

    :catch_8f
    nop

    goto :goto_31

    :goto_91
    iput v3, v13, Ll5/e;->f:I

    iget-object v1, p0, Ll6/i;->r:Ll6/b;

    if-eqz v1, :cond_fc

    iget-object v0, v1, Ll6/b;->a:Ll5/h;

    iget-object v8, v1, Ll6/b;->c:Ld7/g0;

    iget-object v1, v1, Ll6/b;->b:Lcom/google/android/exoplayer2/Format;

    instance-of v9, v0, Lv5/c0;

    if-nez v9, :cond_a8

    instance-of v9, v0, Ls5/d;

    if-eqz v9, :cond_a6

    goto :goto_a8

    :cond_a6
    const/4 v9, 0x0

    goto :goto_a9

    :cond_a8
    :goto_a8
    const/4 v9, 0x1

    :goto_a9
    xor-int/2addr v9, v2

    invoke-static {v9}, Ld7/a;->d(Z)V

    instance-of v9, v0, Ll6/n;

    if-eqz v9, :cond_b9

    new-instance v0, Ll6/n;

    iget-object v9, v1, Lcom/google/android/exoplayer2/Format;->c:Ljava/lang/String;

    invoke-direct {v0, v9, v8}, Ll6/n;-><init>(Ljava/lang/String;Ld7/g0;)V

    goto :goto_e1

    :cond_b9
    instance-of v9, v0, Lv5/e;

    if-eqz v9, :cond_c3

    new-instance v0, Lv5/e;

    invoke-direct {v0, v3}, Lv5/e;-><init>(I)V

    goto :goto_e1

    :cond_c3
    instance-of v9, v0, Lv5/a;

    if-eqz v9, :cond_cd

    new-instance v0, Lv5/a;

    invoke-direct {v0}, Lv5/a;-><init>()V

    goto :goto_e1

    :cond_cd
    instance-of v9, v0, Lv5/c;

    if-eqz v9, :cond_d7

    new-instance v0, Lv5/c;

    invoke-direct {v0}, Lv5/c;-><init>()V

    goto :goto_e1

    :cond_d7
    instance-of v9, v0, Lr5/d;

    if-eqz v9, :cond_e8

    new-instance v0, Lr5/d;

    const/4 v9, 0x0

    invoke-direct {v0, v9}, Lr5/d;-><init>(I)V

    :goto_e1
    new-instance v9, Ll6/b;

    invoke-direct {v9, v0, v1, v8}, Ll6/b;-><init>(Ll5/h;Lcom/google/android/exoplayer2/Format;Ld7/g0;)V

    move-wide v0, v6

    goto :goto_10f

    :cond_e8
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Unexpected extractor type for recreation: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_fc
    iget-object v8, v0, Lc7/l;->a:Landroid/net/Uri;

    iget-object v11, p0, Ll6/i;->u:Ld7/g0;

    invoke-interface {p1}, Lc7/i;->c()Ljava/util/Map;

    move-result-object v12

    move-wide v0, v6

    iget-object v7, p0, Ll6/i;->v:Ll6/h;

    iget-object v9, p0, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    iget-object v10, p0, Ll6/i;->w:Ljava/util/List;

    invoke-interface/range {v7 .. v13}, Ll6/h;->a(Landroid/net/Uri;Lcom/google/android/exoplayer2/Format;Ljava/util/List;Ld7/g0;Ljava/util/Map;Ll5/e;)Ll6/b;

    move-result-object v9

    :goto_10f
    iput-object v9, p0, Ll6/i;->C:Ll6/b;

    iget-object v6, v9, Ll6/b;->a:Ll5/h;

    instance-of v7, v6, Lv5/e;

    if-nez v7, :cond_145

    instance-of v7, v6, Lv5/a;

    if-nez v7, :cond_145

    instance-of v7, v6, Lv5/c;

    if-nez v7, :cond_145

    instance-of v6, v6, Lr5/d;

    if-eqz v6, :cond_124

    goto :goto_145

    :cond_124
    iget-object v0, p0, Ll6/i;->D:Ll6/l;

    iget-wide v4, v0, Ll6/l;->U:J

    const-wide/16 v6, 0x0

    cmp-long v1, v4, v6

    if-eqz v1, :cond_171

    iput-wide v6, v0, Ll6/l;->U:J

    iget-object v0, v0, Ll6/l;->u:[Ll6/l$b;

    array-length v1, v0

    const/4 v4, 0x0

    :goto_134
    if-ge v4, v1, :cond_171

    aget-object v5, v0, v4

    iget-wide v8, v5, Lg6/z;->G:J

    cmp-long v10, v8, v6

    if-eqz v10, :cond_142

    iput-wide v6, v5, Lg6/z;->G:J

    iput-boolean v2, v5, Lg6/z;->A:Z

    :cond_142
    add-int/lit8 v4, v4, 0x1

    goto :goto_134

    :cond_145
    :goto_145
    iget-object v6, p0, Ll6/i;->D:Ll6/l;

    cmp-long v7, v0, v4

    if-eqz v7, :cond_152

    iget-object v4, p0, Ll6/i;->u:Ld7/g0;

    invoke-virtual {v4, v0, v1}, Ld7/g0;->b(J)J

    move-result-wide v0

    goto :goto_154

    :cond_152
    iget-wide v0, p0, Li6/e;->g:J

    :goto_154
    iget-wide v4, v6, Ll6/l;->U:J

    cmp-long v7, v4, v0

    if-eqz v7, :cond_171

    iput-wide v0, v6, Ll6/l;->U:J

    iget-object v4, v6, Ll6/l;->u:[Ll6/l$b;

    array-length v5, v4

    const/4 v6, 0x0

    :goto_160
    if-ge v6, v5, :cond_171

    aget-object v7, v4, v6

    iget-wide v8, v7, Lg6/z;->G:J

    cmp-long v10, v8, v0

    if-eqz v10, :cond_16e

    iput-wide v0, v7, Lg6/z;->G:J

    iput-boolean v2, v7, Lg6/z;->A:Z

    :cond_16e
    add-int/lit8 v6, v6, 0x1

    goto :goto_160

    :cond_171
    iget-object v0, p0, Ll6/i;->D:Ll6/l;

    iget-object v0, v0, Ll6/l;->w:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    iget-object v0, p0, Ll6/i;->C:Ll6/b;

    iget-object v1, p0, Ll6/i;->D:Ll6/l;

    iget-object v0, v0, Ll6/b;->a:Ll5/h;

    invoke-interface {v0, v1}, Ll5/h;->e(Ll5/j;)V

    :cond_181
    iget-object v0, p0, Ll6/i;->D:Ll6/l;

    iget-object v1, v0, Ll6/l;->V:Lcom/google/android/exoplayer2/drm/DrmInitData;

    iget-object v4, p0, Ll6/i;->x:Lcom/google/android/exoplayer2/drm/DrmInitData;

    invoke-static {v1, v4}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a3

    iput-object v4, v0, Ll6/l;->V:Lcom/google/android/exoplayer2/drm/DrmInitData;

    :goto_18f
    iget-object v1, v0, Ll6/l;->u:[Ll6/l$b;

    array-length v5, v1

    if-ge v3, v5, :cond_1a3

    iget-object v5, v0, Ll6/l;->N:[Z

    aget-boolean v5, v5, v3

    if-eqz v5, :cond_1a0

    aget-object v1, v1, v3

    iput-object v4, v1, Ll6/l$b;->J:Lcom/google/android/exoplayer2/drm/DrmInitData;

    iput-boolean v2, v1, Lg6/z;->A:Z

    :cond_1a0
    add-int/lit8 v3, v3, 0x1

    goto :goto_18f

    :cond_1a3
    return-object v13
.end method
