###### Class o6.c (o6.c)
.class public final Lo6/c;
.super Ljava/lang/Object;

# interfaces
.implements Lo6/d;


# instance fields
.field public final a:Ld7/x;

.field public final b:Ld7/x;

.field public final c:Ln6/f;

.field public d:Ll5/w;

.field public e:I

.field public f:J

.field public g:I

.field public h:I

.field public i:J


# direct methods
.method public constructor <init>(Ln6/f;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ld7/x;

    sget-object v1, Ld7/t;->a:[B

    invoke-direct {v0, v1}, Ld7/x;-><init>([B)V

    iput-object v0, p0, Lo6/c;->b:Ld7/x;

    iput-object p1, p0, Lo6/c;->c:Ln6/f;

    new-instance p1, Ld7/x;

    invoke-direct {p1}, Ld7/x;-><init>()V

    iput-object p1, p0, Lo6/c;->a:Ld7/x;

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lo6/c;->f:J

    const/4 p1, -0x1

    iput p1, p0, Lo6/c;->g:I

    return-void
.end method


# virtual methods
.method public final a(Ll5/j;I)V
    .registers 4

    const/4 v0, 0x2

    invoke-interface {p1, p2, v0}, Ll5/j;->b(II)Ll5/w;

    move-result-object p1

    iput-object p1, p0, Lo6/c;->d:Ll5/w;

    sget p2, Ld7/j0;->a:I

    iget-object p2, p0, Lo6/c;->c:Ln6/f;

    iget-object p2, p2, Ln6/f;->c:Lcom/google/android/exoplayer2/Format;

    invoke-interface {p1, p2}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    return-void
.end method

.method public final b(JJ)V
    .registers 5

    iput-wide p1, p0, Lo6/c;->f:J

    const/4 p1, 0x0

    iput p1, p0, Lo6/c;->h:I

    iput-wide p3, p0, Lo6/c;->i:J

    return-void
.end method

.method public final c(Ld7/x;JIZ)V
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-wide/from16 v2, p2

    move/from16 v4, p4

    const/4 v5, 0x0

    :try_start_9
    iget-object v6, v0, Ld7/x;->a:[B

    const/4 v7, 0x0

    aget-byte v6, v6, v7
    :try_end_e
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_9 .. :try_end_e} :catch_128

    and-int/lit8 v6, v6, 0x1f

    iget-object v8, v1, Lo6/c;->d:Ll5/w;

    invoke-static {v8}, Ld7/a;->e(Ljava/lang/Object;)V

    const/4 v8, 0x5

    const/4 v9, 0x1

    const/16 v10, 0x18

    if-lez v6, :cond_42

    if-ge v6, v10, :cond_42

    invoke-virtual {v0}, Ld7/x;->a()I

    move-result v5

    iget v6, v1, Lo6/c;->h:I

    invoke-virtual {v1}, Lo6/c;->e()I

    move-result v10

    add-int/2addr v10, v6

    iput v10, v1, Lo6/c;->h:I

    iget-object v6, v1, Lo6/c;->d:Ll5/w;

    invoke-interface {v6, v5, v0}, Ll5/w;->a(ILd7/x;)V

    iget v6, v1, Lo6/c;->h:I

    add-int/2addr v6, v5

    iput v6, v1, Lo6/c;->h:I

    iget-object v0, v0, Ld7/x;->a:[B

    aget-byte v0, v0, v7

    and-int/lit8 v0, v0, 0x1f

    if-ne v0, v8, :cond_3d

    goto :goto_3e

    :cond_3d
    const/4 v9, 0x0

    :goto_3e
    iput v9, v1, Lo6/c;->e:I

    goto/16 :goto_e4

    :cond_42
    if-ne v6, v10, :cond_6a

    invoke-virtual {v0}, Ld7/x;->q()I

    :goto_47
    invoke-virtual {v0}, Ld7/x;->a()I

    move-result v5

    const/4 v6, 0x4

    if-le v5, v6, :cond_66

    invoke-virtual {v0}, Ld7/x;->v()I

    move-result v5

    iget v6, v1, Lo6/c;->h:I

    invoke-virtual {v1}, Lo6/c;->e()I

    move-result v8

    add-int/2addr v8, v6

    iput v8, v1, Lo6/c;->h:I

    iget-object v6, v1, Lo6/c;->d:Ll5/w;

    invoke-interface {v6, v5, v0}, Ll5/w;->a(ILd7/x;)V

    iget v6, v1, Lo6/c;->h:I

    add-int/2addr v6, v5

    iput v6, v1, Lo6/c;->h:I

    goto :goto_47

    :cond_66
    iput v7, v1, Lo6/c;->e:I

    goto/16 :goto_e4

    :cond_6a
    const/16 v10, 0x1c

    if-ne v6, v10, :cond_115

    iget-object v5, v0, Ld7/x;->a:[B

    aget-byte v6, v5, v7

    aget-byte v10, v5, v9

    and-int/lit16 v6, v6, 0xe0

    and-int/lit8 v11, v10, 0x1f

    or-int/2addr v6, v11

    and-int/lit16 v11, v10, 0x80

    if-lez v11, :cond_7f

    const/4 v11, 0x1

    goto :goto_80

    :cond_7f
    const/4 v11, 0x0

    :goto_80
    and-int/lit8 v10, v10, 0x40

    if-lez v10, :cond_86

    const/4 v10, 0x1

    goto :goto_87

    :cond_86
    const/4 v10, 0x0

    :goto_87
    iget-object v12, v1, Lo6/c;->a:Ld7/x;

    if-eqz v11, :cond_a4

    iget v5, v1, Lo6/c;->h:I

    invoke-virtual {v1}, Lo6/c;->e()I

    move-result v11

    add-int/2addr v11, v5

    iput v11, v1, Lo6/c;->h:I

    iget-object v0, v0, Ld7/x;->a:[B

    int-to-byte v5, v6

    aput-byte v5, v0, v9

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v5, v0

    invoke-virtual {v12, v5, v0}, Ld7/x;->y(I[B)V

    invoke-virtual {v12, v9}, Ld7/x;->A(I)V

    goto :goto_cc

    :cond_a4
    iget v0, v1, Lo6/c;->g:I

    add-int/2addr v0, v9

    const v11, 0xffff

    rem-int/2addr v0, v11

    if-eq v4, v0, :cond_c1

    sget v5, Ld7/j0;->a:I

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v5, "; received: "

    const-string v6, ". Dropping packet."

    const-string v8, "Received RTP packet with unexpected sequence number. Expected: "

    invoke-static {v8, v0, v5, v4, v6}, Landroidx/mediarouter/media/x;->c(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "RtpH264Reader"

    invoke-static {v5, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_e4

    :cond_c1
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v0, v5

    invoke-virtual {v12, v0, v5}, Ld7/x;->y(I[B)V

    const/4 v0, 0x2

    invoke-virtual {v12, v0}, Ld7/x;->A(I)V

    :goto_cc
    invoke-virtual {v12}, Ld7/x;->a()I

    move-result v0

    iget-object v5, v1, Lo6/c;->d:Ll5/w;

    invoke-interface {v5, v0, v12}, Ll5/w;->a(ILd7/x;)V

    iget v5, v1, Lo6/c;->h:I

    add-int/2addr v5, v0

    iput v5, v1, Lo6/c;->h:I

    if-eqz v10, :cond_e4

    and-int/lit8 v0, v6, 0x1f

    if-ne v0, v8, :cond_e1

    goto :goto_e2

    :cond_e1
    const/4 v9, 0x0

    :goto_e2
    iput v9, v1, Lo6/c;->e:I

    :cond_e4
    :goto_e4
    if-eqz p5, :cond_112

    iget-wide v5, v1, Lo6/c;->f:J

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v5, v8

    if-nez v0, :cond_f3

    iput-wide v2, v1, Lo6/c;->f:J

    :cond_f3
    iget-wide v5, v1, Lo6/c;->i:J

    iget-wide v8, v1, Lo6/c;->f:J

    sub-long v10, v2, v8

    const-wide/32 v12, 0xf4240

    const-wide/32 v14, 0x15f90

    invoke-static/range {v10 .. v15}, Ld7/j0;->K(JJJ)J

    move-result-wide v2

    add-long v9, v5, v2

    iget-object v8, v1, Lo6/c;->d:Ll5/w;

    iget v11, v1, Lo6/c;->e:I

    iget v12, v1, Lo6/c;->h:I

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-interface/range {v8 .. v14}, Ll5/w;->d(JIIILl5/w$a;)V

    iput v7, v1, Lo6/c;->h:I

    :cond_112
    iput v4, v1, Lo6/c;->g:I

    return-void

    :cond_115
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v2, v9, [Ljava/lang/Object;

    aput-object v0, v2, v7

    const-string v0, "RTP H264 packetization mode [%d] not supported."

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :catch_128
    move-exception v0

    invoke-static {v0, v5}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0
.end method

.method public final d(J)V
    .registers 3

    return-void
.end method

.method public final e()I
    .registers 4

    const/4 v0, 0x0

    iget-object v1, p0, Lo6/c;->b:Ld7/x;

    invoke-virtual {v1, v0}, Ld7/x;->A(I)V

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v0

    iget-object v2, p0, Lo6/c;->d:Ll5/w;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v2, v0, v1}, Ll5/w;->a(ILd7/x;)V

    return v0
.end method
