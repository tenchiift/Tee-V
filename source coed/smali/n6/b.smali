###### Class n6.b (n6.b)
.class public final Ln6/b;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/h;


# instance fields
.field public final a:Lo6/d;

.field public final b:Ld7/x;

.field public final c:Ld7/x;

.field public final d:I

.field public final e:Ljava/lang/Object;

.field public final f:Ln6/e;

.field public g:Ll5/j;

.field public h:Z

.field public volatile i:J

.field public volatile j:I

.field public k:Z

.field public l:J

.field public m:J


# direct methods
.method public constructor <init>(Ln6/f;I)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Ln6/b;->d:I

    iget-object p2, p1, Ln6/f;->c:Lcom/google/android/exoplayer2/Format;

    iget-object p2, p2, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_80

    :goto_14
    const/4 p2, -0x1

    goto :goto_36

    :sswitch_16
    const-string v0, "video/avc"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1f

    goto :goto_14

    :cond_1f
    const/4 p2, 0x2

    goto :goto_36

    :sswitch_21
    const-string v0, "audio/ac3"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2a

    goto :goto_14

    :cond_2a
    const/4 p2, 0x1

    goto :goto_36

    :sswitch_2c
    const-string v0, "audio/mp4a-latm"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_35

    goto :goto_14

    :cond_35
    const/4 p2, 0x0

    :goto_36
    packed-switch p2, :pswitch_data_8e

    const/4 p1, 0x0

    goto :goto_4e

    :pswitch_3b
    new-instance p2, Lo6/c;

    invoke-direct {p2, p1}, Lo6/c;-><init>(Ln6/f;)V

    :goto_40
    move-object p1, p2

    goto :goto_4e

    :pswitch_42
    new-instance p2, Lo6/b;

    invoke-direct {p2, p1}, Lo6/b;-><init>(Ln6/f;)V

    goto :goto_40

    :pswitch_48
    new-instance p2, Lo6/a;

    invoke-direct {p2, p1}, Lo6/a;-><init>(Ln6/f;)V

    goto :goto_40

    :goto_4e
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Ln6/b;->a:Lo6/d;

    new-instance p1, Ld7/x;

    const p2, 0xffe3

    invoke-direct {p1, p2}, Ld7/x;-><init>(I)V

    iput-object p1, p0, Ln6/b;->b:Ld7/x;

    new-instance p1, Ld7/x;

    invoke-direct {p1}, Ld7/x;-><init>()V

    iput-object p1, p0, Ln6/b;->c:Ld7/x;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln6/b;->e:Ljava/lang/Object;

    new-instance p1, Ln6/e;

    invoke-direct {p1}, Ln6/e;-><init>()V

    iput-object p1, p0, Ln6/b;->f:Ln6/e;

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Ln6/b;->i:J

    iput v1, p0, Ln6/b;->j:I

    iput-wide p1, p0, Ln6/b;->l:J

    iput-wide p1, p0, Ln6/b;->m:J

    return-void

    :sswitch_data_80
    .sparse-switch
        -0x3313c2e -> :sswitch_2c
        0xb269698 -> :sswitch_21
        0x4f62373a -> :sswitch_16
    .end sparse-switch

    :pswitch_data_8e
    .packed-switch 0x0
        :pswitch_48
        :pswitch_42
        :pswitch_3b
    .end packed-switch
.end method


# virtual methods
.method public final b(JJ)V
    .registers 6

    iget-object v0, p0, Ln6/b;->e:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iput-wide p1, p0, Ln6/b;->l:J

    iput-wide p3, p0, Ln6/b;->m:J

    monitor-exit v0

    return-void

    :catchall_9
    move-exception p1

    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p1
.end method

.method public final e(Ll5/j;)V
    .registers 5

    iget-object v0, p0, Ln6/b;->a:Lo6/d;

    iget v1, p0, Ln6/b;->d:I

    invoke-interface {v0, p1, v1}, Lo6/d;->a(Ll5/j;I)V

    invoke-interface {p1}, Ll5/j;->e()V

    new-instance v0, Ll5/u$b;

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {v0, v1, v2}, Ll5/u$b;-><init>(J)V

    invoke-interface {p1, v0}, Ll5/j;->a(Ll5/u;)V

    iput-object p1, p0, Ln6/b;->g:Ll5/j;

    return-void
