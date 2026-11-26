###### Class com.google.android.exoplayer2.drm.j (com.google.android.exoplayer2.drm.j)
.class public final Lcom/google/android/exoplayer2/drm/j;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/exoplayer2/drm/l;


# instance fields
.field public final a:Lc7/r$a;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/util/HashMap;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lc7/r$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/google/android/exoplayer2/drm/j;->a:Lc7/r$a;

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/j;->b:Ljava/lang/String;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/j;->c:Ljava/util/HashMap;

    return-void
.end method

.method public static c(Lc7/r$a;Ljava/lang/String;[BLjava/util/Map;)[B
    .registers 29
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lh5/m;
        }
    .end annotation

    move-object/from16 v0, p0

    new-instance v1, Lc7/b0;

    new-instance v2, Lc7/r;

    iget-object v3, v0, Lc7/r$a;->c:Ljava/lang/String;

    iget v4, v0, Lc7/r$a;->d:I

    iget v5, v0, Lc7/r$a;->e:I

    iget-boolean v6, v0, Lc7/r$a;->f:Z

    iget-object v7, v0, Lc7/r$a;->a:Lc7/u$d;

    invoke-direct/range {v2 .. v7}, Lc7/r;-><init>(Ljava/lang/String;IIZLc7/u$d;)V

    iget-object v0, v0, Lc7/r$a;->b:Lpg/q;

    if-eqz v0, :cond_1a

    invoke-virtual {v2, v0}, Lc7/e;->h(Lc7/c0;)V

    :cond_1a
    invoke-direct {v1, v2}, Lc7/b0;-><init>(Lc7/i;)V

    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    const-string v13, "The uri must be set."

    invoke-static {v3, v13}, Ld7/a;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lc7/l;

    const/4 v4, 0x2

    const-wide/16 v7, 0x0

    const-wide/16 v9, -0x1

    const/4 v11, 0x0

    const/4 v12, 0x1

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    invoke-direct/range {v2 .. v12}, Lc7/l;-><init>(Landroid/net/Uri;I[BLjava/util/Map;JJLjava/lang/String;I)V

    const/4 v3, 0x0

    move-object v4, v2

    const/4 v5, 0x0

    :goto_3b
    :try_start_3b
    new-instance v6, Lc7/k;

    invoke-direct {v6, v1, v4}, Lc7/k;-><init>(Lc7/i;Lc7/l;)V
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_40} :catch_5e

    :try_start_40
    sget v0, Ld7/j0;->a:I

    const/16 v0, 0x1000

    new-array v0, v0, [B

    new-instance v7, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v7}, Ljava/io/ByteArrayOutputStream;-><init>()V

    :goto_4b
    invoke-virtual {v6, v0}, Lc7/k;->read([B)I

    move-result v8

    const/4 v9, -0x1

    if-eq v8, v9, :cond_56

    invoke-virtual {v7, v0, v3, v8}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_4b

    :cond_56
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_5a
    .catch Lc7/u$c; {:try_start_40 .. :try_end_5a} :catch_62
    .catchall {:try_start_40 .. :try_end_5a} :catchall_c7

    :try_start_5a
    invoke-static {v6}, Ld7/j0;->i(Ljava/io/Closeable;)V
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_5a .. :try_end_5d} :catch_5e

    return-object v0

    :catch_5e
    move-exception v0

    move-object v10, v0

    goto/16 :goto_ce

    :catch_62
    move-exception v0

    :try_start_63
    iget v7, v0, Lc7/u$c;->b:I

    const/16 v8, 0x133

    const/4 v9, 0x0

    if-eq v7, v8, :cond_6e

    const/16 v8, 0x134

    if-ne v7, v8, :cond_8c

    :cond_6e
    const/4 v7, 0x5

    if-ge v5, v7, :cond_8c

    iget-object v7, v0, Lc7/u$c;->c:Ljava/util/Map;

    if-eqz v7, :cond_8c

    const-string v8, "Location"

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    if-eqz v7, :cond_8c

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_8c

    invoke-interface {v7, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    move-object v9, v7

    check-cast v9, Ljava/lang/String;

    :cond_8c
    if-eqz v9, :cond_c9

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4}, Lc7/l;->a()Lc7/l$a;

    move-result-object v0

    invoke-static {v9}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    iput-object v4, v0, Lc7/l$a;->a:Landroid/net/Uri;

    invoke-static {v4, v13}, Ld7/a;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v14, Lc7/l;

    iget-object v15, v0, Lc7/l$a;->a:Landroid/net/Uri;

    iget v4, v0, Lc7/l$a;->b:I

    iget-object v7, v0, Lc7/l$a;->c:[B

    iget-object v8, v0, Lc7/l$a;->d:Ljava/util/Map;

    iget-wide v9, v0, Lc7/l$a;->e:J

    iget-wide v11, v0, Lc7/l$a;->f:J

    iget-object v3, v0, Lc7/l$a;->g:Ljava/lang/String;

    iget v0, v0, Lc7/l$a;->h:I

    move/from16 v24, v0

    move-object/from16 v23, v3

    move/from16 v16, v4

    move-object/from16 v17, v7

    move-object/from16 v18, v8

    move-wide/from16 v19, v9

    move-wide/from16 v21, v11

    invoke-direct/range {v14 .. v24}, Lc7/l;-><init>(Landroid/net/Uri;I[BLjava/util/Map;JJLjava/lang/String;I)V
    :try_end_c0
    .catchall {:try_start_63 .. :try_end_c0} :catchall_c7

    :try_start_c0
    invoke-static {v6}, Ld7/j0;->i(Ljava/io/Closeable;)V
    :try_end_c3
    .catch Ljava/lang/Exception; {:try_start_c0 .. :try_end_c3} :catch_5e

    move-object v4, v14

    const/4 v3, 0x0

    goto/16 :goto_3b

    :catchall_c7
    move-exception v0

    goto :goto_ca

    :cond_c9
    :try_start_c9
    throw v0
    :try_end_ca
    .catchall {:try_start_c9 .. :try_end_ca} :catchall_c7

    :goto_ca
    :try_start_ca
    invoke-static {v6}, Ld7/j0;->i(Ljava/io/Closeable;)V

    throw v0
    :try_end_ce
    .catch Ljava/lang/Exception; {:try_start_ca .. :try_end_ce} :catch_5e

    :goto_ce
    new-instance v4, Lh5/m;

    iget-object v6, v1, Lc7/b0;->c:Landroid/net/Uri;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v1, Lc7/b0;->a:Lc7/i;

    invoke-interface {v0}, Lc7/i;->c()Ljava/util/Map;

    move-result-object v7

    iget-wide v8, v1, Lc7/b0;->b:J

    move-object v5, v2

    invoke-direct/range {v4 .. v10}, Lh5/m;-><init>(Lc7/l;Landroid/net/Uri;Ljava/util/Map;JLjava/lang/Exception;)V

    throw v4
.end method


# virtual methods
.method public final a(Ljava/util/UUID;Lcom/google/android/exoplayer2/drm/h$b;)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lh5/m;
        }
    .end annotation

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p2, Lcom/google/android/exoplayer2/drm/h$b;->b:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&signedRequest="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p2, Lcom/google/android/exoplayer2/drm/h$b;->a:[B

    invoke-static {p2}, Ld7/j0;->o([B)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    iget-object v1, p0, Lcom/google/android/exoplayer2/drm/j;->a:Lc7/r$a;

    invoke-static {v1, p1, p2, v0}, Lcom/google/android/exoplayer2/drm/j;->c(Lc7/r$a;Ljava/lang/String;[BLjava/util/Map;)[B

    move-result-object p1

    return-object p1
.end method

.method public final b(Ljava/util/UUID;Lcom/google/android/exoplayer2/drm/h$a;)[B
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lh5/m;
        }
    .end annotation

    iget-object v0, p2, Lcom/google/android/exoplayer2/drm/h$a;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_a

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/j;->b:Ljava/lang/String;

    :cond_a
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_55

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sget-object v2, Lc5/f;->e:Ljava/util/UUID;

    invoke-virtual {v2, p1}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    const-string v3, "text/xml"

    goto :goto_2d

    :cond_20
    sget-object v3, Lc5/f;->c:Ljava/util/UUID;

    invoke-virtual {v3, p1}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2b

    const-string v3, "application/json"

    goto :goto_2d

    :cond_2b
    const-string v3, "application/octet-stream"

    :goto_2d
    const-string v4, "Content-Type"

    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2, p1}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3f

    const-string p1, "SOAPAction"

    const-string v2, "http://schemas.microsoft.com/DRM/2007/03/protocols/AcquireLicense"

    invoke-virtual {v1, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3f
    iget-object p1, p0, Lcom/google/android/exoplayer2/drm/j;->c:Ljava/util/HashMap;

    monitor-enter p1

    :try_start_42
    iget-object v2, p0, Lcom/google/android/exoplayer2/drm/j;->c:Ljava/util/HashMap;

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    monitor-exit p1
    :try_end_48
    .catchall {:try_start_42 .. :try_end_48} :catchall_51

    iget-object p1, p0, Lcom/google/android/exoplayer2/drm/j;->a:Lc7/r$a;

    iget-object p2, p2, Lcom/google/android/exoplayer2/drm/h$a;->a:[B

    invoke-static {p1, v0, p2, v1}, Lcom/google/android/exoplayer2/drm/j;->c(Lc7/r$a;Ljava/lang/String;[BLjava/util/Map;)[B

    move-result-object p1

    return-object p1

    :catchall_51
    move-exception v0

    move-object p2, v0

    :try_start_53
    monitor-exit p1
    :try_end_54
    .catchall {:try_start_53 .. :try_end_54} :catchall_51

    throw p2

    :cond_55
    new-instance v0, Lh5/m;

    sget-object v5, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    sget-object v2, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    const-string p1, "The uri must be set."

    invoke-static {v2, p1}, Ld7/a;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lc7/l;

    const/4 v3, 0x1

    const/4 v4, 0x0

    const-wide/16 v6, 0x0

    const-wide/16 v8, -0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v1 .. v11}, Lc7/l;-><init>(Landroid/net/Uri;I[BLjava/util/Map;JJLjava/lang/String;I)V

    sget-object v3, Lq9/m0;->g:Lq9/m0;

    new-instance v6, Ljava/lang/IllegalStateException;

    const-string p1, "No license URL"

    invoke-direct {v6, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    const-wide/16 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lh5/m;-><init>(Lc7/l;Landroid/net/Uri;Ljava/util/Map;JLjava/lang/Exception;)V

    throw v0
.end method

.method public final d(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/j;->c:Ljava/util/HashMap;

    monitor-enter v0

    :try_start_9
    iget-object v1, p0, Lcom/google/android/exoplayer2/drm/j;->c:Ljava/util/HashMap;

    invoke-virtual {v1, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    return-void

    :catchall_10
    move-exception p1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_9 .. :try_end_12} :catchall_10

    throw p1
.end method
