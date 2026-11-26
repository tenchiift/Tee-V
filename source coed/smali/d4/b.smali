###### Class d4.b (d4.b)
.class public final Ld4/b;
.super Ljava/lang/Object;


# instance fields
.field public A:J

.field public B:J

.field public C:F

.field public D:[B

.field public E:I

.field public F:I

.field public G:Ljava/nio/ByteBuffer;

.field public H:Z

.field public final a:Ld4/a;

.field public final b:Landroid/os/ConditionVariable;

.field public final c:[J

.field public final d:Ld4/b$b;

.field public e:Landroid/media/AudioTrack;

.field public f:I

.field public g:I

.field public h:I

.field public i:I

.field public j:I

.field public k:Z

.field public l:I

.field public m:I

.field public n:J

.field public o:I

.field public p:I

.field public q:J

.field public r:J

.field public s:Z

.field public t:J

.field public u:Ljava/lang/reflect/Method;

.field public v:J

.field public w:J

.field public x:I

.field public y:I

.field public z:J


# direct methods
.method public constructor <init>(Ld4/a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld4/b;->a:Ld4/a;

    new-instance p1, Landroid/os/ConditionVariable;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/os/ConditionVariable;-><init>(Z)V

    iput-object p1, p0, Ld4/b;->b:Landroid/os/ConditionVariable;

    sget p1, Lb5/r;->a:I

    const/16 v0, 0x12

    if-lt p1, v0, :cond_20

    :try_start_13
    const-class p1, Landroid/media/AudioTrack;

    const-string v0, "getLatency"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Ld4/b;->u:Ljava/lang/reflect/Method;
    :try_end_1e
    .catch Ljava/lang/NoSuchMethodException; {:try_start_13 .. :try_end_1e} :catch_1f

    goto :goto_20

    :catch_1f
    nop

    :cond_20
    :goto_20
    sget p1, Lb5/r;->a:I

    const/16 v0, 0x17

    const/high16 v1, 0x3f800000    # 1.0f

    if-lt p1, v0, :cond_32

    new-instance p1, Ld4/b$d;

    invoke-direct {p1}, Ld4/b$c;-><init>()V

    iput v1, p1, Ld4/b$d;->o:F

    iput-object p1, p0, Ld4/b;->d:Ld4/b$b;

    goto :goto_45

    :cond_32
    const/16 v0, 0x13

    if-lt p1, v0, :cond_3e

    new-instance p1, Ld4/b$c;

    invoke-direct {p1}, Ld4/b$c;-><init>()V

    iput-object p1, p0, Ld4/b;->d:Ld4/b$b;

    goto :goto_45

    :cond_3e
    new-instance p1, Ld4/b$b;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld4/b;->d:Ld4/b$b;

    :goto_45
    const/16 p1, 0xa

    new-array p1, p1, [J

    iput-object p1, p0, Ld4/b;->c:[J

    const/4 p1, 0x3

    iput p1, p0, Ld4/b;->h:I

    iput v1, p0, Ld4/b;->C:F

    const/4 p1, 0x0

    iput p1, p0, Ld4/b;->y:I

    return-void
.end method


# virtual methods
.method public final a(JIILjava/nio/ByteBuffer;)I
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ld4/b$f;
        }
    .end annotation

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v3, p5

    invoke-virtual {v0}, Ld4/b;->e()Z

    move-result v4

    const-wide/16 v5, 0x0

    iget-object v7, v0, Ld4/b;->d:Ld4/b$b;

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-eqz v4, :cond_2d

    iget-object v4, v0, Ld4/b;->e:Landroid/media/AudioTrack;

    invoke-virtual {v4}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v4

    if-ne v4, v8, :cond_1c

    goto :goto_2c

    :cond_1c
    iget-object v4, v0, Ld4/b;->e:Landroid/media/AudioTrack;

    invoke-virtual {v4}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v4

    if-ne v4, v10, :cond_2d

    invoke-virtual {v7}, Ld4/b$b;->a()J

    move-result-wide v11

    cmp-long v4, v11, v5

    if-eqz v4, :cond_2d

    :goto_2c
    return v9

    :cond_2d
    iget v4, v0, Ld4/b;->F:I

    if-nez v4, :cond_1d8

    if-nez p4, :cond_34

    return v8

    :cond_34
    iget v4, v0, Ld4/b;->j:I

    iget v12, v0, Ld4/b;->i:I

    if-eq v4, v12, :cond_3c

    const/4 v12, 0x1

    goto :goto_3d

    :cond_3c
    const/4 v12, 0x0

    :goto_3d
    iput-boolean v12, v0, Ld4/b;->H:Z

    const/4 v13, 0x3

    if-eqz v12, :cond_e5

    if-ne v4, v8, :cond_46

    const/4 v4, 0x1

    goto :goto_47

    :cond_46
    const/4 v4, 0x0

    :goto_47
    invoke-static {v4}, La1/h;->f(Z)V

    iget v4, v0, Ld4/b;->i:I

    iget-object v12, v0, Ld4/b;->G:Ljava/nio/ByteBuffer;

    const/high16 v14, 0x40000000    # 2.0f

    const/high16 v15, -0x80000000

    if-eq v4, v15, :cond_66

    if-eq v4, v13, :cond_63

    if-ne v4, v14, :cond_5d

    div-int/lit8 v16, p4, 0x2

    :goto_5a
    move/from16 v11, v16

    goto :goto_6b

    :cond_5d
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    :cond_63
    mul-int/lit8 v16, p4, 0x2

    goto :goto_5a

    :cond_66
    div-int/lit8 v16, p4, 0x3

    mul-int/lit8 v16, v16, 0x2

    goto :goto_5a

    :goto_6b
    const/16 v16, 0x2

    if-eqz v12, :cond_75

    invoke-virtual {v12}, Ljava/nio/Buffer;->capacity()I

    move-result v8

    if-ge v8, v11, :cond_79

    :cond_75
    invoke-static {v11}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v12

    :cond_79
    invoke-virtual {v12, v9}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v12, v11}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    add-int v8, p3, p4

    if-eq v4, v15, :cond_bc

    if-eq v4, v13, :cond_a6

    if-ne v4, v14, :cond_a0

    move/from16 v4, p3

    :goto_89
    if-ge v4, v8, :cond_d5

    add-int/lit8 v11, v4, 0x2

    invoke-virtual {v3, v11}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v11

    invoke-virtual {v12, v11}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v11, v4, 0x3

    invoke-virtual {v3, v11}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v11

    invoke-virtual {v12, v11}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v4, v4, 0x4

    goto :goto_89

    :cond_a0
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    :cond_a6
    move/from16 v4, p3

    :goto_a8
    if-ge v4, v8, :cond_d5

    invoke-virtual {v12, v9}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v11

    and-int/lit16 v11, v11, 0xff

    add-int/lit8 v11, v11, -0x80

    int-to-byte v11, v11

    invoke-virtual {v12, v11}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v4, v4, 0x1

    goto :goto_a8

    :cond_bc
    move/from16 v4, p3

    :goto_be
    if-ge v4, v8, :cond_d5

    add-int/lit8 v11, v4, 0x1

    invoke-virtual {v3, v11}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v11

    invoke-virtual {v12, v11}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v11, v4, 0x2

    invoke-virtual {v3, v11}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v11

    invoke-virtual {v12, v11}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v4, v4, 0x3

    goto :goto_be

    :cond_d5
    invoke-virtual {v12, v9}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iput-object v12, v0, Ld4/b;->G:Ljava/nio/ByteBuffer;

    invoke-virtual {v12}, Ljava/nio/Buffer;->position()I

    move-result v3

    iget-object v4, v0, Ld4/b;->G:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/Buffer;->limit()I

    move-result v4

    goto :goto_ec

    :cond_e5
    const/16 v16, 0x2

    move/from16 v4, p4

    move-object v12, v3

    move/from16 v3, p3

    :goto_ec
    iput v4, v0, Ld4/b;->F:I

    invoke-virtual {v12, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-boolean v3, v0, Ld4/b;->k:Z

    if-eqz v3, :cond_158

    iget v3, v0, Ld4/b;->x:I

    if-nez v3, :cond_158

    iget v3, v0, Ld4/b;->j:I

    const/4 v8, 0x7

    const/4 v11, 0x5

    const/4 v14, 0x6

    if-eq v3, v8, :cond_13d

    const/16 v8, 0x8

    if-ne v3, v8, :cond_105

    goto :goto_13d

    :cond_105
    if-ne v3, v11, :cond_10a

    const/16 v3, 0x600

    goto :goto_156

    :cond_10a
    if-ne v3, v14, :cond_131

    invoke-virtual {v12}, Ljava/nio/Buffer;->position()I

    move-result v3

    add-int/lit8 v3, v3, 0x4

    invoke-virtual {v12, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    and-int/lit16 v3, v3, 0xc0

    shr-int/2addr v3, v14

    if-ne v3, v13, :cond_11c

    goto :goto_12e

    :cond_11c
    invoke-virtual {v12}, Ljava/nio/Buffer;->position()I

    move-result v3

    add-int/lit8 v3, v3, 0x4

    invoke-virtual {v12, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    and-int/lit8 v3, v3, 0x30

    shr-int/lit8 v3, v3, 0x4

    sget-object v8, Lb5/a;->a:[I

    aget v14, v8, v3

    :goto_12e
    mul-int/lit16 v3, v14, 0x100

    goto :goto_156

    :cond_131
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Unexpected audio encoding: "

    invoke-static {v3, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_13d
    :goto_13d
    invoke-virtual {v12}, Ljava/nio/Buffer;->position()I

    move-result v3

    add-int/lit8 v8, v3, 0x4

    invoke-virtual {v12, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    and-int/2addr v8, v10

    shl-int/2addr v8, v14

    add-int/2addr v3, v11

    invoke-virtual {v12, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    and-int/lit16 v3, v3, 0xfc

    shr-int/lit8 v3, v3, 0x2

    or-int/2addr v3, v8

    add-int/2addr v3, v10

    mul-int/lit8 v3, v3, 0x20

    :goto_156
    iput v3, v0, Ld4/b;->x:I

    :cond_158
    iget v3, v0, Ld4/b;->y:I

    if-nez v3, :cond_165

    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    iput-wide v1, v0, Ld4/b;->z:J

    iput v10, v0, Ld4/b;->y:I

    goto :goto_1bb

    :cond_165
    iget-wide v5, v0, Ld4/b;->z:J

    iget-boolean v8, v0, Ld4/b;->k:Z

    if-eqz v8, :cond_16e

    iget-wide v13, v0, Ld4/b;->w:J

    goto :goto_174

    :cond_16e
    iget-wide v13, v0, Ld4/b;->v:J

    iget v8, v0, Ld4/b;->l:I

    int-to-long v9, v8

    div-long/2addr v13, v9

    :goto_174
    const-wide/32 v8, 0xf4240

    mul-long v13, v13, v8

    iget v8, v0, Ld4/b;->f:I

    int-to-long v8, v8

    div-long/2addr v13, v8

    add-long/2addr v13, v5

    const/4 v15, 0x1

    if-ne v3, v15, :cond_1ab

    sub-long v5, v13, v1

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    move-result-wide v5

    const-wide/32 v8, 0x30d40

    cmp-long v3, v5, v8

    if-lez v3, :cond_1ab

    const-string v3, "Discontinuity detected [expected "

    const-string v5, ", got "

    invoke-static {v3, v13, v14, v5}, Lcom/applovin/impl/mediation/ads/d;->d(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "]"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "AudioTrack"

    invoke-static {v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x2

    iput v3, v0, Ld4/b;->y:I

    goto :goto_1ac

    :cond_1ab
    const/4 v3, 0x2

    :goto_1ac
    iget v5, v0, Ld4/b;->y:I

    if-ne v5, v3, :cond_1bb

    iget-wide v5, v0, Ld4/b;->z:J

    sub-long/2addr v1, v13

    add-long/2addr v1, v5

    iput-wide v1, v0, Ld4/b;->z:J

    const/4 v15, 0x1

    iput v15, v0, Ld4/b;->y:I

    const/4 v1, 0x1

    goto :goto_1bc

    :cond_1bb
    :goto_1bb
    const/4 v1, 0x0

    :goto_1bc
    sget v2, Lb5/r;->a:I

    const/16 v3, 0x15

    if-ge v2, v3, :cond_1d6

    iget-object v2, v0, Ld4/b;->D:[B

    if-eqz v2, :cond_1c9

    array-length v2, v2

    if-ge v2, v4, :cond_1cd

    :cond_1c9
    new-array v2, v4, [B

    iput-object v2, v0, Ld4/b;->D:[B

    :cond_1cd
    iget-object v2, v0, Ld4/b;->D:[B

    const/4 v11, 0x0

    invoke-virtual {v12, v2, v11, v4}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    iput v11, v0, Ld4/b;->E:I

    goto :goto_1db

    :cond_1d6
    const/4 v11, 0x0

    goto :goto_1db

    :cond_1d8
    const/4 v11, 0x0

    move-object v12, v3

    const/4 v1, 0x0

    :goto_1db
    sget v2, Lb5/r;->a:I

    const/16 v3, 0x15

    if-ge v2, v3, :cond_20d

    iget-wide v2, v0, Ld4/b;->v:J

    invoke-virtual {v7}, Ld4/b$b;->a()J

    move-result-wide v4

    iget v6, v0, Ld4/b;->l:I

    int-to-long v6, v6

    mul-long v4, v4, v6

    sub-long/2addr v2, v4

    long-to-int v3, v2

    iget v2, v0, Ld4/b;->m:I

    sub-int/2addr v2, v3

    if-lez v2, :cond_20b

    iget v3, v0, Ld4/b;->F:I

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget-object v3, v0, Ld4/b;->e:Landroid/media/AudioTrack;

    iget-object v4, v0, Ld4/b;->D:[B

    iget v5, v0, Ld4/b;->E:I

    invoke-virtual {v3, v4, v5, v2}, Landroid/media/AudioTrack;->write([BII)I

    move-result v9

    if-ltz v9, :cond_21c

    iget v2, v0, Ld4/b;->E:I

    add-int/2addr v2, v9

    iput v2, v0, Ld4/b;->E:I

    goto :goto_21c

    :cond_20b
    const/4 v9, 0x0

    goto :goto_21c

    :cond_20d
    iget-boolean v2, v0, Ld4/b;->H:Z

    if-eqz v2, :cond_213

    iget-object v12, v0, Ld4/b;->G:Ljava/nio/ByteBuffer;

    :cond_213
    iget-object v2, v0, Ld4/b;->e:Landroid/media/AudioTrack;

    iget v3, v0, Ld4/b;->F:I

    const/4 v15, 0x1

    invoke-virtual {v2, v12, v3, v15}, Landroid/media/AudioTrack;->write(Ljava/nio/ByteBuffer;II)I

    move-result v9

    :cond_21c
    :goto_21c
    if-ltz v9, :cond_23e

    iget v2, v0, Ld4/b;->F:I

    sub-int/2addr v2, v9

    iput v2, v0, Ld4/b;->F:I

    iget-boolean v3, v0, Ld4/b;->k:Z

    if-nez v3, :cond_22d

    iget-wide v4, v0, Ld4/b;->v:J

    int-to-long v6, v9

    add-long/2addr v4, v6

    iput-wide v4, v0, Ld4/b;->v:J

    :cond_22d
    if-nez v2, :cond_23d

    if-eqz v3, :cond_239

    iget-wide v2, v0, Ld4/b;->w:J

    iget v4, v0, Ld4/b;->x:I

    int-to-long v4, v4

    add-long/2addr v2, v4

    iput-wide v2, v0, Ld4/b;->w:J

    :cond_239
    const/16 v16, 0x2

    or-int/lit8 v1, v1, 0x2

    :cond_23d
    return v1

    :cond_23e
    new-instance v1, Ld4/b$f;

    const-string v2, "AudioTrack write failed: "

    invoke-static {v9, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final b()Z
    .registers 6

    invoke-virtual {p0}, Ld4/b;->d()Z

    move-result v0

    if-eqz v0, :cond_36

    iget-boolean v0, p0, Ld4/b;->k:Z

    if-eqz v0, :cond_d

    iget-wide v0, p0, Ld4/b;->w:J

    goto :goto_13

    :cond_d
    iget-wide v0, p0, Ld4/b;->v:J

    iget v2, p0, Ld4/b;->l:I

    int-to-long v2, v2

    div-long/2addr v0, v2

    :goto_13
    iget-object v2, p0, Ld4/b;->d:Ld4/b$b;

    invoke-virtual {v2}, Ld4/b$b;->a()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-gtz v4, :cond_34

    invoke-virtual {p0}, Ld4/b;->e()Z

    move-result v0

    if-eqz v0, :cond_36

    iget-object v0, p0, Ld4/b;->e:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_36

    iget-object v0, p0, Ld4/b;->e:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->getPlaybackHeadPosition()I

    move-result v0

    if-nez v0, :cond_36

    :cond_34
    const/4 v0, 0x1

    return v0

    :cond_36
    const/4 v0, 0x0

    return v0
.end method

.method public final c(I)I
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ld4/b$e;
        }
    .end annotation

    iget-object v0, p0, Ld4/b;->b:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->block()V

    if-nez p1, :cond_1a

    new-instance v1, Landroid/media/AudioTrack;

    iget v2, p0, Ld4/b;->h:I

    iget v3, p0, Ld4/b;->f:I

    iget v4, p0, Ld4/b;->g:I

    iget v5, p0, Ld4/b;->j:I

    iget v6, p0, Ld4/b;->m:I

    const/4 v7, 0x1

    invoke-direct/range {v1 .. v7}, Landroid/media/AudioTrack;-><init>(IIIIII)V

    iput-object v1, p0, Ld4/b;->e:Landroid/media/AudioTrack;

    goto :goto_2d

    :cond_1a
    new-instance v2, Landroid/media/AudioTrack;

    iget v3, p0, Ld4/b;->h:I

    iget v4, p0, Ld4/b;->f:I

    iget v5, p0, Ld4/b;->g:I

    iget v6, p0, Ld4/b;->j:I

    iget v7, p0, Ld4/b;->m:I

    const/4 v8, 0x1

    move v9, p1

    invoke-direct/range {v2 .. v9}, Landroid/media/AudioTrack;-><init>(IIIIIII)V

    iput-object v2, p0, Ld4/b;->e:Landroid/media/AudioTrack;

    :goto_2d
    iget-object p1, p0, Ld4/b;->e:Landroid/media/AudioTrack;

    invoke-virtual {p1}, Landroid/media/AudioTrack;->getState()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_64

    iget-object p1, p0, Ld4/b;->e:Landroid/media/AudioTrack;

    invoke-virtual {p1}, Landroid/media/AudioTrack;->getAudioSessionId()I

    move-result p1

    iget-object v0, p0, Ld4/b;->e:Landroid/media/AudioTrack;

    invoke-virtual {p0}, Ld4/b;->e()Z

    move-result v1

    iget-object v2, p0, Ld4/b;->d:Ld4/b$b;

    invoke-virtual {v2, v0, v1}, Ld4/b$b;->e(Landroid/media/AudioTrack;Z)V

    invoke-virtual {p0}, Ld4/b;->d()Z

    move-result v0

    if-nez v0, :cond_4e

    return p1

    :cond_4e
    sget v0, Lb5/r;->a:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_5c

    iget-object v0, p0, Ld4/b;->e:Landroid/media/AudioTrack;

    iget v1, p0, Ld4/b;->C:F

    invoke-virtual {v0, v1}, Landroid/media/AudioTrack;->setVolume(F)I

    return p1

    :cond_5c
    iget-object v0, p0, Ld4/b;->e:Landroid/media/AudioTrack;

    iget v1, p0, Ld4/b;->C:F

    invoke-virtual {v0, v1, v1}, Landroid/media/AudioTrack;->setStereoVolume(FF)I

    return p1

    :cond_64
    const/4 v1, 0x0

    :try_start_65
    iget-object v0, p0, Ld4/b;->e:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V
    :try_end_6a
    .catch Ljava/lang/Exception; {:try_start_65 .. :try_end_6a} :catch_6a
    .catchall {:try_start_65 .. :try_end_6a} :catchall_6d

    :catch_6a
    iput-object v1, p0, Ld4/b;->e:Landroid/media/AudioTrack;

    goto :goto_72

    :catchall_6d
    move-exception v0

    move-object p1, v0

    iput-object v1, p0, Ld4/b;->e:Landroid/media/AudioTrack;

    throw p1

    :goto_72
    new-instance v0, Ld4/b$e;

    iget v1, p0, Ld4/b;->f:I

    iget v2, p0, Ld4/b;->g:I

    iget v3, p0, Ld4/b;->m:I

    const-string v4, "AudioTrack init failed: "

    const-string v5, ", Config("

    const-string v6, ", "

    invoke-static {v4, p1, v5, v1, v6}, Landroidx/appcompat/widget/z;->f(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final d()Z
    .registers 2

    iget-object v0, p0, Ld4/b;->e:Landroid/media/AudioTrack;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final e()Z
    .registers 3

    sget v0, Lb5/r;->a:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_10

    iget v0, p0, Ld4/b;->j:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_e

    const/4 v1, 0x6

    if-ne v0, v1, :cond_10

    :cond_e
    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public final f()V
    .registers 5

    invoke-virtual {p0}, Ld4/b;->d()Z

    move-result v0

    if-eqz v0, :cond_46

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ld4/b;->v:J

    iput-wide v0, p0, Ld4/b;->w:J

    const/4 v2, 0x0

    iput v2, p0, Ld4/b;->x:I

    iput v2, p0, Ld4/b;->F:I

    iput v2, p0, Ld4/b;->y:I

    iput-wide v0, p0, Ld4/b;->B:J

    iput-wide v0, p0, Ld4/b;->q:J

    iput v2, p0, Ld4/b;->p:I

    iput v2, p0, Ld4/b;->o:I

    iput-wide v0, p0, Ld4/b;->r:J

    iput-boolean v2, p0, Ld4/b;->s:Z

    iput-wide v0, p0, Ld4/b;->t:J

    iget-object v0, p0, Ld4/b;->e:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2f

    iget-object v0, p0, Ld4/b;->e:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->pause()V

    :cond_2f
    iget-object v0, p0, Ld4/b;->e:Landroid/media/AudioTrack;

    const/4 v1, 0x0

    iput-object v1, p0, Ld4/b;->e:Landroid/media/AudioTrack;

    iget-object v3, p0, Ld4/b;->d:Ld4/b$b;

    invoke-virtual {v3, v1, v2}, Ld4/b$b;->e(Landroid/media/AudioTrack;Z)V

    iget-object v1, p0, Ld4/b;->b:Landroid/os/ConditionVariable;

    invoke-virtual {v1}, Landroid/os/ConditionVariable;->close()V

    new-instance v1, Ld4/b$a;

    invoke-direct {v1, p0, v0}, Ld4/b$a;-><init>(Ld4/b;Landroid/media/AudioTrack;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :cond_46
    return-void
.end method

###### Class d4.b.a (d4.b$a)
.class public final Ld4/b$a;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/media/AudioTrack;

.field public final synthetic b:Ld4/b;


# direct methods
.method public constructor <init>(Ld4/b;Landroid/media/AudioTrack;)V
    .registers 3

    iput-object p1, p0, Ld4/b$a;->b:Ld4/b;

    iput-object p2, p0, Ld4/b$a;->a:Landroid/media/AudioTrack;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Ld4/b$a;->b:Ld4/b;

    iget-object v1, p0, Ld4/b$a;->a:Landroid/media/AudioTrack;

    :try_start_4
    invoke-virtual {v1}, Landroid/media/AudioTrack;->flush()V

    invoke-virtual {v1}, Landroid/media/AudioTrack;->release()V
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_10

    iget-object v0, v0, Ld4/b;->b:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    return-void

    :catchall_10
    move-exception v1

    iget-object v0, v0, Ld4/b;->b:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    throw v1
.end method

###### Class d4.b.C0211b (d4.b$b)
.class public Ld4/b$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public a:Landroid/media/AudioTrack;

.field public b:Z

.field public c:I

.field public d:J

.field public e:J

.field public f:J

.field public g:J

.field public h:J

.field public i:J


# virtual methods
.method public final a()J
    .registers 9

    iget-wide v0, p0, Ld4/b$b;->g:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_26

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    iget-wide v2, p0, Ld4/b$b;->g:J

    sub-long/2addr v0, v2

    iget v2, p0, Ld4/b$b;->c:I

    int-to-long v2, v2

    mul-long v0, v0, v2

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    iget-wide v2, p0, Ld4/b$b;->i:J

    iget-wide v4, p0, Ld4/b$b;->h:J

    add-long/2addr v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    return-wide v0

    :cond_26
    iget-object v0, p0, Ld4/b$b;->a:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v0

    const/4 v1, 0x1

    const-wide/16 v2, 0x0

    if-ne v0, v1, :cond_32

    return-wide v2

    :cond_32
    iget-object v1, p0, Ld4/b$b;->a:Landroid/media/AudioTrack;

    invoke-virtual {v1}, Landroid/media/AudioTrack;->getPlaybackHeadPosition()I

    move-result v1

    int-to-long v4, v1

    const-wide v6, 0xffffffffL

    and-long/2addr v4, v6

    iget-boolean v1, p0, Ld4/b$b;->b:Z

    if-eqz v1, :cond_51

    const/4 v1, 0x2

    if-ne v0, v1, :cond_4e

    cmp-long v0, v4, v2

    if-nez v0, :cond_4e

    iget-wide v0, p0, Ld4/b$b;->d:J

    iput-wide v0, p0, Ld4/b$b;->f:J

    :cond_4e
    iget-wide v0, p0, Ld4/b$b;->f:J

    add-long/2addr v4, v0

    :cond_51
    iget-wide v0, p0, Ld4/b$b;->d:J

    cmp-long v2, v0, v4

    if-lez v2, :cond_5e

    iget-wide v0, p0, Ld4/b$b;->e:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Ld4/b$b;->e:J

    :cond_5e
    iput-wide v4, p0, Ld4/b$b;->d:J

    iget-wide v0, p0, Ld4/b$b;->e:J

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    add-long/2addr v4, v0

    return-wide v4
.end method

.method public b()F
    .registers 2

    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method public c()J
    .registers 2

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public d()J
    .registers 2

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public e(Landroid/media/AudioTrack;Z)V
    .registers 5

    iput-object p1, p0, Ld4/b$b;->a:Landroid/media/AudioTrack;

    iput-boolean p2, p0, Ld4/b$b;->b:Z

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Ld4/b$b;->g:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ld4/b$b;->d:J

    iput-wide v0, p0, Ld4/b$b;->e:J

    iput-wide v0, p0, Ld4/b$b;->f:J

    if-eqz p1, :cond_18

    invoke-virtual {p1}, Landroid/media/AudioTrack;->getSampleRate()I

    move-result p1

    iput p1, p0, Ld4/b$b;->c:I

    :cond_18
    return-void
.end method

.method public f(Landroid/media/PlaybackParams;)V
    .registers 2

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public g()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class d4.b.c (d4.b$c)
.class public Ld4/b$c;
.super Ld4/b$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ld4/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public final j:Landroid/media/AudioTimestamp;

.field public k:J

.field public l:J

.field public m:J


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/media/AudioTimestamp;

    invoke-direct {v0}, Landroid/media/AudioTimestamp;-><init>()V

    iput-object v0, p0, Ld4/b$c;->j:Landroid/media/AudioTimestamp;

    return-void
.end method


# virtual methods
.method public final c()J
    .registers 3

    iget-wide v0, p0, Ld4/b$c;->m:J

    return-wide v0
.end method

.method public final d()J
    .registers 3

    iget-object v0, p0, Ld4/b$c;->j:Landroid/media/AudioTimestamp;

    iget-wide v0, v0, Landroid/media/AudioTimestamp;->nanoTime:J

    return-wide v0
.end method

.method public e(Landroid/media/AudioTrack;Z)V
    .registers 3

    invoke-super {p0, p1, p2}, Ld4/b$b;->e(Landroid/media/AudioTrack;Z)V

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Ld4/b$c;->k:J

    iput-wide p1, p0, Ld4/b$c;->l:J

    iput-wide p1, p0, Ld4/b$c;->m:J

    return-void
.end method

.method public final g()Z
    .registers 8

    iget-object v0, p0, Ld4/b$b;->a:Landroid/media/AudioTrack;

    iget-object v1, p0, Ld4/b$c;->j:Landroid/media/AudioTimestamp;

    invoke-virtual {v0, v1}, Landroid/media/AudioTrack;->getTimestamp(Landroid/media/AudioTimestamp;)Z

    move-result v0

    if-eqz v0, :cond_23

    iget-wide v1, v1, Landroid/media/AudioTimestamp;->framePosition:J

    iget-wide v3, p0, Ld4/b$c;->l:J

    cmp-long v5, v3, v1

    if-lez v5, :cond_19

    iget-wide v3, p0, Ld4/b$c;->k:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, p0, Ld4/b$c;->k:J

    :cond_19
    iput-wide v1, p0, Ld4/b$c;->l:J

    iget-wide v3, p0, Ld4/b$c;->k:J

    const/16 v5, 0x20

    shl-long/2addr v3, v5

    add-long/2addr v1, v3

    iput-wide v1, p0, Ld4/b$c;->m:J

    :cond_23
    return v0
.end method

###### Class d4.b.d (d4.b$d)
.class public final Ld4/b$d;
.super Ld4/b$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ld4/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public n:Landroid/media/PlaybackParams;

.field public o:F


# virtual methods
.method public final b()F
    .registers 2

    iget v0, p0, Ld4/b$d;->o:F

    return v0
.end method

.method public final e(Landroid/media/AudioTrack;Z)V
    .registers 3

    invoke-super {p0, p1, p2}, Ld4/b$c;->e(Landroid/media/AudioTrack;Z)V

    iget-object p1, p0, Ld4/b$b;->a:Landroid/media/AudioTrack;

    if-eqz p1, :cond_e

    iget-object p2, p0, Ld4/b$d;->n:Landroid/media/PlaybackParams;

    if-eqz p2, :cond_e

    invoke-virtual {p1, p2}, Landroid/media/AudioTrack;->setPlaybackParams(Landroid/media/PlaybackParams;)V

    :cond_e
    return-void
.end method

.method public final f(Landroid/media/PlaybackParams;)V
    .registers 3

    if-eqz p1, :cond_3

    goto :goto_8

    :cond_3
    new-instance p1, Landroid/media/PlaybackParams;

    invoke-direct {p1}, Landroid/media/PlaybackParams;-><init>()V

    :goto_8
    invoke-virtual {p1}, Landroid/media/PlaybackParams;->allowDefaults()Landroid/media/PlaybackParams;

    move-result-object p1

    iput-object p1, p0, Ld4/b$d;->n:Landroid/media/PlaybackParams;

    invoke-virtual {p1}, Landroid/media/PlaybackParams;->getSpeed()F

    move-result p1

    iput p1, p0, Ld4/b$d;->o:F

    iget-object p1, p0, Ld4/b$b;->a:Landroid/media/AudioTrack;

    if-eqz p1, :cond_1f

    iget-object v0, p0, Ld4/b$d;->n:Landroid/media/PlaybackParams;

    if-eqz v0, :cond_1f

    invoke-virtual {p1, v0}, Landroid/media/AudioTrack;->setPlaybackParams(Landroid/media/PlaybackParams;)V

    :cond_1f
    return-void
.end method

###### Class d4.b.e (d4.b$e)
.class public final Ld4/b$e;
.super Ljava/lang/Exception;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation

###### Class d4.b.f (d4.b$f)
.class public final Ld4/b$f;
.super Ljava/lang/Exception;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "f"
.end annotation
