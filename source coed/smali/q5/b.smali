###### Class q5.b (q5.b)
.class public final Lq5/b;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/h;


# static fields
.field public static final b0:[B

.field public static final c0:[B

.field public static final d0:[B

.field public static final e0:Ljava/util/UUID;

.field public static final f0:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public A:J

.field public B:J

.field public C:Ld7/q;

.field public D:Ld7/q;

.field public E:Z

.field public F:Z

.field public G:I

.field public H:J

.field public I:J

.field public J:I

.field public K:I

.field public L:[I

.field public M:I

.field public N:I

.field public O:I

.field public P:I

.field public Q:Z

.field public R:I

.field public S:I

.field public T:I

.field public U:Z

.field public V:Z

.field public W:Z

.field public X:I

.field public Y:B

.field public Z:Z

.field public final a:Lq5/a;

.field public a0:Ll5/j;

.field public final b:Lq5/d;

.field public final c:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lq5/b$b;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Z

.field public final e:Ld7/x;

.field public final f:Ld7/x;

.field public final g:Ld7/x;

.field public final h:Ld7/x;

.field public final i:Ld7/x;

.field public final j:Ld7/x;

.field public final k:Ld7/x;

.field public final l:Ld7/x;

.field public final m:Ld7/x;

.field public final n:Ld7/x;

.field public o:Ljava/nio/ByteBuffer;

.field public p:J

.field public q:J

.field public r:J

.field public s:J

.field public t:J

.field public u:Lq5/b$b;

.field public v:Z

.field public w:I

.field public x:J

.field public y:Z

.field public z:J


# direct methods
.method static constructor <clinit>()V
    .registers 5

    const/16 v0, 0x20

    new-array v1, v0, [B

    fill-array-data v1, :array_4e

    sput-object v1, Lq5/b;->b0:[B

    sget v1, Ld7/j0;->a:I

    sget-object v1, Lp9/c;->c:Ljava/nio/charset/Charset;

    const-string v2, "Format: Start, End, ReadOrder, Layer, Style, Name, MarginL, MarginR, MarginV, Effect, Text"

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lq5/b;->c0:[B

    new-array v0, v0, [B

    fill-array-data v0, :array_62

    sput-object v0, Lq5/b;->d0:[B

    new-instance v0, Ljava/util/UUID;

    const-wide v1, 0x100000000001000L

    const-wide v3, -0x7fffff55ffc7648fL    # -3.607411173533E-312

    invoke-direct {v0, v1, v2, v3, v4}, Ljava/util/UUID;-><init>(JJ)V

    sput-object v0, Lq5/b;->e0:Ljava/util/UUID;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "htc_video_rotA-090"

    const/16 v2, 0x5a

    const/4 v3, 0x0

    const-string v4, "htc_video_rotA-000"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "htc_video_rotA-270"

    const/16 v2, 0x10e

    const/16 v3, 0xb4

    const-string v4, "htc_video_rotA-180"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lq5/b;->f0:Ljava/util/Map;

    return-void

    :array_4e
    .array-data 1
        0x31t
        0xat
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x2ct
        0x30t
        0x30t
        0x30t
        0x20t
        0x2dt
        0x2dt
        0x3et
        0x20t
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x2ct
        0x30t
        0x30t
        0x30t
        0xat
    .end array-data

    :array_62
    .array-data 1
        0x44t
        0x69t
        0x61t
        0x6ct
        0x6ft
        0x67t
        0x75t
        0x65t
        0x3at
        0x20t
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x2ct
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x2ct
    .end array-data
.end method

.method public constructor <init>(I)V
    .registers 7

    new-instance v0, Lq5/a;

    invoke-direct {v0}, Lq5/a;-><init>()V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lq5/b;->q:J

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v3, p0, Lq5/b;->r:J

    iput-wide v3, p0, Lq5/b;->s:J

    iput-wide v3, p0, Lq5/b;->t:J

    iput-wide v1, p0, Lq5/b;->z:J

    iput-wide v1, p0, Lq5/b;->A:J

    iput-wide v3, p0, Lq5/b;->B:J

    iput-object v0, p0, Lq5/b;->a:Lq5/a;

    new-instance v1, Lq5/b$a;

    invoke-direct {v1, p0}, Lq5/b$a;-><init>(Lq5/b;)V

    iput-object v1, v0, Lq5/a;->d:Lq5/b$a;

    const/4 v0, 0x1

    and-int/2addr p1, v0

    if-nez p1, :cond_2c

    const/4 p1, 0x1

    goto :goto_2d

    :cond_2c
    const/4 p1, 0x0

    :goto_2d
    iput-boolean p1, p0, Lq5/b;->d:Z

    new-instance p1, Lq5/d;

    invoke-direct {p1}, Lq5/d;-><init>()V

    iput-object p1, p0, Lq5/b;->b:Lq5/d;

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lq5/b;->c:Landroid/util/SparseArray;

    new-instance p1, Ld7/x;

    const/4 v1, 0x4

    invoke-direct {p1, v1}, Ld7/x;-><init>(I)V

    iput-object p1, p0, Lq5/b;->g:Ld7/x;

    new-instance p1, Ld7/x;

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-direct {p1, v2}, Ld7/x;-><init>([B)V

    iput-object p1, p0, Lq5/b;->h:Ld7/x;

    new-instance p1, Ld7/x;

    invoke-direct {p1, v1}, Ld7/x;-><init>(I)V

    iput-object p1, p0, Lq5/b;->i:Ld7/x;

    new-instance p1, Ld7/x;

    sget-object v2, Ld7/t;->a:[B

    invoke-direct {p1, v2}, Ld7/x;-><init>([B)V

    iput-object p1, p0, Lq5/b;->e:Ld7/x;

    new-instance p1, Ld7/x;

    invoke-direct {p1, v1}, Ld7/x;-><init>(I)V

    iput-object p1, p0, Lq5/b;->f:Ld7/x;

    new-instance p1, Ld7/x;

    invoke-direct {p1}, Ld7/x;-><init>()V

    iput-object p1, p0, Lq5/b;->j:Ld7/x;

    new-instance p1, Ld7/x;

    invoke-direct {p1}, Ld7/x;-><init>()V

    iput-object p1, p0, Lq5/b;->k:Ld7/x;

    new-instance p1, Ld7/x;

    const/16 v1, 0x8

    invoke-direct {p1, v1}, Ld7/x;-><init>(I)V

    iput-object p1, p0, Lq5/b;->l:Ld7/x;

    new-instance p1, Ld7/x;

    invoke-direct {p1}, Ld7/x;-><init>()V

    iput-object p1, p0, Lq5/b;->m:Ld7/x;

    new-instance p1, Ld7/x;

    invoke-direct {p1}, Ld7/x;-><init>()V

    iput-object p1, p0, Lq5/b;->n:Ld7/x;

    new-array p1, v0, [I

    iput-object p1, p0, Lq5/b;->L:[I

    return-void
.end method

.method public static g(JJLjava/lang/String;)[B
    .registers 15

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v2, 0x0

    const/4 v3, 0x1

    cmp-long v4, p0, v0

    if-eqz v4, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    invoke-static {v0}, Ld7/a;->b(Z)V

    const-wide v0, 0xd693a400L

    div-long v0, p0, v0

    long-to-int v1, v0

    mul-int/lit16 v0, v1, 0xe10

    int-to-long v4, v0

    const-wide/32 v6, 0xf4240

    mul-long v4, v4, v6

    sub-long/2addr p0, v4

    const-wide/32 v4, 0x3938700

    div-long v4, p0, v4

    long-to-int v0, v4

    mul-int/lit8 v4, v0, 0x3c

    int-to-long v4, v4

    mul-long v4, v4, v6

    sub-long/2addr p0, v4

    div-long v4, p0, v6

    long-to-int v5, v4

    int-to-long v8, v5

    mul-long v8, v8, v6

    sub-long/2addr p0, v8

    div-long/2addr p0, p2

    long-to-int p1, p0

    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p2, v1, v2

    aput-object p3, v1, v3

    const/4 p2, 0x2

    aput-object v0, v1, p2

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-static {p0, p4, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    sget p1, Ld7/j0;->a:I

    sget-object p1, Lp9/c;->c:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "cueTimesUs",
            "cueClusterPositions"
        }
    .end annotation

    iget-object v0, p0, Lq5/b;->C:Ld7/q;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lq5/b;->D:Ld7/q;

    if-eqz v0, :cond_9

    return-void

    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Element "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " must be in a Cues"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1
.end method

.method public final b(JJ)V
    .registers 5

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lq5/b;->B:J

    const/4 p1, 0x0

    iput p1, p0, Lq5/b;->G:I

    iget-object p2, p0, Lq5/b;->a:Lq5/a;

    iput p1, p2, Lq5/a;->e:I

    iget-object p3, p2, Lq5/a;->b:Ljava/util/ArrayDeque;

    invoke-virtual {p3}, Ljava/util/ArrayDeque;->clear()V

    iget-object p2, p2, Lq5/a;->c:Lq5/d;

    iput p1, p2, Lq5/d;->b:I

    iput p1, p2, Lq5/d;->c:I

    iget-object p2, p0, Lq5/b;->b:Lq5/d;

    iput p1, p2, Lq5/d;->b:I

    iput p1, p2, Lq5/d;->c:I

    invoke-virtual {p0}, Lq5/b;->j()V

    const/4 p2, 0x0

    :goto_23
    iget-object p3, p0, Lq5/b;->c:Landroid/util/SparseArray;

    invoke-virtual {p3}, Landroid/util/SparseArray;->size()I

    move-result p4

    if-ge p2, p4, :cond_3c

    invoke-virtual {p3, p2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lq5/b$b;

    iget-object p3, p3, Lq5/b$b;->T:Lq5/b$c;

    if-eqz p3, :cond_39

    iput-boolean p1, p3, Lq5/b$c;->b:Z

    iput p1, p3, Lq5/b$c;->c:I

    :cond_39
    add-int/lit8 p2, p2, 0x1

    goto :goto_23

    :cond_3c
    return-void
.end method

.method public final c(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "currentTrack"
        }
    .end annotation

    iget-object v0, p0, Lq5/b;->u:Lq5/b$b;

    if-eqz v0, :cond_5

    return-void

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Element "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " must be in a TrackEntry"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1
.end method

.method public final d(Lq5/b$b;JIII)V
    .registers 20
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "#1.output"
        }
    .end annotation

    move/from16 v0, p4

    iget-object v1, p1, Lq5/b$b;->T:Lq5/b$c;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_3c

    iget-boolean v4, v1, Lq5/b$c;->b:Z

    if-nez v4, :cond_e

    goto/16 :goto_e6

    :cond_e
    iget v4, v1, Lq5/b$c;->c:I

    add-int/lit8 v5, v4, 0x1

    iput v5, v1, Lq5/b$c;->c:I

    if-nez v4, :cond_1d

    move-wide v7, p2

    iput-wide v7, v1, Lq5/b$c;->d:J

    iput v0, v1, Lq5/b$c;->e:I

    iput v2, v1, Lq5/b$c;->f:I

    :cond_1d
    iget v0, v1, Lq5/b$c;->f:I

    add-int v10, v0, p5

    iput v10, v1, Lq5/b$c;->f:I

    move/from16 v11, p6

    iput v11, v1, Lq5/b$c;->g:I

    const/16 v0, 0x10

    if-lt v5, v0, :cond_e6

    if-lez v5, :cond_e6

    iget-object v6, p1, Lq5/b$b;->X:Ll5/w;

    iget-wide v7, v1, Lq5/b$c;->d:J

    iget v9, v1, Lq5/b$c;->e:I

    iget-object v12, p1, Lq5/b$b;->j:Ll5/w$a;

    invoke-interface/range {v6 .. v12}, Ll5/w;->d(JIIILl5/w$a;)V

    iput v2, v1, Lq5/b$c;->c:I

    goto/16 :goto_e6

    :cond_3c
    move-wide v7, p2

    iget-object v1, p1, Lq5/b$b;->b:Ljava/lang/String;

    const-string v4, "S_TEXT/UTF8"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v5, "S_TEXT/ASS"

    if-nez v1, :cond_51

    iget-object v1, p1, Lq5/b$b;->b:Ljava/lang/String;

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6d

    :cond_51
    iget v1, p0, Lq5/b;->K:I

    const-string v6, "MatroskaExtractor"

    if-le v1, v3, :cond_5d

    const-string v1, "Skipping subtitle sample in laced block."

    invoke-static {v6, v1}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6d

    :cond_5d
    iget-wide v9, p0, Lq5/b;->I:J

    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v9, v11

    if-nez v1, :cond_70

    const-string v1, "Skipping subtitle sample with no duration."

    invoke-static {v6, v1}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6d
    :goto_6d
    move/from16 v1, p5

    goto :goto_c2

    :cond_70
    iget-object v1, p1, Lq5/b$b;->b:Ljava/lang/String;

    iget-object v6, p0, Lq5/b;->k:Ld7/x;

    iget-object v11, v6, Ld7/x;->a:[B

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_96

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_90

    const-string v1, "%02d:%02d:%02d,%03d"

    const-wide/16 v4, 0x3e8

    invoke-static {v9, v10, v4, v5, v1}, Lq5/b;->g(JJLjava/lang/String;)[B

    move-result-object v1

    const/16 v4, 0x13

    goto :goto_a0

    :cond_90
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :cond_96
    const-string v1, "%01d:%02d:%02d:%02d"

    const-wide/16 v4, 0x2710

    invoke-static {v9, v10, v4, v5, v1}, Lq5/b;->g(JJLjava/lang/String;)[B

    move-result-object v1

    const/16 v4, 0x15

    :goto_a0
    array-length v5, v1

    invoke-static {v1, v2, v11, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v1, v6, Ld7/x;->b:I

    :goto_a6
    iget v2, v6, Ld7/x;->c:I

    if-ge v1, v2, :cond_b7

    iget-object v2, v6, Ld7/x;->a:[B

    aget-byte v2, v2, v1

    if-nez v2, :cond_b4

    invoke-virtual {v6, v1}, Ld7/x;->z(I)V

    goto :goto_b7

    :cond_b4
    add-int/lit8 v1, v1, 0x1

    goto :goto_a6

    :cond_b7
    :goto_b7
    iget-object v1, p1, Lq5/b$b;->X:Ll5/w;

    iget v2, v6, Ld7/x;->c:I

    invoke-interface {v1, v2, v6}, Ll5/w;->a(ILd7/x;)V

    iget v1, v6, Ld7/x;->c:I

    add-int v1, p5, v1

    :goto_c2
    const/high16 v2, 0x10000000

    and-int/2addr v2, v0

    if-eqz v2, :cond_cf

    iget v2, p0, Lq5/b;->K:I

    if-le v2, v3, :cond_d2

    const v2, -0x10000001

    and-int/2addr v0, v2

    :cond_cf
    :goto_cf
    move v9, v0

    move v10, v1

    goto :goto_dd

    :cond_d2
    iget-object v2, p0, Lq5/b;->n:Ld7/x;

    iget v4, v2, Ld7/x;->c:I

    iget-object v5, p1, Lq5/b$b;->X:Ll5/w;

    invoke-interface {v5, v4, v2}, Ll5/w;->c(ILd7/x;)V

    add-int/2addr v1, v4

    goto :goto_cf

    :goto_dd
    iget-object v6, p1, Lq5/b$b;->X:Ll5/w;

    iget-object v12, p1, Lq5/b$b;->j:Ll5/w$a;

    move/from16 v11, p6

    invoke-interface/range {v6 .. v12}, Ll5/w;->d(JIIILl5/w$a;)V

    :cond_e6
    :goto_e6
    iput-boolean v3, p0, Lq5/b;->F:Z

    return-void
.end method

.method public final e(Ll5/j;)V
    .registers 2

    iput-object p1, p0, Lq5/b;->a0:Ll5/j;

    return-void
.end method

.method public final f(Ll5/i;)Z
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lq5/c;

    invoke-direct {v0}, Lq5/c;-><init>()V

    move-object/from16 v1, p1

    check-cast v1, Ll5/e;

    iget-wide v2, v1, Ll5/e;->c:J

    const-wide/16 v4, -0x1

    const-wide/16 v6, 0x400

    cmp-long v8, v2, v4

    if-eqz v8, :cond_19

    cmp-long v4, v2, v6

    if-lez v4, :cond_18

    goto :goto_19

    :cond_18
    move-wide v6, v2

    :cond_19
    :goto_19
    long-to-int v4, v6

    iget-object v5, v0, Lq5/c;->a:Ld7/x;

    iget-object v6, v5, Ld7/x;->a:[B

    const/4 v7, 0x0

    const/4 v9, 0x4

    invoke-virtual {v1, v6, v7, v9, v7}, Ll5/e;->b([BIIZ)Z

    invoke-virtual {v5}, Ld7/x;->r()J

    move-result-wide v10

    iput v9, v0, Lq5/c;->b:I

    :goto_29
    const-wide/32 v12, 0x1a45dfa3

    const/4 v6, 0x1

    cmp-long v9, v10, v12

    if-eqz v9, :cond_4f

    iget v9, v0, Lq5/c;->b:I

    add-int/2addr v9, v6

    iput v9, v0, Lq5/c;->b:I

    if-ne v9, v4, :cond_39

    goto :goto_98

    :cond_39
    iget-object v9, v5, Ld7/x;->a:[B

    invoke-virtual {v1, v9, v7, v6, v7}, Ll5/e;->b([BIIZ)Z

    const/16 v6, 0x8

    shl-long v9, v10, v6

    const-wide/16 v11, -0x100

    and-long/2addr v9, v11

    iget-object v6, v5, Ld7/x;->a:[B

    aget-byte v6, v6, v7

    and-int/lit16 v6, v6, 0xff

    int-to-long v11, v6

    or-long/2addr v9, v11

    move-wide v10, v9

    goto :goto_29

    :cond_4f
    invoke-virtual {v0, v1}, Lq5/c;->a(Ll5/e;)J

    move-result-wide v4

    iget v9, v0, Lq5/c;->b:I

    int-to-long v9, v9

    const-wide/high16 v11, -0x8000000000000000L

    cmp-long v13, v4, v11

    if-eqz v13, :cond_98

    if-eqz v8, :cond_65

    add-long v13, v9, v4

    cmp-long v8, v13, v2

    if-ltz v8, :cond_65

    goto :goto_98

    :cond_65
    :goto_65
    iget v2, v0, Lq5/c;->b:I

    int-to-long v2, v2

    add-long v13, v9, v4

    cmp-long v8, v2, v13

    if-gez v8, :cond_95

    invoke-virtual {v0, v1}, Lq5/c;->a(Ll5/e;)J

    move-result-wide v2

    cmp-long v8, v2, v11

    if-nez v8, :cond_77

    goto :goto_98

    :cond_77
    invoke-virtual {v0, v1}, Lq5/c;->a(Ll5/e;)J

    move-result-wide v2

    const-wide/16 v13, 0x0

    cmp-long v8, v2, v13

    if-ltz v8, :cond_98

    const-wide/32 v13, 0x7fffffff

    cmp-long v15, v2, v13

    if-lez v15, :cond_89

    goto :goto_98

    :cond_89
    if-eqz v8, :cond_65

    long-to-int v3, v2

    invoke-virtual {v1, v3, v7}, Ll5/e;->o(IZ)Z

    iget v2, v0, Lq5/c;->b:I

    add-int/2addr v2, v3

    iput v2, v0, Lq5/c;->b:I

    goto :goto_65

    :cond_95
    if-nez v8, :cond_98

    return v6

    :cond_98
    :goto_98
    return v7
.end method

.method public final h(Ll5/i;I)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lq5/b;->g:Ld7/x;

    iget v1, v0, Ld7/x;->c:I

    if-lt v1, p2, :cond_7

    return-void

    :cond_7
    iget-object v1, v0, Ld7/x;->a:[B

    array-length v2, v1

    if-ge v2, p2, :cond_16

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Ld7/x;->b(I)V

    :cond_16
    iget-object v1, v0, Ld7/x;->a:[B

    iget v2, v0, Ld7/x;->c:I

    sub-int v3, p2, v2

    invoke-interface {p1, v1, v2, v3}, Ll5/i;->readFully([BII)V

    invoke-virtual {v0, p2}, Ld7/x;->z(I)V

    return-void
.end method

.method public final i(Ll5/i;Ll5/t;)I
    .registers 37
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    const/4 v3, 0x0

    iput-boolean v3, v0, Lq5/b;->F:Z

    const/4 v5, 0x1

    :goto_6
    const/4 v6, -0x1

    if-eqz v5, :cond_eba

    iget-boolean v7, v0, Lq5/b;->F:Z

    if-nez v7, :cond_eba

    iget-object v7, v0, Lq5/b;->a:Lq5/a;

    iget-object v8, v7, Lq5/a;->c:Lq5/d;

    iget-object v9, v7, Lq5/a;->b:Ljava/util/ArrayDeque;

    iget-object v5, v7, Lq5/a;->d:Lq5/b$a;

    invoke-static {v5}, Ld7/a;->e(Ljava/lang/Object;)V

    :goto_18
    invoke-virtual {v9}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lq5/a$a;

    const-wide/16 v16, 0x0

    const/16 v18, 0x8

    const v14, 0x1654ae6b

    const-wide/16 v20, -0x1

    const v12, 0x1549a966

    const/16 v13, 0x4dbb

    const/16 v10, 0xae

    const/16 v23, 0x0

    const/16 v3, 0xa0

    const v15, 0x1c53bb6b

    if-eqz v5, :cond_b5f

    invoke-interface/range {p1 .. p1}, Ll5/i;->getPosition()J

    move-result-wide v24

    iget-wide v4, v5, Lq5/a$a;->b:J

    cmp-long v27, v24, v4

    if-ltz v27, :cond_b5f

    iget-object v4, v7, Lq5/a;->d:Lq5/b$a;

    invoke-virtual {v9}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lq5/a$a;

    iget v5, v5, Lq5/a$a;->a:I

    iget-object v4, v4, Lq5/b$a;->a:Lq5/b;

    iget-object v7, v4, Lq5/b;->c:Landroid/util/SparseArray;

    iget-object v8, v4, Lq5/b;->a0:Ll5/j;

    invoke-static {v8}, Ld7/a;->e(Ljava/lang/Object;)V

    if-eq v5, v3, :cond_b00

    const-string v3, "MatroskaExtractor"

    if-eq v5, v10, :cond_1b2

    if-eq v5, v13, :cond_19a

    const/16 v6, 0x6240

    if-eq v5, v6, :cond_16c

    const/16 v6, 0x6d80

    if-eq v5, v6, :cond_155

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    if-eq v5, v12, :cond_13d

    if-eq v5, v14, :cond_129

    if-eq v5, v15, :cond_71

    goto/16 :goto_b06

    :cond_71
    iget-boolean v5, v4, Lq5/b;->v:Z

    if-nez v5, :cond_121

    iget-object v5, v4, Lq5/b;->a0:Ll5/j;

    iget-object v6, v4, Lq5/b;->C:Ld7/q;

    iget-object v7, v4, Lq5/b;->D:Ld7/q;

    iget-wide v12, v4, Lq5/b;->q:J

    cmp-long v10, v12, v20

    if-eqz v10, :cond_114

    iget-wide v12, v4, Lq5/b;->t:J

    cmp-long v10, v12, v8

    if-eqz v10, :cond_114

    if-eqz v6, :cond_114

    iget v8, v6, Ld7/q;->a:I

    if-eqz v8, :cond_114

    if-eqz v7, :cond_114

    iget v9, v7, Ld7/q;->a:I

    if-eq v9, v8, :cond_95

    goto/16 :goto_114

    :cond_95
    new-array v9, v8, [I

    new-array v10, v8, [J

    new-array v12, v8, [J

    new-array v13, v8, [J

    const/4 v14, 0x0

    :goto_9e
    if-ge v14, v8, :cond_b5

    invoke-virtual {v6, v14}, Ld7/q;->b(I)J

    move-result-wide v18

    aput-wide v18, v13, v14

    move-object v15, v12

    iget-wide v11, v4, Lq5/b;->q:J

    invoke-virtual {v7, v14}, Ld7/q;->b(I)J

    move-result-wide v18

    add-long v18, v18, v11

    aput-wide v18, v10, v14

    add-int/lit8 v14, v14, 0x1

    move-object v12, v15

    goto :goto_9e

    :cond_b5
    move-object v15, v12

    const/4 v6, 0x0

    :goto_b7
    add-int/lit8 v7, v8, -0x1

    if-ge v6, v7, :cond_d0

    add-int/lit8 v7, v6, 0x1

    aget-wide v11, v10, v7

    aget-wide v18, v10, v6

    sub-long v11, v11, v18

    long-to-int v12, v11

    aput v12, v9, v6

    aget-wide v11, v13, v7

    aget-wide v18, v13, v6

    sub-long v11, v11, v18

    aput-wide v11, v15, v6

    move v6, v7

    goto :goto_b7

    :cond_d0
    iget-wide v11, v4, Lq5/b;->q:J

    move-wide/from16 v18, v11

    iget-wide v11, v4, Lq5/b;->p:J

    add-long v11, v18, v11

    aget-wide v18, v10, v7

    sub-long v11, v11, v18

    long-to-int v6, v11

    aput v6, v9, v7

    iget-wide v11, v4, Lq5/b;->t:J

    aget-wide v18, v13, v7

    sub-long v11, v11, v18

    aput-wide v11, v15, v7

    cmp-long v6, v11, v16

    if-gtz v6, :cond_10d

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "Discarding last cue point with unexpected duration: "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v9, v7}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v9

    invoke-static {v10, v7}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v10

    invoke-static {v15, v7}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v12

    invoke-static {v13, v7}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v13

    goto :goto_10e

    :cond_10d
    move-object v12, v15

    :goto_10e
    new-instance v3, Ll5/c;

    invoke-direct {v3, v9, v10, v12, v13}, Ll5/c;-><init>([I[J[J[J)V

    goto :goto_11b

    :cond_114
    :goto_114
    new-instance v3, Ll5/u$b;

    iget-wide v6, v4, Lq5/b;->t:J

    invoke-direct {v3, v6, v7}, Ll5/u$b;-><init>(J)V

    :goto_11b
    invoke-interface {v5, v3}, Ll5/j;->a(Ll5/u;)V

    const/4 v3, 0x1

    iput-boolean v3, v4, Lq5/b;->v:Z

    :cond_121
    const/4 v3, 0x0

    iput-object v3, v4, Lq5/b;->C:Ld7/q;

    iput-object v3, v4, Lq5/b;->D:Ld7/q;

    :cond_126
    :goto_126
    const/4 v11, 0x0

    goto/16 :goto_b5a

    :cond_129
    const/4 v3, 0x0

    invoke-virtual {v7}, Landroid/util/SparseArray;->size()I

    move-result v5

    if-eqz v5, :cond_136

    iget-object v3, v4, Lq5/b;->a0:Ll5/j;

    invoke-interface {v3}, Ll5/j;->e()V

    goto :goto_126

    :cond_136
    const-string v1, "No valid tracks were found"

    invoke-static {v3, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_13d
    iget-wide v5, v4, Lq5/b;->r:J

    cmp-long v3, v5, v8

    if-nez v3, :cond_148

    const-wide/32 v5, 0xf4240

    iput-wide v5, v4, Lq5/b;->r:J

    :cond_148
    iget-wide v5, v4, Lq5/b;->s:J

    cmp-long v3, v5, v8

    if-eqz v3, :cond_126

    invoke-virtual {v4, v5, v6}, Lq5/b;->k(J)J

    move-result-wide v5

    iput-wide v5, v4, Lq5/b;->t:J

    goto :goto_126

    :cond_155
    invoke-virtual {v4, v5}, Lq5/b;->c(I)V

    iget-object v3, v4, Lq5/b;->u:Lq5/b$b;

    iget-boolean v4, v3, Lq5/b$b;->h:Z

    if-eqz v4, :cond_126

    iget-object v3, v3, Lq5/b$b;->i:[B

    if-nez v3, :cond_164

    goto/16 :goto_b06

    :cond_164
    const-string v1, "Combining encryption and compression is not supported"

    const/4 v3, 0x0

    invoke-static {v3, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_16c
    invoke-virtual {v4, v5}, Lq5/b;->c(I)V

    iget-object v3, v4, Lq5/b;->u:Lq5/b$b;

    iget-boolean v4, v3, Lq5/b$b;->h:Z

    if-eqz v4, :cond_126

    iget-object v4, v3, Lq5/b$b;->j:Ll5/w$a;

    if-eqz v4, :cond_192

    new-instance v5, Lcom/google/android/exoplayer2/drm/DrmInitData;

    new-instance v6, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    sget-object v7, Lc5/f;->a:Ljava/util/UUID;

    const-string v8, "video/webm"

    iget-object v4, v4, Ll5/w$a;->b:[B

    const/4 v9, 0x0

    invoke-direct {v6, v7, v9, v8, v4}, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    const/4 v4, 0x1

    new-array v7, v4, [Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    aput-object v6, v7, v23

    invoke-direct {v5, v7}, Lcom/google/android/exoplayer2/drm/DrmInitData;-><init>([Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;)V

    iput-object v5, v3, Lq5/b$b;->l:Lcom/google/android/exoplayer2/drm/DrmInitData;

    goto :goto_126

    :cond_192
    const/4 v9, 0x0

    const-string v1, "Encrypted Track found but ContentEncKeyID was not found"

    invoke-static {v9, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_19a
    iget v3, v4, Lq5/b;->w:I

    if-eq v3, v6, :cond_1aa

    iget-wide v5, v4, Lq5/b;->x:J

    cmp-long v7, v5, v20

    if-eqz v7, :cond_1aa

    if-ne v3, v15, :cond_126

    iput-wide v5, v4, Lq5/b;->z:J

    goto/16 :goto_126

    :cond_1aa
    const-string v1, "Mandatory element SeekID or SeekPosition not found"

    const/4 v3, 0x0

    invoke-static {v3, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_1b2
    iget-object v5, v4, Lq5/b;->u:Lq5/b$b;

    invoke-static {v5}, Ld7/a;->e(Ljava/lang/Object;)V

    iget-object v8, v5, Lq5/b$b;->b:Ljava/lang/String;

    if-eqz v8, :cond_af8

    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v9

    const-string v10, "V_MS/VFW/FOURCC"

    const-string v11, "A_MPEG/L3"

    const-string v12, "A_MPEG/L2"

    const-string v13, "A_VORBIS"

    const-string v15, "A_TRUEHD"

    const-string v14, "A_MS/ACM"

    const-string v6, "V_MPEG4/ISO/SP"

    move/from16 v17, v9

    const-string v9, "V_MPEG4/ISO/AP"

    const/16 v28, 0x14

    sparse-switch v17, :sswitch_data_ef6

    :goto_1d6
    const/4 v2, -0x1

    goto/16 :goto_36e

    :sswitch_1d9
    const-string v2, "A_OPUS"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e2

    goto :goto_1d6

    :cond_1e2
    const/16 v2, 0x1f

    goto/16 :goto_36e

    :sswitch_1e6
    const-string v2, "A_FLAC"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1ef

    goto :goto_1d6

    :cond_1ef
    const/16 v2, 0x1e

    goto/16 :goto_36e

    :sswitch_1f3
    const-string v2, "A_EAC3"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1fc

    goto :goto_1d6

    :cond_1fc
    const/16 v2, 0x1d

    goto/16 :goto_36e

    :sswitch_200
    const-string v2, "V_MPEG2"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_209

    goto :goto_1d6

    :cond_209
    const/16 v2, 0x1c

    goto/16 :goto_36e

    :sswitch_20d
    const-string v2, "S_TEXT/UTF8"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_216

    goto :goto_1d6

    :cond_216
    const/16 v2, 0x1b

    goto/16 :goto_36e

    :sswitch_21a
    const-string v2, "V_MPEGH/ISO/HEVC"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_223

    goto :goto_1d6

    :cond_223
    const/16 v2, 0x1a

    goto/16 :goto_36e

    :sswitch_227
    const-string v2, "S_TEXT/ASS"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_230

    goto :goto_1d6

    :cond_230
    const/16 v2, 0x19

    goto/16 :goto_36e

    :sswitch_234
    const-string v2, "A_PCM/INT/LIT"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_23d

    goto :goto_1d6

    :cond_23d
    const/16 v2, 0x18

    goto/16 :goto_36e

    :sswitch_241
    const-string v2, "A_PCM/INT/BIG"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_24a

    goto :goto_1d6

    :cond_24a
    const/16 v2, 0x17

    goto/16 :goto_36e

    :sswitch_24e
    const-string v2, "A_PCM/FLOAT/IEEE"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_258

    goto/16 :goto_1d6

    :cond_258
    const/16 v2, 0x16

    goto/16 :goto_36e

    :sswitch_25c
    const-string v2, "A_DTS/EXPRESS"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_266

    goto/16 :goto_1d6

    :cond_266
    const/16 v2, 0x15

    goto/16 :goto_36e

    :sswitch_26a
    const-string v2, "V_THEORA"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_274

    goto/16 :goto_1d6

    :cond_274
    const/16 v2, 0x14

    goto/16 :goto_36e

    :sswitch_278
    const-string v2, "S_HDMV/PGS"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_282

    goto/16 :goto_1d6

    :cond_282
    const/16 v2, 0x13

    goto/16 :goto_36e

    :sswitch_286
    const-string v2, "V_VP9"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_290

    goto/16 :goto_1d6

    :cond_290
    const/16 v2, 0x12

    goto/16 :goto_36e

    :sswitch_294
    const-string v2, "V_VP8"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_29e

    goto/16 :goto_1d6

    :cond_29e
    const/16 v2, 0x11

    goto/16 :goto_36e

    :sswitch_2a2
    const-string v2, "V_AV1"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2ac

    goto/16 :goto_1d6

    :cond_2ac
    const/16 v2, 0x10

    goto/16 :goto_36e

    :sswitch_2b0
    const-string v2, "A_DTS"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2ba

    goto/16 :goto_1d6

    :cond_2ba
    const/16 v2, 0xf

    goto/16 :goto_36e

    :sswitch_2be
    const-string v2, "A_AC3"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2c8

    goto/16 :goto_1d6

    :cond_2c8
    const/16 v2, 0xe

    goto/16 :goto_36e

    :sswitch_2cc
    const-string v2, "A_AAC"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2d6

    goto/16 :goto_1d6

    :cond_2d6
    const/16 v2, 0xd

    goto/16 :goto_36e

    :sswitch_2da
    const-string v2, "A_DTS/LOSSLESS"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2e4

    goto/16 :goto_1d6

    :cond_2e4
    const/16 v2, 0xc

    goto/16 :goto_36e

    :sswitch_2e8
    const-string v2, "S_VOBSUB"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2f2

    goto/16 :goto_1d6

    :cond_2f2
    const/16 v2, 0xb

    goto/16 :goto_36e

    :sswitch_2f6
    const-string v2, "V_MPEG4/ISO/AVC"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_300

    goto/16 :goto_1d6

    :cond_300
    const/16 v2, 0xa

    goto/16 :goto_36e

    :sswitch_304
    const-string v2, "V_MPEG4/ISO/ASP"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_30e

    goto/16 :goto_1d6

    :cond_30e
    const/16 v2, 0x9

    goto/16 :goto_36e

    :sswitch_312
    const-string v2, "S_DVBSUB"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_31c

    goto/16 :goto_1d6

    :cond_31c
    const/16 v2, 0x8

    goto :goto_36e

    :sswitch_31f
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_327

    goto/16 :goto_1d6

    :cond_327
    const/4 v2, 0x7

    goto :goto_36e

    :sswitch_329
    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_331

    goto/16 :goto_1d6

    :cond_331
    const/4 v2, 0x6

    goto :goto_36e

    :sswitch_333
    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_33b

    goto/16 :goto_1d6

    :cond_33b
    const/4 v2, 0x5

    goto :goto_36e

    :sswitch_33d
    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_345

    goto/16 :goto_1d6

    :cond_345
    const/4 v2, 0x4

    goto :goto_36e

    :sswitch_347
    invoke-virtual {v8, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_34f

    goto/16 :goto_1d6

    :cond_34f
    const/4 v2, 0x3

    goto :goto_36e

    :sswitch_351
    invoke-virtual {v8, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_359

    goto/16 :goto_1d6

    :cond_359
    const/4 v2, 0x2

    goto :goto_36e

    :sswitch_35b
    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_363

    goto/16 :goto_1d6

    :cond_363
    const/4 v2, 0x1

    goto :goto_36e

    :sswitch_365
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_36d

    goto/16 :goto_1d6

    :cond_36d
    const/4 v2, 0x0

    :goto_36e
    packed-switch v2, :pswitch_data_f78

    :goto_371
    const/4 v3, 0x0

    goto/16 :goto_af4

    :pswitch_374
    iget-object v2, v4, Lq5/b;->a0:Ll5/j;

    iget v0, v5, Lq5/b$b;->c:I

    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v31

    sparse-switch v31, :sswitch_data_fbc

    :goto_37f
    const/4 v14, -0x1

    goto/16 :goto_517

    :sswitch_382
    const-string v6, "A_OPUS"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_38b

    goto :goto_37f

    :cond_38b
    const/16 v14, 0x1f

    goto/16 :goto_517

    :sswitch_38f
    const-string v6, "A_FLAC"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_398

    goto :goto_37f

    :cond_398
    const/16 v14, 0x1e

    goto/16 :goto_517

    :sswitch_39c
    const-string v6, "A_EAC3"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3a5

    goto :goto_37f

    :cond_3a5
    const/16 v14, 0x1d

    goto/16 :goto_517

    :sswitch_3a9
    const-string v6, "V_MPEG2"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3b2

    goto :goto_37f

    :cond_3b2
    const/16 v14, 0x1c

    goto/16 :goto_517

    :sswitch_3b6
    const-string v6, "S_TEXT/UTF8"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3bf

    goto :goto_37f

    :cond_3bf
    const/16 v14, 0x1b

    goto/16 :goto_517

    :sswitch_3c3
    const-string v6, "V_MPEGH/ISO/HEVC"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3cc

    goto :goto_37f

    :cond_3cc
    const/16 v14, 0x1a

    goto/16 :goto_517

    :sswitch_3d0
    const-string v6, "S_TEXT/ASS"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3d9

    goto :goto_37f

    :cond_3d9
    const/16 v14, 0x19

    goto/16 :goto_517

    :sswitch_3dd
    const-string v6, "A_PCM/INT/LIT"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3e6

    goto :goto_37f

    :cond_3e6
    const/16 v14, 0x18

    goto/16 :goto_517

    :sswitch_3ea
    const-string v6, "A_PCM/INT/BIG"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3f3

    goto :goto_37f

    :cond_3f3
    const/16 v14, 0x17

    goto/16 :goto_517

    :sswitch_3f7
    const-string v6, "A_PCM/FLOAT/IEEE"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_401

    goto/16 :goto_37f

    :cond_401
    const/16 v14, 0x16

    goto/16 :goto_517

    :sswitch_405
    const-string v6, "A_DTS/EXPRESS"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_40f

    goto/16 :goto_37f

    :cond_40f
    const/16 v14, 0x15

    goto/16 :goto_517

    :sswitch_413
    const-string v6, "V_THEORA"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_41d

    goto/16 :goto_37f

    :cond_41d
    const/16 v14, 0x14

    goto/16 :goto_517

    :sswitch_421
    const-string v6, "S_HDMV/PGS"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_42b

    goto/16 :goto_37f

    :cond_42b
    const/16 v14, 0x13

    goto/16 :goto_517

    :sswitch_42f
    const-string v6, "V_VP9"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_439

    goto/16 :goto_37f

    :cond_439
    const/16 v14, 0x12

    goto/16 :goto_517

    :sswitch_43d
    const-string v6, "V_VP8"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_447

    goto/16 :goto_37f

    :cond_447
    const/16 v14, 0x11

    goto/16 :goto_517

    :sswitch_44b
    const-string v6, "V_AV1"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_455

    goto/16 :goto_37f

    :cond_455
    const/16 v14, 0x10

    goto/16 :goto_517

    :sswitch_459
    const-string v6, "A_DTS"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_463

    goto/16 :goto_37f

    :cond_463
    const/16 v14, 0xf

    goto/16 :goto_517

    :sswitch_467
    const-string v6, "A_AC3"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_471

    goto/16 :goto_37f

    :cond_471
    const/16 v14, 0xe

    goto/16 :goto_517

    :sswitch_475
    const-string v6, "A_AAC"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_47f

    goto/16 :goto_37f

    :cond_47f
    const/16 v14, 0xd

    goto/16 :goto_517

    :sswitch_483
    const-string v6, "A_DTS/LOSSLESS"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_48d

    goto/16 :goto_37f

    :cond_48d
    const/16 v14, 0xc

    goto/16 :goto_517

    :sswitch_491
    const-string v6, "S_VOBSUB"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_49b

    goto/16 :goto_37f

    :cond_49b
    const/16 v14, 0xb

    goto/16 :goto_517

    :sswitch_49f
    const-string v6, "V_MPEG4/ISO/AVC"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4a9

    goto/16 :goto_37f

    :cond_4a9
    const/16 v14, 0xa

    goto/16 :goto_517

    :sswitch_4ad
    const-string v6, "V_MPEG4/ISO/ASP"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4b7

    goto/16 :goto_37f

    :cond_4b7
    const/16 v14, 0x9

    goto/16 :goto_517

    :sswitch_4bb
    const-string v6, "S_DVBSUB"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4c5

    goto/16 :goto_37f

    :cond_4c5
    const/16 v14, 0x8

    goto :goto_517

    :sswitch_4c8
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4d0

    goto/16 :goto_37f

    :cond_4d0
    const/4 v14, 0x7

    goto :goto_517

    :sswitch_4d2
    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4da

    goto/16 :goto_37f

    :cond_4da
    const/4 v14, 0x6

    goto :goto_517

    :sswitch_4dc
    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4e4

    goto/16 :goto_37f

    :cond_4e4
    const/4 v14, 0x5

    goto :goto_517

    :sswitch_4e6
    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4ee

    goto/16 :goto_37f

    :cond_4ee
    const/4 v14, 0x4

    goto :goto_517

    :sswitch_4f0
    invoke-virtual {v8, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4f8

    goto/16 :goto_37f

    :cond_4f8
    const/4 v14, 0x3

    goto :goto_517

    :sswitch_4fa
    invoke-virtual {v8, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_502

    goto/16 :goto_37f

    :cond_502
    const/4 v14, 0x2

    goto :goto_517

    :sswitch_504
    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_50c

    goto/16 :goto_37f

    :cond_50c
    const/4 v14, 0x1

    goto :goto_517

    :sswitch_50e
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_516

    goto/16 :goto_37f

    :cond_516
    const/4 v14, 0x0

    :goto_517
    const-string v9, "application/dvbsubs"

    const-string v10, "application/vobsub"

    const-string v11, "application/pgs"

    const-string v12, "video/x-unknown"

    const-string v13, "text/x-ssa"

    const-string v15, "application/x-subrip"

    const-string v6, ". Setting mimeType to audio/x-unknown"

    const-string v31, "audio/raw"

    const-string v32, "audio/x-unknown"

    packed-switch v14, :pswitch_data_103e

    const-string v0, "Unrecognized codec identifier."

    const/4 v3, 0x0

    invoke-static {v3, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :pswitch_534
    new-instance v3, Ljava/util/ArrayList;

    const/4 v6, 0x3

    invoke-direct {v3, v6}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v6, v5, Lq5/b$b;->b:Ljava/lang/String;

    invoke-virtual {v5, v6}, Lq5/b$b;->a(Ljava/lang/String;)[B

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static/range {v18 .. v18}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v6

    sget-object v8, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v6, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v6

    move v14, v0

    iget-wide v0, v5, Lq5/b$b;->R:J

    invoke-virtual {v6, v0, v1}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static/range {v18 .. v18}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    move-object v1, v7

    iget-wide v6, v5, Lq5/b$b;->S:J

    invoke-virtual {v0, v6, v7}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v12, "audio/opus"

    const/16 v0, 0x1680

    move-object/from16 v16, v1

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/16 v6, 0x1680

    goto/16 :goto_8c9

    :pswitch_57d
    move v14, v0

    move-object v1, v7

    invoke-virtual {v5, v8}, Lq5/b$b;->a(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string v12, "audio/flac"

    move-object v3, v0

    move-object/from16 v16, v1

    :goto_58c
    const/4 v0, -0x1

    const/4 v1, 0x0

    :goto_58e
    const/4 v6, -0x1

    goto/16 :goto_8c9

    :pswitch_591
    move v14, v0

    move-object v1, v7

    const-string v12, "audio/eac3"

    :goto_595
    move-object/from16 v16, v1

    :goto_597
    const/4 v0, -0x1

    :goto_598
    const/4 v1, 0x0

    const/4 v3, 0x0

    goto :goto_58e

    :pswitch_59b
    move v14, v0

    move-object v1, v7

    const-string v12, "video/mpeg2"

    goto :goto_595

    :pswitch_5a0
    move v14, v0

    move-object/from16 v16, v7

    move-object v12, v15

    goto :goto_597

    :pswitch_5a5
    move v14, v0

    move-object v1, v7

    new-instance v0, Ld7/x;

    invoke-virtual {v5, v8}, Lq5/b$b;->a(Ljava/lang/String;)[B

    move-result-object v3

    invoke-direct {v0, v3}, Ld7/x;-><init>([B)V

    invoke-static {v0}, Le7/c;->a(Ld7/x;)Le7/c;

    move-result-object v0

    iget-object v3, v0, Le7/c;->a:Ljava/util/List;

    iget v6, v0, Le7/c;->b:I

    iput v6, v5, Lq5/b$b;->Y:I

    iget-object v0, v0, Le7/c;->c:Ljava/lang/String;

    const-string v12, "video/hevc"

    :goto_5be
    move-object/from16 v16, v1

    const/4 v6, -0x1

    move-object v1, v0

    :goto_5c2
    const/4 v0, -0x1

    goto/16 :goto_8c9

    :pswitch_5c5
    move v14, v0

    move-object v1, v7

    invoke-virtual {v5, v8}, Lq5/b$b;->a(Ljava/lang/String;)[B

    move-result-object v0

    sget-object v3, Lq9/r;->b:Lq9/r$b;

    const/4 v3, 0x2

    new-array v6, v3, [Ljava/lang/Object;

    sget-object v7, Lq5/b;->c0:[B

    aput-object v7, v6, v23

    const/16 v26, 0x1

    aput-object v0, v6, v26

    invoke-static {v6}, La1/h;->e([Ljava/lang/Object;)V

    invoke-static {v3, v6}, Lq9/r;->G(I[Ljava/lang/Object;)Lq9/l0;

    move-result-object v0

    move-object v3, v0

    move-object/from16 v16, v1

    move-object v12, v13

    goto :goto_58c

    :pswitch_5e4
    move v14, v0

    move-object v1, v7

    iget v0, v5, Lq5/b$b;->P:I

    invoke-static {v0}, Ld7/j0;->v(I)I

    move-result v0

    if-nez v0, :cond_609

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "Unsupported little endian PCM bit depth: "

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v7, v5, Lq5/b$b;->P:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :goto_604
    move-object/from16 v16, v1

    :goto_606
    move-object/from16 v12, v32

    goto :goto_597

    :cond_609
    :goto_609
    move-object/from16 v16, v1

    :cond_60b
    move-object/from16 v12, v31

    goto :goto_598

    :pswitch_60e
    move v14, v0

    move-object v1, v7

    iget v0, v5, Lq5/b$b;->P:I

    const/16 v7, 0x8

    if-ne v0, v7, :cond_61d

    move-object/from16 v16, v1

    move-object/from16 v12, v31

    const/4 v0, 0x3

    goto/16 :goto_598

    :cond_61d
    const/16 v7, 0x10

    if-ne v0, v7, :cond_624

    const/high16 v0, 0x10000000

    goto :goto_609

    :cond_624
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "Unsupported big endian PCM bit depth: "

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v7, v5, Lq5/b$b;->P:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_604

    :pswitch_63b
    move v14, v0

    move-object v1, v7

    iget v0, v5, Lq5/b$b;->P:I

    const/16 v7, 0x20

    if-ne v0, v7, :cond_64a

    move-object/from16 v16, v1

    move-object/from16 v12, v31

    const/4 v0, 0x4

    goto/16 :goto_598

    :cond_64a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "Unsupported floating point PCM bit depth: "

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v7, v5, Lq5/b$b;->P:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_604

    :pswitch_661
    move v14, v0

    move-object/from16 v16, v7

    goto/16 :goto_597

    :pswitch_666
    move v14, v0

    move-object/from16 v16, v7

    move-object v12, v11

    goto/16 :goto_597

    :pswitch_66c
    move v14, v0

    move-object v1, v7

    const-string v12, "video/x-vnd.on2.vp9"

    goto/16 :goto_595

    :pswitch_672
    move v14, v0

    move-object v1, v7

    const-string v12, "video/x-vnd.on2.vp8"

    goto/16 :goto_595

    :pswitch_678
    move v14, v0

    move-object v1, v7

    const-string v12, "video/av01"

    goto/16 :goto_595

    :pswitch_67e
    move v14, v0

    move-object v1, v7

    const-string v12, "audio/vnd.dts"

    goto/16 :goto_595

    :pswitch_684
    move v14, v0

    move-object v1, v7

    const-string v12, "audio/ac3"

    goto/16 :goto_595

    :pswitch_68a
    move v14, v0

    move-object v1, v7

    invoke-virtual {v5, v8}, Lq5/b$b;->a(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iget-object v3, v5, Lq5/b$b;->k:[B

    new-instance v6, Ld7/w;

    array-length v7, v3

    invoke-direct {v6, v3, v7}, Ld7/w;-><init>([BI)V

    const/4 v3, 0x0

    invoke-static {v6, v3}, Le5/a;->d(Ld7/w;Z)Le5/a$a;

    move-result-object v6

    iget v3, v6, Le5/a$a;->a:I

    iput v3, v5, Lq5/b$b;->Q:I

    iget v3, v6, Le5/a$a;->b:I

    iput v3, v5, Lq5/b$b;->O:I

    iget-object v3, v6, Le5/a$a;->c:Ljava/lang/String;

    const-string v12, "audio/mp4a-latm"

    move-object/from16 v16, v1

    move-object v1, v3

    const/4 v6, -0x1

    move-object v3, v0

    goto/16 :goto_5c2

    :pswitch_6b4
    move v14, v0

    move-object v1, v7

    const-string v12, "audio/vnd.dts.hd"

    goto/16 :goto_595

    :pswitch_6ba
    move v14, v0

    move-object v1, v7

    invoke-virtual {v5, v8}, Lq5/b$b;->a(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lq9/r;->K(Ljava/lang/Object;)Lq9/l0;

    move-result-object v0

    move-object v3, v0

    move-object/from16 v16, v1

    move-object v12, v10

    goto/16 :goto_58c

    :pswitch_6ca
    move v14, v0

    move-object v1, v7

    new-instance v0, Ld7/x;

    invoke-virtual {v5, v8}, Lq5/b$b;->a(Ljava/lang/String;)[B

    move-result-object v3

    invoke-direct {v0, v3}, Ld7/x;-><init>([B)V

    invoke-static {v0}, Le7/a;->a(Ld7/x;)Le7/a;

    move-result-object v0

    iget-object v3, v0, Le7/a;->a:Ljava/util/ArrayList;

    iget v6, v0, Le7/a;->b:I

    iput v6, v5, Lq5/b$b;->Y:I

    iget-object v0, v0, Le7/a;->f:Ljava/lang/String;

    const-string v12, "video/avc"

    goto/16 :goto_5be

    :pswitch_6e5
    move v14, v0

    move-object v1, v7

    const/4 v0, 0x4

    new-array v3, v0, [B

    invoke-virtual {v5, v8}, Lq5/b$b;->a(Ljava/lang/String;)[B

    move-result-object v6

    const/4 v7, 0x0

    invoke-static {v6, v7, v3, v7, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v3}, Lq9/r;->K(Ljava/lang/Object;)Lq9/l0;

    move-result-object v0

    move-object v3, v0

    move-object/from16 v16, v1

    move-object v12, v9

    goto/16 :goto_58c

    :pswitch_6fc
    move v14, v0

    move-object v1, v7

    new-instance v0, Ld7/x;

    invoke-virtual {v5, v8}, Lq5/b$b;->a(Ljava/lang/String;)[B

    move-result-object v6

    invoke-direct {v0, v6}, Ld7/x;-><init>([B)V

    const/16 v7, 0x10

    :try_start_709
    invoke-virtual {v0, v7}, Ld7/x;->B(I)V

    invoke-virtual {v0}, Ld7/x;->h()J

    move-result-wide v6

    const-wide/32 v18, 0x58564944

    cmp-long v8, v6, v18

    if-nez v8, :cond_728

    new-instance v0, Landroid/util/Pair;

    const-string v3, "video/divx"
    :try_end_71b
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_709 .. :try_end_71b} :catch_725

    const/4 v6, 0x0

    :try_start_71c
    invoke-direct {v0, v3, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_71f
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_71c .. :try_end_71f} :catch_722

    :goto_71f
    const/4 v3, 0x0

    goto/16 :goto_78f

    :catch_722
    move-object v3, v6

    goto/16 :goto_7a2

    :catch_725
    const/4 v3, 0x0

    goto/16 :goto_7a2

    :cond_728
    const-wide/32 v18, 0x33363248

    cmp-long v8, v6, v18

    if-nez v8, :cond_738

    :try_start_72f
    new-instance v0, Landroid/util/Pair;

    const-string v3, "video/3gpp"
    :try_end_733
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_72f .. :try_end_733} :catch_725

    const/4 v6, 0x0

    :try_start_734
    invoke-direct {v0, v3, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_737
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_734 .. :try_end_737} :catch_722

    goto :goto_71f

    :cond_738
    const-wide/32 v18, 0x31435657

    cmp-long v8, v6, v18

    if-nez v8, :cond_784

    :try_start_73f
    iget v3, v0, Ld7/x;->b:I

    add-int/lit8 v3, v3, 0x14

    iget-object v0, v0, Ld7/x;->a:[B

    :goto_745
    array-length v6, v0

    const/16 v22, 0x4

    add-int/lit8 v6, v6, -0x4

    if-ge v3, v6, :cond_77c

    aget-byte v6, v0, v3

    if-nez v6, :cond_777

    add-int/lit8 v6, v3, 0x1

    aget-byte v6, v0, v6

    if-nez v6, :cond_777

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, v0, v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_777

    add-int/lit8 v6, v3, 0x3

    aget-byte v6, v0, v6

    const/16 v7, 0xf

    if-ne v6, v7, :cond_779

    array-length v6, v0

    invoke-static {v0, v3, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    new-instance v3, Landroid/util/Pair;

    const-string v6, "video/wvc1"

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v3, v6, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v0, v3

    goto :goto_71f

    :cond_777
    const/16 v7, 0xf

    :cond_779
    add-int/lit8 v3, v3, 0x1

    goto :goto_745

    :cond_77c
    const-string v0, "Failed to find FourCC VC1 initialization data"
    :try_end_77e
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_73f .. :try_end_77e} :catch_725

    const/4 v3, 0x0

    :try_start_77f
    invoke-static {v3, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0
    :try_end_783
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_77f .. :try_end_783} :catch_7a2

    :try_start_783
    throw v0
    :try_end_784
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_783 .. :try_end_784} :catch_725

    :cond_784
    const-string v0, "Unknown FourCC. Setting mimeType to video/x-unknown"

    invoke-static {v3, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Landroid/util/Pair;

    const/4 v3, 0x0

    invoke-direct {v0, v12, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_78f
    iget-object v6, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v12, v6

    check-cast v12, Ljava/lang/String;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object/from16 v24, v0

    check-cast v24, Ljava/util/List;

    move-object/from16 v16, v1

    move-object v1, v3

    move-object/from16 v3, v24

    const/4 v0, -0x1

    goto/16 :goto_58e

    :catch_7a2
    :goto_7a2
    const-string v0, "Error parsing FourCC private data"

    invoke-static {v3, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :pswitch_7a9
    move v14, v0

    move-object v1, v7

    const-string v12, "audio/mpeg"

    :goto_7ad
    move-object/from16 v16, v1

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/16 v6, 0x1000

    goto/16 :goto_8c9

    :pswitch_7b6
    move v14, v0

    move-object v1, v7

    const-string v12, "audio/mpeg-L2"

    goto :goto_7ad

    :pswitch_7bb
    move v14, v0

    move-object v1, v7

    invoke-virtual {v5, v8}, Lq5/b$b;->a(Ljava/lang/String;)[B

    move-result-object v0

    const-string v3, "Error parsing vorbis codec private"

    const/16 v23, 0x0

    :try_start_7c5
    aget-byte v6, v0, v23

    const/4 v7, 0x2

    if-ne v6, v7, :cond_837

    const/4 v6, 0x0

    const/4 v7, 0x1

    :goto_7cc
    aget-byte v8, v0, v7

    const/16 v12, 0xff

    and-int/2addr v8, v12

    if-ne v8, v12, :cond_7d8

    add-int/lit16 v6, v6, 0xff

    add-int/lit8 v7, v7, 0x1

    goto :goto_7cc

    :cond_7d8
    add-int/lit8 v7, v7, 0x1

    add-int/2addr v6, v8

    move-object/from16 v16, v1

    const/4 v8, 0x0

    :goto_7de
    aget-byte v1, v0, v7

    and-int/2addr v1, v12

    if-ne v1, v12, :cond_7e8

    add-int/lit16 v8, v8, 0xff

    add-int/lit8 v7, v7, 0x1

    goto :goto_7de

    :cond_7e8
    add-int/lit8 v7, v7, 0x1

    add-int/2addr v8, v1

    aget-byte v1, v0, v7

    const/4 v12, 0x1

    if-ne v1, v12, :cond_831

    new-array v1, v6, [B

    const/4 v12, 0x0

    invoke-static {v0, v7, v1, v12, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v7, v6

    aget-byte v6, v0, v7

    const/4 v12, 0x3

    if-ne v6, v12, :cond_82b

    add-int/2addr v7, v8

    aget-byte v6, v0, v7

    const/4 v8, 0x5

    if-ne v6, v8, :cond_825

    array-length v6, v0

    sub-int/2addr v6, v7

    new-array v6, v6, [B

    array-length v8, v0

    sub-int/2addr v8, v7

    const/4 v12, 0x0

    invoke-static {v0, v7, v6, v12, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-instance v0, Ljava/util/ArrayList;

    const/4 v7, 0x2

    invoke-direct {v0, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_818
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_7c5 .. :try_end_818} :catch_823

    const-string v12, "audio/vorbis"

    const/16 v1, 0x2000

    move-object v3, v0

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/16 v6, 0x2000

    goto/16 :goto_8c9

    :catch_823
    const/4 v6, 0x0

    goto :goto_83d

    :cond_825
    const/4 v6, 0x0

    :try_start_826
    invoke-static {v6, v3}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_82b
    const/4 v6, 0x0

    invoke-static {v6, v3}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_831
    const/4 v6, 0x0

    invoke-static {v6, v3}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_837
    const/4 v6, 0x0

    invoke-static {v6, v3}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0
    :try_end_83d
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_826 .. :try_end_83d} :catch_83d

    :catch_83d
    :goto_83d
    invoke-static {v6, v3}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :pswitch_842
    move v14, v0

    move-object/from16 v16, v7

    new-instance v0, Lq5/b$c;

    invoke-direct {v0}, Lq5/b$c;-><init>()V

    iput-object v0, v5, Lq5/b$b;->T:Lq5/b$c;

    const-string v12, "audio/true-hd"

    goto/16 :goto_597

    :pswitch_850
    move v14, v0

    move-object/from16 v16, v7

    new-instance v0, Ld7/x;

    invoke-virtual {v5, v8}, Lq5/b$b;->a(Ljava/lang/String;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Ld7/x;-><init>([B)V

    :try_start_85c
    invoke-virtual {v0}, Ld7/x;->j()I

    move-result v1

    const/4 v7, 0x1

    if-ne v1, v7, :cond_864

    goto :goto_888

    :cond_864
    const v7, 0xfffe

    if-ne v1, v7, :cond_8a8

    const/16 v1, 0x18

    invoke-virtual {v0, v1}, Ld7/x;->A(I)V

    invoke-virtual {v0}, Ld7/x;->k()J

    move-result-wide v7

    sget-object v1, Lq5/b;->e0:Ljava/util/UUID;

    invoke-virtual {v1}, Ljava/util/UUID;->getMostSignificantBits()J

    move-result-wide v17

    cmp-long v12, v7, v17

    if-nez v12, :cond_8a8

    invoke-virtual {v0}, Ld7/x;->k()J

    move-result-wide v7

    invoke-virtual {v1}, Ljava/util/UUID;->getLeastSignificantBits()J

    move-result-wide v0
    :try_end_884
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_85c .. :try_end_884} :catch_8af

    cmp-long v12, v7, v0

    if-nez v12, :cond_8a8

    :goto_888
    iget v0, v5, Lq5/b$b;->P:I

    invoke-static {v0}, Ld7/j0;->v(I)I

    move-result v0

    if-nez v0, :cond_60b

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported PCM bit depth: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, v5, Lq5/b$b;->P:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_606

    :cond_8a8
    const-string v0, "Non-PCM MS/ACM is unsupported. Setting mimeType to audio/x-unknown"

    invoke-static {v3, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_606

    :catch_8af
    const-string v0, "Error parsing MS/ACM codec private"

    const/4 v3, 0x0

    invoke-static {v3, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :pswitch_8b7
    move v14, v0

    move-object/from16 v16, v7

    iget-object v0, v5, Lq5/b$b;->k:[B

    if-nez v0, :cond_8c0

    const/4 v0, 0x0

    goto :goto_8c4

    :cond_8c0
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    :goto_8c4
    const-string v12, "video/mp4v-es"

    move-object v3, v0

    goto/16 :goto_58c

    :goto_8c9
    iget-object v7, v5, Lq5/b$b;->N:[B

    if-eqz v7, :cond_8de

    new-instance v8, Ld7/x;

    invoke-direct {v8, v7}, Ld7/x;-><init>([B)V

    invoke-static {v8}, Lcom/google/android/gms/common/api/internal/z;->c(Ld7/x;)Lcom/google/android/gms/common/api/internal/z;

    move-result-object v7

    if-eqz v7, :cond_8de

    iget-object v1, v7, Lcom/google/android/gms/common/api/internal/z;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    const-string v12, "video/dolby-vision"

    :cond_8de
    iget-boolean v7, v5, Lq5/b$b;->V:Z

    iget-boolean v8, v5, Lq5/b$b;->U:Z

    if-eqz v8, :cond_8e6

    const/4 v8, 0x2

    goto :goto_8e7

    :cond_8e6
    const/4 v8, 0x0

    :goto_8e7
    or-int/2addr v7, v8

    new-instance v8, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v8}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    invoke-static {v12}, Ld7/s;->j(Ljava/lang/String;)Z

    move-result v17

    move/from16 v18, v14

    sget-object v14, Lq5/b;->f0:Ljava/util/Map;

    if-eqz v17, :cond_904

    iget v9, v5, Lq5/b$b;->O:I

    iput v9, v8, Lcom/google/android/exoplayer2/Format$b;->x:I

    iget v9, v5, Lq5/b$b;->Q:I

    iput v9, v8, Lcom/google/android/exoplayer2/Format$b;->y:I

    iput v0, v8, Lcom/google/android/exoplayer2/Format$b;->z:I

    const/4 v11, 0x1

    goto/16 :goto_ab5

    :cond_904
    invoke-static {v12}, Ld7/s;->l(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a8d

    iget v0, v5, Lq5/b$b;->q:I

    if-nez v0, :cond_920

    iget v0, v5, Lq5/b$b;->o:I

    const/4 v9, -0x1

    if-ne v0, v9, :cond_915

    iget v0, v5, Lq5/b$b;->m:I

    :cond_915
    iput v0, v5, Lq5/b$b;->o:I

    iget v0, v5, Lq5/b$b;->p:I

    if-ne v0, v9, :cond_91d

    iget v0, v5, Lq5/b$b;->n:I

    :cond_91d
    iput v0, v5, Lq5/b$b;->p:I

    goto :goto_921

    :cond_920
    const/4 v9, -0x1

    :goto_921
    iget v0, v5, Lq5/b$b;->o:I

    const/high16 v10, -0x40800000    # -1.0f

    if-eq v0, v9, :cond_937

    iget v11, v5, Lq5/b$b;->p:I

    if-eq v11, v9, :cond_937

    iget v9, v5, Lq5/b$b;->n:I

    mul-int v9, v9, v0

    int-to-float v0, v9

    iget v9, v5, Lq5/b$b;->m:I

    mul-int v9, v9, v11

    int-to-float v9, v9

    div-float/2addr v0, v9

    goto :goto_939

    :cond_937
    const/high16 v0, -0x40800000    # -1.0f

    :goto_939
    iget-boolean v9, v5, Lq5/b$b;->x:Z

    if-eqz v9, :cond_a0c

    iget v9, v5, Lq5/b$b;->D:F

    cmpl-float v9, v9, v10

    if-eqz v9, :cond_9ff

    iget v9, v5, Lq5/b$b;->E:F

    cmpl-float v9, v9, v10

    if-eqz v9, :cond_9ff

    iget v9, v5, Lq5/b$b;->F:F

    cmpl-float v9, v9, v10

    if-eqz v9, :cond_9ff

    iget v9, v5, Lq5/b$b;->G:F

    cmpl-float v9, v9, v10

    if-eqz v9, :cond_9ff

    iget v9, v5, Lq5/b$b;->H:F

    cmpl-float v9, v9, v10

    if-eqz v9, :cond_9ff

    iget v9, v5, Lq5/b$b;->I:F

    cmpl-float v9, v9, v10

    if-eqz v9, :cond_9ff

    iget v9, v5, Lq5/b$b;->J:F

    cmpl-float v9, v9, v10

    if-eqz v9, :cond_9ff

    iget v9, v5, Lq5/b$b;->K:F

    cmpl-float v9, v9, v10

    if-eqz v9, :cond_9ff

    iget v9, v5, Lq5/b$b;->L:F

    cmpl-float v9, v9, v10

    if-eqz v9, :cond_9ff

    iget v9, v5, Lq5/b$b;->M:F

    cmpl-float v9, v9, v10

    if-nez v9, :cond_97b

    goto/16 :goto_9ff

    :cond_97b
    const/16 v9, 0x19

    new-array v9, v9, [B

    invoke-static {v9}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v10

    sget-object v11, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v10

    const/4 v11, 0x0

    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    iget v11, v5, Lq5/b$b;->D:F

    const v13, 0x47435000    # 50000.0f

    mul-float v11, v11, v13

    const/high16 v15, 0x3f000000    # 0.5f

    add-float/2addr v11, v15

    float-to-int v11, v11

    int-to-short v11, v11

    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v11, v5, Lq5/b$b;->E:F

    mul-float v11, v11, v13

    add-float/2addr v11, v15

    float-to-int v11, v11

    int-to-short v11, v11

    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v11, v5, Lq5/b$b;->F:F

    mul-float v11, v11, v13

    add-float/2addr v11, v15

    float-to-int v11, v11

    int-to-short v11, v11

    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v11, v5, Lq5/b$b;->G:F

    mul-float v11, v11, v13

    add-float/2addr v11, v15

    float-to-int v11, v11

    int-to-short v11, v11

    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v11, v5, Lq5/b$b;->H:F

    mul-float v11, v11, v13

    add-float/2addr v11, v15

    float-to-int v11, v11

    int-to-short v11, v11

    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v11, v5, Lq5/b$b;->I:F

    mul-float v11, v11, v13

    add-float/2addr v11, v15

    float-to-int v11, v11

    int-to-short v11, v11

    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v11, v5, Lq5/b$b;->J:F

    mul-float v11, v11, v13

    add-float/2addr v11, v15

    float-to-int v11, v11

    int-to-short v11, v11

    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v11, v5, Lq5/b$b;->K:F

    mul-float v11, v11, v13

    add-float/2addr v11, v15

    float-to-int v11, v11

    int-to-short v11, v11

    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v11, v5, Lq5/b$b;->L:F

    add-float/2addr v11, v15

    float-to-int v11, v11

    int-to-short v11, v11

    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v11, v5, Lq5/b$b;->M:F

    add-float/2addr v11, v15

    float-to-int v11, v11

    int-to-short v11, v11

    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v11, v5, Lq5/b$b;->B:I

    int-to-short v11, v11

    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v11, v5, Lq5/b$b;->C:I

    int-to-short v11, v11

    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    goto :goto_a00

    :cond_9ff
    :goto_9ff
    const/4 v9, 0x0

    :goto_a00
    new-instance v10, Lcom/google/android/exoplayer2/video/ColorInfo;

    iget v11, v5, Lq5/b$b;->y:I

    iget v13, v5, Lq5/b$b;->A:I

    iget v15, v5, Lq5/b$b;->z:I

    invoke-direct {v10, v11, v13, v9, v15}, Lcom/google/android/exoplayer2/video/ColorInfo;-><init>(II[BI)V

    goto :goto_a0d

    :cond_a0c
    const/4 v10, 0x0

    :goto_a0d
    iget-object v9, v5, Lq5/b$b;->a:Ljava/lang/String;

    if-eqz v9, :cond_a24

    invoke-interface {v14, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_a24

    iget-object v9, v5, Lq5/b$b;->a:Ljava/lang/String;

    invoke-interface {v14, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    goto :goto_a25

    :cond_a24
    const/4 v9, -0x1

    :goto_a25
    iget v11, v5, Lq5/b$b;->r:I

    if-nez v11, :cond_a75

    iget v11, v5, Lq5/b$b;->s:F

    const/4 v13, 0x0

    invoke-static {v11, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v11

    if-nez v11, :cond_a75

    iget v11, v5, Lq5/b$b;->t:F

    invoke-static {v11, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v11

    if-nez v11, :cond_a75

    iget v11, v5, Lq5/b$b;->u:F

    invoke-static {v11, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v11

    if-nez v11, :cond_a44

    const/4 v9, 0x0

    goto :goto_a75

    :cond_a44
    iget v11, v5, Lq5/b$b;->t:F

    const/high16 v13, 0x42b40000    # 90.0f

    invoke-static {v11, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v11

    if-nez v11, :cond_a51

    const/16 v9, 0x5a

    goto :goto_a75

    :cond_a51
    iget v11, v5, Lq5/b$b;->t:F

    const/high16 v13, -0x3ccc0000    # -180.0f

    invoke-static {v11, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v11

    if-eqz v11, :cond_a73

    iget v11, v5, Lq5/b$b;->t:F

    const/high16 v13, 0x43340000    # 180.0f

    invoke-static {v11, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v11

    if-nez v11, :cond_a66

    goto :goto_a73

    :cond_a66
    iget v11, v5, Lq5/b$b;->t:F

    const/high16 v13, -0x3d4c0000    # -90.0f

    invoke-static {v11, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v11

    if-nez v11, :cond_a75

    const/16 v9, 0x10e

    goto :goto_a75

    :cond_a73
    :goto_a73
    const/16 v9, 0xb4

    :cond_a75
    :goto_a75
    iget v11, v5, Lq5/b$b;->m:I

    iput v11, v8, Lcom/google/android/exoplayer2/Format$b;->p:I

    iget v11, v5, Lq5/b$b;->n:I

    iput v11, v8, Lcom/google/android/exoplayer2/Format$b;->q:I

    iput v0, v8, Lcom/google/android/exoplayer2/Format$b;->t:F

    iput v9, v8, Lcom/google/android/exoplayer2/Format$b;->s:I

    iget-object v0, v5, Lq5/b$b;->v:[B

    iput-object v0, v8, Lcom/google/android/exoplayer2/Format$b;->u:[B

    iget v0, v5, Lq5/b$b;->w:I

    iput v0, v8, Lcom/google/android/exoplayer2/Format$b;->v:I

    iput-object v10, v8, Lcom/google/android/exoplayer2/Format$b;->w:Lcom/google/android/exoplayer2/video/ColorInfo;

    const/4 v11, 0x2

    goto :goto_ab5

    :cond_a8d
    invoke-virtual {v15, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ab4

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ab4

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ab4

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ab4

    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_aac

    goto :goto_ab4

    :cond_aac
    const-string v0, "Unexpected MIME type."

    const/4 v3, 0x0

    invoke-static {v3, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_ab4
    :goto_ab4
    const/4 v11, 0x3

    :goto_ab5
    iget-object v0, v5, Lq5/b$b;->a:Ljava/lang/String;

    if-eqz v0, :cond_ac3

    invoke-interface {v14, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ac3

    iget-object v0, v5, Lq5/b$b;->a:Ljava/lang/String;

    iput-object v0, v8, Lcom/google/android/exoplayer2/Format$b;->b:Ljava/lang/String;

    :cond_ac3
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    iput-object v12, v8, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput v6, v8, Lcom/google/android/exoplayer2/Format$b;->l:I

    iget-object v0, v5, Lq5/b$b;->W:Ljava/lang/String;

    iput-object v0, v8, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    iput v7, v8, Lcom/google/android/exoplayer2/Format$b;->d:I

    iput-object v3, v8, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    iput-object v1, v8, Lcom/google/android/exoplayer2/Format$b;->h:Ljava/lang/String;

    iget-object v0, v5, Lq5/b$b;->l:Lcom/google/android/exoplayer2/drm/DrmInitData;

    iput-object v0, v8, Lcom/google/android/exoplayer2/Format$b;->n:Lcom/google/android/exoplayer2/drm/DrmInitData;

    new-instance v0, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v0, v8}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    iget v1, v5, Lq5/b$b;->c:I

    invoke-interface {v2, v1, v11}, Ll5/j;->b(II)Ll5/w;

    move-result-object v1

    iput-object v1, v5, Lq5/b$b;->X:Ll5/w;

    invoke-interface {v1, v0}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    iget v0, v5, Lq5/b$b;->c:I

    move-object/from16 v1, v16

    invoke-virtual {v1, v0, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto/16 :goto_371

    :goto_af4
    iput-object v3, v4, Lq5/b;->u:Lq5/b$b;

    goto/16 :goto_126

    :cond_af8
    const/4 v3, 0x0

    const-string v0, "CodecId is missing in TrackEntry element"

    invoke-static {v3, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_b00
    move-object v1, v7

    iget v0, v4, Lq5/b;->G:I

    const/4 v7, 0x2

    if-eq v0, v7, :cond_b08

    :goto_b06
    goto/16 :goto_126

    :cond_b08
    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_b0a
    iget v3, v4, Lq5/b;->K:I

    if-ge v0, v3, :cond_b16

    iget-object v3, v4, Lq5/b;->L:[I

    aget v3, v3, v0

    add-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_b0a

    :cond_b16
    iget v0, v4, Lq5/b;->M:I

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lq5/b$b;

    iget-object v1, v0, Lq5/b$b;->X:Ll5/w;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    :goto_b24
    iget v3, v4, Lq5/b;->K:I

    if-ge v1, v3, :cond_b56

    iget-wide v5, v4, Lq5/b;->H:J

    iget v3, v0, Lq5/b$b;->e:I

    mul-int v3, v3, v1

    div-int/lit16 v3, v3, 0x3e8

    int-to-long v7, v3

    add-long v29, v5, v7

    iget v3, v4, Lq5/b;->O:I

    if-nez v1, :cond_b3d

    iget-boolean v5, v4, Lq5/b;->Q:Z

    if-nez v5, :cond_b3d

    or-int/lit8 v3, v3, 0x1

    :cond_b3d
    move/from16 v31, v3

    iget-object v3, v4, Lq5/b;->L:[I

    aget v32, v3, v1

    sub-int v33, v2, v32

    move-object/from16 v28, v0

    move-object/from16 v27, v4

    invoke-virtual/range {v27 .. v33}, Lq5/b;->d(Lq5/b$b;JIII)V

    move-object/from16 v0, v27

    add-int/lit8 v1, v1, 0x1

    move-object v4, v0

    move-object/from16 v0, v28

    move/from16 v2, v33

    goto :goto_b24

    :cond_b56
    move-object v0, v4

    const/4 v11, 0x0

    iput v11, v0, Lq5/b;->G:I

    :goto_b5a
    move-object/from16 v0, p1

    :goto_b5c
    const/4 v5, 0x1

    goto/16 :goto_e6e

    :cond_b5f
    const/4 v11, 0x0

    iget v0, v7, Lq5/a;->e:I

    const v1, 0x1f43b675

    if-nez v0, :cond_bd0

    move-object/from16 v0, p1

    const/4 v2, 0x4

    const/4 v4, 0x1

    invoke-virtual {v8, v0, v4, v11, v2}, Lq5/d;->b(Ll5/i;ZZI)J

    move-result-wide v5

    const-wide/16 v22, -0x2

    cmp-long v4, v5, v22

    if-nez v4, :cond_bb8

    iget-object v4, v7, Lq5/a;->a:[B

    invoke-interface {v0}, Ll5/i;->d()V

    :goto_b7a
    invoke-interface {v0, v11, v4, v2}, Ll5/i;->f(I[BI)V

    aget-byte v2, v4, v11

    const/4 v5, 0x0

    :goto_b80
    const/16 v6, 0x8

    if-ge v5, v6, :cond_b98

    sget-object v6, Lq5/d;->d:[J

    aget-wide v27, v6, v5

    int-to-long v10, v2

    and-long v10, v27, v10

    cmp-long v6, v10, v16

    if-eqz v6, :cond_b93

    add-int/lit8 v2, v5, 0x1

    :goto_b91
    const/4 v5, -0x1

    goto :goto_b9a

    :cond_b93
    add-int/lit8 v5, v5, 0x1

    const/16 v10, 0xae

    goto :goto_b80

    :cond_b98
    const/4 v2, -0x1

    goto :goto_b91

    :goto_b9a
    if-eq v2, v5, :cond_bb2

    const/4 v5, 0x4

    if-gt v2, v5, :cond_bb2

    const/4 v11, 0x0

    invoke-static {v2, v11, v4}, Lq5/d;->a(IZ[B)J

    move-result-wide v5

    long-to-int v6, v5

    iget-object v5, v7, Lq5/a;->d:Lq5/b$a;

    iget-object v5, v5, Lq5/b$a;->a:Lq5/b;

    if-eq v6, v12, :cond_bb4

    if-eq v6, v1, :cond_bb4

    if-eq v6, v15, :cond_bb4

    if-ne v6, v14, :cond_bb2

    goto :goto_bb4

    :cond_bb2
    const/4 v2, 0x1

    goto :goto_bba

    :cond_bb4
    :goto_bb4
    invoke-interface {v0, v2}, Ll5/i;->n(I)V

    int-to-long v5, v6

    :cond_bb8
    const/4 v2, 0x1

    goto :goto_bc2

    :goto_bba
    invoke-interface {v0, v2}, Ll5/i;->n(I)V

    const/4 v2, 0x4

    const/16 v10, 0xae

    const/4 v11, 0x0

    goto :goto_b7a

    :goto_bc2
    cmp-long v4, v5, v20

    if-nez v4, :cond_bca

    const/4 v5, 0x0

    const/4 v11, 0x0

    goto/16 :goto_e6e

    :cond_bca
    long-to-int v4, v5

    iput v4, v7, Lq5/a;->f:I

    iput v2, v7, Lq5/a;->e:I

    goto :goto_bd3

    :cond_bd0
    move-object/from16 v0, p1

    const/4 v2, 0x1

    :goto_bd3
    iget v4, v7, Lq5/a;->e:I

    if-ne v4, v2, :cond_be3

    const/16 v6, 0x8

    const/4 v11, 0x0

    invoke-virtual {v8, v0, v11, v2, v6}, Lq5/d;->b(Ll5/i;ZZI)J

    move-result-wide v4

    iput-wide v4, v7, Lq5/a;->g:J

    const/4 v2, 0x2

    iput v2, v7, Lq5/a;->e:I

    :cond_be3
    iget-object v2, v7, Lq5/a;->d:Lq5/b$a;

    iget v4, v7, Lq5/a;->f:I

    iget-object v5, v2, Lq5/b$a;->a:Lq5/b;

    sparse-switch v4, :sswitch_data_1082

    const/4 v5, 0x0

    goto :goto_bf7

    :sswitch_bee
    const/4 v5, 0x5

    goto :goto_bf7

    :sswitch_bf0
    const/4 v5, 0x4

    goto :goto_bf7

    :sswitch_bf2
    const/4 v5, 0x1

    goto :goto_bf7

    :sswitch_bf4
    const/4 v5, 0x3

    goto :goto_bf7

    :sswitch_bf6
    const/4 v5, 0x2

    :goto_bf7
    if-eqz v5, :cond_ea6

    const/4 v12, 0x1

    if-eq v5, v12, :cond_dba

    const-wide/16 v8, 0x8

    const/4 v3, 0x2

    if-eq v5, v3, :cond_d91

    const/4 v6, 0x3

    if-eq v5, v6, :cond_cf9

    const/4 v1, 0x4

    if-eq v5, v1, :cond_cee

    const/4 v14, 0x5

    if-ne v5, v14, :cond_cda

    iget-wide v5, v7, Lq5/a;->g:J

    const-wide/16 v10, 0x4

    cmp-long v1, v5, v10

    if-eqz v1, :cond_c2d

    cmp-long v1, v5, v8

    if-nez v1, :cond_c17

    goto :goto_c2d

    :cond_c17
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid float size: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, v7, Lq5/a;->g:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-static {v3, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_c2d
    :goto_c2d
    long-to-int v1, v5

    invoke-virtual {v7, v0, v1}, Lq5/a;->a(Ll5/i;I)J

    move-result-wide v5

    const/4 v3, 0x4

    if-ne v1, v3, :cond_c3c

    long-to-int v1, v5

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    float-to-double v5, v1

    goto :goto_c40

    :cond_c3c
    invoke-static {v5, v6}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v5

    :goto_c40
    iget-object v1, v2, Lq5/b$a;->a:Lq5/b;

    const/16 v2, 0xb5

    if-eq v4, v2, :cond_ccc

    const/16 v2, 0x4489

    if-eq v4, v2, :cond_cc8

    packed-switch v4, :pswitch_data_11f0

    packed-switch v4, :pswitch_data_1208

    :goto_c50
    const/4 v11, 0x0

    goto/16 :goto_cd6

    :pswitch_c53
    invoke-virtual {v1, v4}, Lq5/b;->c(I)V

    iget-object v1, v1, Lq5/b;->u:Lq5/b$b;

    double-to-float v2, v5

    iput v2, v1, Lq5/b$b;->u:F

    goto :goto_c50

    :pswitch_c5c
    invoke-virtual {v1, v4}, Lq5/b;->c(I)V

    iget-object v1, v1, Lq5/b;->u:Lq5/b$b;

    double-to-float v2, v5

    iput v2, v1, Lq5/b$b;->t:F

    goto :goto_c50

    :pswitch_c65
    invoke-virtual {v1, v4}, Lq5/b;->c(I)V

    iget-object v1, v1, Lq5/b;->u:Lq5/b$b;

    double-to-float v2, v5

    iput v2, v1, Lq5/b$b;->s:F

    goto :goto_c50

    :pswitch_c6e
    invoke-virtual {v1, v4}, Lq5/b;->c(I)V

    iget-object v1, v1, Lq5/b;->u:Lq5/b$b;

    double-to-float v2, v5

    iput v2, v1, Lq5/b$b;->M:F

    goto :goto_c50

    :pswitch_c77
    invoke-virtual {v1, v4}, Lq5/b;->c(I)V

    iget-object v1, v1, Lq5/b;->u:Lq5/b$b;

    double-to-float v2, v5

    iput v2, v1, Lq5/b$b;->L:F

    goto :goto_c50

    :pswitch_c80
    invoke-virtual {v1, v4}, Lq5/b;->c(I)V

    iget-object v1, v1, Lq5/b;->u:Lq5/b$b;

    double-to-float v2, v5

    iput v2, v1, Lq5/b$b;->K:F

    goto :goto_c50

    :pswitch_c89
    invoke-virtual {v1, v4}, Lq5/b;->c(I)V

    iget-object v1, v1, Lq5/b;->u:Lq5/b$b;

    double-to-float v2, v5

    iput v2, v1, Lq5/b$b;->J:F

    goto :goto_c50

    :pswitch_c92
    invoke-virtual {v1, v4}, Lq5/b;->c(I)V

    iget-object v1, v1, Lq5/b;->u:Lq5/b$b;

    double-to-float v2, v5

    iput v2, v1, Lq5/b$b;->I:F

    goto :goto_c50

    :pswitch_c9b
    invoke-virtual {v1, v4}, Lq5/b;->c(I)V

    iget-object v1, v1, Lq5/b;->u:Lq5/b$b;

    double-to-float v2, v5

    iput v2, v1, Lq5/b$b;->H:F

    goto :goto_c50

    :pswitch_ca4
    invoke-virtual {v1, v4}, Lq5/b;->c(I)V

    iget-object v1, v1, Lq5/b;->u:Lq5/b$b;

    double-to-float v2, v5

    iput v2, v1, Lq5/b$b;->G:F

    goto :goto_c50

    :pswitch_cad
    invoke-virtual {v1, v4}, Lq5/b;->c(I)V

    iget-object v1, v1, Lq5/b;->u:Lq5/b$b;

    double-to-float v2, v5

    iput v2, v1, Lq5/b$b;->F:F

    goto :goto_c50

    :pswitch_cb6
    invoke-virtual {v1, v4}, Lq5/b;->c(I)V

    iget-object v1, v1, Lq5/b;->u:Lq5/b$b;

    double-to-float v2, v5

    iput v2, v1, Lq5/b$b;->E:F

    goto :goto_c50

    :pswitch_cbf
    invoke-virtual {v1, v4}, Lq5/b;->c(I)V

    iget-object v1, v1, Lq5/b;->u:Lq5/b$b;

    double-to-float v2, v5

    iput v2, v1, Lq5/b$b;->D:F

    goto :goto_c50

    :cond_cc8
    double-to-long v2, v5

    iput-wide v2, v1, Lq5/b;->s:J

    goto :goto_c50

    :cond_ccc
    invoke-virtual {v1, v4}, Lq5/b;->c(I)V

    iget-object v1, v1, Lq5/b;->u:Lq5/b$b;

    double-to-int v2, v5

    iput v2, v1, Lq5/b$b;->Q:I

    goto/16 :goto_c50

    :goto_cd6
    iput v11, v7, Lq5/a;->e:I

    goto/16 :goto_b5c

    :cond_cda
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid element type "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-static {v3, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_cee
    iget-wide v5, v7, Lq5/a;->g:J

    long-to-int v1, v5

    invoke-virtual {v2, v4, v1, v0}, Lq5/b$a;->a(IILl5/i;)V

    const/4 v11, 0x0

    iput v11, v7, Lq5/a;->e:I

    goto/16 :goto_b5c

    :cond_cf9
    const/4 v11, 0x0

    iget-wide v5, v7, Lq5/a;->g:J

    const-wide/32 v8, 0x7fffffff

    cmp-long v1, v5, v8

    if-gtz v1, :cond_d7b

    long-to-int v1, v5

    if-nez v1, :cond_d09

    const-string v1, ""

    goto :goto_d20

    :cond_d09
    new-array v3, v1, [B

    invoke-interface {v0, v3, v11, v1}, Ll5/i;->readFully([BII)V

    :goto_d0e
    if-lez v1, :cond_d19

    add-int/lit8 v5, v1, -0x1

    aget-byte v5, v3, v5

    if-nez v5, :cond_d19

    add-int/lit8 v1, v1, -0x1

    goto :goto_d0e

    :cond_d19
    new-instance v5, Ljava/lang/String;

    const/4 v11, 0x0

    invoke-direct {v5, v3, v11, v1}, Ljava/lang/String;-><init>([BII)V

    move-object v1, v5

    :goto_d20
    iget-object v2, v2, Lq5/b$a;->a:Lq5/b;

    const/16 v3, 0x86

    if-eq v4, v3, :cond_d6f

    const/16 v3, 0x4282

    if-eq v4, v3, :cond_d45

    const/16 v3, 0x536e

    if-eq v4, v3, :cond_d3d

    const v3, 0x22b59c

    if-eq v4, v3, :cond_d34

    goto :goto_d3b

    :cond_d34
    invoke-virtual {v2, v4}, Lq5/b;->c(I)V

    iget-object v2, v2, Lq5/b;->u:Lq5/b$b;

    iput-object v1, v2, Lq5/b$b;->W:Ljava/lang/String;

    :cond_d3b
    :goto_d3b
    const/4 v11, 0x0

    goto :goto_d77

    :cond_d3d
    invoke-virtual {v2, v4}, Lq5/b;->c(I)V

    iget-object v2, v2, Lq5/b;->u:Lq5/b$b;

    iput-object v1, v2, Lq5/b$b;->a:Ljava/lang/String;

    goto :goto_d3b

    :cond_d45
    const-string v2, "webm"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d3b

    const-string v2, "matroska"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d56

    goto :goto_d3b

    :cond_d56
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "DocType "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " not supported"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-static {v3, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_d6f
    invoke-virtual {v2, v4}, Lq5/b;->c(I)V

    iget-object v2, v2, Lq5/b;->u:Lq5/b$b;

    iput-object v1, v2, Lq5/b$b;->b:Ljava/lang/String;

    goto :goto_d3b

    :goto_d77
    iput v11, v7, Lq5/a;->e:I

    goto/16 :goto_b5c

    :cond_d7b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "String element size: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, v7, Lq5/a;->g:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-static {v3, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_d91
    iget-wide v5, v7, Lq5/a;->g:J

    cmp-long v1, v5, v8

    if-gtz v1, :cond_da4

    long-to-int v1, v5

    invoke-virtual {v7, v0, v1}, Lq5/a;->a(Ll5/i;I)J

    move-result-wide v5

    invoke-virtual {v2, v4, v5, v6}, Lq5/b$a;->b(IJ)V

    const/4 v11, 0x0

    iput v11, v7, Lq5/a;->e:I

    goto/16 :goto_b5c

    :cond_da4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid integer size: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, v7, Lq5/a;->g:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-static {v3, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_dba
    invoke-interface {v0}, Ll5/i;->getPosition()J

    move-result-wide v4

    iget-wide v10, v7, Lq5/a;->g:J

    add-long/2addr v10, v4

    new-instance v2, Lq5/a$a;

    iget v6, v7, Lq5/a;->f:I

    invoke-direct {v2, v6, v10, v11}, Lq5/a$a;-><init>(IJ)V

    invoke-virtual {v9, v2}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    iget-object v2, v7, Lq5/a;->d:Lq5/b$a;

    iget v6, v7, Lq5/a;->f:I

    iget-wide v8, v7, Lq5/a;->g:J

    iget-object v2, v2, Lq5/b$a;->a:Lq5/b;

    iget-object v10, v2, Lq5/b;->a0:Ll5/j;

    invoke-static {v10}, Ld7/a;->e(Ljava/lang/Object;)V

    if-eq v6, v3, :cond_e67

    const/16 v3, 0xae

    if-eq v6, v3, :cond_e5e

    const/16 v3, 0xbb

    if-eq v6, v3, :cond_e5a

    if-eq v6, v13, :cond_e52

    const/16 v3, 0x5035

    if-eq v6, v3, :cond_e49

    const/16 v3, 0x55d0

    if-eq v6, v3, :cond_e40

    const v3, 0x18538067

    if-eq v6, v3, :cond_e28

    if-eq v6, v15, :cond_e19

    if-eq v6, v1, :cond_df6

    goto :goto_e07

    :cond_df6
    iget-boolean v1, v2, Lq5/b;->v:Z

    if-nez v1, :cond_e07

    iget-boolean v1, v2, Lq5/b;->d:Z

    if-eqz v1, :cond_e09

    iget-wide v3, v2, Lq5/b;->z:J

    cmp-long v1, v3, v20

    if-eqz v1, :cond_e09

    const/4 v4, 0x1

    iput-boolean v4, v2, Lq5/b;->y:Z

    :cond_e07
    :goto_e07
    const/4 v11, 0x0

    goto :goto_e6a

    :cond_e09
    const/4 v4, 0x1

    iget-object v1, v2, Lq5/b;->a0:Ll5/j;

    new-instance v3, Ll5/u$b;

    iget-wide v5, v2, Lq5/b;->t:J

    invoke-direct {v3, v5, v6}, Ll5/u$b;-><init>(J)V

    invoke-interface {v1, v3}, Ll5/j;->a(Ll5/u;)V

    iput-boolean v4, v2, Lq5/b;->v:Z

    goto :goto_e07

    :cond_e19
    new-instance v1, Ld7/q;

    invoke-direct {v1}, Ld7/q;-><init>()V

    iput-object v1, v2, Lq5/b;->C:Ld7/q;

    new-instance v1, Ld7/q;

    invoke-direct {v1}, Ld7/q;-><init>()V

    iput-object v1, v2, Lq5/b;->D:Ld7/q;

    goto :goto_e07

    :cond_e28
    iget-wide v10, v2, Lq5/b;->q:J

    cmp-long v1, v10, v20

    if-eqz v1, :cond_e3b

    cmp-long v1, v10, v4

    if-nez v1, :cond_e33

    goto :goto_e3b

    :cond_e33
    const-string v0, "Multiple Segment elements not supported"

    const/4 v3, 0x0

    invoke-static {v3, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_e3b
    :goto_e3b
    iput-wide v4, v2, Lq5/b;->q:J

    iput-wide v8, v2, Lq5/b;->p:J

    goto :goto_e07

    :cond_e40
    invoke-virtual {v2, v6}, Lq5/b;->c(I)V

    iget-object v1, v2, Lq5/b;->u:Lq5/b$b;

    const/4 v4, 0x1

    iput-boolean v4, v1, Lq5/b$b;->x:Z

    goto :goto_e07

    :cond_e49
    const/4 v4, 0x1

    invoke-virtual {v2, v6}, Lq5/b;->c(I)V

    iget-object v1, v2, Lq5/b;->u:Lq5/b$b;

    iput-boolean v4, v1, Lq5/b$b;->h:Z

    goto :goto_e07

    :cond_e52
    const/4 v5, -0x1

    iput v5, v2, Lq5/b;->w:I

    move-wide/from16 v3, v20

    iput-wide v3, v2, Lq5/b;->x:J

    goto :goto_e07

    :cond_e5a
    const/4 v11, 0x0

    iput-boolean v11, v2, Lq5/b;->E:Z

    goto :goto_e6a

    :cond_e5e
    const/4 v11, 0x0

    new-instance v1, Lq5/b$b;

    invoke-direct {v1}, Lq5/b$b;-><init>()V

    iput-object v1, v2, Lq5/b;->u:Lq5/b$b;

    goto :goto_e6a

    :cond_e67
    const/4 v11, 0x0

    iput-boolean v11, v2, Lq5/b;->Q:Z

    :goto_e6a
    iput v11, v7, Lq5/a;->e:I

    goto/16 :goto_b5c

    :goto_e6e
    if-eqz v5, :cond_e9c

    invoke-interface {v0}, Ll5/i;->getPosition()J

    move-result-wide v1

    move-object/from16 v3, p0

    iget-boolean v4, v3, Lq5/b;->y:Z

    if-eqz v4, :cond_e87

    iput-wide v1, v3, Lq5/b;->A:J

    iget-wide v0, v3, Lq5/b;->z:J

    move-object/from16 v2, p2

    iput-wide v0, v2, Ll5/t;->a:J

    iput-boolean v11, v3, Lq5/b;->y:Z

    const/16 v26, 0x1

    return v26

    :cond_e87
    move-object/from16 v2, p2

    const/16 v26, 0x1

    iget-boolean v1, v3, Lq5/b;->v:Z

    if-eqz v1, :cond_ea2

    iget-wide v6, v3, Lq5/b;->A:J

    const-wide/16 v8, -0x1

    cmp-long v1, v6, v8

    if-eqz v1, :cond_ea2

    iput-wide v6, v2, Ll5/t;->a:J

    iput-wide v8, v3, Lq5/b;->A:J

    return v26

    :cond_e9c
    const/16 v26, 0x1

    move-object/from16 v3, p0

    move-object/from16 v2, p2

    :cond_ea2
    move-object v0, v3

    const/4 v3, 0x0

    goto/16 :goto_6

    :cond_ea6
    move-object/from16 v3, p0

    move-object/from16 v2, p2

    const/16 v26, 0x1

    iget-wide v4, v7, Lq5/a;->g:J

    long-to-int v1, v4

    invoke-interface {v0, v1}, Ll5/i;->n(I)V

    const/4 v11, 0x0

    iput v11, v7, Lq5/a;->e:I

    move-object v0, v3

    const/4 v3, 0x0

    const/4 v6, -0x1

    goto/16 :goto_18

    :cond_eba
    move-object v3, v0

    if-nez v5, :cond_ef3

    const/4 v0, 0x0

    :goto_ebe
    iget-object v1, v3, Lq5/b;->c:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_ef0

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq5/b$b;

    iget-object v2, v1, Lq5/b$b;->X:Ll5/w;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v1, Lq5/b$b;->T:Lq5/b$c;

    if-eqz v2, :cond_eec

    iget v4, v2, Lq5/b$c;->c:I

    if-lez v4, :cond_eec

    iget-object v5, v1, Lq5/b$b;->X:Ll5/w;

    iget-wide v6, v2, Lq5/b$c;->d:J

    iget v8, v2, Lq5/b$c;->e:I

    iget v9, v2, Lq5/b$c;->f:I

    iget v10, v2, Lq5/b$c;->g:I

    iget-object v11, v1, Lq5/b$b;->j:Ll5/w$a;

    invoke-interface/range {v5 .. v11}, Ll5/w;->d(JIIILl5/w$a;)V

    const/4 v11, 0x0

    iput v11, v2, Lq5/b$c;->c:I

    goto :goto_eed

    :cond_eec
    const/4 v11, 0x0

    :goto_eed
    add-int/lit8 v0, v0, 0x1

    goto :goto_ebe

    :cond_ef0
    const/16 v25, -0x1

    return v25

    :cond_ef3
    const/4 v11, 0x0

    return v11

    nop

    :sswitch_data_ef6
    .sparse-switch
        -0x7ce7f5de -> :sswitch_365
        -0x7ce7f3b0 -> :sswitch_35b
        -0x76567dc0 -> :sswitch_351
        -0x6a615338 -> :sswitch_347
        -0x672350af -> :sswitch_33d
        -0x585f4fce -> :sswitch_333
        -0x585f4fcd -> :sswitch_329
        -0x51dc40b2 -> :sswitch_31f
        -0x37a9c464 -> :sswitch_312
        -0x2016c535 -> :sswitch_304
        -0x2016c4e5 -> :sswitch_2f6
        -0x19552dbd -> :sswitch_2e8
        -0x1538b2ba -> :sswitch_2da
        0x3c02325 -> :sswitch_2cc
        0x3c02353 -> :sswitch_2be
        0x3c030c5 -> :sswitch_2b0
        0x4e81333 -> :sswitch_2a2
        0x4e86155 -> :sswitch_294
        0x4e86156 -> :sswitch_286
        0x5e8da3e -> :sswitch_278
        0x1a8350d6 -> :sswitch_26a
        0x2056f406 -> :sswitch_25c
        0x25e26ee2 -> :sswitch_24e
        0x2b45174d -> :sswitch_241
        0x2b453ce4 -> :sswitch_234
        0x2c0618eb -> :sswitch_227
        0x32fdf009 -> :sswitch_21a
        0x54c61e47 -> :sswitch_20d
        0x6bd6c624 -> :sswitch_200
        0x7446132a -> :sswitch_1f3
        0x7446b0a6 -> :sswitch_1e6
        0x744ad97d -> :sswitch_1d9
    .end sparse-switch

    :pswitch_data_f78
    .packed-switch 0x0
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
        :pswitch_374
    .end packed-switch

    :sswitch_data_fbc
    .sparse-switch
        -0x7ce7f5de -> :sswitch_50e
        -0x7ce7f3b0 -> :sswitch_504
        -0x76567dc0 -> :sswitch_4fa
        -0x6a615338 -> :sswitch_4f0
        -0x672350af -> :sswitch_4e6
        -0x585f4fce -> :sswitch_4dc
        -0x585f4fcd -> :sswitch_4d2
        -0x51dc40b2 -> :sswitch_4c8
        -0x37a9c464 -> :sswitch_4bb
        -0x2016c535 -> :sswitch_4ad
        -0x2016c4e5 -> :sswitch_49f
        -0x19552dbd -> :sswitch_491
        -0x1538b2ba -> :sswitch_483
        0x3c02325 -> :sswitch_475
        0x3c02353 -> :sswitch_467
        0x3c030c5 -> :sswitch_459
        0x4e81333 -> :sswitch_44b
        0x4e86155 -> :sswitch_43d
        0x4e86156 -> :sswitch_42f
        0x5e8da3e -> :sswitch_421
        0x1a8350d6 -> :sswitch_413
        0x2056f406 -> :sswitch_405
        0x25e26ee2 -> :sswitch_3f7
        0x2b45174d -> :sswitch_3ea
        0x2b453ce4 -> :sswitch_3dd
        0x2c0618eb -> :sswitch_3d0
        0x32fdf009 -> :sswitch_3c3
        0x54c61e47 -> :sswitch_3b6
        0x6bd6c624 -> :sswitch_3a9
        0x7446132a -> :sswitch_39c
        0x7446b0a6 -> :sswitch_38f
        0x744ad97d -> :sswitch_382
    .end sparse-switch

    :pswitch_data_103e
    .packed-switch 0x0
        :pswitch_8b7
        :pswitch_8b7
        :pswitch_850
        :pswitch_842
        :pswitch_7bb
        :pswitch_7b6
        :pswitch_7a9
        :pswitch_6fc
        :pswitch_6e5
        :pswitch_8b7
        :pswitch_6ca
        :pswitch_6ba
        :pswitch_6b4
        :pswitch_68a
        :pswitch_684
        :pswitch_67e
        :pswitch_678
        :pswitch_672
        :pswitch_66c
        :pswitch_666
        :pswitch_661
        :pswitch_67e
        :pswitch_63b
        :pswitch_60e
        :pswitch_5e4
        :pswitch_5c5
        :pswitch_5a5
        :pswitch_5a0
        :pswitch_59b
        :pswitch_591
        :pswitch_57d
        :pswitch_534
    .end packed-switch

    :sswitch_data_1082
    .sparse-switch
        0x83 -> :sswitch_bf6
        0x86 -> :sswitch_bf4
        0x88 -> :sswitch_bf6
        0x9b -> :sswitch_bf6
        0x9f -> :sswitch_bf6
        0xa0 -> :sswitch_bf2
        0xa1 -> :sswitch_bf0
        0xa3 -> :sswitch_bf0
        0xa5 -> :sswitch_bf0
        0xa6 -> :sswitch_bf2
        0xae -> :sswitch_bf2
        0xb0 -> :sswitch_bf6
        0xb3 -> :sswitch_bf6
        0xb5 -> :sswitch_bee
        0xb7 -> :sswitch_bf2
        0xba -> :sswitch_bf6
        0xbb -> :sswitch_bf2
        0xd7 -> :sswitch_bf6
        0xe0 -> :sswitch_bf2
        0xe1 -> :sswitch_bf2
        0xe7 -> :sswitch_bf6
        0xee -> :sswitch_bf6
        0xf1 -> :sswitch_bf6
        0xfb -> :sswitch_bf6
        0x41e4 -> :sswitch_bf2
        0x41e7 -> :sswitch_bf6
        0x41ed -> :sswitch_bf0
        0x4254 -> :sswitch_bf6
        0x4255 -> :sswitch_bf0
        0x4282 -> :sswitch_bf4
        0x4285 -> :sswitch_bf6
        0x42f7 -> :sswitch_bf6
        0x4489 -> :sswitch_bee
        0x47e1 -> :sswitch_bf6
        0x47e2 -> :sswitch_bf0
        0x47e7 -> :sswitch_bf2
        0x47e8 -> :sswitch_bf6
        0x4dbb -> :sswitch_bf2
        0x5031 -> :sswitch_bf6
        0x5032 -> :sswitch_bf6
        0x5034 -> :sswitch_bf2
        0x5035 -> :sswitch_bf2
        0x536e -> :sswitch_bf4
        0x53ab -> :sswitch_bf0
        0x53ac -> :sswitch_bf6
        0x53b8 -> :sswitch_bf6
        0x54b0 -> :sswitch_bf6
        0x54b2 -> :sswitch_bf6
        0x54ba -> :sswitch_bf6
        0x55aa -> :sswitch_bf6
        0x55b0 -> :sswitch_bf2
        0x55b9 -> :sswitch_bf6
        0x55ba -> :sswitch_bf6
        0x55bb -> :sswitch_bf6
        0x55bc -> :sswitch_bf6
        0x55bd -> :sswitch_bf6
        0x55d0 -> :sswitch_bf2
        0x55d1 -> :sswitch_bee
        0x55d2 -> :sswitch_bee
        0x55d3 -> :sswitch_bee
        0x55d4 -> :sswitch_bee
        0x55d5 -> :sswitch_bee
        0x55d6 -> :sswitch_bee
        0x55d7 -> :sswitch_bee
        0x55d8 -> :sswitch_bee
        0x55d9 -> :sswitch_bee
        0x55da -> :sswitch_bee
        0x55ee -> :sswitch_bf6
        0x56aa -> :sswitch_bf6
        0x56bb -> :sswitch_bf6
        0x6240 -> :sswitch_bf2
        0x6264 -> :sswitch_bf6
        0x63a2 -> :sswitch_bf0
        0x6d80 -> :sswitch_bf2
        0x75a1 -> :sswitch_bf2
        0x7670 -> :sswitch_bf2
        0x7671 -> :sswitch_bf6
        0x7672 -> :sswitch_bf0
        0x7673 -> :sswitch_bee
        0x7674 -> :sswitch_bee
        0x7675 -> :sswitch_bee
        0x22b59c -> :sswitch_bf4
        0x23e383 -> :sswitch_bf6
        0x2ad7b1 -> :sswitch_bf6
        0x114d9b74 -> :sswitch_bf2
        0x1549a966 -> :sswitch_bf2
        0x1654ae6b -> :sswitch_bf2
        0x18538067 -> :sswitch_bf2
        0x1a45dfa3 -> :sswitch_bf2
        0x1c53bb6b -> :sswitch_bf2
        0x1f43b675 -> :sswitch_bf2
    .end sparse-switch

    :pswitch_data_11f0
    .packed-switch 0x55d1
        :pswitch_cbf
        :pswitch_cb6
        :pswitch_cad
        :pswitch_ca4
        :pswitch_c9b
        :pswitch_c92
        :pswitch_c89
        :pswitch_c80
        :pswitch_c77
        :pswitch_c6e
    .end packed-switch

    :pswitch_data_1208
    .packed-switch 0x7673
        :pswitch_c65
        :pswitch_c5c
        :pswitch_c53
    .end packed-switch
.end method

.method public final j()V
    .registers 3

    const/4 v0, 0x0

    iput v0, p0, Lq5/b;->R:I

    iput v0, p0, Lq5/b;->S:I

    iput v0, p0, Lq5/b;->T:I

    iput-boolean v0, p0, Lq5/b;->U:Z

    iput-boolean v0, p0, Lq5/b;->V:Z

    iput-boolean v0, p0, Lq5/b;->W:Z

    iput v0, p0, Lq5/b;->X:I

    iput-byte v0, p0, Lq5/b;->Y:B

    iput-boolean v0, p0, Lq5/b;->Z:Z

    iget-object v1, p0, Lq5/b;->j:Ld7/x;

    invoke-virtual {v1, v0}, Ld7/x;->x(I)V

    return-void
.end method

.method public final k(J)J
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    iget-wide v2, p0, Lq5/b;->r:J

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v2, v0

    if-eqz v4, :cond_13

    const-wide/16 v4, 0x3e8

    move-wide v0, p1

    invoke-static/range {v0 .. v5}, Ld7/j0;->K(JJJ)J

    move-result-wide p1

    return-wide p1

    :cond_13
    const-string p1, "Can\'t scale timecode prior to timecodeScale being set."

    const/4 p2, 0x0

    invoke-static {p2, p1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1
.end method

.method public final l(Ll5/i;Lq5/b$b;I)I
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "#2.output"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    const-string v4, "S_TEXT/UTF8"

    iget-object v5, v2, Lq5/b$b;->b:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1d

    sget-object v2, Lq5/b;->b0:[B

    invoke-virtual {v0, v1, v2, v3}, Lq5/b;->m(Ll5/i;[BI)V

    iget v1, v0, Lq5/b;->S:I

    invoke-virtual {v0}, Lq5/b;->j()V

    return v1

    :cond_1d
    const-string v4, "S_TEXT/ASS"

    iget-object v5, v2, Lq5/b$b;->b:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_32

    sget-object v2, Lq5/b;->d0:[B

    invoke-virtual {v0, v1, v2, v3}, Lq5/b;->m(Ll5/i;[BI)V

    iget v1, v0, Lq5/b;->S:I

    invoke-virtual {v0}, Lq5/b;->j()V

    return v1

    :cond_32
    iget-object v4, v2, Lq5/b$b;->X:Ll5/w;

    iget-boolean v5, v0, Lq5/b;->U:Z

    iget-object v6, v0, Lq5/b;->j:Ld7/x;

    const/16 v7, 0x8

    const/4 v8, 0x2

    const/4 v9, 0x4

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-nez v5, :cond_199

    iget-boolean v5, v2, Lq5/b$b;->h:Z

    iget-object v12, v0, Lq5/b;->g:Ld7/x;

    if-eqz v5, :cond_157

    iget v5, v0, Lq5/b;->O:I

    const v13, -0x40000001    # -1.9999999f

    and-int/2addr v5, v13

    iput v5, v0, Lq5/b;->O:I

    iget-boolean v5, v0, Lq5/b;->V:Z

    const/16 v13, 0x80

    if-nez v5, :cond_73

    iget-object v5, v12, Ld7/x;->a:[B

    invoke-interface {v1, v5, v11, v10}, Ll5/i;->readFully([BII)V

    iget v5, v0, Lq5/b;->R:I

    add-int/2addr v5, v10

    iput v5, v0, Lq5/b;->R:I

    iget-object v5, v12, Ld7/x;->a:[B

    aget-byte v5, v5, v11

    and-int/lit16 v14, v5, 0x80

    if-eq v14, v13, :cond_6b

    iput-byte v5, v0, Lq5/b;->Y:B

    iput-boolean v10, v0, Lq5/b;->V:Z

    goto :goto_73

    :cond_6b
    const-string v1, "Extension bit is set in signal byte"

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_73
    :goto_73
    iget-byte v5, v0, Lq5/b;->Y:B

    and-int/lit8 v14, v5, 0x1

    if-ne v14, v10, :cond_15f

    and-int/2addr v5, v8

    if-ne v5, v8, :cond_7e

    const/4 v5, 0x1

    goto :goto_7f

    :cond_7e
    const/4 v5, 0x0

    :goto_7f
    iget v14, v0, Lq5/b;->O:I

    const/high16 v15, 0x40000000    # 2.0f

    or-int/2addr v14, v15

    iput v14, v0, Lq5/b;->O:I

    iget-boolean v14, v0, Lq5/b;->Z:Z

    if-nez v14, :cond_b8

    iget-object v14, v0, Lq5/b;->l:Ld7/x;

    iget-object v15, v14, Ld7/x;->a:[B

    invoke-interface {v1, v15, v11, v7}, Ll5/i;->readFully([BII)V

    iget v15, v0, Lq5/b;->R:I

    add-int/2addr v15, v7

    iput v15, v0, Lq5/b;->R:I

    iput-boolean v10, v0, Lq5/b;->Z:Z

    iget-object v15, v12, Ld7/x;->a:[B

    if-eqz v5, :cond_9d

    goto :goto_9e

    :cond_9d
    const/4 v13, 0x0

    :goto_9e
    or-int/2addr v13, v7

    int-to-byte v13, v13

    aput-byte v13, v15, v11

    invoke-virtual {v12, v11}, Ld7/x;->A(I)V

    invoke-interface {v4, v10, v12}, Ll5/w;->c(ILd7/x;)V

    iget v13, v0, Lq5/b;->S:I

    add-int/2addr v13, v10

    iput v13, v0, Lq5/b;->S:I

    invoke-virtual {v14, v11}, Ld7/x;->A(I)V

    invoke-interface {v4, v7, v14}, Ll5/w;->c(ILd7/x;)V

    iget v13, v0, Lq5/b;->S:I

    add-int/2addr v13, v7

    iput v13, v0, Lq5/b;->S:I

    :cond_b8
    if-eqz v5, :cond_15f

    iget-boolean v5, v0, Lq5/b;->W:Z

    if-nez v5, :cond_d3

    iget-object v5, v12, Ld7/x;->a:[B

    invoke-interface {v1, v5, v11, v10}, Ll5/i;->readFully([BII)V

    iget v5, v0, Lq5/b;->R:I

    add-int/2addr v5, v10

    iput v5, v0, Lq5/b;->R:I

    invoke-virtual {v12, v11}, Ld7/x;->A(I)V

    invoke-virtual {v12}, Ld7/x;->q()I

    move-result v5

    iput v5, v0, Lq5/b;->X:I

    iput-boolean v10, v0, Lq5/b;->W:Z

    :cond_d3
    iget v5, v0, Lq5/b;->X:I

    mul-int/lit8 v5, v5, 0x4

    invoke-virtual {v12, v5}, Ld7/x;->x(I)V

    iget-object v13, v12, Ld7/x;->a:[B

    invoke-interface {v1, v13, v11, v5}, Ll5/i;->readFully([BII)V

    iget v13, v0, Lq5/b;->R:I

    add-int/2addr v13, v5

    iput v13, v0, Lq5/b;->R:I

    iget v5, v0, Lq5/b;->X:I

    div-int/2addr v5, v8

    add-int/2addr v5, v10

    int-to-short v5, v5

    mul-int/lit8 v13, v5, 0x6

    add-int/2addr v13, v8

    iget-object v14, v0, Lq5/b;->o:Ljava/nio/ByteBuffer;

    if-eqz v14, :cond_f6

    invoke-virtual {v14}, Ljava/nio/Buffer;->capacity()I

    move-result v14

    if-ge v14, v13, :cond_fc

    :cond_f6
    invoke-static {v13}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v14

    iput-object v14, v0, Lq5/b;->o:Ljava/nio/ByteBuffer;

    :cond_fc
    iget-object v14, v0, Lq5/b;->o:Ljava/nio/ByteBuffer;

    invoke-virtual {v14, v11}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v14, v0, Lq5/b;->o:Ljava/nio/ByteBuffer;

    invoke-virtual {v14, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    const/4 v5, 0x0

    const/4 v14, 0x0

    :goto_108
    iget v15, v0, Lq5/b;->X:I

    if-ge v5, v15, :cond_12a

    invoke-virtual {v12}, Ld7/x;->t()I

    move-result v15

    rem-int/lit8 v16, v5, 0x2

    if-nez v16, :cond_11d

    iget-object v7, v0, Lq5/b;->o:Ljava/nio/ByteBuffer;

    sub-int v14, v15, v14

    int-to-short v14, v14

    invoke-virtual {v7, v14}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    goto :goto_124

    :cond_11d
    iget-object v7, v0, Lq5/b;->o:Ljava/nio/ByteBuffer;

    sub-int v14, v15, v14

    invoke-virtual {v7, v14}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    :goto_124
    add-int/lit8 v5, v5, 0x1

    move v14, v15

    const/16 v7, 0x8

    goto :goto_108

    :cond_12a
    iget v5, v0, Lq5/b;->R:I

    sub-int v5, v3, v5

    sub-int/2addr v5, v14

    rem-int/2addr v15, v8

    if-ne v15, v10, :cond_138

    iget-object v7, v0, Lq5/b;->o:Ljava/nio/ByteBuffer;

    invoke-virtual {v7, v5}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_143

    :cond_138
    iget-object v7, v0, Lq5/b;->o:Ljava/nio/ByteBuffer;

    int-to-short v5, v5

    invoke-virtual {v7, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget-object v5, v0, Lq5/b;->o:Ljava/nio/ByteBuffer;

    invoke-virtual {v5, v11}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    :goto_143
    iget-object v5, v0, Lq5/b;->o:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v5

    iget-object v7, v0, Lq5/b;->m:Ld7/x;

    invoke-virtual {v7, v13, v5}, Ld7/x;->y(I[B)V

    invoke-interface {v4, v13, v7}, Ll5/w;->c(ILd7/x;)V

    iget v5, v0, Lq5/b;->S:I

    add-int/2addr v5, v13

    iput v5, v0, Lq5/b;->S:I

    goto :goto_15f

    :cond_157
    iget-object v5, v2, Lq5/b$b;->i:[B

    if-eqz v5, :cond_15f

    array-length v7, v5

    invoke-virtual {v6, v7, v5}, Ld7/x;->y(I[B)V

    :cond_15f
    :goto_15f
    iget v5, v2, Lq5/b$b;->f:I

    if-lez v5, :cond_197

    iget v5, v0, Lq5/b;->O:I

    const/high16 v7, 0x10000000

    or-int/2addr v5, v7

    iput v5, v0, Lq5/b;->O:I

    iget-object v5, v0, Lq5/b;->n:Ld7/x;

    invoke-virtual {v5, v11}, Ld7/x;->x(I)V

    invoke-virtual {v12, v9}, Ld7/x;->x(I)V

    iget-object v5, v12, Ld7/x;->a:[B

    shr-int/lit8 v7, v3, 0x18

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    aput-byte v7, v5, v11

    shr-int/lit8 v7, v3, 0x10

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    aput-byte v7, v5, v10

    shr-int/lit8 v7, v3, 0x8

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    aput-byte v7, v5, v8

    and-int/lit16 v7, v3, 0xff

    int-to-byte v7, v7

    const/4 v13, 0x3

    aput-byte v7, v5, v13

    invoke-interface {v4, v9, v12}, Ll5/w;->c(ILd7/x;)V

    iget v5, v0, Lq5/b;->S:I

    add-int/2addr v5, v9

    iput v5, v0, Lq5/b;->S:I

    :cond_197
    iput-boolean v10, v0, Lq5/b;->U:Z

    :cond_199
    iget v5, v6, Ld7/x;->c:I

    add-int/2addr v3, v5

    const-string v5, "V_MPEG4/ISO/AVC"

    iget-object v7, v2, Lq5/b$b;->b:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_230

    const-string v5, "V_MPEGH/ISO/HEVC"

    iget-object v7, v2, Lq5/b$b;->b:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1b2

    goto/16 :goto_230

    :cond_1b2
    iget-object v5, v2, Lq5/b$b;->T:Lq5/b$c;

    if-eqz v5, :cond_20d

    iget v5, v6, Ld7/x;->c:I

    if-nez v5, :cond_1bc

    const/4 v5, 0x1

    goto :goto_1bd

    :cond_1bc
    const/4 v5, 0x0

    :goto_1bd
    invoke-static {v5}, Ld7/a;->d(Z)V

    iget-object v5, v2, Lq5/b$b;->T:Lq5/b$c;

    iget-object v7, v5, Lq5/b$c;->a:[B

    iget-boolean v8, v5, Lq5/b$c;->b:Z

    if-eqz v8, :cond_1c9

    goto :goto_20d

    :cond_1c9
    const/16 v8, 0xa

    invoke-interface {v1, v11, v7, v8}, Ll5/i;->f(I[BI)V

    invoke-interface {v1}, Ll5/i;->d()V

    aget-byte v8, v7, v9

    const/4 v12, -0x8

    if-ne v8, v12, :cond_207

    const/4 v8, 0x5

    aget-byte v8, v7, v8

    const/16 v12, 0x72

    if-ne v8, v12, :cond_207

    const/4 v8, 0x6

    aget-byte v8, v7, v8

    const/16 v12, 0x6f

    if-ne v8, v12, :cond_207

    const/4 v8, 0x7

    aget-byte v12, v7, v8

    and-int/lit16 v13, v12, 0xfe

    const/16 v14, 0xba

    if-eq v13, v14, :cond_1ee

    goto :goto_207

    :cond_1ee
    and-int/lit16 v12, v12, 0xff

    const/16 v13, 0xbb

    if-ne v12, v13, :cond_1f6

    const/4 v12, 0x1

    goto :goto_1f7

    :cond_1f6
    const/4 v12, 0x0

    :goto_1f7
    if-eqz v12, :cond_1fc

    const/16 v12, 0x9

    goto :goto_1fe

    :cond_1fc
    const/16 v12, 0x8

    :goto_1fe
    aget-byte v7, v7, v12

    shr-int/2addr v7, v9

    and-int/2addr v7, v8

    const/16 v8, 0x28

    shl-int v7, v8, v7

    goto :goto_208

    :cond_207
    :goto_207
    const/4 v7, 0x0

    :goto_208
    if-nez v7, :cond_20b

    goto :goto_20d

    :cond_20b
    iput-boolean v10, v5, Lq5/b$c;->b:Z

    :cond_20d
    :goto_20d
    iget v5, v0, Lq5/b;->R:I

    if-ge v5, v3, :cond_298

    sub-int v5, v3, v5

    invoke-virtual {v6}, Ld7/x;->a()I

    move-result v7

    if-lez v7, :cond_221

    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-interface {v4, v5, v6}, Ll5/w;->a(ILd7/x;)V

    goto :goto_225

    :cond_221
    invoke-interface {v4, v1, v5, v11}, Ll5/w;->e(Lc7/g;IZ)I

    move-result v5

    :goto_225
    iget v7, v0, Lq5/b;->R:I

    add-int/2addr v7, v5

    iput v7, v0, Lq5/b;->R:I

    iget v7, v0, Lq5/b;->S:I

    add-int/2addr v7, v5

    iput v7, v0, Lq5/b;->S:I

    goto :goto_20d

    :cond_230
    :goto_230
    iget-object v5, v0, Lq5/b;->f:Ld7/x;

    iget-object v7, v5, Ld7/x;->a:[B

    aput-byte v11, v7, v11

    aput-byte v11, v7, v10

    aput-byte v11, v7, v8

    iget v8, v2, Lq5/b$b;->Y:I

    rsub-int/lit8 v10, v8, 0x4

    :goto_23e
    iget v12, v0, Lq5/b;->R:I

    if-ge v12, v3, :cond_298

    iget v12, v0, Lq5/b;->T:I

    if-nez v12, :cond_276

    invoke-virtual {v6}, Ld7/x;->a()I

    move-result v12

    invoke-static {v8, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    add-int v13, v10, v12

    sub-int v14, v8, v12

    invoke-interface {v1, v7, v13, v14}, Ll5/i;->readFully([BII)V

    if-lez v12, :cond_25a

    invoke-virtual {v6, v10, v7, v12}, Ld7/x;->c(I[BI)V

    :cond_25a
    iget v12, v0, Lq5/b;->R:I

    add-int/2addr v12, v8

    iput v12, v0, Lq5/b;->R:I

    invoke-virtual {v5, v11}, Ld7/x;->A(I)V

    invoke-virtual {v5}, Ld7/x;->t()I

    move-result v12

    iput v12, v0, Lq5/b;->T:I

    iget-object v12, v0, Lq5/b;->e:Ld7/x;

    invoke-virtual {v12, v11}, Ld7/x;->A(I)V

    invoke-interface {v4, v9, v12}, Ll5/w;->a(ILd7/x;)V

    iget v12, v0, Lq5/b;->S:I

    add-int/2addr v12, v9

    iput v12, v0, Lq5/b;->S:I

    goto :goto_23e

    :cond_276
    invoke-virtual {v6}, Ld7/x;->a()I

    move-result v13

    if-lez v13, :cond_284

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    invoke-interface {v4, v12, v6}, Ll5/w;->a(ILd7/x;)V

    goto :goto_288

    :cond_284
    invoke-interface {v4, v1, v12, v11}, Ll5/w;->e(Lc7/g;IZ)I

    move-result v12

    :goto_288
    iget v13, v0, Lq5/b;->R:I

    add-int/2addr v13, v12

    iput v13, v0, Lq5/b;->R:I

    iget v13, v0, Lq5/b;->S:I

    add-int/2addr v13, v12

    iput v13, v0, Lq5/b;->S:I

    iget v13, v0, Lq5/b;->T:I

    sub-int/2addr v13, v12

    iput v13, v0, Lq5/b;->T:I

    goto :goto_23e

    :cond_298
    const-string v1, "A_VORBIS"

    iget-object v2, v2, Lq5/b$b;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2af

    iget-object v1, v0, Lq5/b;->h:Ld7/x;

    invoke-virtual {v1, v11}, Ld7/x;->A(I)V

    invoke-interface {v4, v9, v1}, Ll5/w;->a(ILd7/x;)V

    iget v1, v0, Lq5/b;->S:I

    add-int/2addr v1, v9

    iput v1, v0, Lq5/b;->S:I

    :cond_2af
    iget v1, v0, Lq5/b;->S:I

    invoke-virtual {v0}, Lq5/b;->j()V

    return v1
.end method

.method public final m(Ll5/i;[BI)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    array-length v0, p2

    add-int/2addr v0, p3

    iget-object v1, p0, Lq5/b;->k:Ld7/x;

    iget-object v2, v1, Ld7/x;->a:[B

    array-length v3, v2

    const/4 v4, 0x0

    if-ge v3, v0, :cond_18

    add-int v2, v0, p3

    invoke-static {p2, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v3, v2

    invoke-virtual {v1, v3, v2}, Ld7/x;->y(I[B)V

    goto :goto_1c

    :cond_18
    array-length v3, p2

    invoke-static {p2, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_1c
    iget-object v2, v1, Ld7/x;->a:[B

    array-length p2, p2

    invoke-interface {p1, v2, p2, p3}, Ll5/i;->readFully([BII)V

    invoke-virtual {v1, v4}, Ld7/x;->A(I)V

    invoke-virtual {v1, v0}, Ld7/x;->z(I)V

    return-void
.end method

.method public final release()V
    .registers 1

    return-void
.end method

###### Class q5.b.a (q5.b$a)
.class public final Lq5/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Lq5/b;


# direct methods
.method public constructor <init>(Lq5/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq5/b$a;->a:Lq5/b;

    return-void
.end method


# virtual methods
.method public final a(IILl5/i;)V
    .registers 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move/from16 v0, p1

    move/from16 v1, p2

    move-object/from16 v2, p0

    move-object/from16 v3, p3

    iget-object v4, v2, Lq5/b$a;->a:Lq5/b;

    iget-object v5, v4, Lq5/b;->b:Lq5/d;

    iget-object v6, v4, Lq5/b;->c:Landroid/util/SparseArray;

    iget-object v7, v4, Lq5/b;->i:Ld7/x;

    iget-object v8, v4, Lq5/b;->g:Ld7/x;

    const/16 v9, 0xa1

    const/16 v10, 0xa3

    const/4 v11, 0x0

    const/4 v12, 0x2

    const/4 v13, 0x4

    const/4 v14, 0x1

    const/4 v15, 0x0

    if-eq v0, v9, :cond_e7

    if-eq v0, v10, :cond_e7

    const/16 v5, 0xa5

    if-eq v0, v5, :cond_bc

    const/16 v5, 0x41ed

    if-eq v0, v5, :cond_9e

    const/16 v5, 0x4255

    if-eq v0, v5, :cond_91

    const/16 v5, 0x47e2

    if-eq v0, v5, :cond_7f

    const/16 v5, 0x53ab

    if-eq v0, v5, :cond_68

    const/16 v5, 0x63a2

    if-eq v0, v5, :cond_5b

    const/16 v5, 0x7672

    if-ne v0, v5, :cond_48

    invoke-virtual {v4, v0}, Lq5/b;->c(I)V

    iget-object v0, v4, Lq5/b;->u:Lq5/b$b;

    new-array v4, v1, [B

    iput-object v4, v0, Lq5/b$b;->v:[B

    invoke-interface {v3, v4, v15, v1}, Ll5/i;->readFully([BII)V

    return-void

    :cond_48
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected id: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_5b
    invoke-virtual {v4, v0}, Lq5/b;->c(I)V

    iget-object v0, v4, Lq5/b;->u:Lq5/b$b;

    new-array v4, v1, [B

    iput-object v4, v0, Lq5/b$b;->k:[B

    invoke-interface {v3, v4, v15, v1}, Ll5/i;->readFully([BII)V

    return-void

    :cond_68
    iget-object v0, v7, Ld7/x;->a:[B

    invoke-static {v0, v15}, Ljava/util/Arrays;->fill([BB)V

    iget-object v0, v7, Ld7/x;->a:[B

    rsub-int/lit8 v5, v1, 0x4

    invoke-interface {v3, v0, v5, v1}, Ll5/i;->readFully([BII)V

    invoke-virtual {v7, v15}, Ld7/x;->A(I)V

    invoke-virtual {v7}, Ld7/x;->r()J

    move-result-wide v0

    long-to-int v1, v0

    iput v1, v4, Lq5/b;->w:I

    return-void

    :cond_7f
    new-array v5, v1, [B

    invoke-interface {v3, v5, v15, v1}, Ll5/i;->readFully([BII)V

    invoke-virtual {v4, v0}, Lq5/b;->c(I)V

    iget-object v0, v4, Lq5/b;->u:Lq5/b$b;

    new-instance v1, Ll5/w$a;

    invoke-direct {v1, v14, v15, v5, v15}, Ll5/w$a;-><init>(II[BI)V

    iput-object v1, v0, Lq5/b$b;->j:Ll5/w$a;

    return-void

    :cond_91
    invoke-virtual {v4, v0}, Lq5/b;->c(I)V

    iget-object v0, v4, Lq5/b;->u:Lq5/b$b;

    new-array v4, v1, [B

    iput-object v4, v0, Lq5/b$b;->i:[B

    invoke-interface {v3, v4, v15, v1}, Ll5/i;->readFully([BII)V

    return-void

    :cond_9e
    invoke-virtual {v4, v0}, Lq5/b;->c(I)V

    iget-object v0, v4, Lq5/b;->u:Lq5/b$b;

    iget v4, v0, Lq5/b$b;->g:I

    const v5, 0x64767643

    if-eq v4, v5, :cond_b4

    const v5, 0x64766343

    if-ne v4, v5, :cond_b0

    goto :goto_b4

    :cond_b0
    invoke-interface {v3, v1}, Ll5/i;->n(I)V

    return-void

    :cond_b4
    :goto_b4
    new-array v4, v1, [B

    iput-object v4, v0, Lq5/b$b;->N:[B

    invoke-interface {v3, v4, v15, v1}, Ll5/i;->readFully([BII)V

    return-void

    :cond_bc
    iget v0, v4, Lq5/b;->G:I

    if-eq v0, v12, :cond_c2

    goto/16 :goto_2fb

    :cond_c2
    iget v0, v4, Lq5/b;->M:I

    invoke-virtual {v6, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lq5/b$b;

    iget v5, v4, Lq5/b;->P:I

    iget-object v4, v4, Lq5/b;->n:Ld7/x;

    if-ne v5, v13, :cond_e3

    const-string v5, "V_VP9"

    iget-object v0, v0, Lq5/b$b;->b:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e3

    invoke-virtual {v4, v1}, Ld7/x;->x(I)V

    iget-object v0, v4, Ld7/x;->a:[B

    invoke-interface {v3, v0, v15, v1}, Ll5/i;->readFully([BII)V

    return-void

    :cond_e3
    invoke-interface {v3, v1}, Ll5/i;->n(I)V

    return-void

    :cond_e7
    iget v7, v4, Lq5/b;->G:I

    const/16 v9, 0x8

    if-nez v7, :cond_104

    invoke-virtual {v5, v3, v15, v14, v9}, Lq5/d;->b(Ll5/i;ZZI)J

    move-result-wide v10

    long-to-int v11, v10

    iput v11, v4, Lq5/b;->M:I

    iget v5, v5, Lq5/d;->c:I

    iput v5, v4, Lq5/b;->N:I

    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v10, v4, Lq5/b;->I:J

    iput v14, v4, Lq5/b;->G:I

    invoke-virtual {v8, v15}, Ld7/x;->x(I)V

    :cond_104
    iget v5, v4, Lq5/b;->M:I

    invoke-virtual {v6, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lq5/b$b;

    if-nez v5, :cond_118

    iget v0, v4, Lq5/b;->N:I

    sub-int v0, v1, v0

    invoke-interface {v3, v0}, Ll5/i;->n(I)V

    iput v15, v4, Lq5/b;->G:I

    return-void

    :cond_118
    iget-object v6, v5, Lq5/b$b;->X:Ll5/w;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v6, v4, Lq5/b;->G:I

    if-ne v6, v14, :cond_2b4

    const/4 v6, 0x3

    invoke-virtual {v4, v3, v6}, Lq5/b;->h(Ll5/i;I)V

    iget-object v10, v8, Ld7/x;->a:[B

    aget-byte v10, v10, v12

    and-int/lit8 v10, v10, 0x6

    shr-int/2addr v10, v14

    const/16 v11, 0xff

    if-nez v10, :cond_154

    iput v14, v4, Lq5/b;->K:I

    iget-object v10, v4, Lq5/b;->L:[I

    if-nez v10, :cond_139

    new-array v10, v14, [I

    goto :goto_146

    :cond_139
    array-length v13, v10

    if-lt v13, v14, :cond_13d

    goto :goto_146

    :cond_13d
    array-length v10, v10

    mul-int/lit8 v10, v10, 0x2

    invoke-static {v10, v14}, Ljava/lang/Math;->max(II)I

    move-result v10

    new-array v10, v10, [I

    :goto_146
    iput-object v10, v4, Lq5/b;->L:[I

    iget v13, v4, Lq5/b;->N:I

    sub-int/2addr v1, v13

    sub-int/2addr v1, v6

    aput v1, v10, v15

    :goto_14e
    const/16 v17, 0x1

    const/16 v19, 0x0

    goto/16 :goto_268

    :cond_154
    invoke-virtual {v4, v3, v13}, Lq5/b;->h(Ll5/i;I)V

    iget-object v7, v8, Ld7/x;->a:[B

    aget-byte v7, v7, v6

    and-int/2addr v7, v11

    add-int/2addr v7, v14

    iput v7, v4, Lq5/b;->K:I

    const/16 v17, 0x4

    iget-object v13, v4, Lq5/b;->L:[I

    if-nez v13, :cond_168

    new-array v13, v7, [I

    goto :goto_175

    :cond_168
    array-length v9, v13

    if-lt v9, v7, :cond_16c

    goto :goto_175

    :cond_16c
    array-length v9, v13

    mul-int/lit8 v9, v9, 0x2

    invoke-static {v9, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    new-array v13, v7, [I

    :goto_175
    iput-object v13, v4, Lq5/b;->L:[I

    if-ne v10, v12, :cond_185

    iget v6, v4, Lq5/b;->N:I

    sub-int/2addr v1, v6

    add-int/lit8 v1, v1, -0x4

    iget v6, v4, Lq5/b;->K:I

    div-int/2addr v1, v6

    invoke-static {v13, v15, v6, v1}, Ljava/util/Arrays;->fill([IIII)V

    goto :goto_14e

    :cond_185
    if-ne v10, v14, :cond_1b9

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v13, 0x4

    :goto_18a
    iget v9, v4, Lq5/b;->K:I

    sub-int/2addr v9, v14

    if-ge v6, v9, :cond_1af

    iget-object v9, v4, Lq5/b;->L:[I

    aput v15, v9, v6

    :goto_193
    add-int/lit8 v9, v13, 0x1

    invoke-virtual {v4, v3, v9}, Lq5/b;->h(Ll5/i;I)V

    iget-object v10, v8, Ld7/x;->a:[B

    aget-byte v10, v10, v13

    and-int/2addr v10, v11

    iget-object v13, v4, Lq5/b;->L:[I

    aget v16, v13, v6

    add-int v16, v16, v10

    aput v16, v13, v6

    if-eq v10, v11, :cond_1ad

    add-int v7, v7, v16

    add-int/lit8 v6, v6, 0x1

    move v13, v9

    goto :goto_18a

    :cond_1ad
    move v13, v9

    goto :goto_193

    :cond_1af
    iget-object v6, v4, Lq5/b;->L:[I

    iget v10, v4, Lq5/b;->N:I

    sub-int/2addr v1, v10

    sub-int/2addr v1, v13

    sub-int/2addr v1, v7

    aput v1, v6, v9

    goto :goto_14e

    :cond_1b9
    if-ne v10, v6, :cond_2a0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v13, 0x4

    :goto_1be
    iget v9, v4, Lq5/b;->K:I

    sub-int/2addr v9, v14

    if-ge v6, v9, :cond_25b

    iget-object v9, v4, Lq5/b;->L:[I

    aput v15, v9, v6

    add-int/lit8 v9, v13, 0x1

    invoke-virtual {v4, v3, v9}, Lq5/b;->h(Ll5/i;I)V

    iget-object v10, v8, Ld7/x;->a:[B

    aget-byte v10, v10, v13

    if-eqz v10, :cond_253

    const/4 v10, 0x0

    const/16 v17, 0x1

    :goto_1d5
    const/16 v14, 0x8

    if-ge v10, v14, :cond_220

    rsub-int/lit8 v14, v10, 0x7

    shl-int v14, v17, v14

    const/16 v19, 0x0

    iget-object v15, v8, Ld7/x;->a:[B

    aget-byte v15, v15, v13

    and-int/2addr v15, v14

    if-eqz v15, :cond_219

    add-int v15, v9, v10

    invoke-virtual {v4, v3, v15}, Lq5/b;->h(Ll5/i;I)V

    iget-object v12, v8, Ld7/x;->a:[B

    aget-byte v12, v12, v13

    and-int/2addr v12, v11

    not-int v13, v14

    and-int/2addr v12, v13

    int-to-long v12, v12

    :goto_1f3
    if-ge v9, v15, :cond_20b

    const/16 v18, 0x8

    shl-long v12, v12, v18

    iget-object v14, v8, Ld7/x;->a:[B

    add-int/lit8 v20, v9, 0x1

    aget-byte v9, v14, v9

    and-int/2addr v9, v11

    move-wide/from16 v21, v12

    int-to-long v11, v9

    or-long v11, v21, v11

    move-wide v12, v11

    move/from16 v9, v20

    const/16 v11, 0xff

    goto :goto_1f3

    :cond_20b
    if-lez v6, :cond_225

    mul-int/lit8 v10, v10, 0x7

    add-int/lit8 v10, v10, 0x6

    const-wide/16 v20, 0x1

    shl-long v9, v20, v10

    sub-long v9, v9, v20

    sub-long/2addr v12, v9

    goto :goto_225

    :cond_219
    add-int/lit8 v10, v10, 0x1

    const/16 v11, 0xff

    const/4 v12, 0x2

    const/4 v15, 0x0

    goto :goto_1d5

    :cond_220
    const/16 v19, 0x0

    const-wide/16 v12, 0x0

    move v15, v9

    :cond_225
    :goto_225
    const-wide/32 v9, -0x80000000

    cmp-long v11, v12, v9

    if-ltz v11, :cond_24b

    const-wide/32 v9, 0x7fffffff

    cmp-long v11, v12, v9

    if-gtz v11, :cond_24b

    long-to-int v9, v12

    iget-object v10, v4, Lq5/b;->L:[I

    if-nez v6, :cond_239

    goto :goto_23e

    :cond_239
    add-int/lit8 v11, v6, -0x1

    aget v11, v10, v11

    add-int/2addr v9, v11

    :goto_23e
    aput v9, v10, v6

    add-int/2addr v7, v9

    add-int/lit8 v6, v6, 0x1

    move v13, v15

    const/16 v11, 0xff

    const/4 v12, 0x2

    const/4 v14, 0x1

    const/4 v15, 0x0

    goto/16 :goto_1be

    :cond_24b
    const-string v0, "EBML lacing sample size out of range."

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_253
    const/4 v1, 0x0

    const-string v0, "No valid varint length mask found"

    invoke-static {v1, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_25b
    const/16 v17, 0x1

    const/16 v19, 0x0

    iget-object v6, v4, Lq5/b;->L:[I

    iget v10, v4, Lq5/b;->N:I

    sub-int/2addr v1, v10

    sub-int/2addr v1, v13

    sub-int/2addr v1, v7

    aput v1, v6, v9

    :goto_268
    iget-object v1, v8, Ld7/x;->a:[B

    aget-byte v6, v1, v19

    const/16 v18, 0x8

    shl-int/lit8 v6, v6, 0x8

    aget-byte v1, v1, v17

    const/16 v14, 0xff

    and-int/2addr v1, v14

    or-int/2addr v1, v6

    iget-wide v6, v4, Lq5/b;->B:J

    int-to-long v9, v1

    invoke-virtual {v4, v9, v10}, Lq5/b;->k(J)J

    move-result-wide v9

    add-long/2addr v9, v6

    iput-wide v9, v4, Lq5/b;->H:J

    iget v1, v5, Lq5/b$b;->d:I

    const/4 v6, 0x2

    if-eq v1, v6, :cond_295

    const/16 v7, 0xa3

    if-ne v0, v7, :cond_293

    iget-object v1, v8, Ld7/x;->a:[B

    aget-byte v1, v1, v6

    const/16 v8, 0x80

    and-int/2addr v1, v8

    if-ne v1, v8, :cond_293

    goto :goto_295

    :cond_293
    const/4 v1, 0x0

    goto :goto_296

    :cond_295
    :goto_295
    const/4 v1, 0x1

    :goto_296
    iput v1, v4, Lq5/b;->O:I

    iput v6, v4, Lq5/b;->G:I

    const/4 v1, 0x0

    iput v1, v4, Lq5/b;->J:I

    :goto_29d
    const/16 v7, 0xa3

    goto :goto_2b7

    :cond_2a0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected lacing value: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_2b4
    const/16 v17, 0x1

    goto :goto_29d

    :goto_2b7
    if-ne v0, v7, :cond_2e4

    :goto_2b9
    iget v0, v4, Lq5/b;->J:I

    iget v1, v4, Lq5/b;->K:I

    if-ge v0, v1, :cond_2e0

    iget-object v1, v4, Lq5/b;->L:[I

    aget v0, v1, v0

    invoke-virtual {v4, v3, v5, v0}, Lq5/b;->l(Ll5/i;Lq5/b$b;I)I

    move-result v9

    iget-wide v0, v4, Lq5/b;->H:J

    iget v6, v4, Lq5/b;->J:I

    iget v7, v5, Lq5/b$b;->e:I

    mul-int v6, v6, v7

    div-int/lit16 v6, v6, 0x3e8

    int-to-long v6, v6

    add-long/2addr v6, v0

    iget v8, v4, Lq5/b;->O:I

    const/4 v10, 0x0

    invoke-virtual/range {v4 .. v10}, Lq5/b;->d(Lq5/b$b;JIII)V

    iget v0, v4, Lq5/b;->J:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v4, Lq5/b;->J:I

    goto :goto_2b9

    :cond_2e0
    const/4 v1, 0x0

    iput v1, v4, Lq5/b;->G:I

    return-void

    :cond_2e4
    :goto_2e4
    iget v0, v4, Lq5/b;->J:I

    iget v1, v4, Lq5/b;->K:I

    if-ge v0, v1, :cond_2fb

    iget-object v1, v4, Lq5/b;->L:[I

    aget v6, v1, v0

    invoke-virtual {v4, v3, v5, v6}, Lq5/b;->l(Ll5/i;Lq5/b$b;I)I

    move-result v6

    aput v6, v1, v0

    iget v0, v4, Lq5/b;->J:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v4, Lq5/b;->J:I

    goto :goto_2e4

    :cond_2fb
    :goto_2fb
    return-void
.end method

.method public final b(IJ)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    const/16 v0, 0x5031

    const/4 v1, 0x0

    const-string v2, " not supported"

    if-eq p1, v0, :cond_23c

    const/16 v0, 0x5032

    const-wide/16 v3, 0x1

    if-eq p1, v0, :cond_221

    iget-object v0, p0, Lq5/b$a;->a:Lq5/b;

    const/4 v5, 0x0

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v8, 0x1

    sparse-switch p1, :sswitch_data_25a

    const/4 v1, -0x1

    packed-switch p1, :pswitch_data_2d8

    goto/16 :goto_242

    :pswitch_1c
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    long-to-int p3, p2

    iput p3, p1, Lq5/b$b;->C:I

    return-void

    :pswitch_25
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    long-to-int p3, p2

    iput p3, p1, Lq5/b$b;->B:I

    return-void

    :pswitch_2e
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    iput-boolean v8, p1, Lq5/b$b;->x:Z

    long-to-int p1, p2

    invoke-static {p1}, Lcom/google/android/exoplayer2/video/ColorInfo;->a(I)I

    move-result p1

    if-eq p1, v1, :cond_242

    iget-object p2, v0, Lq5/b;->u:Lq5/b$b;

    iput p1, p2, Lq5/b$b;->y:I

    return-void

    :pswitch_41
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    long-to-int p1, p2

    if-eq p1, v8, :cond_5a

    const/16 p2, 0x10

    const/4 p3, 0x6

    if-eq p1, p2, :cond_59

    const/16 p2, 0x12

    const/4 v2, 0x7

    if-eq p1, p2, :cond_57

    if-eq p1, p3, :cond_5a

    if-eq p1, v2, :cond_5a

    const/4 v6, -0x1

    goto :goto_5a

    :cond_57
    const/4 v6, 0x7

    goto :goto_5a

    :cond_59
    const/4 v6, 0x6

    :cond_5a
    :goto_5a
    if-eq v6, v1, :cond_242

    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    iput v6, p1, Lq5/b$b;->z:I

    return-void

    :pswitch_61
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    long-to-int p1, p2

    if-eq p1, v8, :cond_70

    if-eq p1, v7, :cond_6b

    goto/16 :goto_242

    :cond_6b
    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    iput v8, p1, Lq5/b$b;->A:I

    return-void

    :cond_70
    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    iput v7, p1, Lq5/b$b;->A:I

    return-void

    :sswitch_75
    iput-wide p2, v0, Lq5/b;->r:J

    return-void

    :sswitch_78
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    long-to-int p3, p2

    iput p3, p1, Lq5/b$b;->e:I

    return-void

    :sswitch_81
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    long-to-int p1, p2

    if-eqz p1, :cond_9e

    if-eq p1, v8, :cond_99

    if-eq p1, v7, :cond_94

    if-eq p1, v6, :cond_8f

    goto/16 :goto_242

    :cond_8f
    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    iput v6, p1, Lq5/b$b;->r:I

    return-void

    :cond_94
    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    iput v7, p1, Lq5/b$b;->r:I

    return-void

    :cond_99
    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    iput v8, p1, Lq5/b$b;->r:I

    return-void

    :cond_9e
    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    iput v5, p1, Lq5/b$b;->r:I

    return-void

    :sswitch_a3
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    long-to-int p3, p2

    iput p3, p1, Lq5/b$b;->P:I

    return-void

    :sswitch_ac
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    iput-wide p2, p1, Lq5/b$b;->S:J

    return-void

    :sswitch_b4
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    iput-wide p2, p1, Lq5/b$b;->R:J

    return-void

    :sswitch_bc
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    long-to-int p3, p2

    iput p3, p1, Lq5/b$b;->f:I

    return-void

    :sswitch_c5
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    cmp-long v0, p2, v3

    if-nez v0, :cond_cf

    const/4 v5, 0x1

    :cond_cf
    iput-boolean v5, p1, Lq5/b$b;->U:Z

    return-void

    :sswitch_d2
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    long-to-int p3, p2

    iput p3, p1, Lq5/b$b;->p:I

    return-void

    :sswitch_db
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    long-to-int p3, p2

    iput p3, p1, Lq5/b$b;->q:I

    return-void

    :sswitch_e4
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    long-to-int p3, p2

    iput p3, p1, Lq5/b$b;->o:I

    return-void

    :sswitch_ed
    long-to-int p3, p2

    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    if-eqz p3, :cond_10c

    if-eq p3, v8, :cond_107

    if-eq p3, v6, :cond_102

    const/16 p1, 0xf

    if-eq p3, p1, :cond_fd

    goto/16 :goto_242

    :cond_fd
    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    iput v6, p1, Lq5/b$b;->w:I

    return-void

    :cond_102
    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    iput v8, p1, Lq5/b$b;->w:I

    return-void

    :cond_107
    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    iput v7, p1, Lq5/b$b;->w:I

    return-void

    :cond_10c
    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    iput v5, p1, Lq5/b$b;->w:I

    return-void

    :sswitch_111
    iget-wide v1, v0, Lq5/b;->q:J

    add-long/2addr p2, v1

    iput-wide p2, v0, Lq5/b;->x:J

    return-void

    :sswitch_117
    cmp-long p1, p2, v3

    if-nez p1, :cond_11d

    goto/16 :goto_242

    :cond_11d
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "AESSettingsCipherMode "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    :sswitch_133
    const-wide/16 v3, 0x5

    cmp-long p1, p2, v3

    if-nez p1, :cond_13b

    goto/16 :goto_242

    :cond_13b
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "ContentEncAlgo "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    :sswitch_151
    cmp-long p1, p2, v3

    if-nez p1, :cond_157

    goto/16 :goto_242

    :cond_157
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "EBMLReadVersion "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    :sswitch_16d
    cmp-long p1, p2, v3

    if-ltz p1, :cond_179

    const-wide/16 v3, 0x2

    cmp-long p1, p2, v3

    if-gtz p1, :cond_179

    goto/16 :goto_242

    :cond_179
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "DocTypeReadVersion "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    :sswitch_18f
    const-wide/16 v3, 0x3

    cmp-long p1, p2, v3

    if-nez p1, :cond_197

    goto/16 :goto_242

    :cond_197
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "ContentCompAlgo "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    :sswitch_1ad
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    long-to-int p3, p2

    iput p3, p1, Lq5/b$b;->g:I

    return-void

    :sswitch_1b6
    iput-boolean v8, v0, Lq5/b;->Q:Z

    return-void

    :sswitch_1b9
    iget-boolean v1, v0, Lq5/b;->E:Z

    if-nez v1, :cond_242

    invoke-virtual {v0, p1}, Lq5/b;->a(I)V

    iget-object p1, v0, Lq5/b;->D:Ld7/q;

    invoke-virtual {p1, p2, p3}, Ld7/q;->a(J)V

    iput-boolean v8, v0, Lq5/b;->E:Z

    return-void

    :sswitch_1c8
    long-to-int p1, p2

    iput p1, v0, Lq5/b;->P:I

    return-void

    :sswitch_1cc
    invoke-virtual {v0, p2, p3}, Lq5/b;->k(J)J

    move-result-wide p1

    iput-wide p1, v0, Lq5/b;->B:J

    return-void

    :sswitch_1d3
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    long-to-int p3, p2

    iput p3, p1, Lq5/b$b;->c:I

    return-void

    :sswitch_1dc
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    long-to-int p3, p2

    iput p3, p1, Lq5/b$b;->n:I

    return-void

    :sswitch_1e5
    invoke-virtual {v0, p1}, Lq5/b;->a(I)V

    iget-object p1, v0, Lq5/b;->C:Ld7/q;

    invoke-virtual {v0, p2, p3}, Lq5/b;->k(J)J

    move-result-wide p2

    invoke-virtual {p1, p2, p3}, Ld7/q;->a(J)V

    return-void

    :sswitch_1f2
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    long-to-int p3, p2

    iput p3, p1, Lq5/b$b;->m:I

    return-void

    :sswitch_1fb
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    long-to-int p3, p2

    iput p3, p1, Lq5/b$b;->O:I

    return-void

    :sswitch_204
    invoke-virtual {v0, p2, p3}, Lq5/b;->k(J)J

    move-result-wide p1

    iput-wide p1, v0, Lq5/b;->I:J

    return-void

    :sswitch_20b
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    cmp-long v0, p2, v3

    if-nez v0, :cond_215

    const/4 v5, 0x1

    :cond_215
    iput-boolean v5, p1, Lq5/b$b;->V:Z

    return-void

    :sswitch_218
    invoke-virtual {v0, p1}, Lq5/b;->c(I)V

    iget-object p1, v0, Lq5/b;->u:Lq5/b$b;

    long-to-int p3, p2

    iput p3, p1, Lq5/b$b;->d:I

    return-void

    :cond_221
    cmp-long p1, p2, v3

    if-nez p1, :cond_226

    goto :goto_242

    :cond_226
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "ContentEncodingScope "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    :cond_23c
    const-wide/16 v3, 0x0

    cmp-long p1, p2, v3

    if-nez p1, :cond_243

    :cond_242
    :goto_242
    return-void

    :cond_243
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "ContentEncodingOrder "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    nop

    :sswitch_data_25a
    .sparse-switch
        0x83 -> :sswitch_218
        0x88 -> :sswitch_20b
        0x9b -> :sswitch_204
        0x9f -> :sswitch_1fb
        0xb0 -> :sswitch_1f2
        0xb3 -> :sswitch_1e5
        0xba -> :sswitch_1dc
        0xd7 -> :sswitch_1d3
        0xe7 -> :sswitch_1cc
        0xee -> :sswitch_1c8
        0xf1 -> :sswitch_1b9
        0xfb -> :sswitch_1b6
        0x41e7 -> :sswitch_1ad
        0x4254 -> :sswitch_18f
        0x4285 -> :sswitch_16d
        0x42f7 -> :sswitch_151
        0x47e1 -> :sswitch_133
        0x47e8 -> :sswitch_117
        0x53ac -> :sswitch_111
        0x53b8 -> :sswitch_ed
        0x54b0 -> :sswitch_e4
        0x54b2 -> :sswitch_db
        0x54ba -> :sswitch_d2
        0x55aa -> :sswitch_c5
        0x55ee -> :sswitch_bc
        0x56aa -> :sswitch_b4
        0x56bb -> :sswitch_ac
        0x6264 -> :sswitch_a3
        0x7671 -> :sswitch_81
        0x23e383 -> :sswitch_78
        0x2ad7b1 -> :sswitch_75
    .end sparse-switch

    :pswitch_data_2d8
    .packed-switch 0x55b9
        :pswitch_61
        :pswitch_41
        :pswitch_2e
        :pswitch_25
        :pswitch_1c
    .end packed-switch
.end method

###### Class q5.b.C0309b (q5.b$b)
.class public final Lq5/b$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public A:I

.field public B:I

.field public C:I

.field public D:F

.field public E:F

.field public F:F

.field public G:F

.field public H:F

.field public I:F

.field public J:F

.field public K:F

.field public L:F

.field public M:F

.field public N:[B

.field public O:I

.field public P:I

.field public Q:I

.field public R:J

.field public S:J

.field public T:Lq5/b$c;

.field public U:Z

.field public V:Z

.field public W:Ljava/lang/String;

.field public X:Ll5/w;

.field public Y:I

.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:Z

.field public i:[B

.field public j:Ll5/w$a;

.field public k:[B

.field public l:Lcom/google/android/exoplayer2/drm/DrmInitData;

.field public m:I

.field public n:I

.field public o:I

.field public p:I

.field public q:I

.field public r:I

.field public s:F

.field public t:F

.field public u:F

.field public v:[B

.field public w:I

.field public x:Z

.field public y:I

.field public z:I


# direct methods
.method public constructor <init>()V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lq5/b$b;->m:I

    iput v0, p0, Lq5/b$b;->n:I

    iput v0, p0, Lq5/b$b;->o:I

    iput v0, p0, Lq5/b$b;->p:I

    const/4 v1, 0x0

    iput v1, p0, Lq5/b$b;->q:I

    iput v0, p0, Lq5/b$b;->r:I

    const/4 v2, 0x0

    iput v2, p0, Lq5/b$b;->s:F

    iput v2, p0, Lq5/b$b;->t:F

    iput v2, p0, Lq5/b$b;->u:F

    const/4 v2, 0x0

    iput-object v2, p0, Lq5/b$b;->v:[B

    iput v0, p0, Lq5/b$b;->w:I

    iput-boolean v1, p0, Lq5/b$b;->x:Z

    iput v0, p0, Lq5/b$b;->y:I

    iput v0, p0, Lq5/b$b;->z:I

    iput v0, p0, Lq5/b$b;->A:I

    const/16 v1, 0x3e8

    iput v1, p0, Lq5/b$b;->B:I

    const/16 v1, 0xc8

    iput v1, p0, Lq5/b$b;->C:I

    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Lq5/b$b;->D:F

    iput v1, p0, Lq5/b$b;->E:F

    iput v1, p0, Lq5/b$b;->F:F

    iput v1, p0, Lq5/b$b;->G:F

    iput v1, p0, Lq5/b$b;->H:F

    iput v1, p0, Lq5/b$b;->I:F

    iput v1, p0, Lq5/b$b;->J:F

    iput v1, p0, Lq5/b$b;->K:F

    iput v1, p0, Lq5/b$b;->L:F

    iput v1, p0, Lq5/b$b;->M:F

    const/4 v1, 0x1

    iput v1, p0, Lq5/b$b;->O:I

    iput v0, p0, Lq5/b$b;->P:I

    const/16 v0, 0x1f40

    iput v0, p0, Lq5/b$b;->Q:I

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lq5/b$b;->R:J

    iput-wide v2, p0, Lq5/b$b;->S:J

    iput-boolean v1, p0, Lq5/b$b;->V:Z

    const-string v0, "eng"

    iput-object v0, p0, Lq5/b$b;->W:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "codecPrivate"
        }
    .end annotation

    iget-object v0, p0, Lq5/b$b;->k:[B

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Missing CodecPrivate for codec "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1
.end method

###### Class q5.b.c (q5.b$c)
.class public final Lq5/b$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:[B

.field public b:Z

.field public c:I

.field public d:J

.field public e:I

.field public f:I

.field public g:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xa

    new-array v0, v0, [B

    iput-object v0, p0, Lq5/b$c;->a:[B

    return-void
.end method
