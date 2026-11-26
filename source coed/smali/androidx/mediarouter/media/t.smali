###### Class androidx.mediarouter.media.t (androidx.mediarouter.media.t)
.class public final synthetic Landroidx/mediarouter/media/t;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Landroidx/mediarouter/media/t;->a:I

    iput-object p2, p0, Landroidx/mediarouter/media/t;->b:Ljava/lang/Object;

    iput-object p3, p0, Landroidx/mediarouter/media/t;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 16

    iget v0, p0, Landroidx/mediarouter/media/t;->a:I

    iget-object v1, p0, Landroidx/mediarouter/media/t;->c:Ljava/lang/Object;

    iget-object v2, p0, Landroidx/mediarouter/media/t;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_2c0

    check-cast v2, Lcom/google/android/exoplayer2/source/rtsp/d$b;

    check-cast v1, Lq9/r;

    iget-object v2, v2, Lcom/google/android/exoplayer2/source/rtsp/d$b;->b:Lcom/google/android/exoplayer2/source/rtsp/d;

    sget-object v0, Lcom/google/android/exoplayer2/source/rtsp/h;->b:Ljava/util/regex/Pattern;

    const/4 v3, 0x0

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v0, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v4

    invoke-static {v4}, Ld7/a;->b(Z)V

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const-string v5, ""

    invoke-virtual {v1, v5}, Lq9/r;->indexOf(Ljava/lang/Object;)I

    move-result v5

    if-lez v5, :cond_39

    const/4 v6, 0x1

    goto :goto_3a

    :cond_39
    const/4 v6, 0x0

    :goto_3a
    invoke-static {v6}, Ld7/a;->b(Z)V

    invoke-interface {v1, v4, v5}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v6

    new-instance v7, Lcom/google/android/exoplayer2/source/rtsp/e$a;

    invoke-direct {v7}, Lcom/google/android/exoplayer2/source/rtsp/e$a;-><init>()V

    const/4 v8, 0x0

    :goto_47
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v9

    const/4 v10, 0x2

    if-ge v8, v9, :cond_69

    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    sget v11, Ld7/j0;->a:I

    const-string v11, ":\\s?"

    invoke-virtual {v9, v11, v10}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v9

    array-length v11, v9

    if-ne v11, v10, :cond_66

    aget-object v10, v9, v3

    aget-object v9, v9, v4

    invoke-virtual {v7, v10, v9}, Lcom/google/android/exoplayer2/source/rtsp/e$a;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_66
    add-int/lit8 v8, v8, 0x1

    goto :goto_47

    :cond_69
    new-instance v6, Lcom/google/android/exoplayer2/source/rtsp/e;

    invoke-direct {v6, v7}, Lcom/google/android/exoplayer2/source/rtsp/e;-><init>(Lcom/google/android/exoplayer2/source/rtsp/e$a;)V

    sget-object v7, Lcom/google/android/exoplayer2/source/rtsp/h;->h:Ljava/lang/String;

    new-instance v8, Lo7/t;

    invoke-direct {v8, v7}, Lo7/t;-><init>(Ljava/lang/String;)V

    add-int/2addr v5, v4

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    invoke-interface {v1, v5, v7}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-virtual {v8, v1}, Lo7/t;->b(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    const-string v5, "CSeq"

    invoke-virtual {v6, v5}, Lcom/google/android/exoplayer2/source/rtsp/e;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iget-object v7, v2, Lcom/google/android/exoplayer2/source/rtsp/d;->g:Landroid/util/SparseArray;

    iget-object v8, v2, Lcom/google/android/exoplayer2/source/rtsp/d;->h:Lcom/google/android/exoplayer2/source/rtsp/d$c;

    iget-object v9, v2, Lcom/google/android/exoplayer2/source/rtsp/d;->a:Lcom/google/android/exoplayer2/source/rtsp/f$a;

    iget-object v11, v2, Lcom/google/android/exoplayer2/source/rtsp/d;->c:Landroid/net/Uri;

    invoke-virtual {v7, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ln6/i;

    if-nez v7, :cond_a3

    goto/16 :goto_27a

    :cond_a3
    iget-object v12, v2, Lcom/google/android/exoplayer2/source/rtsp/d;->g:Landroid/util/SparseArray;

    invoke-virtual {v12, v5}, Landroid/util/SparseArray;->remove(I)V

    iget v5, v7, Ln6/i;->b:I

    const/16 v7, 0xc8

    const/4 v12, 0x0

    if-eq v0, v7, :cond_fd

    const/16 v1, 0x191

    if-eq v0, v1, :cond_b4

    goto :goto_db

    :cond_b4
    :try_start_b4
    iget-object v1, v2, Lcom/google/android/exoplayer2/source/rtsp/d;->d:Lcom/google/android/exoplayer2/source/rtsp/h$a;

    if-eqz v1, :cond_db

    iget-boolean v1, v2, Lcom/google/android/exoplayer2/source/rtsp/d;->n:Z

    if-nez v1, :cond_db

    const-string v0, "WWW-Authenticate"

    invoke-virtual {v6, v0}, Lcom/google/android/exoplayer2/source/rtsp/e;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_d4

    invoke-static {v0}, Lcom/google/android/exoplayer2/source/rtsp/h;->b(Ljava/lang/String;)Lcom/google/android/exoplayer2/source/rtsp/c;

    move-result-object v0

    iput-object v0, v2, Lcom/google/android/exoplayer2/source/rtsp/d;->l:Lcom/google/android/exoplayer2/source/rtsp/c;

    invoke-virtual {v8}, Lcom/google/android/exoplayer2/source/rtsp/d$c;->b()V

    iput-boolean v4, v2, Lcom/google/android/exoplayer2/source/rtsp/d;->n:Z

    goto/16 :goto_27a

    :catch_d1
    move-exception v0

    goto/16 :goto_272

    :cond_d4
    const-string v0, "Missing WWW-Authenticate header in a 401 response."

    invoke-static {v12, v0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_db
    :goto_db
    new-instance v1, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$a;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v5}, Lcom/google/android/exoplayer2/source/rtsp/h;->d(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-static {v2, v1}, Lcom/google/android/exoplayer2/source/rtsp/d;->a(Lcom/google/android/exoplayer2/source/rtsp/d;Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$a;)V

    goto/16 :goto_27a

    :cond_fd
    const-wide v13, -0x7fffffffffffffffL    # -4.9E-324

    packed-switch v5, :pswitch_data_2ce

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    :pswitch_10b
    const-string v0, "Session"

    invoke-virtual {v6, v0}, Lcom/google/android/exoplayer2/source/rtsp/e;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v0, "Transport"

    invoke-virtual {v6, v0}, Lcom/google/android/exoplayer2/source/rtsp/e;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_14a

    if-eqz v0, :cond_14a

    sget-object v0, Lcom/google/android/exoplayer2/source/rtsp/h;->d:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v3

    if-eqz v3, :cond_145

    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0
    :try_end_132
    .catch Lc5/c1; {:try_start_b4 .. :try_end_132} :catch_d1

    if-eqz v0, :cond_13e

    :try_start_134
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_137
    .catch Ljava/lang/NumberFormatException; {:try_start_134 .. :try_end_137} :catch_138
    .catch Lc5/c1; {:try_start_134 .. :try_end_137} :catch_d1

    goto :goto_13e

    :catch_138
    move-exception v0

    :try_start_139
    invoke-static {v0, v1}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_13e
    :goto_13e
    iput-object v3, v2, Lcom/google/android/exoplayer2/source/rtsp/d;->j:Ljava/lang/String;

    invoke-virtual {v2}, Lcom/google/android/exoplayer2/source/rtsp/d;->b()V

    goto/16 :goto_27a

    :cond_145
    invoke-static {v12, v1}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_14a
    const-string v0, "Missing mandatory session or transport header"

    invoke-static {v12, v0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :pswitch_151
    const-string v0, "Range"

    invoke-virtual {v6, v0}, Lcom/google/android/exoplayer2/source/rtsp/e;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_15c

    sget-object v0, Ln6/j;->c:Ln6/j;

    goto :goto_160

    :cond_15c
    invoke-static {v0}, Ln6/j;->a(Ljava/lang/String;)Ln6/j;

    move-result-object v0

    :goto_160
    const-string v1, "RTP-Info"

    invoke-virtual {v6, v1}, Lcom/google/android/exoplayer2/source/rtsp/e;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_16d

    sget-object v1, Lq9/r;->b:Lq9/r$b;

    sget-object v1, Lq9/l0;->e:Lq9/l0;

    goto :goto_171

    :cond_16d
    invoke-static {v11, v1}, Ln6/k;->a(Landroid/net/Uri;Ljava/lang/String;)Lq9/l0;

    move-result-object v1

    :goto_171
    invoke-static {v1}, Lq9/r;->H(Ljava/util/Collection;)Lq9/r;

    move-result-object v1

    iget-object v3, v2, Lcom/google/android/exoplayer2/source/rtsp/d;->k:Lcom/google/android/exoplayer2/source/rtsp/d$a;

    if-nez v3, :cond_18e

    new-instance v3, Lcom/google/android/exoplayer2/source/rtsp/d$a;

    invoke-direct {v3, v2}, Lcom/google/android/exoplayer2/source/rtsp/d$a;-><init>(Lcom/google/android/exoplayer2/source/rtsp/d;)V

    iput-object v3, v2, Lcom/google/android/exoplayer2/source/rtsp/d;->k:Lcom/google/android/exoplayer2/source/rtsp/d$a;

    iget-boolean v5, v3, Lcom/google/android/exoplayer2/source/rtsp/d$a;->b:Z

    if-eqz v5, :cond_185

    goto :goto_18e

    :cond_185
    iput-boolean v4, v3, Lcom/google/android/exoplayer2/source/rtsp/d$a;->b:Z

    iget-object v4, v3, Lcom/google/android/exoplayer2/source/rtsp/d$a;->a:Landroid/os/Handler;

    const-wide/16 v5, 0x7530

    invoke-virtual {v4, v3, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_18e
    :goto_18e
    iget-object v3, v2, Lcom/google/android/exoplayer2/source/rtsp/d;->b:Lcom/google/android/exoplayer2/source/rtsp/f$a;

    iget-wide v4, v0, Ln6/j;->a:J

    invoke-static {v4, v5}, Lc5/f;->b(J)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5, v1}, Lcom/google/android/exoplayer2/source/rtsp/f$a;->c(JLq9/r;)V

    iput-wide v13, v2, Lcom/google/android/exoplayer2/source/rtsp/d;->o:J

    goto/16 :goto_27a

    :pswitch_19d
    iget-wide v0, v2, Lcom/google/android/exoplayer2/source/rtsp/d;->o:J

    cmp-long v3, v0, v13

    if-eqz v3, :cond_27a

    invoke-static {v0, v1}, Lc5/f;->c(J)J

    move-result-wide v0

    invoke-virtual {v2, v0, v1}, Lcom/google/android/exoplayer2/source/rtsp/d;->h(J)V

    goto/16 :goto_27a

    :pswitch_1ac
    const-string v0, "Public"

    invoke-virtual {v6, v0}, Lcom/google/android/exoplayer2/source/rtsp/e;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/exoplayer2/source/rtsp/h;->a(Ljava/lang/String;)Lq9/l0;

    move-result-object v0

    invoke-static {v0}, Lq9/r;->H(Ljava/util/Collection;)Lq9/r;

    move-result-object v0

    iget-object v1, v2, Lcom/google/android/exoplayer2/source/rtsp/d;->k:Lcom/google/android/exoplayer2/source/rtsp/d$a;

    if-eqz v1, :cond_1c0

    goto/16 :goto_27a

    :cond_1c0
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1d8

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lq9/r;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d1

    goto :goto_1d8

    :cond_1d1
    const-string v0, "DESCRIBE not supported."

    invoke-virtual {v9, v0, v12}, Lcom/google/android/exoplayer2/source/rtsp/f$a;->f(Ljava/lang/String;Ljava/io/IOException;)V

    goto/16 :goto_27a

    :cond_1d8
    :goto_1d8
    iget-object v0, v2, Lcom/google/android/exoplayer2/source/rtsp/d;->j:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lq9/m0;->g:Lq9/m0;

    invoke-virtual {v8, v10, v0, v1, v11}, Lcom/google/android/exoplayer2/source/rtsp/d$c;->a(ILjava/lang/String;Ljava/util/Map;Landroid/net/Uri;)Ln6/i;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/google/android/exoplayer2/source/rtsp/d$c;->c(Ln6/i;)V

    goto/16 :goto_27a

    :pswitch_1e8
    invoke-static {v1}, Ln6/m;->a(Ljava/lang/String;)Ln6/l;

    move-result-object v0

    sget-object v1, Ln6/j;->c:Ln6/j;

    iget-object v5, v0, Ln6/l;->a:Lq9/t;

    const-string v6, "range"

    invoke-virtual {v5, v6}, Lq9/t;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;
    :try_end_1f8
    .catch Lc5/c1; {:try_start_139 .. :try_end_1f8} :catch_d1

    if-eqz v5, :cond_207

    :try_start_1fa
    invoke-static {v5}, Ln6/j;->a(Ljava/lang/String;)Ln6/j;

    move-result-object v1
    :try_end_1fe
    .catch Lc5/c1; {:try_start_1fa .. :try_end_1fe} :catch_1ff

    goto :goto_207

    :catch_1ff
    move-exception v0

    :try_start_200
    const-string v1, "SDP format error."

    invoke-virtual {v9, v1, v0}, Lcom/google/android/exoplayer2/source/rtsp/f$a;->f(Ljava/lang/String;Ljava/io/IOException;)V

    goto/16 :goto_27a

    :cond_207
    :goto_207
    new-instance v5, Lq9/r$a;

    invoke-direct {v5}, Lq9/r$a;-><init>()V

    const/4 v6, 0x0

    :goto_20d
    iget-object v7, v0, Ln6/l;->b:Lq9/l0;

    iget v8, v7, Lq9/l0;->d:I

    if-ge v6, v8, :cond_25c

    invoke-virtual {v7, v6}, Lq9/l0;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ln6/a;

    iget-object v8, v7, Ln6/a;->j:Ln6/a$b;

    iget-object v8, v8, Ln6/a$b;->b:Ljava/lang/String;

    invoke-static {v8}, Lcd/f;->v(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_224
    .catch Lc5/c1; {:try_start_200 .. :try_end_224} :catch_d1

    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v13

    const/4 v14, -0x1

    sparse-switch v13, :sswitch_data_2ea

    goto :goto_24d

    :sswitch_22d
    const-string v13, "H264"

    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_236

    goto :goto_24d

    :cond_236
    const/4 v14, 0x2

    goto :goto_24d

    :sswitch_238
    const-string v13, "AC3"

    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_241

    goto :goto_24d

    :cond_241
    const/4 v14, 0x1

    goto :goto_24d

    :sswitch_243
    const-string v13, "MPEG4-GENERIC"

    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_24c

    goto :goto_24d

    :cond_24c
    const/4 v14, 0x0

    :goto_24d
    packed-switch v14, :pswitch_data_2f8

    goto :goto_259

    :pswitch_251
    :try_start_251
    new-instance v8, Ln6/h;

    invoke-direct {v8, v7, v11}, Ln6/h;-><init>(Ln6/a;Landroid/net/Uri;)V

    invoke-virtual {v5, v8}, Lq9/r$a;->b(Ljava/lang/Object;)V

    :goto_259
    add-int/lit8 v6, v6, 0x1

    goto :goto_20d

    :cond_25c
    invoke-virtual {v5}, Lq9/r$a;->c()Lq9/l0;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_26c

    const-string v0, "No playable track."

    invoke-virtual {v9, v0, v12}, Lcom/google/android/exoplayer2/source/rtsp/f$a;->f(Ljava/lang/String;Ljava/io/IOException;)V

    goto :goto_27a

    :cond_26c
    invoke-virtual {v9, v1, v0}, Lcom/google/android/exoplayer2/source/rtsp/f$a;->g(Ln6/j;Lq9/l0;)V

    iput-boolean v4, v2, Lcom/google/android/exoplayer2/source/rtsp/d;->m:Z
    :try_end_271
    .catch Lc5/c1; {:try_start_251 .. :try_end_271} :catch_d1

    goto :goto_27a

    :goto_272
    new-instance v1, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$a;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    invoke-static {v2, v1}, Lcom/google/android/exoplayer2/source/rtsp/d;->a(Lcom/google/android/exoplayer2/source/rtsp/d;Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$a;)V

    :cond_27a
    :goto_27a
    :pswitch_27a
    return-void

    :pswitch_27b
    check-cast v2, Lcom/applovin/sdk/AppLovinAdVideoPlaybackListener;

    check-cast v1, Lcom/applovin/sdk/AppLovinAd;

    invoke-static {v2, v1}, Lcom/applovin/impl/v2;->z(Lcom/applovin/sdk/AppLovinAdVideoPlaybackListener;Lcom/applovin/sdk/AppLovinAd;)V

    return-void

    :pswitch_283
    check-cast v2, Lcom/applovin/sdk/AppLovinAdLoadListener;

    check-cast v1, Lcom/applovin/impl/sdk/ad/b;

    invoke-static {v2, v1}, Lcom/applovin/impl/sdk/AppLovinAdServiceImpl;->e(Lcom/applovin/sdk/AppLovinAdLoadListener;Lcom/applovin/impl/sdk/ad/b;)V

    return-void

    :pswitch_28b
    check-cast v2, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;

    check-cast v1, Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;->c(Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;Ljava/lang/String;)V

    return-void

    :pswitch_293
    check-cast v2, Lcom/applovin/adview/AppLovinFullscreenActivity;

    check-cast v1, Lcom/applovin/impl/p2;

    invoke-static {v2, v1}, Lcom/applovin/adview/AppLovinFullscreenActivity;->f(Lcom/applovin/adview/AppLovinFullscreenActivity;Lcom/applovin/impl/p2;)V

    return-void

    :pswitch_29b
    check-cast v2, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;

    check-cast v1, Ljava/lang/String;

    iget-object v0, v2, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->j:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2a8

    goto :goto_2bf

    :cond_2a8
    iget-object v0, v2, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->k:Landroidx/mediarouter/media/MediaRouteProviderService$b;

    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->a:Landroidx/mediarouter/media/MediaRouteProviderService;

    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService;->d:Landroidx/mediarouter/media/p;

    iget-object v0, v0, Landroidx/mediarouter/media/p;->g:Landroidx/mediarouter/media/r;

    if-eqz v0, :cond_2bf

    iget-object v3, v2, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->a:Landroid/os/Messenger;

    invoke-virtual {v2, v0}, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->a(Landroidx/mediarouter/media/r;)Landroid/os/Bundle;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v4, 0x5

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Landroidx/mediarouter/media/MediaRouteProviderService;->f(Landroid/os/Messenger;IIILandroid/os/Bundle;Landroid/os/Bundle;)V

    :cond_2bf
    :goto_2bf
    return-void

    :pswitch_data_2c0
    .packed-switch 0x0
        :pswitch_29b
        :pswitch_293
        :pswitch_28b
        :pswitch_283
        :pswitch_27b
    .end packed-switch

    :pswitch_data_2ce
    .packed-switch 0x1
        :pswitch_27a
        :pswitch_1e8
        :pswitch_27a
        :pswitch_1ac
        :pswitch_19d
        :pswitch_151
        :pswitch_27a
        :pswitch_27a
        :pswitch_27a
        :pswitch_10b
        :pswitch_27a
        :pswitch_27a
    .end packed-switch

    :sswitch_data_2ea
    .sparse-switch
        -0x7290cac7 -> :sswitch_243
        0xfc51 -> :sswitch_238
        0x217d28 -> :sswitch_22d
    .end sparse-switch

    :pswitch_data_2f8
    .packed-switch 0x0
        :pswitch_251
        :pswitch_251
        :pswitch_251
    .end packed-switch
.end method
