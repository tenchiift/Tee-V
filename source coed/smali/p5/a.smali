###### Class p5.a (p5.a)
.class public final Lp5/a;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/h;


# instance fields
.field public final a:Ld7/x;

.field public b:Ll5/j;

.field public c:I

.field public d:I

.field public e:I

.field public f:J

.field public g:Lcom/google/android/exoplayer2/metadata/mp4/MotionPhotoMetadata;

.field public h:Ll5/i;

.field public i:Lp5/c;

.field public j:Ls5/f;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ld7/x;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Ld7/x;-><init>(I)V

    iput-object v0, p0, Lp5/a;->a:Ld7/x;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lp5/a;->f:J

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 5

    const/4 v0, 0x0

    new-array v0, v0, [Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    invoke-virtual {p0, v0}, Lp5/a;->c([Lcom/google/android/exoplayer2/metadata/Metadata$Entry;)V

    iget-object v0, p0, Lp5/a;->b:Ll5/j;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0}, Ll5/j;->e()V

    iget-object v0, p0, Lp5/a;->b:Ll5/j;

    new-instance v1, Ll5/u$b;

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {v1, v2, v3}, Ll5/u$b;-><init>(J)V

    invoke-interface {v0, v1}, Ll5/j;->a(Ll5/u;)V

    const/4 v0, 0x6

    iput v0, p0, Lp5/a;->c:I

    return-void
.end method

.method public final b(JJ)V
    .registers 8

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_d

    const/4 p1, 0x0

    iput p1, p0, Lp5/a;->c:I

    const/4 p1, 0x0

    iput-object p1, p0, Lp5/a;->j:Ls5/f;

    return-void

    :cond_d
    iget v0, p0, Lp5/a;->c:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1a

    iget-object v0, p0, Lp5/a;->j:Ls5/f;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, p1, p2, p3, p4}, Ls5/f;->b(JJ)V

    :cond_1a
    return-void
.end method

