###### Class w5.a (w5.a)
.class public final Lw5/a;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/h;


# instance fields
.field public a:Ll5/j;

.field public b:Ll5/w;

.field public c:Lw5/a$b;

.field public d:I

.field public e:J


# virtual methods
.method public final b(JJ)V
    .registers 5

    iget-object p1, p0, Lw5/a;->c:Lw5/a$b;

    if-eqz p1, :cond_7

    invoke-interface {p1, p3, p4}, Lw5/a$b;->c(J)V

    :cond_7
    return-void
.end method

.method public final e(Ll5/j;)V
    .registers 4

    iput-object p1, p0, Lw5/a;->a:Ll5/j;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Ll5/j;->b(II)Ll5/w;

    move-result-object v0

    iput-object v0, p0, Lw5/a;->b:Ll5/w;

    invoke-interface {p1}, Ll5/j;->e()V

    return-void
.end method

.method public final f(Ll5/i;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lw5/c;->a(Ll5/i;)Lw5/b;

    move-result-object p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public final i(Ll5/i;Ll5/t;)I
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p2, p0, Lw5/a;->b:Ll5/w;

    invoke-static {p2}, Ld7/a;->e(Ljava/lang/Object;)V

    sget p2, Ld7/j0;->a:I

    iget-object p2, p0, Lw5/a;->c:Lw5/a$b;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p2, :cond_8e

    invoke-static {p1}, Lw5/c;->a(Ll5/i;)Lw5/b;

    move-result-object v5

    if-eqz v5, :cond_86

    iget p2, v5, Lw5/b;->a:I

    const/16 v2, 0x11

    if-ne p2, v2, :cond_25

    new-instance p2, Lw5/a$a;

    iget-object v2, p0, Lw5/a;->a:Ll5/j;

    iget-object v3, p0, Lw5/a;->b:Ll5/w;

    invoke-direct {p2, v2, v3, v5}, Lw5/a$a;-><init>(Ll5/j;Ll5/w;Lw5/b;)V

    iput-object p2, p0, Lw5/a;->c:Lw5/a$b;

    goto :goto_8e

    :cond_25
    const/4 v2, 0x6

    if-ne p2, v2, :cond_37

    new-instance v2, Lw5/a$c;

    iget-object v3, p0, Lw5/a;->a:Ll5/j;

    iget-object v4, p0, Lw5/a;->b:Ll5/w;

    const-string v6, "audio/g711-alaw"

    const/4 v7, -0x1

    invoke-direct/range {v2 .. v7}, Lw5/a$c;-><init>(Ll5/j;Ll5/w;Lw5/b;Ljava/lang/String;I)V

    iput-object v2, p0, Lw5/a;->c:Lw5/a$b;

    goto :goto_8e

    :cond_37
    const/4 v2, 0x7

    if-ne p2, v2, :cond_49

    new-instance v2, Lw5/a$c;

    iget-object v3, p0, Lw5/a;->a:Ll5/j;

    iget-object v4, p0, Lw5/a;->b:Ll5/w;

    const-string v6, "audio/g711-mlaw"

    const/4 v7, -0x1

    invoke-direct/range {v2 .. v7}, Lw5/a$c;-><init>(Ll5/j;Ll5/w;Lw5/b;Ljava/lang/String;I)V

    iput-object v2, p0, Lw5/a;->c:Lw5/a$b;

    goto :goto_8e

    :cond_49
    iget v2, v5, Lw5/b;->e:I

    if-eq p2, v0, :cond_5e

    const/4 v3, 0x3

    if-eq p2, v3, :cond_57

    const v3, 0xfffe

    if-eq p2, v3, :cond_5e

    :cond_55
    const/4 v7, 0x0

    goto :goto_63

    :cond_57
    const/16 v3, 0x20

    if-ne v2, v3, :cond_55

    const/4 v2, 0x4

    const/4 v7, 0x4

    goto :goto_63

    :cond_5e
    invoke-static {v2}, Ld7/j0;->v(I)I

    move-result v2

    move v7, v2

    :goto_63
    if-eqz v7, :cond_73

    new-instance v2, Lw5/a$c;

    iget-object v3, p0, Lw5/a;->a:Ll5/j;

    iget-object v4, p0, Lw5/a;->b:Ll5/w;

    const-string v6, "audio/raw"

    invoke-direct/range {v2 .. v7}, Lw5/a$c;-><init>(Ll5/j;Ll5/w;Lw5/b;Ljava/lang/String;I)V

    iput-object v2, p0, Lw5/a;->c:Lw5/a$b;

    goto :goto_8e

    :cond_73
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unsupported WAV format type: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lc5/c1;->c(Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    :cond_86
    const-string p1, "Unsupported or unrecognized wav header."

    const/4 p2, 0x0

    invoke-static {p2, p1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    :cond_8e
    :goto_8e
    iget p2, p0, Lw5/a;->d:I

    const-wide/16 v2, -0x1

    const/4 v4, -0x1

    if-ne p2, v4, :cond_139

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Ll5/i;->d()V

    new-instance p2, Ld7/x;

    const/16 v5, 0x8

    invoke-direct {p2, v5}, Ld7/x;-><init>(I)V

    invoke-static {p1, p2}, Lw5/c$a;->a(Ll5/i;Ld7/x;)Lw5/c$a;

    move-result-object v6

    :goto_a6
    iget-wide v7, v6, Lw5/c$a;->b:J

    iget v6, v6, Lw5/c$a;->a:I

    const v9, 0x64617461

    const-string v10, "WavHeaderReader"

    if-eq v6, v9, :cond_ea

    const v9, 0x52494646

    if-eq v6, v9, :cond_c0

    const v11, 0x666d7420

    if-eq v6, v11, :cond_c0

    const-string v11, "Ignoring unknown WAV chunk: "

    invoke-static {v6, v11, v10}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    :cond_c0
    const-wide/16 v10, 0x8

    add-long/2addr v7, v10

    if-ne v6, v9, :cond_c7

    const-wide/16 v7, 0xc

    :cond_c7
    const-wide/32 v9, 0x7fffffff

    cmp-long v11, v7, v9

    if-gtz v11, :cond_d7

    long-to-int v6, v7

    invoke-interface {p1, v6}, Ll5/i;->n(I)V

    invoke-static {p1, p2}, Lw5/c$a;->a(Ll5/i;Ld7/x;)Lw5/c$a;

    move-result-object v6

    goto :goto_a6

    :cond_d7
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Chunk is too large (~2GB+) to skip; id: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lc5/c1;->c(Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    :cond_ea
    invoke-interface {p1, v5}, Ll5/i;->n(I)V

    invoke-interface {p1}, Ll5/i;->getPosition()J

    move-result-wide v5

    add-long/2addr v7, v5

    invoke-interface {p1}, Ll5/i;->getLength()J

    move-result-wide v11

    cmp-long p2, v11, v2

    if-eqz p2, :cond_111

    cmp-long p2, v7, v11

    if-lez p2, :cond_111

    const-string p2, "Data exceeds input length: "

    const-string v9, ", "

    invoke-static {p2, v7, v8, v9}, Lcom/applovin/impl/mediation/ads/d;->d(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v10, p2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    move-wide v7, v11

    :cond_111
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {p2, v5}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p2

    iget-object v5, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->intValue()I

    move-result v5

    iput v5, p0, Lw5/a;->d:I

    iget-object p2, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    iput-wide v5, p0, Lw5/a;->e:J

    iget-object p2, p0, Lw5/a;->c:Lw5/a$b;

    iget v7, p0, Lw5/a;->d:I

    invoke-interface {p2, v7, v5, v6}, Lw5/a$b;->b(IJ)V

    goto :goto_148

    :cond_139
    invoke-interface {p1}, Ll5/i;->getPosition()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long p2, v5, v7

    if-nez p2, :cond_148

    iget p2, p0, Lw5/a;->d:I

    invoke-interface {p1, p2}, Ll5/i;->n(I)V

    :cond_148
    :goto_148
    iget-wide v5, p0, Lw5/a;->e:J

    cmp-long p2, v5, v2

    if-eqz p2, :cond_14f

    goto :goto_150

    :cond_14f
    const/4 v0, 0x0

    :goto_150
    invoke-static {v0}, Ld7/a;->d(Z)V

    iget-wide v2, p0, Lw5/a;->e:J

    invoke-interface {p1}, Ll5/i;->getPosition()J

    move-result-wide v5

    sub-long/2addr v2, v5

    iget-object p2, p0, Lw5/a;->c:Lw5/a$b;

    invoke-interface {p2, p1, v2, v3}, Lw5/a$b;->a(Ll5/i;J)Z

    move-result p1

    if-eqz p1, :cond_163

    return v4

    :cond_163
    return v1
.end method

.method public final release()V
    .registers 1

    return-void
.end method

###### Class w5.a.C0381a (w5.a$a)
.class public final Lw5/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lw5/a$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field public static final m:[I

.field public static final n:[I


# instance fields
.field public final a:Ll5/j;

.field public final b:Ll5/w;

.field public final c:Lw5/b;

.field public final d:I

.field public final e:[B

.field public final f:Ld7/x;

.field public final g:I

.field public final h:Lcom/google/android/exoplayer2/Format;

.field public i:I

.field public j:J

.field public k:I

.field public l:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x10

    new-array v0, v0, [I

    fill-array-data v0, :array_14

    sput-object v0, Lw5/a$a;->m:[I

    const/16 v0, 0x59

    new-array v0, v0, [I

    fill-array-data v0, :array_38

    sput-object v0, Lw5/a$a;->n:[I

    return-void

    nop

    :array_14
    .array-data 4
        -0x1
        -0x1
        -0x1
        -0x1
        0x2
        0x4
        0x6
        0x8
        -0x1
        -0x1
        -0x1
        -0x1
        0x2
        0x4
        0x6
        0x8
    .end array-data

    :array_38
    .array-data 4
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0x10
        0x11
        0x13
        0x15
        0x17
        0x19
        0x1c
        0x1f
        0x22
        0x25
        0x29
        0x2d
        0x32
        0x37
        0x3c
        0x42
        0x49
        0x50
        0x58
        0x61
        0x6b
        0x76
        0x82
        0x8f
        0x9d
        0xad
        0xbe
        0xd1
        0xe6
        0xfd
        0x117
        0x133
        0x151
        0x173
        0x198
        0x1c1
        0x1ee
        0x220
        0x256
        0x292
        0x2d4
        0x31c
        0x36c
        0x3c3
        0x424
        0x48e
        0x502
        0x583
        0x610
        0x6ab
        0x756
        0x812
        0x8e0
        0x9c3
        0xabd
        0xbd0
        0xcff
        0xe4c
        0xfba
        0x114c
        0x1307
        0x14ee
        0x1706
        0x1954
        0x1bdc
        0x1ea5
        0x21b6
        0x2515
        0x28ca
        0x2cdf
        0x315b
        0x364b
        0x3bb9
        0x41b2
        0x4844
        0x4f7e
        0x5771
        0x602f
        0x69ce
        0x7462
        0x7fff
    .end array-data
.end method

.method public constructor <init>(Ll5/j;Ll5/w;Lw5/b;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lw5/a$a;->a:Ll5/j;

    iput-object p2, p0, Lw5/a$a;->b:Ll5/w;

    iput-object p3, p0, Lw5/a$a;->c:Lw5/b;

    iget p1, p3, Lw5/b;->c:I

    div-int/lit8 p2, p1, 0xa

    const/4 v0, 0x1

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lw5/a$a;->g:I

    iget-object v1, p3, Lw5/b;->f:[B

    array-length v2, v1

    const/4 v2, 0x0

    aget-byte v2, v1, v2

    aget-byte v2, v1, v0

    const/4 v2, 0x2

    aget-byte v3, v1, v2

    and-int/lit16 v3, v3, 0xff

    const/4 v4, 0x3

    aget-byte v1, v1, v4

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v1, v3

    iput v1, p0, Lw5/a$a;->d:I

    iget v3, p3, Lw5/b;->b:I

    iget v4, p3, Lw5/b;->d:I

    mul-int/lit8 v5, v3, 0x4

    sub-int v5, v4, v5

    mul-int/lit8 v5, v5, 0x8

    iget p3, p3, Lw5/b;->e:I

    mul-int p3, p3, v3

    div-int/2addr v5, p3

    add-int/2addr v5, v0

    if-ne v1, v5, :cond_7a

    invoke-static {p2, v1}, Ld7/j0;->g(II)I

    move-result p3

    mul-int v0, p3, v4

    new-array v0, v0, [B

    iput-object v0, p0, Lw5/a$a;->e:[B

    new-instance v0, Ld7/x;

    mul-int/lit8 v5, v1, 0x2

    mul-int v5, v5, v3

    mul-int v5, v5, p3

    invoke-direct {v0, v5}, Ld7/x;-><init>(I)V

    iput-object v0, p0, Lw5/a$a;->f:Ld7/x;

    mul-int v4, v4, p1

    mul-int/lit8 v4, v4, 0x8

    div-int/2addr v4, v1

    new-instance p3, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {p3}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    const-string v0, "audio/raw"

    iput-object v0, p3, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput v4, p3, Lcom/google/android/exoplayer2/Format$b;->f:I

    iput v4, p3, Lcom/google/android/exoplayer2/Format$b;->g:I

    mul-int/lit8 p2, p2, 0x2

    mul-int p2, p2, v3

    iput p2, p3, Lcom/google/android/exoplayer2/Format$b;->l:I

    iput v3, p3, Lcom/google/android/exoplayer2/Format$b;->x:I

    iput p1, p3, Lcom/google/android/exoplayer2/Format$b;->y:I

    iput v2, p3, Lcom/google/android/exoplayer2/Format$b;->z:I

    new-instance p1, Lcom/google/android/exoplayer2/Format;

    invoke-direct {p1, p3}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    iput-object p1, p0, Lw5/a$a;->h:Lcom/google/android/exoplayer2/Format;

    return-void

    :cond_7a
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Expected frames per block: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "; got: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1
.end method


# virtual methods
.method public final a(Ll5/i;J)Z
    .registers 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-wide/from16 v1, p2

    iget v3, v0, Lw5/a$a;->k:I

    iget-object v4, v0, Lw5/a$a;->c:Lw5/b;

    iget v5, v4, Lw5/b;->b:I

    mul-int/lit8 v5, v5, 0x2

    div-int/2addr v3, v5

    iget v5, v0, Lw5/a$a;->g:I

    sub-int v3, v5, v3

    iget v6, v0, Lw5/a$a;->d:I

    invoke-static {v3, v6}, Ld7/j0;->g(II)I

    move-result v3

    iget v7, v4, Lw5/b;->d:I

    mul-int v3, v3, v7

    const-wide/16 v8, 0x0

    cmp-long v12, v1, v8

    if-nez v12, :cond_23

    :goto_21
    const/4 v8, 0x1

    goto :goto_24

    :cond_23
    const/4 v8, 0x0

    :goto_24
    iget-object v9, v0, Lw5/a$a;->e:[B

    if-nez v8, :cond_46

    iget v12, v0, Lw5/a$a;->i:I

    if-ge v12, v3, :cond_46

    sub-int v12, v3, v12

    int-to-long v12, v12

    invoke-static {v12, v13, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    long-to-int v13, v12

    iget v12, v0, Lw5/a$a;->i:I

    move-object/from16 v14, p1

    invoke-interface {v14, v9, v12, v13}, Lc7/g;->read([BII)I

    move-result v9

    const/4 v12, -0x1

    if-ne v9, v12, :cond_40

    goto :goto_21

    :cond_40
    iget v12, v0, Lw5/a$a;->i:I

    add-int/2addr v12, v9

    iput v12, v0, Lw5/a$a;->i:I

    goto :goto_24

    :cond_46
    iget v1, v0, Lw5/a$a;->i:I

    div-int/2addr v1, v7

    if-lez v1, :cond_13b

    const/4 v2, 0x0

    :goto_4c
    iget-object v3, v0, Lw5/a$a;->f:Ld7/x;

    if-ge v2, v1, :cond_10d

    const/4 v12, 0x0

    :goto_51
    iget v13, v4, Lw5/b;->b:I

    if-ge v12, v13, :cond_103

    iget-object v14, v3, Ld7/x;->a:[B

    mul-int v15, v2, v7

    mul-int/lit8 v16, v12, 0x4

    add-int v16, v16, v15

    mul-int/lit8 v15, v13, 0x4

    add-int v15, v15, v16

    div-int v17, v7, v13

    add-int/lit8 v17, v17, -0x4

    add-int/lit8 v18, v16, 0x1

    const/16 v19, 0x1

    aget-byte v11, v9, v18

    and-int/lit16 v11, v11, 0xff

    shl-int/lit8 v11, v11, 0x8

    aget-byte v10, v9, v16

    and-int/lit16 v10, v10, 0xff

    or-int/2addr v10, v11

    int-to-short v10, v10

    add-int/lit8 v16, v16, 0x2

    aget-byte v11, v9, v16

    and-int/lit16 v11, v11, 0xff

    move/from16 p1, v1

    const/16 v1, 0x58

    invoke-static {v11, v1}, Ljava/lang/Math;->min(II)I

    move-result v11

    sget-object v16, Lw5/a$a;->n:[I

    aget v20, v16, v11

    mul-int v21, v2, v6

    mul-int v21, v21, v13

    add-int v21, v21, v12

    mul-int/lit8 v21, v21, 0x2

    and-int/lit16 v1, v10, 0xff

    int-to-byte v1, v1

    aput-byte v1, v14, v21

    add-int/lit8 v1, v21, 0x1

    move/from16 p3, v1

    shr-int/lit8 v1, v10, 0x8

    int-to-byte v1, v1

    aput-byte v1, v14, p3

    move/from16 p3, v2

    const/4 v1, 0x0

    :goto_a0
    mul-int/lit8 v2, v17, 0x2

    if-ge v1, v2, :cond_fb

    div-int/lit8 v2, v1, 0x8

    div-int/lit8 v22, v1, 0x2

    rem-int/lit8 v22, v22, 0x4

    mul-int v2, v2, v13

    mul-int/lit8 v2, v2, 0x4

    add-int/2addr v2, v15

    add-int v2, v2, v22

    aget-byte v2, v9, v2

    move/from16 v22, v1

    and-int/lit16 v1, v2, 0xff

    rem-int/lit8 v23, v22, 0x2

    if-nez v23, :cond_be

    and-int/lit8 v1, v2, 0xf

    goto :goto_c0

    :cond_be
    shr-int/lit8 v1, v1, 0x4

    :goto_c0
    and-int/lit8 v2, v1, 0x7

    mul-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, 0x1

    mul-int v2, v2, v20

    shr-int/lit8 v2, v2, 0x3

    and-int/lit8 v20, v1, 0x8

    if-eqz v20, :cond_cf

    neg-int v2, v2

    :cond_cf
    add-int/2addr v10, v2

    const/16 v2, -0x8000

    move/from16 v20, v1

    const/16 v1, 0x7fff

    invoke-static {v10, v2, v1}, Ld7/j0;->k(III)I

    move-result v10

    mul-int/lit8 v1, v13, 0x2

    add-int v21, v1, v21

    and-int/lit16 v1, v10, 0xff

    int-to-byte v1, v1

    aput-byte v1, v14, v21

    add-int/lit8 v1, v21, 0x1

    shr-int/lit8 v2, v10, 0x8

    int-to-byte v2, v2

    aput-byte v2, v14, v1

    sget-object v1, Lw5/a$a;->m:[I

    aget v1, v1, v20

    add-int/2addr v11, v1

    const/4 v1, 0x0

    const/16 v2, 0x58

    invoke-static {v11, v1, v2}, Ld7/j0;->k(III)I

    move-result v11

    aget v20, v16, v11

    add-int/lit8 v1, v22, 0x1

    goto :goto_a0

    :cond_fb
    add-int/lit8 v12, v12, 0x1

    move/from16 v1, p1

    move/from16 v2, p3

    goto/16 :goto_51

    :cond_103
    move/from16 p1, v1

    move/from16 p3, v2

    const/16 v19, 0x1

    add-int/lit8 v2, p3, 0x1

    goto/16 :goto_4c

    :cond_10d
    move/from16 p1, v1

    mul-int v6, v6, p1

    iget v1, v4, Lw5/b;->b:I

    mul-int/lit8 v6, v6, 0x2

    mul-int v6, v6, v1

    const/4 v1, 0x0

    invoke-virtual {v3, v1}, Ld7/x;->A(I)V

    invoke-virtual {v3, v6}, Ld7/x;->z(I)V

    iget v1, v0, Lw5/a$a;->i:I

    mul-int v2, p1, v7

    sub-int/2addr v1, v2

    iput v1, v0, Lw5/a$a;->i:I

    iget v1, v3, Ld7/x;->c:I

    iget-object v2, v0, Lw5/a$a;->b:Ll5/w;

    invoke-interface {v2, v1, v3}, Ll5/w;->a(ILd7/x;)V

    iget v2, v0, Lw5/a$a;->k:I

    add-int/2addr v2, v1

    iput v2, v0, Lw5/a$a;->k:I

    iget v1, v4, Lw5/b;->b:I

    mul-int/lit8 v1, v1, 0x2

    div-int/2addr v2, v1

    if-lt v2, v5, :cond_13b

    invoke-virtual {v0, v5}, Lw5/a$a;->d(I)V

    :cond_13b
    if-eqz v8, :cond_149

    iget v1, v0, Lw5/a$a;->k:I

    iget v2, v4, Lw5/b;->b:I

    mul-int/lit8 v2, v2, 0x2

    div-int/2addr v1, v2

    if-lez v1, :cond_149

    invoke-virtual {v0, v1}, Lw5/a$a;->d(I)V

    :cond_149
    return v8
.end method

.method public final b(IJ)V
    .registers 11

    new-instance v0, Lw5/d;

    iget v2, p0, Lw5/a$a;->d:I

    int-to-long v3, p1

    iget-object v1, p0, Lw5/a$a;->c:Lw5/b;

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lw5/d;-><init>(Lw5/b;IJJ)V

    iget-object p1, p0, Lw5/a$a;->a:Ll5/j;

    invoke-interface {p1, v0}, Ll5/j;->a(Ll5/u;)V

    iget-object p1, p0, Lw5/a$a;->b:Ll5/w;

    iget-object p2, p0, Lw5/a$a;->h:Lcom/google/android/exoplayer2/Format;

    invoke-interface {p1, p2}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    return-void
.end method

.method public final c(J)V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Lw5/a$a;->i:I

    iput-wide p1, p0, Lw5/a$a;->j:J

    iput v0, p0, Lw5/a$a;->k:I

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lw5/a$a;->l:J

    return-void
.end method

.method public final d(I)V
    .registers 20

    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-wide v2, v0, Lw5/a$a;->j:J

    iget-wide v4, v0, Lw5/a$a;->l:J

    iget-object v10, v0, Lw5/a$a;->c:Lw5/b;

    iget v6, v10, Lw5/b;->c:I

    int-to-long v8, v6

    const-wide/32 v6, 0xf4240

    invoke-static/range {v4 .. v9}, Ld7/j0;->K(JJJ)J

    move-result-wide v4

    add-long v12, v2, v4

    iget v2, v10, Lw5/b;->b:I

    mul-int/lit8 v3, v1, 0x2

    mul-int v15, v3, v2

    iget v2, v0, Lw5/a$a;->k:I

    sub-int v16, v2, v15

    const/4 v14, 0x1

    const/16 v17, 0x0

    iget-object v11, v0, Lw5/a$a;->b:Ll5/w;

    invoke-interface/range {v11 .. v17}, Ll5/w;->d(JIIILl5/w$a;)V

    iget-wide v2, v0, Lw5/a$a;->l:J

    int-to-long v4, v1

    add-long/2addr v2, v4

    iput-wide v2, v0, Lw5/a$a;->l:J

    iget v1, v0, Lw5/a$a;->k:I

    sub-int/2addr v1, v15

    iput v1, v0, Lw5/a$a;->k:I

    return-void
.end method

###### Class w5.a.b (w5.a$b)
.class public interface abstract Lw5/a$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a(Ll5/i;J)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract b(IJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation
.end method

.method public abstract c(J)V
.end method

###### Class w5.a.c (w5.a$c)
.class public final Lw5/a$c;
.super Ljava/lang/Object;

# interfaces
.implements Lw5/a$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:Ll5/j;

.field public final b:Ll5/w;

.field public final c:Lw5/b;

.field public final d:Lcom/google/android/exoplayer2/Format;

.field public final e:I

.field public f:J

.field public g:I

.field public h:J


# direct methods
.method public constructor <init>(Ll5/j;Ll5/w;Lw5/b;Ljava/lang/String;I)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lw5/a$c;->a:Ll5/j;

    iput-object p2, p0, Lw5/a$c;->b:Ll5/w;

    iput-object p3, p0, Lw5/a$c;->c:Lw5/b;

    iget p1, p3, Lw5/b;->b:I

    iget p2, p3, Lw5/b;->c:I

    iget v0, p3, Lw5/b;->e:I

    mul-int v0, v0, p1

    div-int/lit8 v0, v0, 0x8

    iget p3, p3, Lw5/b;->d:I

    if-ne p3, v0, :cond_3e

    mul-int p3, p2, v0

    mul-int/lit8 v1, p3, 0x8

    div-int/lit8 p3, p3, 0xa

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    iput p3, p0, Lw5/a$c;->e:I

    new-instance v0, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v0}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    iput-object p4, v0, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput v1, v0, Lcom/google/android/exoplayer2/Format$b;->f:I

    iput v1, v0, Lcom/google/android/exoplayer2/Format$b;->g:I

    iput p3, v0, Lcom/google/android/exoplayer2/Format$b;->l:I

    iput p1, v0, Lcom/google/android/exoplayer2/Format$b;->x:I

    iput p2, v0, Lcom/google/android/exoplayer2/Format$b;->y:I

    iput p5, v0, Lcom/google/android/exoplayer2/Format$b;->z:I

    new-instance p1, Lcom/google/android/exoplayer2/Format;

    invoke-direct {p1, v0}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    iput-object p1, p0, Lw5/a$c;->d:Lcom/google/android/exoplayer2/Format;

    return-void

    :cond_3e
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Expected block size: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "; got: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1
.end method


# virtual methods
.method public final a(Ll5/i;J)Z
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-wide/from16 v1, p2

    :goto_4
    const/4 v3, 0x1

    const-wide/16 v4, 0x0

    cmp-long v6, v1, v4

    if-lez v6, :cond_2d

    iget v7, v0, Lw5/a$c;->g:I

    iget v8, v0, Lw5/a$c;->e:I

    if-ge v7, v8, :cond_2d

    sub-int/2addr v8, v7

    int-to-long v6, v8

    invoke-static {v6, v7, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v7, v6

    iget-object v6, v0, Lw5/a$c;->b:Ll5/w;

    move-object/from16 v8, p1

    invoke-interface {v6, v8, v7, v3}, Ll5/w;->e(Lc7/g;IZ)I

    move-result v3

    const/4 v6, -0x1

    if-ne v3, v6, :cond_25

    move-wide v1, v4

    goto :goto_4

    :cond_25
    iget v4, v0, Lw5/a$c;->g:I

    add-int/2addr v4, v3

    iput v4, v0, Lw5/a$c;->g:I

    int-to-long v3, v3

    sub-long/2addr v1, v3

    goto :goto_4

    :cond_2d
    iget-object v1, v0, Lw5/a$c;->c:Lw5/b;

    iget v2, v1, Lw5/b;->d:I

    iget v4, v0, Lw5/a$c;->g:I

    div-int/2addr v4, v2

    if-lez v4, :cond_5e

    iget-wide v7, v0, Lw5/a$c;->f:J

    iget-wide v9, v0, Lw5/a$c;->h:J

    iget v1, v1, Lw5/b;->c:I

    int-to-long v13, v1

    const-wide/32 v11, 0xf4240

    invoke-static/range {v9 .. v14}, Ld7/j0;->K(JJJ)J

    move-result-wide v9

    add-long v12, v7, v9

    mul-int v15, v4, v2

    iget v1, v0, Lw5/a$c;->g:I

    sub-int v16, v1, v15

    const/4 v14, 0x1

    const/16 v17, 0x0

    iget-object v11, v0, Lw5/a$c;->b:Ll5/w;

    invoke-interface/range {v11 .. v17}, Ll5/w;->d(JIIILl5/w$a;)V

    move/from16 v1, v16

    iget-wide v7, v0, Lw5/a$c;->h:J

    int-to-long v4, v4

    add-long/2addr v7, v4

    iput-wide v7, v0, Lw5/a$c;->h:J

    iput v1, v0, Lw5/a$c;->g:I

    :cond_5e
    if-gtz v6, :cond_61

    return v3

    :cond_61
    const/4 v1, 0x0

    return v1
.end method

.method public final b(IJ)V
    .registers 11

    new-instance v0, Lw5/d;

    const/4 v2, 0x1

    int-to-long v3, p1

    iget-object v1, p0, Lw5/a$c;->c:Lw5/b;

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lw5/d;-><init>(Lw5/b;IJJ)V

    iget-object p1, p0, Lw5/a$c;->a:Ll5/j;

    invoke-interface {p1, v0}, Ll5/j;->a(Ll5/u;)V

    iget-object p1, p0, Lw5/a$c;->b:Ll5/w;

    iget-object p2, p0, Lw5/a$c;->d:Lcom/google/android/exoplayer2/Format;

    invoke-interface {p1, p2}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    return-void
.end method

.method public final c(J)V
    .registers 3

    iput-wide p1, p0, Lw5/a$c;->f:J

    const/4 p1, 0x0

    iput p1, p0, Lw5/a$c;->g:I

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lw5/a$c;->h:J

    return-void
.end method
