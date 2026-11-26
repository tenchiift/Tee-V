###### Class r6.k (r6.k)
.class public final Lr6/k;
.super Lcom/google/android/exoplayer2/a;

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field public final a:Landroid/os/Handler;

.field public final b:Lc5/n1$b;

.field public final c:Lr6/g$a;

.field public final d:Lc5/p0;

.field public e:Z

.field public f:Z

.field public g:Z

.field public h:I

.field public i:Lcom/google/android/exoplayer2/Format;

.field public j:Lr6/e;

.field public k:Lr6/h;

.field public l:Lr6/i;

.field public m:Lr6/i;

.field public n:I

.field public o:J


# direct methods
.method public constructor <init>(Lc5/n1$b;Landroid/os/Looper;)V
    .registers 4

    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/google/android/exoplayer2/a;-><init>(I)V

    iput-object p1, p0, Lr6/k;->b:Lc5/n1$b;

    if-nez p2, :cond_a

    const/4 p1, 0x0

    goto :goto_11

    :cond_a
    sget p1, Ld7/j0;->a:I

    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1, p2, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    :goto_11
    iput-object p1, p0, Lr6/k;->a:Landroid/os/Handler;

    sget-object p1, Lr6/g;->a:Lr6/g$a;

    iput-object p1, p0, Lr6/k;->c:Lr6/g$a;

    new-instance p1, Lc5/p0;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr6/k;->d:Lc5/p0;

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lr6/k;->o:J

    return-void
.end method