.method public final varargs c([Lcom/google/android/exoplayer2/metadata/Metadata$Entry;)V
    .registers 5

    iget-object v0, p0, Lp5/a;->b:Ll5/j;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v1, 0x400

    const/4 v2, 0x4

    invoke-interface {v0, v1, v2}, Ll5/j;->b(II)Ll5/w;

    move-result-object v0

    new-instance v1, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v1}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    const-string v2, "image/jpeg"

    iput-object v2, v1, Lcom/google/android/exoplayer2/Format$b;->j:Ljava/lang/String;

    new-instance v2, Lcom/google/android/exoplayer2/metadata/Metadata;

    invoke-direct {v2, p1}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>([Lcom/google/android/exoplayer2/metadata/Metadata$Entry;)V

    iput-object v2, v1, Lcom/google/android/exoplayer2/Format$b;->i:Lcom/google/android/exoplayer2/metadata/Metadata;

    new-instance p1, Lcom/google/android/exoplayer2/Format;

    invoke-direct {p1, v1}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-interface {v0, p1}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    return-void
.end method

.method public final e(Ll5/j;)V
    .registers 2

    iput-object p1, p0, Lp5/a;->b:Ll5/j;

    return-void
.end method

.method public final f(Ll5/i;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    check-cast p1, Ll5/e;

    iget-object v0, p0, Lp5/a;->a:Ld7/x;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ld7/x;->x(I)V

    iget-object v2, v0, Ld7/x;->a:[B

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3, v1, v3}, Ll5/e;->b([BIIZ)Z

    invoke-virtual {v0}, Ld7/x;->v()I

    move-result v2

    const v4, 0xffd8

    if-eq v2, v4, :cond_18

    goto :goto_70

    :cond_18
    invoke-virtual {v0, v1}, Ld7/x;->x(I)V

    iget-object v2, v0, Ld7/x;->a:[B

    invoke-virtual {p1, v2, v3, v1, v3}, Ll5/e;->b([BIIZ)Z

    invoke-virtual {v0}, Ld7/x;->v()I

    move-result v2

    iput v2, p0, Lp5/a;->d:I

    const v4, 0xffe0

    if-ne v2, v4, :cond_49

    invoke-virtual {v0, v1}, Ld7/x;->x(I)V

    iget-object v2, v0, Ld7/x;->a:[B

    invoke-virtual {p1, v2, v3, v1, v3}, Ll5/e;->b([BIIZ)Z

    invoke-virtual {v0}, Ld7/x;->v()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {p1, v2, v3}, Ll5/e;->o(IZ)Z

    invoke-virtual {v0, v1}, Ld7/x;->x(I)V

    iget-object v2, v0, Ld7/x;->a:[B

    invoke-virtual {p1, v2, v3, v1, v3}, Ll5/e;->b([BIIZ)Z

    invoke-virtual {v0}, Ld7/x;->v()I

    move-result v2

    iput v2, p0, Lp5/a;->d:I

    :cond_49
    iget v2, p0, Lp5/a;->d:I

    const v4, 0xffe1

    if-eq v2, v4, :cond_51

    goto :goto_70

    :cond_51
    invoke-virtual {p1, v1, v3}, Ll5/e;->o(IZ)Z

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Ld7/x;->x(I)V

    iget-object v2, v0, Ld7/x;->a:[B

    invoke-virtual {p1, v2, v3, v1, v3}, Ll5/e;->b([BIIZ)Z

    invoke-virtual {v0}, Ld7/x;->r()J

    move-result-wide v1

    const-wide/32 v4, 0x45786966    # 5.758429993E-315

    cmp-long p1, v1, v4

    if-nez p1, :cond_70

    invoke-virtual {v0}, Ld7/x;->v()I

    move-result p1

    if-nez p1, :cond_70

    const/4 p1, 0x1

    return p1

    :cond_70
    :goto_70
    return v3
.end method

.method public final i(Ll5/i;Ll5/t;)I
    .registers 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget v3, v0, Lp5/a;->c:I

    const-wide/16 v4, -0x1

    const/4 v6, 0x4

    iget-object v7, v0, Lp5/a;->a:Ld7/x;

    const/4 v8, 0x2

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v3, :cond_175

    if-eq v3, v9, :cond_163

    if-eq v3, v8, :cond_ac

    const/4 v4, 0x5

    if-eq v3, v6, :cond_4e

    if-eq v3, v4, :cond_26

    const/4 v1, 0x6

    if-ne v3, v1, :cond_20

    const/4 v1, -0x1

    return v1

    :cond_20
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    :cond_26
    iget-object v3, v0, Lp5/a;->i:Lp5/c;

    if-eqz v3, :cond_2e

    iget-object v3, v0, Lp5/a;->h:Ll5/i;

    if-eq v1, v3, :cond_39

    :cond_2e
    iput-object v1, v0, Lp5/a;->h:Ll5/i;

    new-instance v3, Lp5/c;

    iget-wide v4, v0, Lp5/a;->f:J

    invoke-direct {v3, v1, v4, v5}, Lp5/c;-><init>(Ll5/i;J)V

    iput-object v3, v0, Lp5/a;->i:Lp5/c;

    :cond_39
    iget-object v1, v0, Lp5/a;->j:Ls5/f;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v0, Lp5/a;->i:Lp5/c;

    invoke-virtual {v1, v3, v2}, Ls5/f;->i(Ll5/i;Ll5/t;)I

    move-result v1

    if-ne v1, v9, :cond_4d

    iget-wide v3, v2, Ll5/t;->a:J

    iget-wide v5, v0, Lp5/a;->f:J

    add-long/2addr v3, v5

    iput-wide v3, v2, Ll5/t;->a:J

    :cond_4d
    return v1

    :cond_4e
    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v5

    iget-wide v11, v0, Lp5/a;->f:J

    cmp-long v3, v5, v11

    if-eqz v3, :cond_5b

    iput-wide v11, v2, Ll5/t;->a:J

    return v9

    :cond_5b
    iget-object v2, v7, Ld7/x;->a:[B

    invoke-interface {v1, v2, v10, v9, v9}, Ll5/i;->b([BIIZ)Z

    move-result v2

    if-nez v2, :cond_67

    invoke-virtual {v0}, Lp5/a;->a()V

    return v10

    :cond_67
    invoke-interface {v1}, Ll5/i;->d()V

    iget-object v2, v0, Lp5/a;->j:Ls5/f;

    if-nez v2, :cond_75

    new-instance v2, Ls5/f;

    invoke-direct {v2, v10}, Ls5/f;-><init>(I)V

    iput-object v2, v0, Lp5/a;->j:Ls5/f;

    :cond_75
    new-instance v2, Lp5/c;

    iget-wide v5, v0, Lp5/a;->f:J

    invoke-direct {v2, v1, v5, v6}, Lp5/c;-><init>(Ll5/i;J)V

    iput-object v2, v0, Lp5/a;->i:Lp5/c;

    iget-object v1, v0, Lp5/a;->j:Ls5/f;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v10, v10}, Ls5/i;->a(Ll5/i;ZZ)Z

    move-result v1

    if-eqz v1, :cond_a8

    iget-object v1, v0, Lp5/a;->j:Ls5/f;

    new-instance v2, Lp5/d;

    iget-wide v5, v0, Lp5/a;->f:J

    iget-object v3, v0, Lp5/a;->b:Ll5/j;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v2, v5, v6, v3}, Lp5/d;-><init>(JLl5/j;)V

    iput-object v2, v1, Ls5/f;->q:Ll5/j;

    iget-object v1, v0, Lp5/a;->g:Lcom/google/android/exoplayer2/metadata/mp4/MotionPhotoMetadata;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-array v2, v9, [Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    aput-object v1, v2, v10

    invoke-virtual {v0, v2}, Lp5/a;->c([Lcom/google/android/exoplayer2/metadata/Metadata$Entry;)V

    iput v4, v0, Lp5/a;->c:I

    return v10

    :cond_a8
    invoke-virtual {v0}, Lp5/a;->a()V

    return v10

    :cond_ac
    iget v2, v0, Lp5/a;->d:I

    const v3, 0xffe1

    if-ne v2, v3, :cond_15b

    new-instance v2, Ld7/x;

    iget v3, v0, Lp5/a;->e:I

    invoke-direct {v2, v3}, Ld7/x;-><init>(I)V

    iget-object v3, v2, Ld7/x;->a:[B

    iget v6, v0, Lp5/a;->e:I

    invoke-interface {v1, v3, v10, v6}, Ll5/i;->readFully([BII)V

    iget-object v3, v0, Lp5/a;->g:Lcom/google/android/exoplayer2/metadata/mp4/MotionPhotoMetadata;

    if-nez v3, :cond_160

    const-string v3, "http://ns.adobe.com/xap/1.0/"

    invoke-virtual {v2}, Ld7/x;->l()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_160

    invoke-virtual {v2}, Ld7/x;->l()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_160

    invoke-interface {v1}, Ll5/i;->getLength()J

    move-result-wide v6

    cmp-long v3, v6, v4

    if-nez v3, :cond_e2

    :cond_df
    :goto_df
    const/4 v1, 0x0

    goto/16 :goto_152

    :cond_e2
    :try_start_e2
    invoke-static {v2}, Lp5/e;->a(Ljava/lang/String;)Lp5/b;

    move-result-object v2
    :try_end_e6
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_e2 .. :try_end_e6} :catch_e7
    .catch Lc5/c1; {:try_start_e2 .. :try_end_e6} :catch_e7
    .catch Ljava/lang/NumberFormatException; {:try_start_e2 .. :try_end_e6} :catch_e7

    goto :goto_ef

    :catch_e7
    const-string v2, "MotionPhotoXmpParser"

    const-string v3, "Ignoring unexpected XMP metadata"

    invoke-static {v2, v3}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    :goto_ef
    if-nez v2, :cond_f2

    goto :goto_df

    :cond_f2
    iget-object v3, v2, Lp5/b;->b:Lq9/l0;

    iget v11, v3, Lq9/l0;->d:I

    if-ge v11, v8, :cond_f9

    goto :goto_df

    :cond_f9
    sub-int/2addr v11, v9

    move-wide v13, v4

    move-wide v15, v13

    move-wide/from16 v19, v15

    move-wide/from16 v21, v19

    const/4 v8, 0x0

    :goto_101
    if-ltz v11, :cond_137

    invoke-virtual {v3, v11}, Lq9/l0;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lp5/b$a;

    const-string v12, "video/mp4"

    iget-object v1, v9, Lp5/b$a;->a:Ljava/lang/String;

    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v1, v8

    if-nez v11, :cond_11f

    iget-wide v8, v9, Lp5/b$a;->c:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x0

    :goto_119
    move-wide/from16 v23, v8

    move-wide v8, v6

    move-wide/from16 v6, v23

    goto :goto_124

    :cond_11f
    iget-wide v8, v9, Lp5/b$a;->b:J

    sub-long v8, v6, v8

    goto :goto_119

    :goto_124
    if-eqz v1, :cond_12f

    cmp-long v12, v6, v8

    if-eqz v12, :cond_12f

    sub-long v21, v8, v6

    move-wide/from16 v19, v6

    const/4 v1, 0x0

    :cond_12f
    if-nez v11, :cond_133

    move-wide v13, v6

    move-wide v15, v8

    :cond_133
    add-int/lit8 v11, v11, -0x1

    move v8, v1

    goto :goto_101

    :cond_137
    cmp-long v1, v19, v4

    if-eqz v1, :cond_df

    cmp-long v1, v21, v4

    if-eqz v1, :cond_df

    cmp-long v1, v13, v4

    if-eqz v1, :cond_df

    cmp-long v1, v15, v4

    if-nez v1, :cond_148

    goto :goto_df

    :cond_148
    new-instance v12, Lcom/google/android/exoplayer2/metadata/mp4/MotionPhotoMetadata;

    iget-wide v1, v2, Lp5/b;->a:J

    move-wide/from16 v17, v1

    invoke-direct/range {v12 .. v22}, Lcom/google/android/exoplayer2/metadata/mp4/MotionPhotoMetadata;-><init>(JJJJJ)V

    move-object v1, v12

    :goto_152
    iput-object v1, v0, Lp5/a;->g:Lcom/google/android/exoplayer2/metadata/mp4/MotionPhotoMetadata;

    if-eqz v1, :cond_160

    iget-wide v1, v1, Lcom/google/android/exoplayer2/metadata/mp4/MotionPhotoMetadata;->d:J

    iput-wide v1, v0, Lp5/a;->f:J

    goto :goto_160

    :cond_15b
    iget v2, v0, Lp5/a;->e:I

    invoke-interface {v1, v2}, Ll5/i;->n(I)V

    :cond_160
    :goto_160
    iput v10, v0, Lp5/a;->c:I

    return v10

    :cond_163
    invoke-virtual {v7, v8}, Ld7/x;->x(I)V

    iget-object v2, v7, Ld7/x;->a:[B

    invoke-interface {v1, v2, v10, v8}, Ll5/i;->readFully([BII)V

    invoke-virtual {v7}, Ld7/x;->v()I

    move-result v1

    sub-int/2addr v1, v8

    iput v1, v0, Lp5/a;->e:I

    iput v8, v0, Lp5/a;->c:I

    return v10

    :cond_175
    invoke-virtual {v7, v8}, Ld7/x;->x(I)V

    iget-object v2, v7, Ld7/x;->a:[B

    invoke-interface {v1, v2, v10, v8}, Ll5/i;->readFully([BII)V

    invoke-virtual {v7}, Ld7/x;->v()I

    move-result v1

    iput v1, v0, Lp5/a;->d:I

    const v2, 0xffda

    if-ne v1, v2, :cond_195

    iget-wide v1, v0, Lp5/a;->f:J

    cmp-long v3, v1, v4

    if-eqz v3, :cond_191

    iput v6, v0, Lp5/a;->c:I

    return v10

    :cond_191
    invoke-virtual {v0}, Lp5/a;->a()V

    return v10

    :cond_195
    const v2, 0xffd0

    if-lt v1, v2, :cond_19f

    const v2, 0xffd9

    if-le v1, v2, :cond_1a6

    :cond_19f
    const v2, 0xff01

    if-eq v1, v2, :cond_1a6

    iput v9, v0, Lp5/a;->c:I

    :cond_1a6
    return v10
.end method

.method public final release()V
    .registers 2

    iget-object v0, p0, Lp5/a;->j:Ls5/f;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_7
    return-void
.end method
