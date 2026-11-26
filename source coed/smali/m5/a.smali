###### Class m5.a (m5.a)
.class public final Lm5/a;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/h;


# static fields
.field public static final p:[I

.field public static final q:[I

.field public static final r:[B

.field public static final s:[B

.field public static final t:I


# instance fields
.field public final a:[B

.field public final b:I

.field public c:Z

.field public d:J

.field public e:I

.field public f:I

.field public g:Z

.field public h:J

.field public i:I

.field public j:I

.field public k:J

.field public l:Ll5/j;

.field public m:Ll5/w;

.field public n:Ll5/u;

.field public o:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x10

    new-array v1, v0, [I

    fill-array-data v1, :array_2c

    sput-object v1, Lm5/a;->p:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_50

    sput-object v0, Lm5/a;->q:[I

    sget v1, Ld7/j0;->a:I

    sget-object v1, Lp9/c;->c:Ljava/nio/charset/Charset;

    const-string v2, "#!AMR\n"

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    sput-object v2, Lm5/a;->r:[B

    const-string v2, "#!AMR-WB\n"

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lm5/a;->s:[B

    const/16 v1, 0x8

    aget v0, v0, v1

    sput v0, Lm5/a;->t:I

    return-void

    nop

    :array_2c
    .array-data 4
        0xd
        0xe
        0x10
        0x12
        0x14
        0x15
        0x1b
        0x20
        0x6
        0x7
        0x6
        0x6
        0x1
        0x1
        0x1
        0x1
    .end array-data

    :array_50
    .array-data 4
        0x12
        0x18
        0x21
        0x25
        0x29
        0x2f
        0x33
        0x3b
        0x3d
        0x6
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
    .end array-data
.end method

.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lm5/a;->b:I

    const/4 p1, 0x1

    new-array p1, p1, [B

    iput-object p1, p0, Lm5/a;->a:[B

    const/4 p1, -0x1

    iput p1, p0, Lm5/a;->i:I

    return-void
.end method


# virtual methods
.method public final a(Ll5/i;)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-interface {p1}, Ll5/i;->d()V

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object v2, p0, Lm5/a;->a:[B

    invoke-interface {p1, v1, v2, v0}, Ll5/i;->f(I[BI)V

    aget-byte p1, v2, v1

    and-int/lit16 v0, p1, 0x83

    const/4 v1, 0x0

    if-gtz v0, :cond_61

    shr-int/lit8 p1, p1, 0x3

    const/16 v0, 0xf

    and-int/2addr p1, v0

    if-ltz p1, :cond_3d

    if-gt p1, v0, :cond_3d

    iget-boolean v0, p0, Lm5/a;->c:Z

    if-eqz v0, :cond_27

    const/16 v2, 0xa

    if-lt p1, v2, :cond_31

    const/16 v2, 0xd

    if-le p1, v2, :cond_27

    goto :goto_31

    :cond_27
    if-nez v0, :cond_3d

    const/16 v2, 0xc

    if-lt p1, v2, :cond_31

    const/16 v2, 0xe

    if-le p1, v2, :cond_3d

    :cond_31
    :goto_31
    if-eqz v0, :cond_38

    sget-object v0, Lm5/a;->q:[I

    aget p1, v0, p1

    return p1

    :cond_38
    sget-object v0, Lm5/a;->p:[I

    aget p1, v0, p1

    return p1

    :cond_3d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Illegal AMR "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lm5/a;->c:Z

    if-eqz v2, :cond_4b

    const-string v2, "WB"

    goto :goto_4d

    :cond_4b
    const-string v2, "NB"

    :goto_4d
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " frame type "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    :cond_61
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Invalid padding bits for frame header "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1
.end method

.method public final b(JJ)V
    .registers 8

    const-wide/16 p3, 0x0

    iput-wide p3, p0, Lm5/a;->d:J

    const/4 v0, 0x0

    iput v0, p0, Lm5/a;->e:I

    iput v0, p0, Lm5/a;->f:I

    cmp-long v0, p1, p3

    if-eqz v0, :cond_28

    iget-object v0, p0, Lm5/a;->n:Ll5/u;

    instance-of v1, v0, Ll5/d;

    if-eqz v1, :cond_28

    check-cast v0, Ll5/d;

    iget-wide v1, v0, Ll5/d;->b:J

    iget v0, v0, Ll5/d;->e:I

    sub-long/2addr p1, v1

    invoke-static {p3, p4, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    const-wide/32 p3, 0x7a1200

    mul-long p1, p1, p3

    int-to-long p3, v0

    div-long/2addr p1, p3

    iput-wide p1, p0, Lm5/a;->k:J

    return-void

    :cond_28
    iput-wide p3, p0, Lm5/a;->k:J

    return-void
.end method

.method public final c(Ll5/i;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-interface {p1}, Ll5/i;->d()V

    sget-object v0, Lm5/a;->r:[B

    array-length v1, v0

    new-array v1, v1, [B

    array-length v2, v0

    const/4 v3, 0x0

    invoke-interface {p1, v3, v1, v2}, Ll5/i;->f(I[BI)V

    invoke-static {v1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1b

    iput-boolean v3, p0, Lm5/a;->c:Z

    array-length v0, v0

    invoke-interface {p1, v0}, Ll5/i;->n(I)V

    return v2

    :cond_1b
    invoke-interface {p1}, Ll5/i;->d()V

    sget-object v0, Lm5/a;->s:[B

    array-length v1, v0

    new-array v1, v1, [B

    array-length v4, v0

    invoke-interface {p1, v3, v1, v4}, Ll5/i;->f(I[BI)V

    invoke-static {v1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_34

    iput-boolean v2, p0, Lm5/a;->c:Z

    array-length v0, v0

    invoke-interface {p1, v0}, Ll5/i;->n(I)V

    return v2

    :cond_34
    return v3
.end method

.method public final e(Ll5/j;)V
    .registers 4

    iput-object p1, p0, Lm5/a;->l:Ll5/j;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Ll5/j;->b(II)Ll5/w;

    move-result-object v0

    iput-object v0, p0, Lm5/a;->m:Ll5/w;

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

    invoke-virtual {p0, p1}, Lm5/a;->c(Ll5/i;)Z

    move-result p1

    return p1
.end method

.method public final i(Ll5/i;Ll5/t;)I
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p2, p0, Lm5/a;->m:Ll5/w;

    invoke-static {p2}, Ld7/a;->e(Ljava/lang/Object;)V

    sget p2, Ld7/j0;->a:I

    invoke-interface {p1}, Ll5/i;->getPosition()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p2, v0, v2

    if-nez p2, :cond_20

    invoke-virtual {p0, p1}, Lm5/a;->c(Ll5/i;)Z

    move-result p2

    if-eqz p2, :cond_18

    goto :goto_20

    :cond_18
    const-string p1, "Could not find AMR header."

    const/4 p2, 0x0

    invoke-static {p2, p1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    :cond_20
    :goto_20
    iget-boolean p2, p0, Lm5/a;->o:Z

    const/4 v0, 0x1

    if-nez p2, :cond_50

    iput-boolean v0, p0, Lm5/a;->o:Z

    iget-boolean p2, p0, Lm5/a;->c:Z

    if-eqz p2, :cond_2e

    const-string v1, "audio/amr-wb"

    goto :goto_30

    :cond_2e
    const-string v1, "audio/3gpp"

    :goto_30
    if-eqz p2, :cond_35

    const/16 p2, 0x3e80

    goto :goto_37

    :cond_35
    const/16 p2, 0x1f40

    :goto_37
    iget-object v2, p0, Lm5/a;->m:Ll5/w;

    new-instance v3, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v3}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    iput-object v1, v3, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    sget v1, Lm5/a;->t:I

    iput v1, v3, Lcom/google/android/exoplayer2/Format$b;->l:I

    iput v0, v3, Lcom/google/android/exoplayer2/Format$b;->x:I

    iput p2, v3, Lcom/google/android/exoplayer2/Format$b;->y:I

    new-instance p2, Lcom/google/android/exoplayer2/Format;

    invoke-direct {p2, v3}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-interface {v2, p2}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    :cond_50
    iget p2, p0, Lm5/a;->f:I

    const-wide/16 v1, 0x4e20

    const/4 v3, -0x1

    if-nez p2, :cond_7c

    :try_start_57
    invoke-virtual {p0, p1}, Lm5/a;->a(Ll5/i;)I

    move-result p2

    iput p2, p0, Lm5/a;->e:I
    :try_end_5d
    .catch Ljava/io/EOFException; {:try_start_57 .. :try_end_5d} :catch_79

    iput p2, p0, Lm5/a;->f:I

    iget p2, p0, Lm5/a;->i:I

    if-ne p2, v3, :cond_6d

    invoke-interface {p1}, Ll5/i;->getPosition()J

    move-result-wide v4

    iput-wide v4, p0, Lm5/a;->h:J

    iget p2, p0, Lm5/a;->e:I

    iput p2, p0, Lm5/a;->i:I

    :cond_6d
    iget p2, p0, Lm5/a;->i:I

    iget v4, p0, Lm5/a;->e:I

    if-ne p2, v4, :cond_7c

    iget p2, p0, Lm5/a;->j:I

    add-int/2addr p2, v0

    iput p2, p0, Lm5/a;->j:I

    goto :goto_7c

    :catch_79
    nop

    :goto_7a
    const/4 p2, -0x1

    goto :goto_a4

    :cond_7c
    :goto_7c
    iget-object p2, p0, Lm5/a;->m:Ll5/w;

    iget v4, p0, Lm5/a;->f:I

    invoke-interface {p2, p1, v4, v0}, Ll5/w;->e(Lc7/g;IZ)I

    move-result p2

    if-ne p2, v3, :cond_87

    goto :goto_7a

    :cond_87
    iget v4, p0, Lm5/a;->f:I

    sub-int/2addr v4, p2

    iput v4, p0, Lm5/a;->f:I

    const/4 p2, 0x0

    if-lez v4, :cond_90

    goto :goto_a4

    :cond_90
    iget-object v5, p0, Lm5/a;->m:Ll5/w;

    iget-wide v6, p0, Lm5/a;->k:J

    iget-wide v8, p0, Lm5/a;->d:J

    add-long/2addr v6, v8

    iget v9, p0, Lm5/a;->e:I

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v8, 0x1

    invoke-interface/range {v5 .. v11}, Ll5/w;->d(JIIILl5/w$a;)V

    iget-wide v4, p0, Lm5/a;->d:J

    add-long/2addr v4, v1

    iput-wide v4, p0, Lm5/a;->d:J

    :goto_a4
    invoke-interface {p1}, Ll5/i;->getLength()J

    move-result-wide v5

    iget-boolean p1, p0, Lm5/a;->g:Z

    if-eqz p1, :cond_ad

    goto :goto_f7

    :cond_ad
    iget p1, p0, Lm5/a;->b:I

    and-int/2addr p1, v0

    if-eqz p1, :cond_e4

    const-wide/16 v7, -0x1

    cmp-long p1, v5, v7

    if-eqz p1, :cond_e4

    iget v10, p0, Lm5/a;->i:I

    if-eq v10, v3, :cond_c1

    iget p1, p0, Lm5/a;->e:I

    if-eq v10, p1, :cond_c1

    goto :goto_e4

    :cond_c1
    iget p1, p0, Lm5/a;->j:I

    const/16 v4, 0x14

    if-ge p1, v4, :cond_c9

    if-ne p2, v3, :cond_f7

    :cond_c9
    mul-int/lit8 p1, v10, 0x8

    int-to-long v3, p1

    const-wide/32 v7, 0xf4240

    mul-long v3, v3, v7

    div-long/2addr v3, v1

    long-to-int v9, v3

    new-instance v4, Ll5/d;

    iget-wide v7, p0, Lm5/a;->h:J

    invoke-direct/range {v4 .. v10}, Ll5/d;-><init>(JJII)V

    iput-object v4, p0, Lm5/a;->n:Ll5/u;

    iget-object p1, p0, Lm5/a;->l:Ll5/j;

    invoke-interface {p1, v4}, Ll5/j;->a(Ll5/u;)V

    iput-boolean v0, p0, Lm5/a;->g:Z

    goto :goto_f7

    :cond_e4
    :goto_e4
    new-instance p1, Ll5/u$b;

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {p1, v1, v2}, Ll5/u$b;-><init>(J)V

    iput-object p1, p0, Lm5/a;->n:Ll5/u;

    iget-object v1, p0, Lm5/a;->l:Ll5/j;

    invoke-interface {v1, p1}, Ll5/j;->a(Ll5/u;)V

    iput-boolean v0, p0, Lm5/a;->g:Z

    :cond_f7
    :goto_f7
    return p2
.end method

.method public final release()V
    .registers 1

    return-void
.end method