.end method

.method public final f(Ll5/i;)Z
    .registers 3

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "RTP packets are transmitted in a packet stream do not support sniffing."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final i(Ll5/i;Ll5/t;)I
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    iget-object v0, v1, Ln6/b;->g:Ll5/j;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v1, Ln6/b;->b:Ld7/x;

    iget-object v0, v0, Ld7/x;->a:[B

    const v2, 0xffe3

    const/4 v3, 0x0

    move-object/from16 v4, p1

    invoke-interface {v4, v0, v3, v2}, Lc7/g;->read([BII)I

    move-result v0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_19

    return v2

    :cond_19
    if-nez v0, :cond_1d

    goto/16 :goto_be

    :cond_1d
    iget-object v4, v1, Ln6/b;->b:Ld7/x;

    invoke-virtual {v4, v3}, Ld7/x;->A(I)V

    iget-object v4, v1, Ln6/b;->b:Ld7/x;

    invoke-virtual {v4, v0}, Ld7/x;->z(I)V

    iget-object v0, v1, Ln6/b;->b:Ld7/x;

    sget-object v4, Ln6/c;->g:[B

    invoke-virtual {v0}, Ld7/x;->a()I

    move-result v5

    const/16 v6, 0xc

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-ge v5, v6, :cond_37

    goto/16 :goto_a6

    :cond_37
    invoke-virtual {v0}, Ld7/x;->q()I

    move-result v5

    shr-int/lit8 v6, v5, 0x6

    int-to-byte v6, v6

    and-int/lit8 v5, v5, 0xf

    int-to-byte v5, v5

    const/4 v9, 0x2

    if-eq v6, v9, :cond_45

    goto :goto_a6

    :cond_45
    invoke-virtual {v0}, Ld7/x;->q()I

    move-result v6

    shr-int/lit8 v8, v6, 0x7

    and-int/2addr v8, v7

    if-ne v8, v7, :cond_50

    const/4 v8, 0x1

    goto :goto_51

    :cond_50
    const/4 v8, 0x0

    :goto_51
    and-int/lit8 v6, v6, 0x7f

    int-to-byte v6, v6

    invoke-virtual {v0}, Ld7/x;->v()I

    move-result v9

    invoke-virtual {v0}, Ld7/x;->r()J

    move-result-wide v10

    invoke-virtual {v0}, Ld7/x;->d()I

    move-result v12

    if-lez v5, :cond_73

    mul-int/lit8 v13, v5, 0x4

    new-array v13, v13, [B

    const/4 v14, 0x0

    :goto_67
    if-ge v14, v5, :cond_73

    mul-int/lit8 v15, v14, 0x4

    const/4 v7, 0x4

    invoke-virtual {v0, v15, v13, v7}, Ld7/x;->c(I[BI)V

    add-int/lit8 v14, v14, 0x1

    const/4 v7, 0x1

    goto :goto_67

    :cond_73
    invoke-virtual {v0}, Ld7/x;->a()I

    move-result v5

    new-array v5, v5, [B

    invoke-virtual {v0}, Ld7/x;->a()I

    move-result v7

    invoke-virtual {v0, v3, v5, v7}, Ld7/x;->c(I[BI)V

    new-instance v0, Ln6/c$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v4, v0, Ln6/c$a;->f:[B

    iput-boolean v8, v0, Ln6/c$a;->a:Z

    iput-byte v6, v0, Ln6/c$a;->b:B

    const v4, 0xffff

    if-ltz v9, :cond_94

    if-gt v9, v4, :cond_94

    const/4 v6, 0x1

    goto :goto_95

    :cond_94
    const/4 v6, 0x0

    :goto_95
    invoke-static {v6}, Ld7/a;->b(Z)V

    and-int/2addr v4, v9

    iput v4, v0, Ln6/c$a;->c:I

    iput-wide v10, v0, Ln6/c$a;->d:J

    iput v12, v0, Ln6/c$a;->e:I

    iput-object v5, v0, Ln6/c$a;->f:[B

    new-instance v8, Ln6/c;

    invoke-direct {v8, v0}, Ln6/c;-><init>(Ln6/c$a;)V

    :goto_a6
    if-nez v8, :cond_a9

    goto :goto_be

    :cond_a9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    const-wide/16 v6, 0x1e

    sub-long v6, v4, v6

    iget-object v0, v1, Ln6/b;->f:Ln6/e;

    invoke-virtual {v0, v8, v4, v5}, Ln6/e;->c(Ln6/c;J)V

    iget-object v0, v1, Ln6/b;->f:Ln6/e;

    invoke-virtual {v0, v6, v7}, Ln6/e;->d(J)Ln6/c;

    move-result-object v0

    if-nez v0, :cond_bf

    :goto_be
    return v3

    :cond_bf
    iget-boolean v4, v1, Ln6/b;->h:Z

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    if-nez v4, :cond_e4

    iget-wide v4, v1, Ln6/b;->i:J

    cmp-long v10, v4, v8

    if-nez v10, :cond_d2

    iget-wide v4, v0, Ln6/c;->d:J

    iput-wide v4, v1, Ln6/b;->i:J

    :cond_d2
    iget v4, v1, Ln6/b;->j:I

    if-ne v4, v2, :cond_da

    iget v2, v0, Ln6/c;->c:I

    iput v2, v1, Ln6/b;->j:I

    :cond_da
    iget-object v2, v1, Ln6/b;->a:Lo6/d;

    iget-wide v4, v1, Ln6/b;->i:J

    invoke-interface {v2, v4, v5}, Lo6/d;->d(J)V

    const/4 v2, 0x1

    iput-boolean v2, v1, Ln6/b;->h:Z

    :cond_e4
    iget-object v2, v1, Ln6/b;->e:Ljava/lang/Object;

    monitor-enter v2

    :try_start_e7
    iget-boolean v4, v1, Ln6/b;->k:Z

    if-eqz v4, :cond_10e

    iget-wide v4, v1, Ln6/b;->l:J

    cmp-long v0, v4, v8

    if-eqz v0, :cond_12e

    iget-wide v4, v1, Ln6/b;->m:J

    cmp-long v0, v4, v8

    if-eqz v0, :cond_12e

    iget-object v0, v1, Ln6/b;->f:Ln6/e;

    invoke-virtual {v0}, Ln6/e;->e()V

    iget-object v0, v1, Ln6/b;->a:Lo6/d;

    iget-wide v4, v1, Ln6/b;->l:J

    iget-wide v6, v1, Ln6/b;->m:J

    invoke-interface {v0, v4, v5, v6, v7}, Lo6/d;->b(JJ)V

    iput-boolean v3, v1, Ln6/b;->k:Z

    iput-wide v8, v1, Ln6/b;->l:J

    iput-wide v8, v1, Ln6/b;->m:J

    goto :goto_12e

    :catchall_10c
    move-exception v0

    goto :goto_130

    :cond_10e
    iget-object v4, v1, Ln6/b;->c:Ld7/x;

    iget-object v5, v0, Ln6/c;->f:[B

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v8, v5

    invoke-virtual {v4, v8, v5}, Ld7/x;->y(I[B)V

    iget-object v9, v1, Ln6/b;->a:Lo6/d;

    iget-object v10, v1, Ln6/b;->c:Ld7/x;

    iget-wide v11, v0, Ln6/c;->d:J

    iget v13, v0, Ln6/c;->c:I

    iget-boolean v14, v0, Ln6/c;->a:Z

    invoke-interface/range {v9 .. v14}, Lo6/d;->c(Ld7/x;JIZ)V

    iget-object v0, v1, Ln6/b;->f:Ln6/e;

    invoke-virtual {v0, v6, v7}, Ln6/e;->d(J)Ln6/c;

    move-result-object v0

    if-nez v0, :cond_10e

    :cond_12e
    :goto_12e
    monitor-exit v2

    return v3

    :goto_130
    monitor-exit v2
    :try_end_131
    .catchall {:try_start_e7 .. :try_end_131} :catchall_10c

    throw v0
.end method

.method public final release()V
    .registers 1

    return-void
.end method
