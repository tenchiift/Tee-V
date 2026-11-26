###### Class e5.t (e5.t)
.class public final Le5/t;
.super Ljava/lang/Object;

# interfaces
.implements Le5/m;


# instance fields
.field public A:J

.field public B:J

.field public C:I

.field public D:Z

.field public E:Z

.field public F:J

.field public G:F

.field public H:[Le5/g;

.field public I:[Ljava/nio/ByteBuffer;

.field public J:Ljava/nio/ByteBuffer;

.field public K:I

.field public L:Ljava/nio/ByteBuffer;

.field public M:[B

.field public N:I

.field public O:I

.field public P:Z

.field public Q:Z

.field public R:Z

.field public S:Z

.field public T:I

.field public U:Le5/p;

.field public V:Z

.field public W:J

.field public X:Z

.field public Y:Z

.field public final a:Le5/e;

.field public final b:Le5/t$c;

.field public final c:Z

.field public final d:Le5/r;

.field public final e:Le5/c0;

.field public final f:[Le5/g;

.field public final g:[Le5/g;

.field public final h:Landroid/os/ConditionVariable;

.field public final i:Le5/o;

.field public final j:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Le5/t$d;",
            ">;"
        }
    .end annotation
.end field

.field public final k:Z

.field public l:Le5/t$g;

.field public final m:Le5/t$e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Le5/t$e<",
            "Le5/m$b;",
            ">;"
        }
    .end annotation
.end field

.field public final n:Le5/t$e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Le5/t$e<",
            "Le5/m$e;",
            ">;"
        }
    .end annotation
.end field

.field public o:Le5/m$c;

.field public p:Le5/t$b;

.field public q:Le5/t$b;

.field public r:Landroid/media/AudioTrack;

.field public s:Le5/d;

.field public t:Le5/t$d;

.field public u:Le5/t$d;

.field public v:Lc5/f1;

.field public w:Ljava/nio/ByteBuffer;

.field public x:I

.field public y:J

.field public z:J


# direct methods
.method public constructor <init>(Le5/e;Le5/t$c;)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le5/t;->a:Le5/e;

    iput-object p2, p0, Le5/t;->b:Le5/t$c;

    sget p1, Ld7/j0;->a:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Le5/t;->c:Z

    iput-boolean p1, p0, Le5/t;->k:Z

    new-instance v0, Landroid/os/ConditionVariable;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/os/ConditionVariable;-><init>(Z)V

    iput-object v0, p0, Le5/t;->h:Landroid/os/ConditionVariable;

    new-instance v0, Le5/o;

    new-instance v2, Le5/t$f;

    invoke-direct {v2, p0}, Le5/t$f;-><init>(Le5/t;)V

    invoke-direct {v0, v2}, Le5/o;-><init>(Le5/t$f;)V

    iput-object v0, p0, Le5/t;->i:Le5/o;

    new-instance v0, Le5/r;

    invoke-direct {v0}, Le5/q;-><init>()V

    iput-object v0, p0, Le5/t;->d:Le5/r;

    new-instance v2, Le5/c0;

    invoke-direct {v2}, Le5/q;-><init>()V

    sget-object v3, Ld7/j0;->f:[B

    iput-object v3, v2, Le5/c0;->m:[B

    iput-object v2, p0, Le5/t;->e:Le5/c0;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Le5/y;

    invoke-direct {v4}, Le5/q;-><init>()V

    const/4 v5, 0x3

    new-array v5, v5, [Le5/q;

    aput-object v4, v5, p1

    aput-object v0, v5, v1

    const/4 v0, 0x2

    aput-object v2, v5, v0

    invoke-static {v3, v5}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    iget-object p2, p2, Le5/t$c;->a:[Le5/g;

    invoke-static {v3, p2}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    new-array p2, p1, [Le5/g;

    invoke-virtual {v3, p2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Le5/g;

    iput-object p2, p0, Le5/t;->f:[Le5/g;

    new-instance p2, Le5/v;

    invoke-direct {p2}, Le5/q;-><init>()V

    new-array v0, v1, [Le5/g;

    aput-object p2, v0, p1

    iput-object v0, p0, Le5/t;->g:[Le5/g;

    const/high16 p2, 0x3f800000    # 1.0f

    iput p2, p0, Le5/t;->G:F

    sget-object p2, Le5/d;->b:Le5/d;

    iput-object p2, p0, Le5/t;->s:Le5/d;

    iput p1, p0, Le5/t;->T:I

    new-instance p2, Le5/p;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Le5/t;->U:Le5/p;

    new-instance v0, Le5/t$d;

    sget-object v1, Lc5/f1;->d:Lc5/f1;

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v2, 0x0

    invoke-direct/range {v0 .. v6}, Le5/t$d;-><init>(Lc5/f1;ZJJ)V

    iput-object v0, p0, Le5/t;->u:Le5/t$d;

    iput-object v1, p0, Le5/t;->v:Lc5/f1;

    const/4 p2, -0x1

    iput p2, p0, Le5/t;->O:I

    new-array p2, p1, [Le5/g;

    iput-object p2, p0, Le5/t;->H:[Le5/g;

    new-array p1, p1, [Ljava/nio/ByteBuffer;

    iput-object p1, p0, Le5/t;->I:[Ljava/nio/ByteBuffer;

    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Le5/t;->j:Ljava/util/ArrayDeque;

    new-instance p1, Le5/t$e;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le5/t;->m:Le5/t$e;

    new-instance p1, Le5/t$e;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le5/t;->n:Le5/t$e;

    return-void
.end method

.method public constructor <init>(Le5/e;[Le5/g;)V
    .registers 4

    new-instance v0, Le5/t$c;

    invoke-direct {v0, p2}, Le5/t$c;-><init>([Le5/g;)V

    invoke-direct {p0, p1, v0}, Le5/t;-><init>(Le5/e;Le5/t$c;)V

    return-void
.end method

.method public static s(III)Landroid/media/AudioFormat;
    .registers 4

    new-instance v0, Landroid/media/AudioFormat$Builder;

    invoke-direct {v0}, Landroid/media/AudioFormat$Builder;-><init>()V

    invoke-virtual {v0, p0}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object p0

    return-object p0
.end method

.method public static t(Lcom/google/android/exoplayer2/Format;Le5/e;)Landroid/util/Pair;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/exoplayer2/Format;",
            "Le5/e;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_5

    goto/16 :goto_c9

    :cond_5
    iget-object v1, p1, Le5/e;->a:[I

    iget-object v2, p0, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, p0, Lcom/google/android/exoplayer2/Format;->i:Ljava/lang/String;

    invoke-static {v2, v3}, Ld7/s;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x5

    const/4 v4, 0x7

    const/4 v5, 0x6

    const/16 v6, 0x8

    const/16 v7, 0x12

    if-eq v2, v3, :cond_2b

    if-eq v2, v5, :cond_2b

    if-eq v2, v7, :cond_2b

    const/16 v8, 0x11

    if-eq v2, v8, :cond_2b

    if-eq v2, v4, :cond_2b

    if-eq v2, v6, :cond_2b

    const/16 v8, 0xe

    if-ne v2, v8, :cond_c9

    :cond_2b
    if-ne v2, v7, :cond_36

    invoke-static {v1, v7}, Ljava/util/Arrays;->binarySearch([II)I

    move-result v8

    if-ltz v8, :cond_34

    goto :goto_36

    :cond_34
    const/4 v2, 0x6

    goto :goto_40

    :cond_36
    :goto_36
    if-ne v2, v6, :cond_40

    invoke-static {v1, v6}, Ljava/util/Arrays;->binarySearch([II)I

    move-result v8

    if-ltz v8, :cond_3f

    goto :goto_40

    :cond_3f
    const/4 v2, 0x7

    :cond_40
    :goto_40
    invoke-static {v1, v2}, Ljava/util/Arrays;->binarySearch([II)I

    move-result v1

    if-ltz v1, :cond_d7

    const/4 v1, 0x3

    const/4 v8, 0x1

    if-ne v2, v7, :cond_97

    sget p1, Ld7/j0;->a:I

    const/16 v9, 0x1d

    if-lt p1, v9, :cond_95

    iget p0, p0, Lcom/google/android/exoplayer2/Format;->z:I

    new-instance p1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {p1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    invoke-virtual {p1, v8}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object p1

    const/16 v9, 0x8

    :goto_65
    if-lez v9, :cond_8a

    new-instance v10, Landroid/media/AudioFormat$Builder;

    invoke-direct {v10}, Landroid/media/AudioFormat$Builder;-><init>()V

    invoke-virtual {v10, v7}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    move-result-object v10

    invoke-virtual {v10, p0}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    move-result-object v10

    invoke-static {v9}, Ld7/j0;->p(I)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    move-result-object v10

    invoke-virtual {v10}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object v10

    invoke-static {v10, p1}, Landroid/media/AudioTrack;->isDirectPlaybackSupported(Landroid/media/AudioFormat;Landroid/media/AudioAttributes;)Z

    move-result v10

    if-eqz v10, :cond_87

    goto :goto_8b

    :cond_87
    add-int/lit8 v9, v9, -0x1

    goto :goto_65

    :cond_8a
    const/4 v9, 0x0

    :goto_8b
    if-nez v9, :cond_9e

    const-string p0, "DefaultAudioSink"

    const-string p1, "E-AC3 JOC encoding supported but no channel count supported"

    invoke-static {p0, p1}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_95
    const/4 v9, 0x6

    goto :goto_9e

    :cond_97
    iget v9, p0, Lcom/google/android/exoplayer2/Format;->y:I

    iget p0, p1, Le5/e;->b:I

    if-le v9, p0, :cond_9e

    goto :goto_c9

    :cond_9e
    :goto_9e
    sget p0, Ld7/j0;->a:I

    const/16 p1, 0x1c

    if-gt p0, p1, :cond_b1

    if-ne v9, v4, :cond_a9

    const/16 v5, 0x8

    goto :goto_b2

    :cond_a9
    if-eq v9, v1, :cond_b2

    const/4 p1, 0x4

    if-eq v9, p1, :cond_b2

    if-ne v9, v3, :cond_b1

    goto :goto_b2

    :cond_b1
    move v5, v9

    :cond_b2
    :goto_b2
    const/16 p1, 0x1a

    if-gt p0, p1, :cond_c3

    const-string p0, "fugu"

    sget-object p1, Ld7/j0;->b:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c3

    if-ne v5, v8, :cond_c3

    const/4 v5, 0x2

    :cond_c3
    invoke-static {v5}, Ld7/j0;->p(I)I

    move-result p0

    if-nez p0, :cond_ca

    :cond_c9
    :goto_c9
    return-object v0

    :cond_ca
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    :cond_d7
    return-object v0
.end method

.method public static z(Landroid/media/AudioTrack;)Z
    .registers 3

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_e

    invoke-virtual {p0}, Landroid/media/AudioTrack;->isOffloadedPlayback()Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final A()V
    .registers 8

    iget-boolean v0, p0, Le5/t;->Q:Z

    if-nez v0, :cond_27

    const/4 v0, 0x1

    iput-boolean v0, p0, Le5/t;->Q:Z

    invoke-virtual {p0}, Le5/t;->w()J

    move-result-wide v0

    iget-object v2, p0, Le5/t;->i:Le5/o;

    invoke-virtual {v2}, Le5/o;->a()J

    move-result-wide v3

    iput-wide v3, v2, Le5/o;->z:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    mul-long v3, v3, v5

    iput-wide v3, v2, Le5/o;->x:J

    iput-wide v0, v2, Le5/o;->A:J

    iget-object v0, p0, Le5/t;->r:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->stop()V

    const/4 v0, 0x0

    iput v0, p0, Le5/t;->x:I

    :cond_27
    return-void
.end method

.method public final B(J)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Le5/m$e;
        }
    .end annotation

    iget-object v0, p0, Le5/t;->H:[Le5/g;

    array-length v0, v0

    move v1, v0

    :goto_4
    if-ltz v1, :cond_42

    if-lez v1, :cond_f

    iget-object v2, p0, Le5/t;->I:[Ljava/nio/ByteBuffer;

    add-int/lit8 v3, v1, -0x1

    aget-object v2, v2, v3

    goto :goto_16

    :cond_f
    iget-object v2, p0, Le5/t;->J:Ljava/nio/ByteBuffer;

    if-eqz v2, :cond_14

    goto :goto_16

    :cond_14
    sget-object v2, Le5/g;->a:Ljava/nio/ByteBuffer;

    :goto_16
    if-ne v1, v0, :cond_1c

    invoke-virtual {p0, v2, p1, p2}, Le5/t;->G(Ljava/nio/ByteBuffer;J)V

    goto :goto_38

    :cond_1c
    iget-object v3, p0, Le5/t;->H:[Le5/g;

    aget-object v3, v3, v1

    iget v4, p0, Le5/t;->O:I

    if-le v1, v4, :cond_27

    invoke-interface {v3, v2}, Le5/g;->b(Ljava/nio/ByteBuffer;)V

    :cond_27
    invoke-interface {v3}, Le5/g;->a()Ljava/nio/ByteBuffer;

    move-result-object v3

    iget-object v4, p0, Le5/t;->I:[Ljava/nio/ByteBuffer;

    aput-object v3, v4, v1

    invoke-virtual {v3}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result v3

    if-eqz v3, :cond_38

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_38
    :goto_38
    invoke-virtual {v2}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result v2

    if-eqz v2, :cond_3f

    goto :goto_42

    :cond_3f
    add-int/lit8 v1, v1, -0x1

    goto :goto_4

    :cond_42
    :goto_42
    return-void
.end method

.method public final C()V
    .registers 11

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Le5/t;->y:J

    iput-wide v0, p0, Le5/t;->z:J

    iput-wide v0, p0, Le5/t;->A:J

    iput-wide v0, p0, Le5/t;->B:J

    const/4 v2, 0x0

    iput-boolean v2, p0, Le5/t;->Y:Z

    iput v2, p0, Le5/t;->C:I

    new-instance v3, Le5/t$d;

    invoke-virtual {p0}, Le5/t;->u()Le5/t$d;

    move-result-object v4

    iget-object v4, v4, Le5/t$d;->a:Lc5/f1;

    invoke-virtual {p0}, Le5/t;->u()Le5/t$d;

    move-result-object v5

    iget-boolean v5, v5, Le5/t$d;->b:Z

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    invoke-direct/range {v3 .. v9}, Le5/t$d;-><init>(Lc5/f1;ZJJ)V

    iput-object v3, p0, Le5/t;->u:Le5/t$d;

    iput-wide v0, p0, Le5/t;->F:J

    const/4 v3, 0x0

    iput-object v3, p0, Le5/t;->t:Le5/t$d;

    iget-object v4, p0, Le5/t;->j:Ljava/util/ArrayDeque;

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->clear()V

    iput-object v3, p0, Le5/t;->J:Ljava/nio/ByteBuffer;

    iput v2, p0, Le5/t;->K:I

    iput-object v3, p0, Le5/t;->L:Ljava/nio/ByteBuffer;

    iput-boolean v2, p0, Le5/t;->Q:Z

    iput-boolean v2, p0, Le5/t;->P:Z

    const/4 v4, -0x1

    iput v4, p0, Le5/t;->O:I

    iput-object v3, p0, Le5/t;->w:Ljava/nio/ByteBuffer;

    iput v2, p0, Le5/t;->x:I

    iget-object v3, p0, Le5/t;->e:Le5/c0;

    iput-wide v0, v3, Le5/c0;->o:J

    :goto_45
    iget-object v0, p0, Le5/t;->H:[Le5/g;

    array-length v1, v0

    if-ge v2, v1, :cond_5a

    aget-object v0, v0, v2

    invoke-interface {v0}, Le5/g;->flush()V

    iget-object v1, p0, Le5/t;->I:[Ljava/nio/ByteBuffer;

    invoke-interface {v0}, Le5/g;->a()Ljava/nio/ByteBuffer;

    move-result-object v0

    aput-object v0, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_45

    :cond_5a
    return-void
.end method

.method public final D(Lc5/f1;Z)V
    .registers 11

    invoke-virtual {p0}, Le5/t;->u()Le5/t$d;

    move-result-object v0

    iget-object v1, v0, Le5/t$d;->a:Lc5/f1;

    invoke-virtual {p1, v1}, Lc5/f1;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    iget-boolean v0, v0, Le5/t$d;->b:Z

    if-eq p2, v0, :cond_11

    goto :goto_12

    :cond_11
    return-void

    :cond_12
    :goto_12
    new-instance v1, Le5/t$d;

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    move-object v2, p1

    move v3, p2

    invoke-direct/range {v1 .. v7}, Le5/t$d;-><init>(Lc5/f1;ZJJ)V

    invoke-virtual {p0}, Le5/t;->y()Z

    move-result p1

    if-eqz p1, :cond_2c

    iput-object v1, p0, Le5/t;->t:Le5/t$d;

    return-void

    :cond_2c
    iput-object v1, p0, Le5/t;->u:Le5/t$d;

    return-void
.end method

.method public final E(Lc5/f1;)V
    .registers 4

    invoke-virtual {p0}, Le5/t;->y()Z

    move-result v0

    if-eqz v0, :cond_54

    new-instance v0, Landroid/media/PlaybackParams;

    invoke-direct {v0}, Landroid/media/PlaybackParams;-><init>()V

    invoke-virtual {v0}, Landroid/media/PlaybackParams;->allowDefaults()Landroid/media/PlaybackParams;

    move-result-object v0

    iget v1, p1, Lc5/f1;->a:F

    invoke-virtual {v0, v1}, Landroid/media/PlaybackParams;->setSpeed(F)Landroid/media/PlaybackParams;

    move-result-object v0

    iget p1, p1, Lc5/f1;->b:F

    invoke-virtual {v0, p1}, Landroid/media/PlaybackParams;->setPitch(F)Landroid/media/PlaybackParams;

    move-result-object p1

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/media/PlaybackParams;->setAudioFallbackMode(I)Landroid/media/PlaybackParams;

    move-result-object p1

    :try_start_20
    iget-object v0, p0, Le5/t;->r:Landroid/media/AudioTrack;

    invoke-virtual {v0, p1}, Landroid/media/AudioTrack;->setPlaybackParams(Landroid/media/PlaybackParams;)V
    :try_end_25
    .catch Ljava/lang/IllegalArgumentException; {:try_start_20 .. :try_end_25} :catch_26

    goto :goto_2e

    :catch_26
    move-exception p1

    const-string v0, "DefaultAudioSink"

    const-string v1, "Failed to set playback params"

    invoke-static {p1, v0, v1}, Ld7/p;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    :goto_2e
    new-instance p1, Lc5/f1;

    iget-object v0, p0, Le5/t;->r:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->getPlaybackParams()Landroid/media/PlaybackParams;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/PlaybackParams;->getSpeed()F

    move-result v0

    iget-object v1, p0, Le5/t;->r:Landroid/media/AudioTrack;

    invoke-virtual {v1}, Landroid/media/AudioTrack;->getPlaybackParams()Landroid/media/PlaybackParams;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/PlaybackParams;->getPitch()F

    move-result v1

    invoke-direct {p1, v0, v1}, Lc5/f1;-><init>(FF)V

    iget v0, p1, Lc5/f1;->a:F

    iget-object v1, p0, Le5/t;->i:Le5/o;

    iput v0, v1, Le5/o;->j:F

    iget-object v0, v1, Le5/o;->f:Le5/n;

    if-eqz v0, :cond_54

    invoke-virtual {v0}, Le5/n;->a()V

    :cond_54
    iput-object p1, p0, Le5/t;->v:Lc5/f1;

    return-void
.end method

.method public final F()Z
    .registers 3

    iget-boolean v0, p0, Le5/t;->V:Z

    if-nez v0, :cond_2c

    iget-object v0, p0, Le5/t;->q:Le5/t$b;

    iget-object v0, v0, Le5/t$b;->a:Lcom/google/android/exoplayer2/Format;

    iget-object v0, v0, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    const-string v1, "audio/raw"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    iget-object v0, p0, Le5/t;->q:Le5/t$b;

    iget-object v0, v0, Le5/t$b;->a:Lcom/google/android/exoplayer2/Format;

    iget v0, v0, Lcom/google/android/exoplayer2/Format;->A:I

    iget-boolean v1, p0, Le5/t;->c:Z

    if-eqz v1, :cond_2a

    sget v1, Ld7/j0;->a:I

    const/high16 v1, 0x20000000

    if-eq v0, v1, :cond_2c

    const/high16 v1, 0x30000000

    if-eq v0, v1, :cond_2c

    const/4 v1, 0x4

    if-ne v0, v1, :cond_2a

    goto :goto_2c

    :cond_2a
    const/4 v0, 0x1

    return v0

    :cond_2c
    :goto_2c
    const/4 v0, 0x0

    return v0
.end method

.method public final G(Ljava/nio/ByteBuffer;J)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Le5/m$e;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_19c

    :cond_8
    iget-object v0, p0, Le5/t;->L:Ljava/nio/ByteBuffer;

    const/16 v1, 0x15

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_19

    if-ne v0, p1, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    invoke-static {v0}, Ld7/a;->b(Z)V

    goto :goto_3c

    :cond_19
    iput-object p1, p0, Le5/t;->L:Ljava/nio/ByteBuffer;

    sget v0, Ld7/j0;->a:I

    if-ge v0, v1, :cond_3c

    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    iget-object v4, p0, Le5/t;->M:[B

    if-eqz v4, :cond_2a

    array-length v4, v4

    if-ge v4, v0, :cond_2e

    :cond_2a
    new-array v4, v0, [B

    iput-object v4, p0, Le5/t;->M:[B

    :cond_2e
    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result v4

    iget-object v5, p0, Le5/t;->M:[B

    invoke-virtual {p1, v5, v3, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iput v3, p0, Le5/t;->N:I

    :cond_3c
    :goto_3c
    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v8

    sget v0, Ld7/j0;->a:I

    iget-object v4, p0, Le5/t;->i:Le5/o;

    if-ge v0, v1, :cond_7a

    iget-wide p2, p0, Le5/t;->A:J

    invoke-virtual {v4}, Le5/o;->a()J

    move-result-wide v5

    iget v1, v4, Le5/o;->d:I

    int-to-long v9, v1

    mul-long v5, v5, v9

    sub-long/2addr p2, v5

    long-to-int p3, p2

    iget p2, v4, Le5/o;->e:I

    sub-int/2addr p2, p3

    if-lez p2, :cond_76

    invoke-static {v8, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    iget-object p3, p0, Le5/t;->r:Landroid/media/AudioTrack;

    iget-object v1, p0, Le5/t;->M:[B

    iget v5, p0, Le5/t;->N:I

    invoke-virtual {p3, v1, v5, p2}, Landroid/media/AudioTrack;->write([BII)I

    move-result p2

    if-lez p2, :cond_77

    iget p3, p0, Le5/t;->N:I

    add-int/2addr p3, p2

    iput p3, p0, Le5/t;->N:I

    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result p3

    add-int/2addr p3, p2

    invoke-virtual {p1, p3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_77

    :cond_76
    const/4 p2, 0x0

    :cond_77
    :goto_77
    move-object v7, p1

    goto/16 :goto_102

    :cond_7a
    iget-boolean v1, p0, Le5/t;->V:Z

    if-eqz v1, :cond_fb

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, p2, v5

    if-eqz v1, :cond_89

    const/4 v1, 0x1

    goto :goto_8a

    :cond_89
    const/4 v1, 0x0

    :goto_8a
    invoke-static {v1}, Ld7/a;->d(Z)V

    iget-object v6, p0, Le5/t;->r:Landroid/media/AudioTrack;

    const/16 v1, 0x1a

    const-wide/16 v9, 0x3e8

    if-lt v0, v1, :cond_a0

    move-wide v10, v9

    const/4 v9, 0x1

    mul-long v10, v10, p2

    move-object v7, p1

    invoke-virtual/range {v6 .. v11}, Landroid/media/AudioTrack;->write(Ljava/nio/ByteBuffer;IIJ)I

    move-result p1

    :goto_9e
    move p2, p1

    goto :goto_102

    :cond_a0
    move-object v7, p1

    move-wide v10, v9

    iget-object p1, p0, Le5/t;->w:Ljava/nio/ByteBuffer;

    if-nez p1, :cond_bb

    const/16 p1, 0x10

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Le5/t;->w:Ljava/nio/ByteBuffer;

    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    iget-object p1, p0, Le5/t;->w:Ljava/nio/ByteBuffer;

    const v1, 0x55550001

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    :cond_bb
    iget p1, p0, Le5/t;->x:I

    if-nez p1, :cond_d5

    iget-object p1, p0, Le5/t;->w:Ljava/nio/ByteBuffer;

    const/4 v1, 0x4

    invoke-virtual {p1, v1, v8}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    iget-object p1, p0, Le5/t;->w:Ljava/nio/ByteBuffer;

    const/16 v1, 0x8

    mul-long p2, p2, v10

    invoke-virtual {p1, v1, p2, p3}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    iget-object p1, p0, Le5/t;->w:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iput v8, p0, Le5/t;->x:I

    :cond_d5
    iget-object p1, p0, Le5/t;->w:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result p1

    if-lez p1, :cond_ec

    iget-object p2, p0, Le5/t;->w:Ljava/nio/ByteBuffer;

    invoke-virtual {v6, p2, p1, v2}, Landroid/media/AudioTrack;->write(Ljava/nio/ByteBuffer;II)I

    move-result p2

    if-gez p2, :cond_e8

    iput v3, p0, Le5/t;->x:I

    goto :goto_102

    :cond_e8
    if-ge p2, p1, :cond_ec

    const/4 p2, 0x0

    goto :goto_102

    :cond_ec
    invoke-virtual {v6, v7, v8, v2}, Landroid/media/AudioTrack;->write(Ljava/nio/ByteBuffer;II)I

    move-result p1

    if-gez p1, :cond_f5

    iput v3, p0, Le5/t;->x:I

    goto :goto_9e

    :cond_f5
    iget p2, p0, Le5/t;->x:I

    sub-int/2addr p2, p1

    iput p2, p0, Le5/t;->x:I

    goto :goto_9e

    :cond_fb
    move-object v7, p1

    iget-object p1, p0, Le5/t;->r:Landroid/media/AudioTrack;

    invoke-virtual {p1, v7, v8, v2}, Landroid/media/AudioTrack;->write(Ljava/nio/ByteBuffer;II)I

    move-result p2

    :goto_102
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iput-wide v5, p0, Le5/t;->W:J

    iget-object p1, p0, Le5/t;->n:Le5/t$e;

    if-gez p2, :cond_13b

    const/16 p3, 0x18

    if-lt v0, p3, :cond_113

    const/4 p3, -0x6

    if-eq p2, p3, :cond_117

    :cond_113
    const/16 p3, -0x20

    if-ne p2, p3, :cond_118

    :cond_117
    const/4 v3, 0x1

    :cond_118
    if-eqz v3, :cond_122

    iget-object p3, p0, Le5/t;->q:Le5/t$b;

    iget p3, p3, Le5/t$b;->c:I

    if-ne p3, v2, :cond_122

    iput-boolean v2, p0, Le5/t;->X:Z

    :cond_122
    new-instance p3, Le5/m$e;

    iget-object v0, p0, Le5/t;->q:Le5/t$b;

    iget-object v0, v0, Le5/t$b;->a:Lcom/google/android/exoplayer2/Format;

    invoke-direct {p3, p2, v0, v3}, Le5/m$e;-><init>(ILcom/google/android/exoplayer2/Format;Z)V

    iget-object p2, p0, Le5/t;->o:Le5/m$c;

    if-eqz p2, :cond_132

    invoke-interface {p2, p3}, Le5/m$c;->d(Ljava/lang/Exception;)V

    :cond_132
    iget-boolean p2, p3, Le5/m$e;->a:Z

    if-nez p2, :cond_13a

    invoke-virtual {p1, p3}, Le5/t$e;->a(Ljava/lang/Exception;)V

    return-void

    :cond_13a
    throw p3

    :cond_13b
    const/4 p3, 0x0

    iput-object p3, p1, Le5/t$e;->a:Ljava/lang/Exception;

    iget-object p1, p0, Le5/t;->r:Landroid/media/AudioTrack;

    invoke-static {p1}, Le5/t;->z(Landroid/media/AudioTrack;)Z

    move-result p1

    if-eqz p1, :cond_175

    iget-wide v0, p0, Le5/t;->B:J

    const-wide/16 v5, 0x0

    cmp-long p1, v0, v5

    if-lez p1, :cond_150

    iput-boolean v3, p0, Le5/t;->Y:Z

    :cond_150
    iget-boolean p1, p0, Le5/t;->R:Z

    if-eqz p1, :cond_175

    iget-object p1, p0, Le5/t;->o:Le5/m$c;

    if-eqz p1, :cond_175

    if-ge p2, v8, :cond_175

    iget-boolean p1, p0, Le5/t;->Y:Z

    if-nez p1, :cond_175

    invoke-virtual {v4}, Le5/o;->a()J

    move-result-wide v5

    sub-long/2addr v0, v5

    const-wide/32 v5, 0xf4240

    mul-long v0, v0, v5

    iget p1, v4, Le5/o;->g:I

    int-to-long v4, p1

    div-long/2addr v0, v4

    invoke-static {v0, v1}, Lc5/f;->c(J)J

    move-result-wide v0

    iget-object p1, p0, Le5/t;->o:Le5/m$c;

    invoke-interface {p1, v0, v1}, Le5/m$c;->b(J)V

    :cond_175
    iget-object p1, p0, Le5/t;->q:Le5/t$b;

    iget p1, p1, Le5/t$b;->c:I

    if-nez p1, :cond_181

    iget-wide v0, p0, Le5/t;->A:J

    int-to-long v4, p2

    add-long/2addr v0, v4

    iput-wide v0, p0, Le5/t;->A:J

    :cond_181
    if-ne p2, v8, :cond_19c

    if-eqz p1, :cond_19a

    iget-object p1, p0, Le5/t;->J:Ljava/nio/ByteBuffer;

    if-ne v7, p1, :cond_18a

    goto :goto_18b

    :cond_18a
    const/4 v2, 0x0

    :goto_18b
    invoke-static {v2}, Ld7/a;->d(Z)V

    iget-wide p1, p0, Le5/t;->B:J

    iget v0, p0, Le5/t;->C:I

    iget v1, p0, Le5/t;->K:I

    mul-int v0, v0, v1

    int-to-long v0, v0

    add-long/2addr p1, v0

    iput-wide p1, p0, Le5/t;->B:J

    :cond_19a
    iput-object p3, p0, Le5/t;->L:Ljava/nio/ByteBuffer;

    :cond_19c
    :goto_19c
    return-void
.end method

.method public final a()Z
    .registers 4

    invoke-virtual {p0}, Le5/t;->y()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Le5/t;->i:Le5/o;

    invoke-virtual {p0}, Le5/t;->w()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Le5/o;->b(J)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    return v0

    :cond_14
    const/4 v0, 0x0

    return v0
.end method

.method public final b(Le5/p;)V
    .registers 3

    iget-object v0, p0, Le5/t;->U:Le5/p;

    invoke-virtual {v0, p1}, Le5/p;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Le5/t;->r:Landroid/media/AudioTrack;

    if-eqz v0, :cond_15

    iget-object v0, p0, Le5/t;->U:Le5/p;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_15
    iput-object p1, p0, Le5/t;->U:Le5/p;

    return-void
.end method

.method public final c(I)V
    .registers 3

    iget v0, p0, Le5/t;->T:I

    if-eq v0, p1, :cond_10

    iput p1, p0, Le5/t;->T:I

    if-eqz p1, :cond_a

    const/4 p1, 0x1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    iput-boolean p1, p0, Le5/t;->S:Z

    invoke-virtual {p0}, Le5/t;->flush()V

    :cond_10
    return-void
.end method

.method public final d(Lcom/google/android/exoplayer2/Format;[I)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Le5/m$a;
        }
    .end annotation

    iget-object v0, p1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    iget v1, p1, Lcom/google/android/exoplayer2/Format;->z:I

    iget v3, p1, Lcom/google/android/exoplayer2/Format;->y:I

    iget v4, p1, Lcom/google/android/exoplayer2/Format;->A:I

    const-string v5, "audio/raw"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v5, 0x0

    if-eqz v0, :cond_8c

    invoke-static {v4}, Ld7/j0;->D(I)Z

    move-result v0

    invoke-static {v0}, Ld7/a;->b(Z)V

    invoke-static {v4, v3}, Ld7/j0;->x(II)I

    move-result v0

    iget-boolean v6, p0, Le5/t;->c:Z

    if-eqz v6, :cond_2e

    const/high16 v6, 0x20000000

    if-eq v4, v6, :cond_2b

    const/high16 v6, 0x30000000

    if-eq v4, v6, :cond_2b

    const/4 v6, 0x4

    if-ne v4, v6, :cond_2e

    :cond_2b
    iget-object v6, p0, Le5/t;->g:[Le5/g;

    goto :goto_30

    :cond_2e
    iget-object v6, p0, Le5/t;->f:[Le5/g;

    :goto_30
    iget v7, p1, Lcom/google/android/exoplayer2/Format;->B:I

    iget v8, p1, Lcom/google/android/exoplayer2/Format;->C:I

    iget-object v9, p0, Le5/t;->e:Le5/c0;

    iput v7, v9, Le5/c0;->i:I

    iput v8, v9, Le5/c0;->j:I

    sget v7, Ld7/j0;->a:I

    const/16 v8, 0x15

    if-ge v7, v8, :cond_51

    const/16 v7, 0x8

    if-ne v3, v7, :cond_51

    if-nez p2, :cond_51

    const/4 v7, 0x6

    new-array v8, v7, [I

    const/4 v9, 0x0

    :goto_4a
    if-ge v9, v7, :cond_52

    aput v9, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_4a

    :cond_51
    move-object v8, p2

    :cond_52
    iget-object v7, p0, Le5/t;->d:Le5/r;

    iput-object v8, v7, Le5/r;->i:[I

    new-instance v7, Le5/g$a;

    invoke-direct {v7, v1, v3, v4}, Le5/g$a;-><init>(III)V

    array-length v1, v6

    const/4 v3, 0x0

    :goto_5d
    if-ge v3, v1, :cond_76

    aget-object v4, v6, v3

    :try_start_61
    invoke-interface {v4, v7}, Le5/g;->c(Le5/g$a;)Le5/g$a;

    move-result-object v8

    invoke-interface {v4}, Le5/g;->isActive()Z

    move-result v4
    :try_end_69
    .catch Le5/g$b; {:try_start_61 .. :try_end_69} :catch_6f

    if-eqz v4, :cond_6c

    move-object v7, v8

    :cond_6c
    add-int/lit8 v3, v3, 0x1

    goto :goto_5d

    :catch_6f
    move-exception v0

    new-instance v1, Le5/m$a;

    invoke-direct {v1, v0, p1}, Le5/m$a;-><init>(Le5/g$b;Lcom/google/android/exoplayer2/Format;)V

    throw v1

    :cond_76
    iget v1, v7, Le5/g$a;->c:I

    iget v3, v7, Le5/g$a;->b:I

    iget v4, v7, Le5/g$a;->a:I

    invoke-static {v3}, Ld7/j0;->p(I)I

    move-result v7

    invoke-static {v1, v3}, Ld7/j0;->x(II)I

    move-result v3

    move v8, v3

    move v3, v0

    move v0, v8

    move v8, v1

    move-object v10, v6

    move v6, v4

    const/4 v4, 0x0

    goto :goto_ae

    :cond_8c
    new-array v6, v5, [Le5/g;

    sget v0, Ld7/j0;->a:I

    iget-object v0, p0, Le5/t;->a:Le5/e;

    invoke-static {p1, v0}, Le5/t;->t(Lcom/google/android/exoplayer2/Format;Le5/e;)Landroid/util/Pair;

    move-result-object v0

    if-eqz v0, :cond_ff

    iget-object v3, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const/4 v0, -0x1

    const/4 v4, 0x2

    move v8, v3

    move-object v10, v6

    const/4 v3, -0x1

    move v6, v1

    :goto_ae
    const-string v1, ") for: "

    if-eqz v8, :cond_e5

    if-eqz v7, :cond_cb

    iput-boolean v5, p0, Le5/t;->X:Z

    new-instance v1, Le5/t$b;

    iget-boolean v9, p0, Le5/t;->k:Z

    move-object v2, p1

    move v5, v0

    invoke-direct/range {v1 .. v10}, Le5/t$b;-><init>(Lcom/google/android/exoplayer2/Format;IIIIIIZ[Le5/g;)V

    invoke-virtual {p0}, Le5/t;->y()Z

    move-result v0

    if-eqz v0, :cond_c8

    iput-object v1, p0, Le5/t;->p:Le5/t$b;

    return-void

    :cond_c8
    iput-object v1, p0, Le5/t;->q:Le5/t$b;

    return-void

    :cond_cb
    new-instance v0, Le5/m$a;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Invalid output channel config (mode="

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Le5/m$a;-><init>(Ljava/lang/String;Lcom/google/android/exoplayer2/Format;)V

    throw v0

    :cond_e5
    new-instance v0, Le5/m$a;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Invalid output encoding (mode="

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Le5/m$a;-><init>(Ljava/lang/String;Lcom/google/android/exoplayer2/Format;)V

    throw v0

    :cond_ff
    new-instance v0, Le5/m$a;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Unable to configure passthrough for: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Le5/m$a;-><init>(Ljava/lang/String;Lcom/google/android/exoplayer2/Format;)V

    throw v0
.end method

.method public final e()V
    .registers 2

    iget-boolean v0, p0, Le5/t;->V:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    iput-boolean v0, p0, Le5/t;->V:Z

    invoke-virtual {p0}, Le5/t;->flush()V

    :cond_a
    return-void
.end method

.method public final f(Le5/m$c;)V
    .registers 2

    iput-object p1, p0, Le5/t;->o:Le5/m$c;

    return-void
.end method

.method public final flush()V
    .registers 7

    invoke-virtual {p0}, Le5/t;->y()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_69

    invoke-virtual {p0}, Le5/t;->C()V

    iget-object v0, p0, Le5/t;->i:Le5/o;

    iget-object v2, v0, Le5/o;->c:Landroid/media/AudioTrack;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_1d

    iget-object v2, p0, Le5/t;->r:Landroid/media/AudioTrack;

    invoke-virtual {v2}, Landroid/media/AudioTrack;->pause()V

    :cond_1d
    iget-object v2, p0, Le5/t;->r:Landroid/media/AudioTrack;

    invoke-static {v2}, Le5/t;->z(Landroid/media/AudioTrack;)Z

    move-result v2

    if-eqz v2, :cond_2f

    iget-object v2, p0, Le5/t;->l:Le5/t$g;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, p0, Le5/t;->r:Landroid/media/AudioTrack;

    invoke-virtual {v2, v3}, Le5/t$g;->a(Landroid/media/AudioTrack;)V

    :cond_2f
    iget-object v2, p0, Le5/t;->r:Landroid/media/AudioTrack;

    iput-object v1, p0, Le5/t;->r:Landroid/media/AudioTrack;

    sget v3, Ld7/j0;->a:I

    const/16 v4, 0x15

    const/4 v5, 0x0

    if-ge v3, v4, :cond_40

    iget-boolean v3, p0, Le5/t;->S:Z

    if-nez v3, :cond_40

    iput v5, p0, Le5/t;->T:I

    :cond_40
    iget-object v3, p0, Le5/t;->p:Le5/t$b;

    if-eqz v3, :cond_48

    iput-object v3, p0, Le5/t;->q:Le5/t$b;

    iput-object v1, p0, Le5/t;->p:Le5/t$b;

    :cond_48
    const-wide/16 v3, 0x0

    iput-wide v3, v0, Le5/o;->l:J

    iput v5, v0, Le5/o;->w:I

    iput v5, v0, Le5/o;->v:I

    iput-wide v3, v0, Le5/o;->m:J

    iput-wide v3, v0, Le5/o;->C:J

    iput-wide v3, v0, Le5/o;->F:J

    iput-boolean v5, v0, Le5/o;->k:Z

    iput-object v1, v0, Le5/o;->c:Landroid/media/AudioTrack;

    iput-object v1, v0, Le5/o;->f:Le5/n;

    iget-object v0, p0, Le5/t;->h:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->close()V

    new-instance v0, Le5/t$a;

    invoke-direct {v0, p0, v2}, Le5/t$a;-><init>(Le5/t;Landroid/media/AudioTrack;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_69
    iget-object v0, p0, Le5/t;->n:Le5/t$e;

    iput-object v1, v0, Le5/t$e;->a:Ljava/lang/Exception;

    iget-object v0, p0, Le5/t;->m:Le5/t$e;

    iput-object v1, v0, Le5/t$e;->a:Ljava/lang/Exception;

    return-void
.end method

.method public final g(Ljava/nio/ByteBuffer;JI)Z
    .registers 29
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Le5/m$b;,
            Le5/m$e;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-wide/from16 v2, p2

    move/from16 v4, p4

    iget-object v5, v1, Le5/t;->J:Ljava/nio/ByteBuffer;

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_13

    if-ne v0, v5, :cond_11

    goto :goto_13

    :cond_11
    const/4 v5, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v5, 0x1

    :goto_14
    invoke-static {v5}, Ld7/a;->b(Z)V

    iget-object v5, v1, Le5/t;->p:Le5/t$b;

    const/4 v8, 0x0

    if-eqz v5, :cond_7e

    invoke-virtual {v1}, Le5/t;->r()Z

    move-result v5

    if-nez v5, :cond_26

    :cond_22
    :goto_22
    const/16 v17, 0x0

    goto/16 :goto_374

    :cond_26
    iget-object v5, v1, Le5/t;->p:Le5/t$b;

    iget-object v9, v1, Le5/t;->q:Le5/t$b;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v10, v9, Le5/t$b;->c:I

    iget v11, v5, Le5/t$b;->c:I

    if-ne v10, v11, :cond_6e

    iget v10, v9, Le5/t$b;->g:I

    iget v11, v5, Le5/t$b;->g:I

    if-ne v10, v11, :cond_6e

    iget v10, v9, Le5/t$b;->e:I

    iget v11, v5, Le5/t$b;->e:I

    if-ne v10, v11, :cond_6e

    iget v10, v9, Le5/t$b;->f:I

    iget v11, v5, Le5/t$b;->f:I

    if-ne v10, v11, :cond_6e

    iget v9, v9, Le5/t$b;->d:I

    iget v5, v5, Le5/t$b;->d:I

    if-ne v9, v5, :cond_6e

    iget-object v5, v1, Le5/t;->p:Le5/t$b;

    iput-object v5, v1, Le5/t;->q:Le5/t$b;

    iput-object v8, v1, Le5/t;->p:Le5/t$b;

    iget-object v5, v1, Le5/t;->r:Landroid/media/AudioTrack;

    invoke-static {v5}, Le5/t;->z(Landroid/media/AudioTrack;)Z

    move-result v5

    if-eqz v5, :cond_7b

    iget-object v5, v1, Le5/t;->r:Landroid/media/AudioTrack;

    invoke-virtual {v5}, Landroid/media/AudioTrack;->setOffloadEndOfStream()V

    iget-object v5, v1, Le5/t;->r:Landroid/media/AudioTrack;

    iget-object v9, v1, Le5/t;->q:Le5/t$b;

    iget-object v9, v9, Le5/t$b;->a:Lcom/google/android/exoplayer2/Format;

    iget v10, v9, Lcom/google/android/exoplayer2/Format;->B:I

    iget v9, v9, Lcom/google/android/exoplayer2/Format;->C:I

    invoke-virtual {v5, v10, v9}, Landroid/media/AudioTrack;->setOffloadDelayPadding(II)V

    iput-boolean v6, v1, Le5/t;->Y:Z

    goto :goto_7b

    :cond_6e
    invoke-virtual {v1}, Le5/t;->A()V

    invoke-virtual {v1}, Le5/t;->a()Z

    move-result v5

    if-eqz v5, :cond_78

    goto :goto_22

    :cond_78
    invoke-virtual {v1}, Le5/t;->flush()V

    :cond_7b
    :goto_7b
    invoke-virtual {v1, v2, v3}, Le5/t;->q(J)V

    :cond_7e
    invoke-virtual {v1}, Le5/t;->y()Z

    move-result v5

    iget-object v9, v1, Le5/t;->m:Le5/t$e;

    if-nez v5, :cond_94

    :try_start_86
    invoke-virtual {v1}, Le5/t;->x()V
    :try_end_89
    .catch Le5/m$b; {:try_start_86 .. :try_end_89} :catch_8a

    goto :goto_94

    :catch_8a
    move-exception v0

    iget-boolean v2, v0, Le5/m$b;->a:Z

    if-nez v2, :cond_93

    invoke-virtual {v9, v0}, Le5/t$e;->a(Ljava/lang/Exception;)V

    return v7

    :cond_93
    throw v0

    :cond_94
    :goto_94
    iput-object v8, v9, Le5/t$e;->a:Ljava/lang/Exception;

    iget-boolean v5, v1, Le5/t;->E:Z

    const-wide/16 v9, 0x0

    if-eqz v5, :cond_bf

    invoke-static {v9, v10, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    iput-wide v11, v1, Le5/t;->F:J

    iput-boolean v7, v1, Le5/t;->D:Z

    iput-boolean v7, v1, Le5/t;->E:Z

    iget-boolean v5, v1, Le5/t;->k:Z

    if-eqz v5, :cond_b5

    sget v5, Ld7/j0;->a:I

    const/16 v11, 0x17

    if-lt v5, v11, :cond_b5

    iget-object v5, v1, Le5/t;->v:Lc5/f1;

    invoke-virtual {v1, v5}, Le5/t;->E(Lc5/f1;)V

    :cond_b5
    invoke-virtual {v1, v2, v3}, Le5/t;->q(J)V

    iget-boolean v5, v1, Le5/t;->R:Z

    if-eqz v5, :cond_bf

    invoke-virtual {v1}, Le5/t;->play()V

    :cond_bf
    invoke-virtual {v1}, Le5/t;->w()J

    move-result-wide v11

    iget-object v5, v1, Le5/t;->i:Le5/o;

    iget-object v13, v5, Le5/o;->c:Landroid/media/AudioTrack;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v13}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v13

    iget-boolean v14, v5, Le5/o;->h:Z

    const/4 v15, 0x2

    if-eqz v14, :cond_e4

    if-ne v13, v15, :cond_d8

    iput-boolean v7, v5, Le5/o;->p:Z

    return v7

    :cond_d8
    if-ne v13, v6, :cond_e4

    invoke-virtual {v5}, Le5/o;->a()J

    move-result-wide v16

    cmp-long v14, v16, v9

    if-nez v14, :cond_e4

    goto/16 :goto_22

    :cond_e4
    iget-boolean v14, v5, Le5/o;->p:Z

    invoke-virtual {v5, v11, v12}, Le5/o;->b(J)Z

    move-result v11

    iput-boolean v11, v5, Le5/o;->p:Z

    if-eqz v14, :cond_116

    if-nez v11, :cond_116

    if-eq v13, v6, :cond_116

    iget-object v11, v5, Le5/o;->a:Le5/t$f;

    iget v12, v5, Le5/o;->e:I

    iget-wide v13, v5, Le5/o;->i:J

    invoke-static {v13, v14}, Lc5/f;->c(J)J

    move-result-wide v18

    iget-object v11, v11, Le5/t$f;->a:Le5/t;

    iget-object v13, v11, Le5/t;->o:Le5/m$c;

    if-eqz v13, :cond_116

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    move-wide/from16 v22, v9

    iget-wide v9, v11, Le5/t;->W:J

    sub-long v20, v13, v9

    iget-object v9, v11, Le5/t;->o:Le5/m$c;

    move-object/from16 v16, v9

    move/from16 v17, v12

    invoke-interface/range {v16 .. v21}, Le5/m$c;->f(IJJ)V

    goto :goto_118

    :cond_116
    move-wide/from16 v22, v9

    :goto_118
    iget-object v9, v1, Le5/t;->J:Ljava/nio/ByteBuffer;

    if-nez v9, :cond_338

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v9

    sget-object v10, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v9, v10, :cond_126

    const/4 v9, 0x1

    goto :goto_127

    :cond_126
    const/4 v9, 0x0

    :goto_127
    invoke-static {v9}, Ld7/a;->b(Z)V

    invoke-virtual {v0}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result v9

    if-nez v9, :cond_132

    goto/16 :goto_29e

    :cond_132
    iget-object v9, v1, Le5/t;->q:Le5/t$b;

    iget v10, v9, Le5/t$b;->c:I

    if-eqz v10, :cond_29f

    iget v10, v1, Le5/t;->C:I

    if-nez v10, :cond_29f

    iget v9, v9, Le5/t$b;->g:I

    const/4 v10, -0x2

    const/16 v11, 0xa

    const/16 v12, 0x400

    const/16 v13, 0x10

    const/4 v14, -0x1

    packed-switch v9, :pswitch_data_376

    :pswitch_149
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Unexpected audio encoding: "

    invoke-static {v9, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_155
    new-array v9, v13, [B

    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v10

    invoke-virtual {v0, v9}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v10}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    new-instance v10, Ld7/w;

    invoke-direct {v10, v9, v13}, Ld7/w;-><init>([BI)V

    invoke-static {v10}, Le5/c;->b(Ld7/w;)Le5/c$a;

    move-result-object v9

    iget v12, v9, Le5/c$a;->c:I

    goto/16 :goto_29a

    :pswitch_16e
    const/16 v12, 0x200

    goto/16 :goto_29a

    :pswitch_172
    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v9

    invoke-virtual {v0}, Ljava/nio/Buffer;->limit()I

    move-result v12

    sub-int/2addr v12, v11

    move v11, v9

    :goto_17c
    if-gt v11, v12, :cond_1a4

    add-int/lit8 v15, v11, 0x4

    sget v16, Ld7/j0;->a:I

    invoke-virtual {v0, v15}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v15

    const/16 v16, 0x10

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v13

    sget-object v7, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v13, v7, :cond_191

    goto :goto_195

    :cond_191
    invoke-static {v15}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result v15

    :goto_195
    and-int/lit8 v7, v15, -0x2

    const v13, -0x78d9046

    if-ne v7, v13, :cond_19e

    sub-int/2addr v11, v9

    goto :goto_1a7

    :cond_19e
    add-int/lit8 v11, v11, 0x1

    const/4 v7, 0x0

    const/16 v13, 0x10

    goto :goto_17c

    :cond_1a4
    const/16 v16, 0x10

    const/4 v11, -0x1

    :goto_1a7
    if-ne v11, v14, :cond_1ac

    const/4 v12, 0x0

    goto/16 :goto_29a

    :cond_1ac
    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v7

    add-int/2addr v7, v11

    add-int/lit8 v7, v7, 0x7

    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v7

    and-int/lit16 v7, v7, 0xff

    const/16 v9, 0xbb

    if-ne v7, v9, :cond_1bf

    const/4 v7, 0x1

    goto :goto_1c0

    :cond_1bf
    const/4 v7, 0x0

    :goto_1c0
    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v9

    add-int/2addr v9, v11

    if-eqz v7, :cond_1ca

    const/16 v7, 0x9

    goto :goto_1cc

    :cond_1ca
    const/16 v7, 0x8

    :goto_1cc
    add-int/2addr v9, v7

    invoke-virtual {v0, v9}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v7

    shr-int/lit8 v7, v7, 0x4

    and-int/lit8 v7, v7, 0x7

    const/16 v9, 0x28

    shl-int v7, v9, v7

    mul-int/lit8 v12, v7, 0x10

    goto/16 :goto_29a

    :pswitch_1dd
    const/16 v12, 0x800

    goto/16 :goto_29a

    :pswitch_1e1
    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v7

    sget v9, Ld7/j0;->a:I

    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v7

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v9

    sget-object v10, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v9, v10, :cond_1f4

    goto :goto_1f8

    :cond_1f4
    invoke-static {v7}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result v7

    :goto_1f8
    invoke-static {v7}, Le5/x;->b(I)I

    move-result v12

    if-eq v12, v14, :cond_200

    goto/16 :goto_29a

    :cond_200
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    :pswitch_206
    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v7

    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v9

    if-eq v9, v10, :cond_24e

    if-eq v9, v14, :cond_23d

    const/16 v10, 0x1f

    if-eq v9, v10, :cond_22a

    add-int/lit8 v9, v7, 0x4

    invoke-virtual {v0, v9}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v9

    and-int/2addr v9, v6

    shl-int/lit8 v9, v9, 0x6

    add-int/lit8 v7, v7, 0x5

    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v7

    :goto_225
    and-int/lit16 v7, v7, 0xfc

    :goto_227
    shr-int/2addr v7, v15

    or-int/2addr v7, v9

    goto :goto_25e

    :cond_22a
    add-int/lit8 v9, v7, 0x5

    invoke-virtual {v0, v9}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v9

    and-int/lit8 v9, v9, 0x7

    shl-int/lit8 v9, v9, 0x4

    add-int/lit8 v7, v7, 0x6

    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v7

    :goto_23a
    and-int/lit8 v7, v7, 0x3c

    goto :goto_227

    :cond_23d
    add-int/lit8 v9, v7, 0x4

    invoke-virtual {v0, v9}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v9

    and-int/lit8 v9, v9, 0x7

    shl-int/lit8 v9, v9, 0x4

    add-int/lit8 v7, v7, 0x7

    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v7

    goto :goto_23a

    :cond_24e
    add-int/lit8 v9, v7, 0x5

    invoke-virtual {v0, v9}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v9

    and-int/2addr v9, v6

    shl-int/lit8 v9, v9, 0x6

    add-int/lit8 v7, v7, 0x4

    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v7

    goto :goto_225

    :goto_25e
    add-int/2addr v7, v6

    mul-int/lit8 v12, v7, 0x20

    goto :goto_29a

    :pswitch_262
    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v7

    add-int/lit8 v7, v7, 0x5

    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v7

    and-int/lit16 v7, v7, 0xf8

    const/4 v9, 0x3

    shr-int/2addr v7, v9

    if-le v7, v11, :cond_298

    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v7

    add-int/lit8 v7, v7, 0x4

    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v7

    and-int/lit16 v7, v7, 0xc0

    shr-int/lit8 v7, v7, 0x6

    if-ne v7, v9, :cond_283

    goto :goto_291

    :cond_283
    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v7

    add-int/lit8 v7, v7, 0x4

    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v7

    and-int/lit8 v7, v7, 0x30

    shr-int/lit8 v9, v7, 0x4

    :goto_291
    sget-object v7, Le5/b;->a:[I

    aget v7, v7, v9

    mul-int/lit16 v12, v7, 0x100

    goto :goto_29a

    :cond_298
    const/16 v12, 0x600

    :goto_29a
    :pswitch_29a
    iput v12, v1, Le5/t;->C:I

    if-nez v12, :cond_29f

    :goto_29e
    return v6

    :cond_29f
    iget-object v7, v1, Le5/t;->t:Le5/t$d;

    if-eqz v7, :cond_2b0

    invoke-virtual {v1}, Le5/t;->r()Z

    move-result v7

    if-nez v7, :cond_2ab

    goto/16 :goto_22

    :cond_2ab
    invoke-virtual {v1, v2, v3}, Le5/t;->q(J)V

    iput-object v8, v1, Le5/t;->t:Le5/t$d;

    :cond_2b0
    iget-wide v9, v1, Le5/t;->F:J

    iget-object v7, v1, Le5/t;->q:Le5/t$b;

    invoke-virtual {v1}, Le5/t;->v()J

    move-result-wide v11

    iget-object v13, v1, Le5/t;->e:Le5/c0;

    iget-wide v13, v13, Le5/c0;->o:J

    sub-long/2addr v11, v13

    const-wide/32 v13, 0xf4240

    mul-long v11, v11, v13

    iget-object v7, v7, Le5/t$b;->a:Lcom/google/android/exoplayer2/Format;

    iget v7, v7, Lcom/google/android/exoplayer2/Format;->z:I

    int-to-long v13, v7

    div-long/2addr v11, v13

    add-long/2addr v11, v9

    iget-boolean v7, v1, Le5/t;->D:Z

    if-nez v7, :cond_2f5

    sub-long v9, v11, v2

    invoke-static {v9, v10}, Ljava/lang/Math;->abs(J)J

    move-result-wide v9

    const-wide/32 v13, 0x30d40

    cmp-long v7, v9, v13

    if-lez v7, :cond_2f5

    iget-object v7, v1, Le5/t;->o:Le5/m$c;

    new-instance v9, Le5/m$d;

    const-string v10, "Unexpected audio track timestamp discontinuity: expected "

    const-string v13, ", got "

    invoke-static {v10, v11, v12, v13}, Lcom/applovin/impl/mediation/ads/d;->d(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-interface {v7, v9}, Le5/m$c;->d(Ljava/lang/Exception;)V

    iput-boolean v6, v1, Le5/t;->D:Z

    :cond_2f5
    iget-boolean v7, v1, Le5/t;->D:Z

    if-eqz v7, :cond_319

    invoke-virtual {v1}, Le5/t;->r()Z

    move-result v7

    if-nez v7, :cond_301

    goto/16 :goto_22

    :cond_301
    sub-long v9, v2, v11

    iget-wide v11, v1, Le5/t;->F:J

    add-long/2addr v11, v9

    iput-wide v11, v1, Le5/t;->F:J

    const/4 v7, 0x0

    iput-boolean v7, v1, Le5/t;->D:Z

    invoke-virtual {v1, v2, v3}, Le5/t;->q(J)V

    iget-object v7, v1, Le5/t;->o:Le5/m$c;

    if-eqz v7, :cond_319

    cmp-long v11, v9, v22

    if-eqz v11, :cond_319

    invoke-interface {v7}, Le5/m$c;->e()V

    :cond_319
    iget-object v7, v1, Le5/t;->q:Le5/t$b;

    iget v7, v7, Le5/t$b;->c:I

    if-nez v7, :cond_32a

    iget-wide v9, v1, Le5/t;->y:J

    invoke-virtual {v0}, Ljava/nio/Buffer;->remaining()I

    move-result v7

    int-to-long v11, v7

    add-long/2addr v9, v11

    iput-wide v9, v1, Le5/t;->y:J

    goto :goto_334

    :cond_32a
    iget-wide v9, v1, Le5/t;->z:J

    iget v7, v1, Le5/t;->C:I

    mul-int v7, v7, v4

    int-to-long v11, v7

    add-long/2addr v9, v11

    iput-wide v9, v1, Le5/t;->z:J

    :goto_334
    iput-object v0, v1, Le5/t;->J:Ljava/nio/ByteBuffer;

    iput v4, v1, Le5/t;->K:I

    :cond_338
    invoke-virtual {v1, v2, v3}, Le5/t;->B(J)V

    iget-object v0, v1, Le5/t;->J:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_349

    iput-object v8, v1, Le5/t;->J:Ljava/nio/ByteBuffer;

    const/4 v7, 0x0

    iput v7, v1, Le5/t;->K:I

    return v6

    :cond_349
    invoke-virtual {v1}, Le5/t;->w()J

    move-result-wide v2

    iget-wide v7, v5, Le5/o;->y:J

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v7, v9

    if-eqz v0, :cond_22

    cmp-long v0, v2, v22

    if-lez v0, :cond_22

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, v5, Le5/o;->y:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xc8

    cmp-long v0, v2, v4

    if-ltz v0, :cond_22

    const-string v0, "DefaultAudioSink"

    const-string v2, "Resetting stalled audio track"

    invoke-static {v0, v2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Le5/t;->flush()V

    return v6

    :goto_374
    return v17

    nop

    :pswitch_data_376
    .packed-switch 0x5
        :pswitch_262
        :pswitch_262
        :pswitch_206
        :pswitch_206
        :pswitch_1e1
        :pswitch_29a
        :pswitch_1dd
        :pswitch_1dd
        :pswitch_149
        :pswitch_172
        :pswitch_16e
        :pswitch_29a
        :pswitch_155
        :pswitch_262
    .end packed-switch
.end method

.method public final getPlaybackParameters()Lc5/f1;
    .registers 2

    iget-boolean v0, p0, Le5/t;->k:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Le5/t;->v:Lc5/f1;

    return-object v0

    :cond_7
    invoke-virtual {p0}, Le5/t;->u()Le5/t$d;

    move-result-object v0

    iget-object v0, v0, Le5/t$d;->a:Lc5/f1;

    return-object v0
.end method

.method public final h(Lcom/google/android/exoplayer2/Format;)I
    .registers 6

    iget-object v0, p1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    iget v1, p1, Lcom/google/android/exoplayer2/Format;->A:I

    const-string v2, "audio/raw"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz v0, :cond_28

    invoke-static {v1}, Ld7/j0;->D(I)Z

    move-result p1

    if-nez p1, :cond_1c

    const-string p1, "DefaultAudioSink"

    const-string v0, "Invalid PCM encoding: "

    invoke-static {v1, v0, p1}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_1c
    if-eq v1, v3, :cond_36

    iget-boolean p1, p0, Le5/t;->c:Z

    if-eqz p1, :cond_26

    const/4 p1, 0x4

    if-ne v1, p1, :cond_26

    goto :goto_36

    :cond_26
    const/4 p1, 0x1

    return p1

    :cond_28
    iget-boolean v0, p0, Le5/t;->X:Z

    if-nez v0, :cond_2e

    sget v0, Ld7/j0;->a:I

    :cond_2e
    iget-object v0, p0, Le5/t;->a:Le5/e;

    invoke-static {p1, v0}, Le5/t;->t(Lcom/google/android/exoplayer2/Format;Le5/e;)Landroid/util/Pair;

    move-result-object p1

    if-eqz p1, :cond_37

    :cond_36
    :goto_36
    return v3

    :cond_37
    return v2
.end method

.method public final i(Le5/d;)V
    .registers 3

    iget-object v0, p0, Le5/t;->s:Le5/d;

    invoke-virtual {v0, p1}, Le5/d;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_f

    :cond_9
    iput-object p1, p0, Le5/t;->s:Le5/d;

    iget-boolean p1, p0, Le5/t;->V:Z

    if-eqz p1, :cond_10

    :goto_f
    return-void

    :cond_10
    invoke-virtual {p0}, Le5/t;->flush()V

    return-void
.end method

.method public final isEnded()Z
    .registers 2

    invoke-virtual {p0}, Le5/t;->y()Z

    move-result v0

    if-eqz v0, :cond_13

    iget-boolean v0, p0, Le5/t;->P:Z

    if-eqz v0, :cond_11

    invoke-virtual {p0}, Le5/t;->a()Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    return v0

    :cond_13
    :goto_13
    const/4 v0, 0x1

    return v0
.end method

.method public final j()V
    .registers 12

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x19

    if-ge v0, v1, :cond_a

    invoke-virtual {p0}, Le5/t;->flush()V

    return-void

    :cond_a
    iget-object v0, p0, Le5/t;->n:Le5/t$e;

    const/4 v1, 0x0

    iput-object v1, v0, Le5/t$e;->a:Ljava/lang/Exception;

    iget-object v0, p0, Le5/t;->m:Le5/t$e;

    iput-object v1, v0, Le5/t$e;->a:Ljava/lang/Exception;

    invoke-virtual {p0}, Le5/t;->y()Z

    move-result v0

    if-nez v0, :cond_1a

    return-void

    :cond_1a
    invoke-virtual {p0}, Le5/t;->C()V

    iget-object v0, p0, Le5/t;->i:Le5/o;

    iget-object v2, v0, Le5/o;->c:Landroid/media/AudioTrack;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_30

    iget-object v2, p0, Le5/t;->r:Landroid/media/AudioTrack;

    invoke-virtual {v2}, Landroid/media/AudioTrack;->pause()V

    :cond_30
    iget-object v2, p0, Le5/t;->r:Landroid/media/AudioTrack;

    invoke-virtual {v2}, Landroid/media/AudioTrack;->flush()V

    const-wide/16 v2, 0x0

    iput-wide v2, v0, Le5/o;->l:J

    const/4 v4, 0x0

    iput v4, v0, Le5/o;->w:I

    iput v4, v0, Le5/o;->v:I

    iput-wide v2, v0, Le5/o;->m:J

    iput-wide v2, v0, Le5/o;->C:J

    iput-wide v2, v0, Le5/o;->F:J

    iput-boolean v4, v0, Le5/o;->k:Z

    iput-object v1, v0, Le5/o;->c:Landroid/media/AudioTrack;

    iput-object v1, v0, Le5/o;->f:Le5/n;

    iget-object v6, p0, Le5/t;->r:Landroid/media/AudioTrack;

    iget-object v0, p0, Le5/t;->q:Le5/t$b;

    iget v1, v0, Le5/t$b;->c:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v1, v2, :cond_56

    const/4 v7, 0x1

    goto :goto_57

    :cond_56
    const/4 v7, 0x0

    :goto_57
    iget v8, v0, Le5/t$b;->g:I

    iget v9, v0, Le5/t$b;->d:I

    iget v10, v0, Le5/t$b;->h:I

    iget-object v5, p0, Le5/t;->i:Le5/o;

    invoke-virtual/range {v5 .. v10}, Le5/o;->c(Landroid/media/AudioTrack;ZIII)V

    iput-boolean v3, p0, Le5/t;->E:Z

    return-void
.end method

.method public final k()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Le5/m$e;
        }
    .end annotation

    iget-boolean v0, p0, Le5/t;->P:Z

    if-nez v0, :cond_16

    invoke-virtual {p0}, Le5/t;->y()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual {p0}, Le5/t;->r()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual {p0}, Le5/t;->A()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Le5/t;->P:Z

    :cond_16
    return-void
.end method

.method public final l(Z)J
    .registers 37

    move-object/from16 v0, p0

    invoke-virtual {v0}, Le5/t;->y()Z

    move-result v1

    if-eqz v1, :cond_3b6

    iget-boolean v1, v0, Le5/t;->E:Z

    if-eqz v1, :cond_e

    goto/16 :goto_3b6

    :cond_e
    iget-object v1, v0, Le5/t;->i:Le5/o;

    iget-object v2, v1, Le5/o;->a:Le5/t$f;

    iget-object v3, v1, Le5/o;->a:Le5/t$f;

    iget-object v4, v1, Le5/o;->c:Landroid/media/AudioTrack;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v4

    const/4 v9, 0x2

    const-wide/32 v12, 0xf4240

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x3

    if-ne v4, v6, :cond_23e

    iget-object v4, v1, Le5/o;->b:[J

    invoke-virtual {v1}, Le5/o;->a()J

    move-result-wide v19

    mul-long v19, v19, v12

    iget v7, v1, Le5/o;->g:I

    int-to-long v7, v7

    div-long v7, v19, v7

    cmp-long v19, v7, v14

    if-nez v19, :cond_3c

    goto/16 :goto_23e

    :cond_3c
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v19

    const-wide/16 v21, 0x3e8

    div-long v10, v19, v21

    move-wide/from16 v19, v12

    iget-wide v12, v1, Le5/o;->m:J

    sub-long v12, v10, v12

    const-wide/16 v23, 0x7530

    cmp-long v25, v12, v23

    if-ltz v25, :cond_81

    iget v12, v1, Le5/o;->v:I

    sub-long v23, v7, v10

    aput-wide v23, v4, v12

    add-int/2addr v12, v5

    const/16 v13, 0xa

    rem-int/2addr v12, v13

    iput v12, v1, Le5/o;->v:I

    iget v12, v1, Le5/o;->w:I

    if-ge v12, v13, :cond_63

    add-int/2addr v12, v5

    iput v12, v1, Le5/o;->w:I

    :cond_63
    iput-wide v10, v1, Le5/o;->m:J

    iput-wide v14, v1, Le5/o;->l:J

    const/4 v12, 0x0

    :goto_68
    iget v13, v1, Le5/o;->w:I

    if-ge v12, v13, :cond_81

    iget-wide v14, v1, Le5/o;->l:J

    aget-wide v25, v4, v12

    move-wide/from16 v28, v7

    int-to-long v6, v13

    div-long v25, v25, v6

    add-long v6, v25, v14

    iput-wide v6, v1, Le5/o;->l:J

    add-int/lit8 v12, v12, 0x1

    move-wide/from16 v7, v28

    const/4 v6, 0x3

    const-wide/16 v14, 0x0

    goto :goto_68

    :cond_81
    move-wide/from16 v28, v7

    iget-boolean v4, v1, Le5/o;->h:Z

    if-eqz v4, :cond_8a

    move-object v0, v1

    goto/16 :goto_243

    :cond_8a
    iget-object v4, v1, Le5/o;->f:Le5/n;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v6, v4, Le5/n;->a:Le5/n$a;

    if-eqz v6, :cond_126

    iget-object v13, v6, Le5/n$a;->b:Landroid/media/AudioTimestamp;

    iget-wide v14, v4, Le5/n;->e:J

    sub-long v14, v10, v14

    const-wide/32 v25, 0x7a120

    iget-wide v7, v4, Le5/n;->d:J

    cmp-long v30, v14, v7

    if-gez v30, :cond_a4

    goto/16 :goto_117

    :cond_a4
    iput-wide v10, v4, Le5/n;->e:J

    iget-object v7, v6, Le5/n$a;->a:Landroid/media/AudioTrack;

    invoke-virtual {v7, v13}, Landroid/media/AudioTrack;->getTimestamp(Landroid/media/AudioTimestamp;)Z

    move-result v7

    if-eqz v7, :cond_cc

    iget-wide v14, v13, Landroid/media/AudioTimestamp;->framePosition:J

    move-object/from16 v30, v13

    iget-wide v12, v6, Le5/n$a;->d:J

    cmp-long v31, v12, v14

    if-lez v31, :cond_c0

    iget-wide v12, v6, Le5/n$a;->c:J

    const-wide/16 v31, 0x1

    add-long v12, v12, v31

    iput-wide v12, v6, Le5/n$a;->c:J

    :cond_c0
    iput-wide v14, v6, Le5/n$a;->d:J

    iget-wide v12, v6, Le5/n$a;->c:J

    const/16 v31, 0x20

    shl-long v12, v12, v31

    add-long/2addr v14, v12

    iput-wide v14, v6, Le5/n$a;->e:J

    goto :goto_ce

    :cond_cc
    move-object/from16 v30, v13

    :goto_ce
    iget v12, v4, Le5/n;->b:I

    if-eqz v12, :cond_101

    if-eq v12, v5, :cond_ef

    if-eq v12, v9, :cond_e9

    const/4 v13, 0x3

    if-eq v12, v13, :cond_e3

    const/4 v8, 0x4

    if-ne v12, v8, :cond_dd

    goto :goto_12a

    :cond_dd
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    :cond_e3
    if-eqz v7, :cond_12a

    invoke-virtual {v4}, Le5/n;->a()V

    goto :goto_12a

    :cond_e9
    if-nez v7, :cond_12a

    invoke-virtual {v4}, Le5/n;->a()V

    goto :goto_12a

    :cond_ef
    if-eqz v7, :cond_fd

    iget-wide v12, v6, Le5/n$a;->e:J

    iget-wide v14, v4, Le5/n;->f:J

    cmp-long v27, v12, v14

    if-lez v27, :cond_12a

    invoke-virtual {v4, v9}, Le5/n;->b(I)V

    goto :goto_12a

    :cond_fd
    invoke-virtual {v4}, Le5/n;->a()V

    goto :goto_12a

    :cond_101
    if-eqz v7, :cond_119

    move-object/from16 v12, v30

    iget-wide v12, v12, Landroid/media/AudioTimestamp;->nanoTime:J

    div-long v12, v12, v21

    iget-wide v14, v4, Le5/n;->c:J

    cmp-long v27, v12, v14

    if-ltz v27, :cond_117

    iget-wide v12, v6, Le5/n$a;->e:J

    iput-wide v12, v4, Le5/n;->f:J

    invoke-virtual {v4, v5}, Le5/n;->b(I)V

    goto :goto_12a

    :cond_117
    :goto_117
    const/4 v7, 0x0

    goto :goto_12a

    :cond_119
    iget-wide v12, v4, Le5/n;->c:J

    sub-long v12, v10, v12

    cmp-long v14, v12, v25

    if-lez v14, :cond_12a

    const/4 v13, 0x3

    invoke-virtual {v4, v13}, Le5/n;->b(I)V

    goto :goto_12a

    :cond_126
    const-wide/32 v25, 0x7a120

    goto :goto_117

    :cond_12a
    :goto_12a
    const-string v12, "DefaultAudioSink"

    if-nez v7, :cond_135

    move-object/from16 v34, v1

    const-wide/32 v30, 0x4c4b40

    goto/16 :goto_1e1

    :cond_135
    if-eqz v6, :cond_141

    iget-object v7, v6, Le5/n$a;->b:Landroid/media/AudioTimestamp;

    const-wide/32 v30, 0x4c4b40

    iget-wide v13, v7, Landroid/media/AudioTimestamp;->nanoTime:J

    div-long v13, v13, v21

    goto :goto_149

    :cond_141
    const-wide/32 v30, 0x4c4b40

    const-wide v13, -0x7fffffffffffffffL    # -4.9E-324

    :goto_149
    if-eqz v6, :cond_14e

    iget-wide v6, v6, Le5/n$a;->e:J

    goto :goto_150

    :cond_14e
    const-wide/16 v6, -0x1

    :goto_150
    sub-long v32, v13, v10

    invoke-static/range {v32 .. v33}, Ljava/lang/Math;->abs(J)J

    move-result-wide v32

    const-string v15, ", "

    cmp-long v27, v32, v30

    if-lez v27, :cond_196

    const-string v8, "Spurious audio timestamp (system clock mismatch): "

    invoke-static {v8, v6, v7, v15}, Lcom/applovin/impl/mediation/ads/d;->d(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v7, v28

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v3, Le5/t$f;->a:Le5/t;

    invoke-virtual {v3}, Le5/t;->v()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Le5/t;->w()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v12, v3}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x4

    invoke-virtual {v4, v8}, Le5/n;->b(I)V

    move-object v0, v1

    goto :goto_1ed

    :cond_196
    move-wide/from16 v8, v28

    mul-long v32, v6, v19

    iget v5, v1, Le5/o;->g:I

    move-object/from16 v34, v1

    int-to-long v0, v5

    div-long v32, v32, v0

    sub-long v32, v32, v8

    invoke-static/range {v32 .. v33}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    cmp-long v5, v0, v30

    if-lez v5, :cond_1e4

    const-string v0, "Spurious audio timestamp (frame position mismatch): "

    invoke-static {v0, v6, v7, v15}, Lcom/applovin/impl/mediation/ads/d;->d(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v3, Le5/t$f;->a:Le5/t;

    invoke-virtual {v1}, Le5/t;->v()J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Le5/t;->w()J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x4

    invoke-virtual {v4, v8}, Le5/n;->b(I)V

    :cond_1e1
    :goto_1e1
    move-object/from16 v0, v34

    goto :goto_1ed

    :cond_1e4
    const/4 v8, 0x4

    iget v0, v4, Le5/n;->b:I

    if-ne v0, v8, :cond_1e1

    invoke-virtual {v4}, Le5/n;->a()V

    goto :goto_1e1

    :goto_1ed
    iget-boolean v1, v0, Le5/o;->q:Z

    if-eqz v1, :cond_243

    iget-object v1, v0, Le5/o;->n:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_243

    iget-wide v3, v0, Le5/o;->r:J

    sub-long v3, v10, v3

    cmp-long v5, v3, v25

    if-ltz v5, :cond_243

    const/4 v3, 0x0

    :try_start_1fe
    iget-object v4, v0, Le5/o;->c:Landroid/media/AudioTrack;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    sget v4, Ld7/j0;->a:I

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-long v4, v1

    mul-long v4, v4, v21

    iget-wide v6, v0, Le5/o;->i:J

    sub-long/2addr v4, v6

    iput-wide v4, v0, Le5/o;->o:J

    const-wide/16 v6, 0x0

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iput-wide v4, v0, Le5/o;->o:J

    cmp-long v1, v4, v30

    if-lez v1, :cond_23b

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, "Ignoring impossibly large audio latency: "

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v12, v1}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v6, 0x0

    iput-wide v6, v0, Le5/o;->o:J
    :try_end_238
    .catch Ljava/lang/Exception; {:try_start_1fe .. :try_end_238} :catch_239

    goto :goto_23b

    :catch_239
    iput-object v3, v0, Le5/o;->n:Ljava/lang/reflect/Method;

    :cond_23b
    :goto_23b
    iput-wide v10, v0, Le5/o;->r:J

    goto :goto_243

    :cond_23e
    :goto_23e
    move-object v0, v1

    move-wide/from16 v19, v12

    const-wide/16 v21, 0x3e8

    :cond_243
    :goto_243
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    div-long v3, v3, v21

    iget-object v1, v0, Le5/o;->f:Le5/n;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v5, v1, Le5/n;->b:I

    const/4 v6, 0x2

    if-ne v5, v6, :cond_255

    const/4 v5, 0x1

    goto :goto_256

    :cond_255
    const/4 v5, 0x0

    :goto_256
    if-eqz v5, :cond_283

    iget-object v1, v1, Le5/n;->a:Le5/n$a;

    if-eqz v1, :cond_261

    iget-wide v6, v1, Le5/n$a;->e:J

    move-wide/from16 v17, v6

    goto :goto_263

    :cond_261
    const-wide/16 v17, -0x1

    :goto_263
    mul-long v17, v17, v19

    iget v6, v0, Le5/o;->g:I

    int-to-long v6, v6

    div-long v17, v17, v6

    if-eqz v1, :cond_273

    iget-object v1, v1, Le5/n$a;->b:Landroid/media/AudioTimestamp;

    iget-wide v6, v1, Landroid/media/AudioTimestamp;->nanoTime:J

    div-long v7, v6, v21

    goto :goto_278

    :cond_273
    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    :goto_278
    sub-long v7, v3, v7

    iget v1, v0, Le5/o;->j:F

    invoke-static {v7, v8, v1}, Ld7/j0;->t(JF)J

    move-result-wide v6

    add-long v6, v6, v17

    goto :goto_2a0

    :cond_283
    iget v1, v0, Le5/o;->w:I

    if-nez v1, :cond_292

    invoke-virtual {v0}, Le5/o;->a()J

    move-result-wide v6

    mul-long v6, v6, v19

    iget v1, v0, Le5/o;->g:I

    int-to-long v8, v1

    div-long/2addr v6, v8

    goto :goto_295

    :cond_292
    iget-wide v6, v0, Le5/o;->l:J

    add-long/2addr v6, v3

    :goto_295
    if-nez p1, :cond_2a0

    iget-wide v8, v0, Le5/o;->o:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x0

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    :cond_2a0
    :goto_2a0
    iget-boolean v1, v0, Le5/o;->D:Z

    if-eq v1, v5, :cond_2ac

    iget-wide v8, v0, Le5/o;->C:J

    iput-wide v8, v0, Le5/o;->F:J

    iget-wide v8, v0, Le5/o;->B:J

    iput-wide v8, v0, Le5/o;->E:J

    :cond_2ac
    iget-wide v8, v0, Le5/o;->F:J

    sub-long v8, v3, v8

    cmp-long v1, v8, v19

    if-gez v1, :cond_2ca

    iget-wide v10, v0, Le5/o;->E:J

    iget v1, v0, Le5/o;->j:F

    invoke-static {v8, v9, v1}, Ld7/j0;->t(JF)J

    move-result-wide v12

    add-long/2addr v12, v10

    mul-long v8, v8, v21

    div-long v8, v8, v19

    mul-long v6, v6, v8

    sub-long v10, v21, v8

    mul-long v10, v10, v12

    add-long/2addr v10, v6

    div-long v6, v10, v21

    :cond_2ca
    iget-boolean v1, v0, Le5/o;->k:Z

    if-nez v1, :cond_2f5

    iget-wide v8, v0, Le5/o;->B:J

    cmp-long v1, v6, v8

    if-lez v1, :cond_2f5

    const/4 v1, 0x1

    iput-boolean v1, v0, Le5/o;->k:Z

    sub-long v8, v6, v8

    invoke-static {v8, v9}, Lc5/f;->c(J)J

    move-result-wide v8

    iget v1, v0, Le5/o;->j:F

    invoke-static {v8, v9, v1}, Ld7/j0;->y(JF)J

    move-result-wide v8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-static {v8, v9}, Lc5/f;->c(J)J

    move-result-wide v8

    sub-long/2addr v10, v8

    iget-object v1, v2, Le5/t$f;->a:Le5/t;

    iget-object v1, v1, Le5/t;->o:Le5/m$c;

    if-eqz v1, :cond_2f5

    invoke-interface {v1, v10, v11}, Le5/m$c;->c(J)V

    :cond_2f5
    iput-wide v3, v0, Le5/o;->C:J

    iput-wide v6, v0, Le5/o;->B:J

    iput-boolean v5, v0, Le5/o;->D:Z

    move-object/from16 v0, p0

    iget-object v1, v0, Le5/t;->q:Le5/t$b;

    invoke-virtual {v0}, Le5/t;->w()J

    move-result-wide v2

    mul-long v2, v2, v19

    iget v1, v1, Le5/t$b;->e:I

    int-to-long v4, v1

    div-long/2addr v2, v4

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    :goto_30d
    iget-object v3, v0, Le5/t;->j:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_32a

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->getFirst()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Le5/t$d;

    iget-wide v4, v4, Le5/t$d;->d:J

    cmp-long v6, v1, v4

    if-ltz v6, :cond_32a

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->remove()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le5/t$d;

    iput-object v3, v0, Le5/t;->u:Le5/t$d;

    goto :goto_30d

    :cond_32a
    iget-object v4, v0, Le5/t;->u:Le5/t$d;

    iget-wide v5, v4, Le5/t$d;->d:J

    sub-long v7, v1, v5

    iget-object v4, v4, Le5/t$d;->a:Lc5/f1;

    sget-object v5, Lc5/f1;->d:Lc5/f1;

    invoke-virtual {v4, v5}, Lc5/f1;->equals(Ljava/lang/Object;)Z

    move-result v4

    iget-object v5, v0, Le5/t;->b:Le5/t$c;

    if-eqz v4, :cond_342

    iget-object v1, v0, Le5/t;->u:Le5/t$d;

    iget-wide v1, v1, Le5/t$d;->c:J

    add-long/2addr v1, v7

    goto :goto_3a8

    :cond_342
    invoke-virtual {v3}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_391

    iget-object v1, v5, Le5/t$c;->c:Le5/b0;

    iget-wide v2, v1, Le5/b0;->o:J

    const-wide/16 v9, 0x400

    cmp-long v4, v2, v9

    if-ltz v4, :cond_384

    iget-wide v2, v1, Le5/b0;->n:J

    iget-object v4, v1, Le5/b0;->j:Le5/a0;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v6, v4, Le5/a0;->k:I

    iget v4, v4, Le5/a0;->b:I

    mul-int v6, v6, v4

    const/16 v27, 0x2

    mul-int/lit8 v6, v6, 0x2

    int-to-long v9, v6

    sub-long v9, v2, v9

    iget-object v2, v1, Le5/b0;->h:Le5/g$a;

    iget v2, v2, Le5/g$a;->a:I

    iget-object v3, v1, Le5/b0;->g:Le5/g$a;

    iget v3, v3, Le5/g$a;->a:I

    if-ne v2, v3, :cond_377

    iget-wide v11, v1, Le5/b0;->o:J

    invoke-static/range {v7 .. v12}, Ld7/j0;->K(JJJ)J

    move-result-wide v1

    goto :goto_38b

    :cond_377
    int-to-long v11, v2

    mul-long v9, v9, v11

    iget-wide v1, v1, Le5/b0;->o:J

    int-to-long v3, v3

    mul-long v11, v1, v3

    invoke-static/range {v7 .. v12}, Ld7/j0;->K(JJJ)J

    move-result-wide v1

    goto :goto_38b

    :cond_384
    iget v1, v1, Le5/b0;->c:F

    float-to-double v1, v1

    long-to-double v3, v7

    mul-double v1, v1, v3

    double-to-long v1, v1

    :goto_38b
    iget-object v3, v0, Le5/t;->u:Le5/t$d;

    iget-wide v3, v3, Le5/t$d;->c:J

    add-long/2addr v1, v3

    goto :goto_3a8

    :cond_391
    invoke-virtual {v3}, Ljava/util/ArrayDeque;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le5/t$d;

    iget-wide v6, v3, Le5/t$d;->d:J

    sub-long/2addr v6, v1

    iget-object v1, v0, Le5/t;->u:Le5/t$d;

    iget-object v1, v1, Le5/t$d;->a:Lc5/f1;

    iget v1, v1, Lc5/f1;->a:F

    invoke-static {v6, v7, v1}, Ld7/j0;->t(JF)J

    move-result-wide v1

    iget-wide v3, v3, Le5/t$d;->c:J

    sub-long v1, v3, v1

    :goto_3a8
    iget-object v3, v0, Le5/t;->q:Le5/t$b;

    iget-object v4, v5, Le5/t$c;->b:Le5/z;

    iget-wide v4, v4, Le5/z;->t:J

    mul-long v4, v4, v19

    iget v3, v3, Le5/t$b;->e:I

    int-to-long v6, v3

    div-long/2addr v4, v6

    add-long/2addr v4, v1

    return-wide v4

    :cond_3b6
    :goto_3b6
    const-wide/high16 v1, -0x8000000000000000L

    return-wide v1
.end method

.method public final m()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Le5/t;->D:Z

    return-void
.end method

.method public final n(F)V
    .registers 3

    iget v0, p0, Le5/t;->G:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_24

    iput p1, p0, Le5/t;->G:F

    invoke-virtual {p0}, Le5/t;->y()Z

    move-result p1

    if-nez p1, :cond_f

    goto :goto_24

    :cond_f
    sget p1, Ld7/j0;->a:I

    const/16 v0, 0x15

    if-lt p1, v0, :cond_1d

    iget-object p1, p0, Le5/t;->r:Landroid/media/AudioTrack;

    iget v0, p0, Le5/t;->G:F

    invoke-virtual {p1, v0}, Landroid/media/AudioTrack;->setVolume(F)I

    return-void

    :cond_1d
    iget-object p1, p0, Le5/t;->r:Landroid/media/AudioTrack;

    iget v0, p0, Le5/t;->G:F

    invoke-virtual {p1, v0, v0}, Landroid/media/AudioTrack;->setStereoVolume(FF)I

    :cond_24
    :goto_24
    return-void
.end method

.method public final o()V
    .registers 4

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x15

    const/4 v2, 0x1

    if-lt v0, v1, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    invoke-static {v0}, Ld7/a;->d(Z)V

    iget-boolean v0, p0, Le5/t;->S:Z

    invoke-static {v0}, Ld7/a;->d(Z)V

    iget-boolean v0, p0, Le5/t;->V:Z

    if-nez v0, :cond_1b

    iput-boolean v2, p0, Le5/t;->V:Z

    invoke-virtual {p0}, Le5/t;->flush()V

    :cond_1b
    return-void
.end method

.method public final p(Z)V
    .registers 3

    invoke-virtual {p0}, Le5/t;->u()Le5/t$d;

    move-result-object v0

    iget-object v0, v0, Le5/t$d;->a:Lc5/f1;

    invoke-virtual {p0, v0, p1}, Le5/t;->D(Lc5/f1;Z)V

    return-void
.end method

.method public final pause()V
    .registers 7

    const/4 v0, 0x0

    iput-boolean v0, p0, Le5/t;->R:Z

    invoke-virtual {p0}, Le5/t;->y()Z

    move-result v1

    if-eqz v1, :cond_33

    iget-object v1, p0, Le5/t;->i:Le5/o;

    const-wide/16 v2, 0x0

    iput-wide v2, v1, Le5/o;->l:J

    iput v0, v1, Le5/o;->w:I

    iput v0, v1, Le5/o;->v:I

    iput-wide v2, v1, Le5/o;->m:J

    iput-wide v2, v1, Le5/o;->C:J

    iput-wide v2, v1, Le5/o;->F:J

    iput-boolean v0, v1, Le5/o;->k:Z

    iget-wide v2, v1, Le5/o;->x:J

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v2, v4

    if-nez v0, :cond_33

    iget-object v0, v1, Le5/o;->f:Le5/n;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Le5/n;->a()V

    iget-object v0, p0, Le5/t;->r:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->pause()V

    :cond_33
    return-void
.end method

.method public final play()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Le5/t;->R:Z

    invoke-virtual {p0}, Le5/t;->y()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Le5/t;->i:Le5/o;

    iget-object v0, v0, Le5/o;->f:Le5/n;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Le5/n;->a()V

    iget-object v0, p0, Le5/t;->r:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->play()V

    :cond_18
    return-void
.end method

.method public final q(J)V
    .registers 13

    invoke-virtual {p0}, Le5/t;->F()Z

    move-result v0

    iget-object v1, p0, Le5/t;->b:Le5/t$c;

    if-eqz v0, :cond_2b

    invoke-virtual {p0}, Le5/t;->u()Le5/t$d;

    move-result-object v0

    iget-object v0, v0, Le5/t$d;->a:Lc5/f1;

    iget-object v2, v1, Le5/t$c;->c:Le5/b0;

    iget v3, v0, Lc5/f1;->a:F

    iget v4, v2, Le5/b0;->c:F

    const/4 v5, 0x1

    cmpl-float v4, v4, v3

    if-eqz v4, :cond_1d

    iput v3, v2, Le5/b0;->c:F

    iput-boolean v5, v2, Le5/b0;->i:Z

    :cond_1d
    iget v3, v0, Lc5/f1;->b:F

    iget v4, v2, Le5/b0;->d:F

    cmpl-float v4, v4, v3

    if-eqz v4, :cond_29

    iput v3, v2, Le5/b0;->d:F

    iput-boolean v5, v2, Le5/b0;->i:Z

    :cond_29
    :goto_29
    move-object v3, v0

    goto :goto_2e

    :cond_2b
    sget-object v0, Lc5/f1;->d:Lc5/f1;

    goto :goto_29

    :goto_2e
    invoke-virtual {p0}, Le5/t;->F()Z

    move-result v0

    const/4 v9, 0x0

    if-eqz v0, :cond_41

    invoke-virtual {p0}, Le5/t;->u()Le5/t$d;

    move-result-object v0

    iget-boolean v0, v0, Le5/t$d;->b:Z

    iget-object v1, v1, Le5/t$c;->b:Le5/z;

    iput-boolean v0, v1, Le5/z;->m:Z

    move v4, v0

    goto :goto_42

    :cond_41
    const/4 v4, 0x0

    :goto_42
    new-instance v2, Le5/t$d;

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    iget-object p1, p0, Le5/t;->q:Le5/t$b;

    invoke-virtual {p0}, Le5/t;->w()J

    move-result-wide v0

    const-wide/32 v7, 0xf4240

    mul-long v0, v0, v7

    iget p1, p1, Le5/t$b;->e:I

    int-to-long p1, p1

    div-long v7, v0, p1

    invoke-direct/range {v2 .. v8}, Le5/t$d;-><init>(Lc5/f1;ZJJ)V

    iget-object p1, p0, Le5/t;->j:Ljava/util/ArrayDeque;

    invoke-virtual {p1, v2}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Le5/t;->q:Le5/t$b;

    iget-object p1, p1, Le5/t$b;->i:[Le5/g;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    array-length v0, p1

    const/4 v1, 0x0

    :goto_6d
    if-ge v1, v0, :cond_81

    aget-object v2, p1, v1

    invoke-interface {v2}, Le5/g;->isActive()Z

    move-result v3

    if-eqz v3, :cond_7b

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7e

    :cond_7b
    invoke-interface {v2}, Le5/g;->flush()V

    :goto_7e
    add-int/lit8 v1, v1, 0x1

    goto :goto_6d

    :cond_81
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array v0, p1, [Le5/g;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Le5/g;

    iput-object p2, p0, Le5/t;->H:[Le5/g;

    new-array p1, p1, [Ljava/nio/ByteBuffer;

    iput-object p1, p0, Le5/t;->I:[Ljava/nio/ByteBuffer;

    :goto_93
    iget-object p1, p0, Le5/t;->H:[Le5/g;

    array-length p2, p1

    if-ge v9, p2, :cond_a8

    aget-object p1, p1, v9

    invoke-interface {p1}, Le5/g;->flush()V

    iget-object p2, p0, Le5/t;->I:[Ljava/nio/ByteBuffer;

    invoke-interface {p1}, Le5/g;->a()Ljava/nio/ByteBuffer;

    move-result-object p1

    aput-object p1, p2, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_93

    :cond_a8
    iget-object p1, p0, Le5/t;->o:Le5/m$c;

    if-eqz p1, :cond_af

    invoke-interface {p1, v4}, Le5/m$c;->a(Z)V

    :cond_af
    return-void
.end method

.method public final r()Z
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Le5/m$e;
        }
    .end annotation

    iget v0, p0, Le5/t;->O:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-ne v0, v3, :cond_b

    iput v2, p0, Le5/t;->O:I

    :goto_9
    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    iget v4, p0, Le5/t;->O:I

    iget-object v5, p0, Le5/t;->H:[Le5/g;

    array-length v6, v5

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    if-ge v4, v6, :cond_2f

    aget-object v4, v5, v4

    if-eqz v0, :cond_1f

    invoke-interface {v4}, Le5/g;->d()V

    :cond_1f
    invoke-virtual {p0, v7, v8}, Le5/t;->B(J)V

    invoke-interface {v4}, Le5/g;->isEnded()Z

    move-result v0

    if-nez v0, :cond_29

    goto :goto_3a

    :cond_29
    iget v0, p0, Le5/t;->O:I

    add-int/2addr v0, v1

    iput v0, p0, Le5/t;->O:I

    goto :goto_9

    :cond_2f
    iget-object v0, p0, Le5/t;->L:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_3b

    invoke-virtual {p0, v0, v7, v8}, Le5/t;->G(Ljava/nio/ByteBuffer;J)V

    iget-object v0, p0, Le5/t;->L:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_3b

    :goto_3a
    return v2

    :cond_3b
    iput v3, p0, Le5/t;->O:I

    return v1
.end method

.method public final reset()V
    .registers 6

    invoke-virtual {p0}, Le5/t;->flush()V

    iget-object v0, p0, Le5/t;->f:[Le5/g;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v1, :cond_12

    aget-object v4, v0, v3

    invoke-interface {v4}, Le5/g;->reset()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_12
    iget-object v0, p0, Le5/t;->g:[Le5/g;

    array-length v1, v0

    const/4 v3, 0x0

    :goto_16
    if-ge v3, v1, :cond_20

    aget-object v4, v0, v3

    invoke-interface {v4}, Le5/g;->reset()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    :cond_20
    iput-boolean v2, p0, Le5/t;->R:Z

    iput-boolean v2, p0, Le5/t;->X:Z

    return-void
.end method

.method public final setPlaybackParameters(Lc5/f1;)V
    .registers 6

    new-instance v0, Lc5/f1;

    iget v1, p1, Lc5/f1;->a:F

    const v2, 0x3dcccccd    # 0.1f

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v1, v2, v3}, Ld7/j0;->j(FFF)F

    move-result v1

    iget p1, p1, Lc5/f1;->b:F

    invoke-static {p1, v2, v3}, Ld7/j0;->j(FFF)F

    move-result p1

    invoke-direct {v0, v1, p1}, Lc5/f1;-><init>(FF)V

    iget-boolean p1, p0, Le5/t;->k:Z

    if-eqz p1, :cond_24

    sget p1, Ld7/j0;->a:I

    const/16 v1, 0x17

    if-lt p1, v1, :cond_24

    invoke-virtual {p0, v0}, Le5/t;->E(Lc5/f1;)V

    return-void

    :cond_24
    invoke-virtual {p0}, Le5/t;->u()Le5/t$d;

    move-result-object p1

    iget-boolean p1, p1, Le5/t$d;->b:Z

    invoke-virtual {p0, v0, p1}, Le5/t;->D(Lc5/f1;Z)V

    return-void
.end method

.method public final supportsFormat(Lcom/google/android/exoplayer2/Format;)Z
    .registers 2

    invoke-virtual {p0, p1}, Le5/t;->h(Lcom/google/android/exoplayer2/Format;)I

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public final u()Le5/t$d;
    .registers 3

    iget-object v0, p0, Le5/t;->t:Le5/t$d;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    iget-object v0, p0, Le5/t;->j:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_14

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le5/t$d;

    return-object v0

    :cond_14
    iget-object v0, p0, Le5/t;->u:Le5/t$d;

    return-object v0
.end method

.method public final v()J
    .registers 6

    iget-object v0, p0, Le5/t;->q:Le5/t$b;

    iget v1, v0, Le5/t$b;->c:I

    if-nez v1, :cond_d

    iget-wide v1, p0, Le5/t;->y:J

    iget v0, v0, Le5/t$b;->b:I

    int-to-long v3, v0

    div-long/2addr v1, v3

    return-wide v1

    :cond_d
    iget-wide v0, p0, Le5/t;->z:J

    return-wide v0
.end method

.method public final w()J
    .registers 6

    iget-object v0, p0, Le5/t;->q:Le5/t$b;

    iget v1, v0, Le5/t$b;->c:I

    if-nez v1, :cond_d

    iget-wide v1, p0, Le5/t;->A:J

    iget v0, v0, Le5/t$b;->d:I

    int-to-long v3, v0

    div-long/2addr v1, v3

    return-wide v1

    :cond_d
    iget-wide v0, p0, Le5/t;->B:J

    return-wide v0
.end method

.method public final x()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Le5/m$b;
        }
    .end annotation

    iget-object v0, p0, Le5/t;->h:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->block()V

    const/4 v1, 0x1

    :try_start_6
    iget-object v0, p0, Le5/t;->q:Le5/t$b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v2, p0, Le5/t;->V:Z

    iget-object v3, p0, Le5/t;->s:Le5/d;

    iget v4, p0, Le5/t;->T:I

    invoke-virtual {v0, v2, v3, v4}, Le5/t$b;->a(ZLe5/d;I)Landroid/media/AudioTrack;

    move-result-object v0
    :try_end_15
    .catch Le5/m$b; {:try_start_6 .. :try_end_15} :catch_8c

    iput-object v0, p0, Le5/t;->r:Landroid/media/AudioTrack;

    invoke-static {v0}, Le5/t;->z(Landroid/media/AudioTrack;)Z

    move-result v0

    if-eqz v0, :cond_48

    iget-object v0, p0, Le5/t;->r:Landroid/media/AudioTrack;

    iget-object v2, p0, Le5/t;->l:Le5/t$g;

    if-nez v2, :cond_2a

    new-instance v2, Le5/t$g;

    invoke-direct {v2, p0}, Le5/t$g;-><init>(Le5/t;)V

    iput-object v2, p0, Le5/t;->l:Le5/t$g;

    :cond_2a
    iget-object v2, p0, Le5/t;->l:Le5/t$g;

    iget-object v3, v2, Le5/t$g;->a:Landroid/os/Handler;

    invoke-static {v3}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Landroidx/mediarouter/media/a;

    invoke-direct {v4, v3}, Landroidx/mediarouter/media/a;-><init>(Landroid/os/Handler;)V

    iget-object v2, v2, Le5/t$g;->b:Le5/t$g$a;

    invoke-virtual {v0, v4, v2}, Landroid/media/AudioTrack;->registerStreamEventCallback(Ljava/util/concurrent/Executor;Landroid/media/AudioTrack$StreamEventCallback;)V

    iget-object v0, p0, Le5/t;->r:Landroid/media/AudioTrack;

    iget-object v2, p0, Le5/t;->q:Le5/t$b;

    iget-object v2, v2, Le5/t$b;->a:Lcom/google/android/exoplayer2/Format;

    iget v3, v2, Lcom/google/android/exoplayer2/Format;->B:I

    iget v2, v2, Lcom/google/android/exoplayer2/Format;->C:I

    invoke-virtual {v0, v3, v2}, Landroid/media/AudioTrack;->setOffloadDelayPadding(II)V

    :cond_48
    iget-object v0, p0, Le5/t;->r:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->getAudioSessionId()I

    move-result v0

    iput v0, p0, Le5/t;->T:I

    iget-object v3, p0, Le5/t;->r:Landroid/media/AudioTrack;

    iget-object v0, p0, Le5/t;->q:Le5/t$b;

    iget v2, v0, Le5/t$b;->c:I

    const/4 v4, 0x2

    if-ne v2, v4, :cond_5b

    const/4 v4, 0x1

    goto :goto_5d

    :cond_5b
    const/4 v2, 0x0

    const/4 v4, 0x0

    :goto_5d
    iget v5, v0, Le5/t$b;->g:I

    iget v6, v0, Le5/t$b;->d:I

    iget v7, v0, Le5/t$b;->h:I

    iget-object v2, p0, Le5/t;->i:Le5/o;

    invoke-virtual/range {v2 .. v7}, Le5/o;->c(Landroid/media/AudioTrack;ZIII)V

    invoke-virtual {p0}, Le5/t;->y()Z

    move-result v0

    if-nez v0, :cond_6f

    goto :goto_84

    :cond_6f
    sget v0, Ld7/j0;->a:I

    const/16 v2, 0x15

    if-lt v0, v2, :cond_7d

    iget-object v0, p0, Le5/t;->r:Landroid/media/AudioTrack;

    iget v2, p0, Le5/t;->G:F

    invoke-virtual {v0, v2}, Landroid/media/AudioTrack;->setVolume(F)I

    goto :goto_84

    :cond_7d
    iget-object v0, p0, Le5/t;->r:Landroid/media/AudioTrack;

    iget v2, p0, Le5/t;->G:F

    invoke-virtual {v0, v2, v2}, Landroid/media/AudioTrack;->setStereoVolume(FF)I

    :goto_84
    iget-object v0, p0, Le5/t;->U:Le5/p;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-boolean v1, p0, Le5/t;->E:Z

    return-void

    :catch_8c
    move-exception v0

    iget-object v2, p0, Le5/t;->q:Le5/t$b;

    iget v2, v2, Le5/t$b;->c:I

    if-ne v2, v1, :cond_95

    iput-boolean v1, p0, Le5/t;->X:Z

    :cond_95
    iget-object v1, p0, Le5/t;->o:Le5/m$c;

    if-eqz v1, :cond_9c

    invoke-interface {v1, v0}, Le5/m$c;->d(Ljava/lang/Exception;)V

    :cond_9c
    throw v0
.end method

.method public final y()Z
    .registers 2

    iget-object v0, p0, Le5/t;->r:Landroid/media/AudioTrack;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

###### Class e5.t.a (e5.t$a)
.class public final Le5/t$a;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/media/AudioTrack;

.field public final synthetic b:Le5/t;


# direct methods
.method public constructor <init>(Le5/t;Landroid/media/AudioTrack;)V
    .registers 3

    iput-object p1, p0, Le5/t$a;->b:Le5/t;

    iput-object p2, p0, Le5/t$a;->a:Landroid/media/AudioTrack;

    const-string p1, "ExoPlayer:AudioTrackReleaseThread"

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Le5/t$a;->b:Le5/t;

    iget-object v1, p0, Le5/t$a;->a:Landroid/media/AudioTrack;

    :try_start_4
    invoke-virtual {v1}, Landroid/media/AudioTrack;->flush()V

    invoke-virtual {v1}, Landroid/media/AudioTrack;->release()V
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_10

    iget-object v0, v0, Le5/t;->h:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    return-void

    :catchall_10
    move-exception v1

    iget-object v0, v0, Le5/t;->h:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    throw v1
.end method

###### Class e5.t.b (e5.t$b)
.class public final Le5/t$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Lcom/google/android/exoplayer2/Format;

.field public final b:I

.field public final c:I

.field public final d:I

.field public final e:I

.field public final f:I

.field public final g:I

.field public final h:I

.field public final i:[Le5/g;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/Format;IIIIIIZ[Le5/g;)V
    .registers 16

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le5/t$b;->a:Lcom/google/android/exoplayer2/Format;

    iput p2, p0, Le5/t$b;->b:I

    iput p3, p0, Le5/t$b;->c:I

    iput p4, p0, Le5/t$b;->d:I

    iput p5, p0, Le5/t$b;->e:I

    iput p6, p0, Le5/t$b;->f:I

    iput p7, p0, Le5/t$b;->g:I

    iput-object p9, p0, Le5/t$b;->i:[Le5/g;

    const-wide/32 p1, 0x3d090

    const/4 p9, 0x1

    if-eqz p3, :cond_31

    if-eq p3, p9, :cond_29

    const/4 p4, 0x2

    if-ne p3, p4, :cond_23

    invoke-virtual {p0, p1, p2}, Le5/t$b;->c(J)I

    move-result p1

    goto :goto_6f

    :cond_23
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :cond_29
    const-wide/32 p1, 0x2faf080

    invoke-virtual {p0, p1, p2}, Le5/t$b;->c(J)I

    move-result p1

    goto :goto_6f

    :cond_31
    const/high16 p3, 0x3f800000    # 1.0f

    if-eqz p8, :cond_38

    const/high16 p8, 0x41000000    # 8.0f

    goto :goto_3a

    :cond_38
    const/high16 p8, 0x3f800000    # 1.0f

    :goto_3a
    invoke-static {p5, p6, p7}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result p6

    const/4 p7, -0x2

    if-eq p6, p7, :cond_42

    goto :goto_43

    :cond_42
    const/4 p9, 0x0

    :goto_43
    invoke-static {p9}, Ld7/a;->d(Z)V

    mul-int/lit8 p7, p6, 0x4

    int-to-long v0, p5

    mul-long p1, p1, v0

    const-wide/32 v0, 0xf4240

    div-long/2addr p1, v0

    long-to-int p2, p1

    mul-int p2, p2, p4

    const-wide/32 v2, 0xb71b0

    int-to-long v4, p5

    mul-long v2, v2, v4

    div-long/2addr v2, v0

    long-to-int p1, v2

    mul-int p1, p1, p4

    invoke-static {p6, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p7, p2, p1}, Ld7/j0;->k(III)I

    move-result p1

    cmpl-float p2, p8, p3

    if-eqz p2, :cond_6f

    int-to-float p1, p1

    mul-float p1, p1, p8

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    :cond_6f
    :goto_6f
    iput p1, p0, Le5/t$b;->h:I

    return-void
.end method


# virtual methods
.method public final a(ZLe5/d;I)Landroid/media/AudioTrack;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Le5/m$b;
        }
    .end annotation

    iget v1, p0, Le5/t$b;->c:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_4
    invoke-virtual {p0, p1, p2, p3}, Le5/t$b;->b(ZLe5/d;I)Landroid/media/AudioTrack;

    move-result-object p1
    :try_end_8
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_4 .. :try_end_8} :catch_2c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_8} :catch_28

    invoke-virtual {p1}, Landroid/media/AudioTrack;->getState()I

    move-result v5

    if-ne v5, v3, :cond_f

    return-object p1

    :cond_f
    :try_start_f
    invoke-virtual {p1}, Landroid/media/AudioTrack;->release()V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_12} :catch_13

    goto :goto_14

    :catch_13
    nop

    :goto_14
    new-instance v4, Le5/m$b;

    if-ne v1, v3, :cond_1a

    const/4 v10, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v10, 0x0

    :goto_1b
    const/4 v11, 0x0

    iget v6, p0, Le5/t$b;->e:I

    iget v7, p0, Le5/t$b;->f:I

    iget v8, p0, Le5/t$b;->h:I

    iget-object v9, p0, Le5/t$b;->a:Lcom/google/android/exoplayer2/Format;

    invoke-direct/range {v4 .. v11}, Le5/m$b;-><init>(IIIILcom/google/android/exoplayer2/Format;ZLjava/lang/RuntimeException;)V

    throw v4

    :catch_28
    move-exception v0

    :goto_29
    move-object p1, v0

    move-object v11, p1

    goto :goto_2e

    :catch_2c
    move-exception v0

    goto :goto_29

    :goto_2e
    new-instance v4, Le5/m$b;

    if-ne v1, v3, :cond_34

    const/4 v10, 0x1

    goto :goto_35

    :cond_34
    const/4 v10, 0x0

    :goto_35
    const/4 v5, 0x0

    iget v6, p0, Le5/t$b;->e:I

    iget v7, p0, Le5/t$b;->f:I

    iget v8, p0, Le5/t$b;->h:I

    iget-object v9, p0, Le5/t$b;->a:Lcom/google/android/exoplayer2/Format;

    invoke-direct/range {v4 .. v11}, Le5/m$b;-><init>(IIIILcom/google/android/exoplayer2/Format;ZLjava/lang/RuntimeException;)V

    throw v4
.end method

.method public final b(ZLe5/d;I)Landroid/media/AudioTrack;
    .registers 13

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x1d

    const/16 v2, 0x10

    const/4 v3, 0x3

    const/4 v4, 0x1

    iget v6, p0, Le5/t$b;->g:I

    iget v7, p0, Le5/t$b;->f:I

    iget v8, p0, Le5/t$b;->e:I

    if-lt v0, v1, :cond_5a

    invoke-static {v8, v7, v6}, Le5/t;->s(III)Landroid/media/AudioFormat;

    move-result-object v0

    if-eqz p1, :cond_2c

    new-instance v1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    invoke-virtual {v1, v3}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setFlags(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v1

    goto :goto_30

    :cond_2c
    invoke-virtual {p2}, Le5/d;->a()Landroid/media/AudioAttributes;

    move-result-object v1

    :goto_30
    new-instance v2, Landroid/media/AudioTrack$Builder;

    invoke-direct {v2}, Landroid/media/AudioTrack$Builder;-><init>()V

    invoke-virtual {v2, v1}, Landroid/media/AudioTrack$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioTrack$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/media/AudioTrack$Builder;->setAudioFormat(Landroid/media/AudioFormat;)Landroid/media/AudioTrack$Builder;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/media/AudioTrack$Builder;->setTransferMode(I)Landroid/media/AudioTrack$Builder;

    move-result-object v0

    iget v1, p0, Le5/t$b;->h:I

    invoke-virtual {v0, v1}, Landroid/media/AudioTrack$Builder;->setBufferSizeInBytes(I)Landroid/media/AudioTrack$Builder;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/media/AudioTrack$Builder;->setSessionId(I)Landroid/media/AudioTrack$Builder;

    move-result-object v0

    iget v1, p0, Le5/t$b;->c:I

    if-ne v1, v4, :cond_50

    goto :goto_51

    :cond_50
    const/4 v4, 0x0

    :goto_51
    invoke-virtual {v0, v4}, Landroid/media/AudioTrack$Builder;->setOffloadedPlayback(Z)Landroid/media/AudioTrack$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioTrack$Builder;->build()Landroid/media/AudioTrack;

    move-result-object v0

    return-object v0

    :cond_5a
    const/16 v1, 0x15

    if-lt v0, v1, :cond_88

    new-instance v0, Landroid/media/AudioTrack;

    if-eqz p1, :cond_78

    new-instance v1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    invoke-virtual {v1, v3}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setFlags(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v1

    goto :goto_7c

    :cond_78
    invoke-virtual {p2}, Le5/d;->a()Landroid/media/AudioAttributes;

    move-result-object v1

    :goto_7c
    invoke-static {v8, v7, v6}, Le5/t;->s(III)Landroid/media/AudioFormat;

    move-result-object v2

    iget v3, p0, Le5/t$b;->h:I

    const/4 v4, 0x1

    move v5, p3

    invoke-direct/range {v0 .. v5}, Landroid/media/AudioTrack;-><init>(Landroid/media/AudioAttributes;Landroid/media/AudioFormat;III)V

    return-object v0

    :cond_88
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x3

    if-nez p3, :cond_9d

    new-instance v0, Landroid/media/AudioTrack;

    iget v5, p0, Le5/t$b;->h:I

    const/4 v6, 0x1

    iget v2, p0, Le5/t$b;->e:I

    iget v3, p0, Le5/t$b;->f:I

    iget v4, p0, Le5/t$b;->g:I

    invoke-direct/range {v0 .. v6}, Landroid/media/AudioTrack;-><init>(IIIIII)V

    return-object v0

    :cond_9d
    new-instance v0, Landroid/media/AudioTrack;

    iget v5, p0, Le5/t$b;->h:I

    const/4 v6, 0x1

    iget v2, p0, Le5/t$b;->e:I

    iget v3, p0, Le5/t$b;->f:I

    iget v4, p0, Le5/t$b;->g:I

    move v7, p3

    invoke-direct/range {v0 .. v7}, Landroid/media/AudioTrack;-><init>(IIIIIII)V

    return-object v0
.end method

.method public final c(J)I
    .registers 6

    iget v0, p0, Le5/t$b;->g:I

    packed-switch v0, :pswitch_data_46

    :pswitch_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :pswitch_b
    const v1, 0x52080

    goto :goto_37

    :pswitch_f
    const v1, 0x3e800

    goto :goto_37

    :pswitch_13
    const/16 v1, 0x1f40

    goto :goto_37

    :pswitch_16
    const v1, 0x2ebae4

    goto :goto_37

    :pswitch_1a
    const/16 v1, 0x1b58

    goto :goto_37

    :pswitch_1d
    const/16 v1, 0x3e80

    goto :goto_37

    :pswitch_20
    const v1, 0x186a0

    goto :goto_37

    :pswitch_24
    const v1, 0x9c40

    goto :goto_37

    :pswitch_28
    const v1, 0x225510

    goto :goto_37

    :pswitch_2c
    const v1, 0x2ee00

    goto :goto_37

    :pswitch_30
    const v1, 0xbb800

    goto :goto_37

    :pswitch_34
    const v1, 0x13880

    :goto_37
    const/4 v2, 0x5

    if-ne v0, v2, :cond_3c

    mul-int/lit8 v1, v1, 0x2

    :cond_3c
    int-to-long v0, v1

    mul-long p1, p1, v0

    const-wide/32 v0, 0xf4240

    div-long/2addr p1, v0

    long-to-int p2, p1

    return p2

    nop

    :pswitch_data_46
    .packed-switch 0x5
        :pswitch_34
        :pswitch_30
        :pswitch_2c
        :pswitch_28
        :pswitch_24
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_5
        :pswitch_16
        :pswitch_13
        :pswitch_f
        :pswitch_b
        :pswitch_30
    .end packed-switch
.end method

###### Class e5.t.c (e5.t$c)
.class public final Le5/t$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public final a:[Le5/g;

.field public final b:Le5/z;

.field public final c:Le5/b0;


# direct methods
.method public varargs constructor <init>([Le5/g;)V
    .registers 7

    new-instance v0, Le5/z;

    invoke-direct {v0}, Le5/z;-><init>()V

    new-instance v1, Le5/b0;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v1, Le5/b0;->c:F

    iput v2, v1, Le5/b0;->d:F

    sget-object v2, Le5/g$a;->e:Le5/g$a;

    iput-object v2, v1, Le5/b0;->e:Le5/g$a;

    iput-object v2, v1, Le5/b0;->f:Le5/g$a;

    iput-object v2, v1, Le5/b0;->g:Le5/g$a;

    iput-object v2, v1, Le5/b0;->h:Le5/g$a;

    sget-object v2, Le5/g;->a:Ljava/nio/ByteBuffer;

    iput-object v2, v1, Le5/b0;->k:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v3

    iput-object v3, v1, Le5/b0;->l:Ljava/nio/ShortBuffer;

    iput-object v2, v1, Le5/b0;->m:Ljava/nio/ByteBuffer;

    const/4 v2, -0x1

    iput v2, v1, Le5/b0;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    array-length v2, p1

    add-int/lit8 v2, v2, 0x2

    new-array v2, v2, [Le5/g;

    iput-object v2, p0, Le5/t$c;->a:[Le5/g;

    const/4 v3, 0x0

    array-length v4, p1

    invoke-static {p1, v3, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v0, p0, Le5/t$c;->b:Le5/z;

    iput-object v1, p0, Le5/t$c;->c:Le5/b0;

    array-length v3, p1

    aput-object v0, v2, v3

    array-length p1, p1

    add-int/lit8 p1, p1, 0x1

    aput-object v1, v2, p1

    return-void
.end method

###### Class e5.t.d (e5.t$d)
.class public final Le5/t$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final a:Lc5/f1;

.field public final b:Z

.field public final c:J

.field public final d:J


# direct methods
.method public constructor <init>(Lc5/f1;ZJJ)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le5/t$d;->a:Lc5/f1;

    iput-boolean p2, p0, Le5/t$d;->b:Z

    iput-wide p3, p0, Le5/t$d;->c:J

    iput-wide p5, p0, Le5/t$d;->d:J

    return-void
.end method

###### Class e5.t.e (e5.t$e)
.class public final Le5/t$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Exception;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public a:Ljava/lang/Exception;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field public b:J


# virtual methods
.method public final a(Ljava/lang/Exception;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V^TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object v2, p0, Le5/t$e;->a:Ljava/lang/Exception;

    if-nez v2, :cond_f

    iput-object p1, p0, Le5/t$e;->a:Ljava/lang/Exception;

    const-wide/16 v2, 0x64

    add-long/2addr v2, v0

    iput-wide v2, p0, Le5/t$e;->b:J

    :cond_f
    iget-wide v2, p0, Le5/t$e;->b:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_22

    iget-object v0, p0, Le5/t$e;->a:Ljava/lang/Exception;

    if-eq v0, p1, :cond_1c

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1c
    iget-object p1, p0, Le5/t$e;->a:Ljava/lang/Exception;

    const/4 v0, 0x0

    iput-object v0, p0, Le5/t$e;->a:Ljava/lang/Exception;

    throw p1

    :cond_22
    return-void
.end method

###### Class e5.t.f (e5.t$f)
.class public final Le5/t$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "f"
.end annotation


# instance fields
.field public final synthetic a:Le5/t;


# direct methods
.method public constructor <init>(Le5/t;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le5/t$f;->a:Le5/t;

    return-void
.end method

###### Class e5.t.g (e5.t$g)
.class public final Le5/t$g;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "g"
.end annotation


# instance fields
.field public final a:Landroid/os/Handler;

.field public final b:Le5/t$g$a;

.field public final synthetic c:Le5/t;


# direct methods
.method public constructor <init>(Le5/t;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le5/t$g;->c:Le5/t;

    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Le5/t$g;->a:Landroid/os/Handler;

    new-instance p1, Le5/t$g$a;

    invoke-direct {p1, p0}, Le5/t$g$a;-><init>(Le5/t$g;)V

    iput-object p1, p0, Le5/t$g;->b:Le5/t$g$a;

    return-void
.end method


# virtual methods
.method public final a(Landroid/media/AudioTrack;)V
    .registers 3

    iget-object v0, p0, Le5/t$g;->b:Le5/t$g$a;

    invoke-virtual {p1, v0}, Landroid/media/AudioTrack;->unregisterStreamEventCallback(Landroid/media/AudioTrack$StreamEventCallback;)V

    iget-object p1, p0, Le5/t$g;->a:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

###### Class e5.t.g.a (e5.t$g$a)
.class public final Le5/t$g$a;
.super Landroid/media/AudioTrack$StreamEventCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Le5/t$g;


# direct methods
.method public constructor <init>(Le5/t$g;)V
    .registers 2

    iput-object p1, p0, Le5/t$g$a;->a:Le5/t$g;

    invoke-direct {p0}, Landroid/media/AudioTrack$StreamEventCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDataRequest(Landroid/media/AudioTrack;I)V
    .registers 3

    iget-object p2, p0, Le5/t$g$a;->a:Le5/t$g;

    iget-object p2, p2, Le5/t$g;->c:Le5/t;

    iget-object p2, p2, Le5/t;->r:Landroid/media/AudioTrack;

    if-ne p1, p2, :cond_a

    const/4 p1, 0x1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    invoke-static {p1}, Ld7/a;->d(Z)V

    iget-object p1, p0, Le5/t$g$a;->a:Le5/t$g;

    iget-object p1, p1, Le5/t$g;->c:Le5/t;

    iget-object p2, p1, Le5/t;->o:Le5/m$c;

    if-eqz p2, :cond_1d

    iget-boolean p1, p1, Le5/t;->R:Z

    if-eqz p1, :cond_1d

    invoke-interface {p2}, Le5/m$c;->g()V

    :cond_1d
    return-void
.end method

.method public final onTearDown(Landroid/media/AudioTrack;)V
    .registers 3

    iget-object v0, p0, Le5/t$g$a;->a:Le5/t$g;

    iget-object v0, v0, Le5/t$g;->c:Le5/t;

    iget-object v0, v0, Le5/t;->r:Landroid/media/AudioTrack;

    if-ne p1, v0, :cond_a

    const/4 p1, 0x1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    invoke-static {p1}, Ld7/a;->d(Z)V

    iget-object p1, p0, Le5/t$g$a;->a:Le5/t$g;

    iget-object p1, p1, Le5/t$g;->c:Le5/t;

    iget-object v0, p1, Le5/t;->o:Le5/m$c;

    if-eqz v0, :cond_1d

    iget-boolean p1, p1, Le5/t;->R:Z

    if-eqz p1, :cond_1d

    invoke-interface {v0}, Le5/m$c;->g()V

    :cond_1d
    return-void
.end method