# virtual methods
.method public final a()J
    .registers 5

    iget v0, p0, Lr6/k;->n:I

    const/4 v1, -0x1

    const-wide v2, 0x7fffffffffffffffL

    if-ne v0, v1, :cond_b

    return-wide v2

    :cond_b
    iget-object v0, p0, Lr6/k;->l:Lr6/i;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p0, Lr6/k;->n:I

    iget-object v1, p0, Lr6/k;->l:Lr6/i;

    invoke-virtual {v1}, Lr6/i;->e()I

    move-result v1

    if-lt v0, v1, :cond_1b

    return-wide v2

    :cond_1b
    iget-object v0, p0, Lr6/k;->l:Lr6/i;

    iget v1, p0, Lr6/k;->n:I

    invoke-virtual {v0, v1}, Lr6/i;->d(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public final b()V
    .registers 7

    const/4 v0, 0x1

    iput-boolean v0, p0, Lr6/k;->g:Z

    iget-object v1, p0, Lr6/k;->i:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Lr6/k;->c:Lr6/g$a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    iget v3, v1, Lcom/google/android/exoplayer2/Format;->D:I

    iget-object v1, v1, Lcom/google/android/exoplayer2/Format;->n:Ljava/util/List;

    if-eqz v2, :cond_dd

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, -0x1

    sparse-switch v4, :sswitch_data_ea

    :goto_1d
    const/4 v0, -0x1

    goto/16 :goto_9b

    :sswitch_20
    const-string v0, "application/ttml+xml"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    goto :goto_1d

    :cond_29
    const/16 v0, 0xa

    goto/16 :goto_9b

    :sswitch_2d
    const-string v0, "application/x-subrip"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_36

    goto :goto_1d

    :cond_36
    const/16 v0, 0x9

    goto/16 :goto_9b

    :sswitch_3a
    const-string v0, "application/cea-708"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    goto :goto_1d

    :cond_43
    const/16 v0, 0x8

    goto :goto_9b

    :sswitch_46
    const-string v0, "application/cea-608"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4f

    goto :goto_1d

    :cond_4f
    const/4 v0, 0x7

    goto :goto_9b

    :sswitch_51
    const-string v0, "application/x-mp4-cea-608"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5a

    goto :goto_1d

    :cond_5a
    const/4 v0, 0x6

    goto :goto_9b

    :sswitch_5c
    const-string v0, "text/x-ssa"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_65

    goto :goto_1d

    :cond_65
    const/4 v0, 0x5

    goto :goto_9b

    :sswitch_67
    const-string v0, "application/x-quicktime-tx3g"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_70

    goto :goto_1d

    :cond_70
    const/4 v0, 0x4

    goto :goto_9b

    :sswitch_72
    const-string v0, "text/vtt"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7b

    goto :goto_1d

    :cond_7b
    const/4 v0, 0x3

    goto :goto_9b

    :sswitch_7d
    const-string v0, "application/x-mp4-vtt"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_86

    goto :goto_1d

    :cond_86
    const/4 v0, 0x2

    goto :goto_9b

    :sswitch_88
    const-string v4, "application/pgs"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9b

    goto :goto_1d

    :sswitch_91
    const-string v0, "application/dvbsubs"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9a

    goto :goto_1d

    :cond_9a
    const/4 v0, 0x0

    :cond_9b
    :goto_9b
    packed-switch v0, :pswitch_data_118

    goto :goto_dd

    :pswitch_9f
    new-instance v0, Ly6/c;

    invoke-direct {v0}, Ly6/c;-><init>()V

    goto :goto_da

    :pswitch_a5
    new-instance v0, Lx6/a;

    invoke-direct {v0}, Lx6/a;-><init>()V

    goto :goto_da

    :pswitch_ab
    new-instance v0, Ls6/c;

    invoke-direct {v0, v3, v1}, Ls6/c;-><init>(ILjava/util/List;)V

    goto :goto_da

    :pswitch_b1
    new-instance v0, Ls6/a;

    invoke-direct {v0, v2, v3}, Ls6/a;-><init>(Ljava/lang/String;I)V

    goto :goto_da

    :pswitch_b7
    new-instance v0, Lw6/a;

    invoke-direct {v0, v1}, Lw6/a;-><init>(Ljava/util/List;)V

    goto :goto_da

    :pswitch_bd
    new-instance v0, Lz6/a;

    invoke-direct {v0, v1}, Lz6/a;-><init>(Ljava/util/List;)V

    goto :goto_da

    :pswitch_c3
    new-instance v0, La7/h;

    invoke-direct {v0}, La7/h;-><init>()V

    goto :goto_da

    :pswitch_c9
    new-instance v0, La7/a;

    invoke-direct {v0}, La7/a;-><init>()V

    goto :goto_da

    :pswitch_cf
    new-instance v0, Lu6/a;

    invoke-direct {v0}, Lu6/a;-><init>()V

    goto :goto_da

    :pswitch_d5
    new-instance v0, Lt6/a;

    invoke-direct {v0, v1}, Lt6/a;-><init>(Ljava/util/List;)V

    :goto_da
    iput-object v0, p0, Lr6/k;->j:Lr6/e;

    return-void

    :cond_dd
    :goto_dd
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Attempted to create decoder for unsupported MIME type: "

    invoke-static {v1, v2}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :sswitch_data_ea
    .sparse-switch
        -0x5091057c -> :sswitch_91
        -0x4a6813e3 -> :sswitch_88
        -0x3d28a9ba -> :sswitch_7d
        -0x3be2f26c -> :sswitch_72
        0x2935f49f -> :sswitch_67
        0x310bebca -> :sswitch_5c
        0x37713300 -> :sswitch_51
        0x5d578071 -> :sswitch_46
        0x5d578432 -> :sswitch_3a
        0x63771bad -> :sswitch_2d
        0x64f8068a -> :sswitch_20
    .end sparse-switch

    :pswitch_data_118
    .packed-switch 0x0
        :pswitch_d5
        :pswitch_cf
        :pswitch_c9
        :pswitch_c3
        :pswitch_bd
        :pswitch_b7
        :pswitch_b1
        :pswitch_b1
        :pswitch_ab
        :pswitch_a5
        :pswitch_9f
    .end packed-switch
.end method

.method public final c()V
    .registers 3

    const/4 v0, 0x0

    iput-object v0, p0, Lr6/k;->k:Lr6/h;

    const/4 v1, -0x1

    iput v1, p0, Lr6/k;->n:I

    iget-object v1, p0, Lr6/k;->l:Lr6/i;

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Lf5/i;->h()V

    iput-object v0, p0, Lr6/k;->l:Lr6/i;

    :cond_f
    iget-object v1, p0, Lr6/k;->m:Lr6/i;

    if-eqz v1, :cond_18

    invoke-virtual {v1}, Lf5/i;->h()V

    iput-object v0, p0, Lr6/k;->m:Lr6/i;

    :cond_18
    return-void
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    const-string v0, "TextRenderer"

    return-object v0
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .registers 3

    iget v0, p1, Landroid/os/Message;->what:I

    if-nez v0, :cond_f

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    iget-object v0, p0, Lr6/k;->b:Lc5/n1$b;

    invoke-virtual {v0, p1}, Lc5/n1$b;->e(Ljava/util/List;)V

    const/4 p1, 0x1

    return p1

    :cond_f
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method

.method public final isEnded()Z
    .registers 2

    iget-boolean v0, p0, Lr6/k;->f:Z

    return v0
.end method

.method public final isReady()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final onDisabled()V
    .registers 5

    const/4 v0, 0x0

    iput-object v0, p0, Lr6/k;->i:Lcom/google/android/exoplayer2/Format;

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v1, p0, Lr6/k;->o:J

    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const/4 v2, 0x0

    iget-object v3, p0, Lr6/k;->a:Landroid/os/Handler;

    if-eqz v3, :cond_19

    invoke-virtual {v3, v2, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    goto :goto_1e

    :cond_19
    iget-object v3, p0, Lr6/k;->b:Lc5/n1$b;

    invoke-virtual {v3, v1}, Lc5/n1$b;->e(Ljava/util/List;)V

    :goto_1e
    invoke-virtual {p0}, Lr6/k;->c()V

    iget-object v1, p0, Lr6/k;->j:Lr6/e;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v1}, Lf5/d;->release()V

    iput-object v0, p0, Lr6/k;->j:Lr6/e;

    iput v2, p0, Lr6/k;->h:I

    return-void
.end method

.method public final onPositionReset(JZ)V
    .registers 6

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const/4 p2, 0x0

    iget-object p3, p0, Lr6/k;->a:Landroid/os/Handler;

    if-eqz p3, :cond_f

    invoke-virtual {p3, p2, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    goto :goto_14

    :cond_f
    iget-object p3, p0, Lr6/k;->b:Lc5/n1$b;

    invoke-virtual {p3, p1}, Lc5/n1$b;->e(Ljava/util/List;)V

    :goto_14
    iput-boolean p2, p0, Lr6/k;->e:Z

    iput-boolean p2, p0, Lr6/k;->f:Z

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lr6/k;->o:J

    iget p1, p0, Lr6/k;->h:I

    if-eqz p1, :cond_37

    invoke-virtual {p0}, Lr6/k;->c()V

    iget-object p1, p0, Lr6/k;->j:Lr6/e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Lf5/d;->release()V

    const/4 p1, 0x0

    iput-object p1, p0, Lr6/k;->j:Lr6/e;

    iput p2, p0, Lr6/k;->h:I

    invoke-virtual {p0}, Lr6/k;->b()V

    return-void

    :cond_37
    invoke-virtual {p0}, Lr6/k;->c()V

    iget-object p1, p0, Lr6/k;->j:Lr6/e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Lf5/d;->flush()V

    return-void
.end method

.method public final onStreamChanged([Lcom/google/android/exoplayer2/Format;JJ)V
    .registers 6

    const/4 p2, 0x0

    aget-object p1, p1, p2

    iput-object p1, p0, Lr6/k;->i:Lcom/google/android/exoplayer2/Format;

    iget-object p1, p0, Lr6/k;->j:Lr6/e;

    if-eqz p1, :cond_d

    const/4 p1, 0x1

    iput p1, p0, Lr6/k;->h:I

    return-void

    :cond_d
    invoke-virtual {p0}, Lr6/k;->b()V

    return-void
.end method

.method public final render(JJ)V
    .registers 24

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    iget-object v0, v1, Lr6/k;->d:Lc5/p0;

    invoke-virtual {v1}, Lcom/google/android/exoplayer2/a;->isCurrentStreamFinal()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_21

    iget-wide v6, v1, Lr6/k;->o:J

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v6, v8

    if-eqz v4, :cond_21

    cmp-long v4, v2, v6

    if-ltz v4, :cond_21

    invoke-virtual {v1}, Lr6/k;->c()V

    iput-boolean v5, v1, Lr6/k;->f:Z

    :cond_21
    iget-boolean v4, v1, Lr6/k;->f:Z

    if-eqz v4, :cond_27

    goto/16 :goto_17b

    :cond_27
    iget-object v4, v1, Lr6/k;->m:Lr6/i;

    const-string v6, "Subtitle decoding failed. streamFormat="

    const-string v7, "TextRenderer"

    iget-object v8, v1, Lr6/k;->b:Lc5/n1$b;

    iget-object v9, v1, Lr6/k;->a:Landroid/os/Handler;

    const/4 v10, 0x0

    const/4 v11, 0x0

    if-nez v4, :cond_7f

    iget-object v4, v1, Lr6/k;->j:Lr6/e;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v4, v2, v3}, Lr6/e;->a(J)V

    :try_start_3d
    iget-object v4, v1, Lr6/k;->j:Lr6/e;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v4}, Lf5/d;->dequeueOutputBuffer()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lr6/i;

    iput-object v4, v1, Lr6/k;->m:Lr6/i;
    :try_end_4a
    .catch Lr6/f; {:try_start_3d .. :try_end_4a} :catch_4b

    goto :goto_7f

    :catch_4b
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lr6/k;->i:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2, v0}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    if-eqz v9, :cond_69

    invoke-virtual {v9, v11, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_6c

    :cond_69
    invoke-virtual {v8, v0}, Lc5/n1$b;->e(Ljava/util/List;)V

    :goto_6c
    invoke-virtual {v1}, Lr6/k;->c()V

    iget-object v0, v1, Lr6/k;->j:Lr6/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0}, Lf5/d;->release()V

    iput-object v10, v1, Lr6/k;->j:Lr6/e;

    iput v11, v1, Lr6/k;->h:I

    invoke-virtual {v1}, Lr6/k;->b()V

    return-void

    :cond_7f
    :goto_7f
    invoke-virtual {v1}, Lcom/google/android/exoplayer2/a;->getState()I

    move-result v4

    const/4 v12, 0x2

    if-eq v4, v12, :cond_88

    goto/16 :goto_17b

    :cond_88
    iget-object v4, v1, Lr6/k;->l:Lr6/i;

    if-eqz v4, :cond_a0

    invoke-virtual {v1}, Lr6/k;->a()J

    move-result-wide v13

    const/4 v4, 0x0

    :goto_91
    cmp-long v15, v13, v2

    if-gtz v15, :cond_a1

    iget v4, v1, Lr6/k;->n:I

    add-int/2addr v4, v5

    iput v4, v1, Lr6/k;->n:I

    invoke-virtual {v1}, Lr6/k;->a()J

    move-result-wide v13

    const/4 v4, 0x1

    goto :goto_91

    :cond_a0
    const/4 v4, 0x0

    :cond_a1
    iget-object v13, v1, Lr6/k;->m:Lr6/i;

    const/4 v14, 0x4

    if-eqz v13, :cond_f0

    invoke-virtual {v13, v14}, Lf5/a;->g(I)Z

    move-result v15

    if-eqz v15, :cond_d8

    if-nez v4, :cond_f0

    invoke-virtual {v1}, Lr6/k;->a()J

    move-result-wide v15

    const-wide v17, 0x7fffffffffffffffL

    cmp-long v13, v15, v17

    if-nez v13, :cond_f0

    iget v13, v1, Lr6/k;->h:I

    if-ne v13, v12, :cond_d2

    invoke-virtual {v1}, Lr6/k;->c()V

    iget-object v13, v1, Lr6/k;->j:Lr6/e;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v13}, Lf5/d;->release()V

    iput-object v10, v1, Lr6/k;->j:Lr6/e;

    iput v11, v1, Lr6/k;->h:I

    invoke-virtual {v1}, Lr6/k;->b()V

    goto :goto_f0

    :cond_d2
    invoke-virtual {v1}, Lr6/k;->c()V

    iput-boolean v5, v1, Lr6/k;->f:Z

    goto :goto_f0

    :cond_d8
    iget-wide v14, v13, Lf5/i;->b:J

    cmp-long v16, v14, v2

    if-gtz v16, :cond_f0

    iget-object v4, v1, Lr6/k;->l:Lr6/i;

    if-eqz v4, :cond_e5

    invoke-virtual {v4}, Lf5/i;->h()V

    :cond_e5
    invoke-virtual {v13, v2, v3}, Lr6/i;->a(J)I

    move-result v4

    iput v4, v1, Lr6/k;->n:I

    iput-object v13, v1, Lr6/k;->l:Lr6/i;

    iput-object v10, v1, Lr6/k;->m:Lr6/i;

    const/4 v4, 0x1

    :cond_f0
    :goto_f0
    if-eqz v4, :cond_10a

    iget-object v4, v1, Lr6/k;->l:Lr6/i;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, v1, Lr6/k;->l:Lr6/i;

    invoke-virtual {v4, v2, v3}, Lr6/i;->b(J)Ljava/util/List;

    move-result-object v2

    if-eqz v9, :cond_107

    invoke-virtual {v9, v11, v2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    goto :goto_10a

    :cond_107
    invoke-virtual {v8, v2}, Lc5/n1$b;->e(Ljava/util/List;)V

    :cond_10a
    :goto_10a
    iget v2, v1, Lr6/k;->h:I

    if-ne v2, v12, :cond_110

    goto/16 :goto_17b

    :cond_110
    :goto_110
    :try_start_110
    iget-boolean v2, v1, Lr6/k;->e:Z

    if-nez v2, :cond_17b

    iget-object v2, v1, Lr6/k;->k:Lr6/h;

    if-nez v2, :cond_12b

    iget-object v2, v1, Lr6/k;->j:Lr6/e;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v2}, Lf5/d;->dequeueInputBuffer()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lr6/h;

    if-nez v2, :cond_126

    goto :goto_17b

    :cond_126
    iput-object v2, v1, Lr6/k;->k:Lr6/h;

    goto :goto_12b

    :catch_129
    move-exception v0

    goto :goto_17c

    :cond_12b
    :goto_12b
    iget v3, v1, Lr6/k;->h:I

    if-ne v3, v5, :cond_13f

    const/4 v3, 0x4

    iput v3, v2, Lf5/a;->a:I

    iget-object v0, v1, Lr6/k;->j:Lr6/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0, v2}, Lf5/d;->queueInputBuffer(Ljava/lang/Object;)V

    iput-object v10, v1, Lr6/k;->k:Lr6/h;

    iput v12, v1, Lr6/k;->h:I

    return-void

    :cond_13f
    invoke-virtual {v1, v0, v2, v11}, Lcom/google/android/exoplayer2/a;->readSource(Lc5/p0;Lf5/g;I)I

    move-result v3

    const/4 v4, -0x4

    if-ne v3, v4, :cond_177

    const/4 v4, 0x4

    invoke-virtual {v2, v4}, Lf5/a;->g(I)Z

    move-result v3

    if-eqz v3, :cond_152

    iput-boolean v5, v1, Lr6/k;->e:Z

    iput-boolean v11, v1, Lr6/k;->g:Z

    goto :goto_168

    :cond_152
    iget-object v3, v0, Lc5/p0;->b:Lcom/google/android/exoplayer2/Format;

    if-nez v3, :cond_157

    goto :goto_17b

    :cond_157
    iget-wide v13, v3, Lcom/google/android/exoplayer2/Format;->p:J

    iput-wide v13, v2, Lr6/h;->i:J

    invoke-virtual {v2}, Lf5/g;->j()V

    iget-boolean v3, v1, Lr6/k;->g:Z

    invoke-virtual {v2, v5}, Lf5/a;->g(I)Z

    move-result v13

    xor-int/2addr v13, v5

    and-int/2addr v3, v13

    iput-boolean v3, v1, Lr6/k;->g:Z

    :goto_168
    iget-boolean v3, v1, Lr6/k;->g:Z

    if-nez v3, :cond_110

    iget-object v3, v1, Lr6/k;->j:Lr6/e;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v3, v2}, Lf5/d;->queueInputBuffer(Ljava/lang/Object;)V

    iput-object v10, v1, Lr6/k;->k:Lr6/h;
    :try_end_176
    .catch Lr6/f; {:try_start_110 .. :try_end_176} :catch_129

    goto :goto_110

    :cond_177
    const/4 v4, 0x4

    const/4 v2, -0x3

    if-ne v3, v2, :cond_110

    :cond_17b
    :goto_17b
    return-void

    :goto_17c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lr6/k;->i:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2, v0}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    if-eqz v9, :cond_199

    invoke-virtual {v9, v11, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_19c

    :cond_199
    invoke-virtual {v8, v0}, Lc5/n1$b;->e(Ljava/util/List;)V

    :goto_19c
    invoke-virtual {v1}, Lr6/k;->c()V

    iget-object v0, v1, Lr6/k;->j:Lr6/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0}, Lf5/d;->release()V

    iput-object v10, v1, Lr6/k;->j:Lr6/e;

    iput v11, v1, Lr6/k;->h:I

    invoke-virtual {v1}, Lr6/k;->b()V

    return-void
.end method

.method public final supportsFormat(Lcom/google/android/exoplayer2/Format;)I
    .registers 4

    iget-object v0, p0, Lr6/k;->c:Lr6/g$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    const-string v1, "text/vtt"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6c

    const-string v1, "text/x-ssa"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6c

    const-string v1, "application/ttml+xml"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6c

    const-string v1, "application/x-mp4-vtt"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6c

    const-string v1, "application/x-subrip"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6c

    const-string v1, "application/x-quicktime-tx3g"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6c

    const-string v1, "application/cea-608"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6c

    const-string v1, "application/x-mp4-cea-608"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6c

    const-string v1, "application/cea-708"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6c

    const-string v1, "application/dvbsubs"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6c

    const-string v1, "application/pgs"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_60

    goto :goto_6c

    :cond_60
    iget-object p1, p1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-static {p1}, Ld7/s;->k(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6a

    const/4 p1, 0x1

    return p1

    :cond_6a
    const/4 p1, 0x0

    return p1

    :cond_6c
    :goto_6c
    iget-object p1, p1, Lcom/google/android/exoplayer2/Format;->E:Ljava/lang/Class;

    if-nez p1, :cond_72

    const/4 p1, 0x4

    return p1

    :cond_72
    const/4 p1, 0x2

    return p1
.end method
