###### Class hh.f (hh.f)
.class public final Lhh/f;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhh/f;->a:Ljava/lang/String;

    return-void
.end method

.method public static a(Ljava/io/BufferedInputStream;)I
    .registers 4

    const/16 v0, 0x200

    invoke-virtual {p0, v0}, Ljava/io/BufferedInputStream;->mark(I)V

    new-array v0, v0, [B

    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    invoke-virtual {p0}, Ljava/io/BufferedInputStream;->reset()V

    :try_start_d
    new-instance p0, Ljava/util/zip/GZIPInputStream;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {p0, v1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_17} :catch_26

    :try_start_17
    invoke-virtual {p0}, Ljava/util/zip/GZIPInputStream;->close()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_1f

    const/4 v1, 0x1

    :try_start_1b
    invoke-virtual {p0}, Ljava/util/zip/GZIPInputStream;->close()V
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_1e} :catch_26

    return v1

    :catchall_1f
    move-exception v1

    :try_start_20
    throw v1
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_21

    :catchall_21
    move-exception v2

    :try_start_22
    invoke-static {p0, v1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_26} :catch_26

    :catch_26
    :try_start_26
    new-instance p0, Lqe/c0;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {p0, v1}, Lqe/c0;-><init>(Ljava/io/InputStream;)V
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_26 .. :try_end_30} :catch_3f

    :try_start_30
    invoke-virtual {p0}, Lqe/c0;->close()V
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_38

    :try_start_33
    invoke-virtual {p0}, Lqe/c0;->close()V
    :try_end_36
    .catch Ljava/io/IOException; {:try_start_33 .. :try_end_36} :catch_3f

    const/4 p0, 0x2

    return p0

    :catchall_38
    move-exception v0

    :try_start_39
    throw v0
    :try_end_3a
    .catchall {:try_start_39 .. :try_end_3a} :catchall_3a

    :catchall_3a
    move-exception v1

    :try_start_3b
    invoke-static {p0, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_3f
    .catch Ljava/io/IOException; {:try_start_3b .. :try_end_3f} :catch_3f

    :catch_3f
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final b(Lhh/g0;Lhh/o;Lhh/z;Lhh/j;)I
    .registers 29

    move-object/from16 v1, p0

    move-object/from16 v2, p3

    move-object/from16 v0, p2

    iget-object v3, v0, Lhh/o;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v4, Lah/b0;

    move-object/from16 v0, p1

    invoke-direct {v4, v1, v0}, Lah/b0;-><init>(Lhh/f;Lhh/g0;)V

    iget-object v5, v1, Lhh/f;->a:Ljava/lang/String;

    const-string v0, "://"

    invoke-static {v5, v0}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v6

    const v7, 0x18d62

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eq v6, v7, :cond_c0

    const v7, 0x2ff57c

    const-string v10, "epg"

    if-eq v6, v7, :cond_7d

    const v7, 0x38b73479

    if-eq v6, v7, :cond_30

    goto/16 :goto_c8

    :cond_30
    const-string v6, "content"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3a

    goto/16 :goto_c8

    :cond_3a
    :try_start_3a
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_50} :catch_60

    if-eqz v2, :cond_6a

    :try_start_52
    invoke-virtual {v4, v2}, Lah/b0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0
    :try_end_5c
    .catchall {:try_start_52 .. :try_end_5c} :catchall_62

    :try_start_5c
    invoke-interface {v2}, Ljava/io/Closeable;->close()V
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_5f} :catch_60

    return v0

    :catch_60
    move-exception v0

    goto :goto_6b

    :catchall_62
    move-exception v0

    move-object v3, v0

    :try_start_64
    throw v3
    :try_end_65
    .catchall {:try_start_64 .. :try_end_65} :catchall_65

    :catchall_65
    move-exception v0

    :try_start_66
    invoke-static {v2, v3}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_6a
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_6a} :catch_60

    :cond_6a
    return v8

    :goto_6b
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error reading content URI: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v8

    :cond_7d
    const-string v6, "file"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_86

    goto :goto_c8

    :cond_86
    :try_start_86
    new-instance v2, Ljava/io/FileInputStream;

    new-instance v0, Ljava/io/File;

    const-string v3, "file://"

    invoke-static {v5, v3}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_96
    .catch Ljava/lang/Exception; {:try_start_86 .. :try_end_96} :catch_a4

    :try_start_96
    invoke-virtual {v4, v2}, Lah/b0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0
    :try_end_a0
    .catchall {:try_start_96 .. :try_end_a0} :catchall_a6

    :try_start_a0
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_a3
    .catch Ljava/lang/Exception; {:try_start_a0 .. :try_end_a3} :catch_a4

    return v0

    :catch_a4
    move-exception v0

    goto :goto_ae

    :catchall_a6
    move-exception v0

    move-object v3, v0

    :try_start_a8
    throw v3
    :try_end_a9
    .catchall {:try_start_a8 .. :try_end_a9} :catchall_a9

    :catchall_a9
    move-exception v0

    :try_start_aa
    invoke-static {v2, v3}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_ae
    .catch Ljava/lang/Exception; {:try_start_aa .. :try_end_ae} :catch_a4

    :goto_ae
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error reading file URI: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v8

    :cond_c0
    const-string v6, "ftp"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_391

    :goto_c8
    sget-object v6, Lkg/g3;->O0:Lkg/g3;

    invoke-virtual {v6, v8}, Lkg/g3;->l(Z)Z

    move-result v6

    const/4 v7, 0x6

    if-eqz v6, :cond_2de

    const-string v6, "http"

    invoke-virtual {v0, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_e1

    const-string v6, "https"

    invoke-virtual {v0, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2de

    :cond_e1
    iget-object v0, v2, Lhh/z;->h:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_2de

    sget-object v6, Lhh/a;->a:Lcc/n;

    new-instance v6, Ljava/io/File;

    invoke-static {}, Lhh/a;->a()Ljava/io/File;

    move-result-object v10

    const-string v11, ".data"

    invoke-static {v0, v11}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v6, v10, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v10, Ljava/io/File;

    invoke-static {}, Lhh/a;->a()Ljava/io/File;

    move-result-object v12

    const-string v13, ".meta"

    invoke-static {v0, v13}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v10, v12, v14}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v12

    const-wide/16 v14, 0x0

    if-eqz v12, :cond_117

    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v12

    if-nez v12, :cond_11a

    :cond_117
    move-wide/from16 v16, v14

    goto :goto_17c

    :cond_11a
    sget-object v12, Lhh/a;->b:Lag/l;

    invoke-virtual {v12, v0}, Lag/l;->a(Ljava/lang/Object;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v12

    invoke-virtual {v12}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_123
    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v16

    cmp-long v18, v16, v14

    if-gtz v18, :cond_139

    sget-object v16, Lag/g0;->c:Lcc/n;

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    invoke-virtual {v10}, Ljava/io/File;->delete()Z
    :try_end_133
    .catchall {:try_start_123 .. :try_end_133} :catchall_137

    :goto_133
    move-object v6, v9

    move-wide/from16 v16, v14

    goto :goto_174

    :catchall_137
    move-exception v0

    goto :goto_178

    :cond_139
    :try_start_139
    invoke-static {v10}, Lnc/d;->y(Ljava/io/File;)[B

    move-result-object v16

    invoke-static/range {v16 .. v16}, Lhh/a$a$a;->a([B)Lhh/a$a;

    move-result-object v16
    :try_end_141
    .catch Ljava/lang/Exception; {:try_start_139 .. :try_end_141} :catch_144
    .catchall {:try_start_139 .. :try_end_141} :catchall_137

    move-object/from16 v8, v16

    goto :goto_147

    :catch_144
    :try_start_144
    sget-object v16, Lag/g0;->c:Lcc/n;

    move-object v8, v9

    :goto_147
    if-nez v8, :cond_14a

    goto :goto_133

    :cond_14a
    sget-object v16, Lhh/a;->a:Lcc/n;

    move-wide/from16 v16, v14

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v14

    invoke-static {v5, v8, v14, v15}, Lhh/a;->b(Ljava/lang/String;Lhh/a$a;J)Z

    move-result v8

    if-eqz v8, :cond_15c

    sget-object v6, Lag/g0;->c:Lcc/n;

    move-object v6, v9

    goto :goto_174

    :cond_15c
    sget-object v8, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    sget-wide v18, Lag/g0;->a:J

    add-long v14, v14, v18

    invoke-virtual {v6, v14, v15}, Ljava/io/File;->setLastModified(J)Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    sget-wide v18, Lag/g0;->a:J

    add-long v14, v14, v18

    invoke-virtual {v10, v14, v15}, Ljava/io/File;->setLastModified(J)Z
    :try_end_174
    .catchall {:try_start_144 .. :try_end_174} :catchall_137

    :goto_174
    invoke-virtual {v12}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_17d

    :goto_178
    invoke-virtual {v12}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0

    :goto_17c
    move-object v6, v9

    :goto_17d
    if-nez v6, :cond_2bc

    sget-object v6, Lhh/a;->a:Lcc/n;

    new-instance v6, Ljava/io/File;

    invoke-static {}, Lhh/a;->a()Ljava/io/File;

    move-result-object v8

    invoke-static {v0, v11}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v6, v8, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v8, Ljava/io/File;

    invoke-static {}, Lhh/a;->a()Ljava/io/File;

    move-result-object v10

    invoke-static {v0, v13}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v8, v10, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v10, Ljava/io/File;

    invoke-static {}, Lhh/a;->a()Ljava/io/File;

    move-result-object v11

    const-string v12, ".tmp"

    invoke-static {v0, v12}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v10, v11, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v11, Ljava/io/File;

    invoke-static {}, Lhh/a;->a()Ljava/io/File;

    move-result-object v12

    const-string v13, ".mtmp"

    invoke-static {v0, v13}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v11, v12, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sget-object v12, Lhh/a;->b:Lag/l;

    invoke-virtual {v12, v0}, Lag/l;->a(Ljava/lang/Object;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v12

    invoke-virtual {v12}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_1c2
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1dd

    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1dd

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v13

    cmp-long v0, v13, v16

    if-lez v0, :cond_1dd

    sget-object v0, Lag/g0;->c:Lcc/n;

    goto/16 :goto_2b4

    :catchall_1da
    move-exception v0

    goto/16 :goto_2b8

    :cond_1dd
    sget-object v0, Lag/g0;->c:Lcc/n;
    :try_end_1df
    .catchall {:try_start_1c2 .. :try_end_1df} :catchall_1da

    :try_start_1df
    invoke-static {v5, v9, v9, v7}, Lbg/f;->m(Ljava/lang/String;Ljava/util/Map;Lzf/b;I)Lokhttp3/Request;

    move-result-object v0

    sget-object v13, Lbg/f;->j:Lcc/n;

    invoke-virtual {v13}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lokhttp3/OkHttpClient;

    invoke-virtual {v13, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v13
    :try_end_1f3
    .catch Ljava/io/IOException; {:try_start_1df .. :try_end_1f3} :catch_2ad
    .catchall {:try_start_1df .. :try_end_1f3} :catchall_1da

    :try_start_1f3
    invoke-virtual {v13}, Lokhttp3/Response;->isSuccessful()Z

    move-result v0

    if-nez v0, :cond_1fc

    :goto_1f9
    move-object v6, v9

    goto/16 :goto_292

    :cond_1fc
    const-string v0, "ETag"

    const/4 v14, 0x2

    invoke-static {v13, v0, v9, v14, v9}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v19

    const-string v0, "Last-Modified"

    invoke-static {v13, v0, v9, v14, v9}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v20

    const-string v0, "Content-Length"

    invoke-static {v13, v0, v9, v14, v9}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_21a

    invoke-static {v0}, Lxc/k;->o(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    goto :goto_21b

    :catchall_216
    move-exception v0

    move-object v6, v0

    goto/16 :goto_2a7

    :cond_21a
    move-object v0, v9

    :goto_21b
    invoke-virtual {v13}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v14

    if-nez v14, :cond_222

    goto :goto_1f9

    :cond_222
    invoke-virtual {v14}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v14
    :try_end_226
    .catchall {:try_start_1f3 .. :try_end_226} :catchall_216

    :try_start_226
    new-instance v15, Ljava/io/FileOutputStream;

    invoke-direct {v15, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_22b
    .catchall {:try_start_226 .. :try_end_22b} :catchall_296

    :try_start_22b
    invoke-static {v14, v15}, Landroidx/lifecycle/s;->g(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_22e
    .catchall {:try_start_22b .. :try_end_22e} :catchall_299

    :try_start_22e
    invoke-virtual {v15}, Ljava/io/FileOutputStream;->close()V
    :try_end_231
    .catchall {:try_start_22e .. :try_end_231} :catchall_296

    :try_start_231
    invoke-interface {v14}, Ljava/io/Closeable;->close()V

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v14

    cmp-long v18, v14, v16

    if-gtz v18, :cond_240

    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    goto :goto_1f9

    :cond_240
    new-instance v18, Lhh/a$a;

    if-eqz v0, :cond_249

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    goto :goto_24d

    :cond_249
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v14

    :goto_24d
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v21

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    sget-wide v16, Lag/g0;->a:J

    add-long v22, v14, v16

    invoke-direct/range {v18 .. v23}, Lhh/a$a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;J)V

    invoke-virtual/range {v18 .. v18}, Lhh/a$a;->a()[B

    move-result-object v0

    invoke-static {v11, v0}, Lnc/d;->C(Ljava/io/File;[B)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_26c

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    :cond_26c
    invoke-virtual {v10, v6}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_279

    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    goto :goto_1f9

    :cond_279
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_282

    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    :cond_282
    invoke-virtual {v11, v8}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_292

    invoke-virtual/range {v18 .. v18}, Lhh/a$a;->a()[B

    move-result-object v0

    invoke-static {v8, v0}, Lnc/d;->C(Ljava/io/File;[B)V

    invoke-virtual {v11}, Ljava/io/File;->delete()Z
    :try_end_292
    .catchall {:try_start_231 .. :try_end_292} :catchall_216

    :cond_292
    :goto_292
    :try_start_292
    invoke-interface {v13}, Ljava/io/Closeable;->close()V
    :try_end_295
    .catch Ljava/io/IOException; {:try_start_292 .. :try_end_295} :catch_2ad
    .catchall {:try_start_292 .. :try_end_295} :catchall_1da

    goto :goto_2b4

    :catchall_296
    move-exception v0

    move-object v6, v0

    goto :goto_2a1

    :catchall_299
    move-exception v0

    move-object v6, v0

    :try_start_29b
    throw v6
    :try_end_29c
    .catchall {:try_start_29b .. :try_end_29c} :catchall_29c

    :catchall_29c
    move-exception v0

    :try_start_29d
    invoke-static {v15, v6}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_2a1
    .catchall {:try_start_29d .. :try_end_2a1} :catchall_296

    :goto_2a1
    :try_start_2a1
    throw v6
    :try_end_2a2
    .catchall {:try_start_2a1 .. :try_end_2a2} :catchall_2a2

    :catchall_2a2
    move-exception v0

    :try_start_2a3
    invoke-static {v14, v6}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_2a7
    .catchall {:try_start_2a3 .. :try_end_2a7} :catchall_216

    :goto_2a7
    :try_start_2a7
    throw v6
    :try_end_2a8
    .catchall {:try_start_2a7 .. :try_end_2a8} :catchall_2a8

    :catchall_2a8
    move-exception v0

    :try_start_2a9
    invoke-static {v13, v6}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_2ad
    .catch Ljava/io/IOException; {:try_start_2a9 .. :try_end_2ad} :catch_2ad
    .catchall {:try_start_2a9 .. :try_end_2ad} :catchall_1da

    :catch_2ad
    :try_start_2ad
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    invoke-virtual {v11}, Ljava/io/File;->delete()Z
    :try_end_2b3
    .catchall {:try_start_2ad .. :try_end_2b3} :catchall_1da

    move-object v6, v9

    :goto_2b4
    invoke-virtual {v12}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_2bc

    :goto_2b8
    invoke-virtual {v12}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0

    :cond_2bc
    :goto_2bc
    if-eqz v6, :cond_2de

    :try_start_2be
    new-instance v8, Ljava/io/FileInputStream;

    invoke-direct {v8, v6}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_2c3
    .catch Ljava/lang/Exception; {:try_start_2be .. :try_end_2c3} :catch_2d1

    :try_start_2c3
    invoke-virtual {v4, v8}, Lah/b0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0
    :try_end_2cd
    .catchall {:try_start_2c3 .. :try_end_2cd} :catchall_2d3

    :try_start_2cd
    invoke-virtual {v8}, Ljava/io/FileInputStream;->close()V
    :try_end_2d0
    .catch Ljava/lang/Exception; {:try_start_2cd .. :try_end_2d0} :catch_2d1

    return v0

    :catch_2d1
    move-exception v0

    goto :goto_2db

    :catchall_2d3
    move-exception v0

    move-object v6, v0

    :try_start_2d5
    throw v6
    :try_end_2d6
    .catchall {:try_start_2d5 .. :try_end_2d6} :catchall_2d6

    :catchall_2d6
    move-exception v0

    :try_start_2d7
    invoke-static {v8, v6}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_2db
    .catch Ljava/lang/Exception; {:try_start_2d7 .. :try_end_2db} :catch_2d1

    :goto_2db
    invoke-static {v0, v9}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_2de
    sget-object v0, Lbg/f;->a:Lbg/f;

    invoke-static {v5, v9, v9, v7}, Lbg/f;->m(Ljava/lang/String;Ljava/util/Map;Lzf/b;I)Lokhttp3/Request;

    move-result-object v0

    sget-object v5, Lbg/f;->j:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lokhttp3/OkHttpClient;

    invoke-virtual {v5, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v5

    :try_start_2f4
    invoke-virtual {v5}, Lokhttp3/Response;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_323

    invoke-virtual {v5}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_321

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_304
    .catchall {:try_start_2f4 .. :try_end_304} :catchall_315

    if-eqz v2, :cond_321

    :try_start_306
    invoke-virtual {v4, v2}, Lah/b0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v8
    :try_end_310
    .catchall {:try_start_306 .. :try_end_310} :catchall_319

    :try_start_310
    invoke-interface {v2}, Ljava/io/Closeable;->close()V
    :try_end_313
    .catchall {:try_start_310 .. :try_end_313} :catchall_315

    goto/16 :goto_387

    :catchall_315
    move-exception v0

    move-object v2, v0

    goto/16 :goto_38b

    :catchall_319
    move-exception v0

    move-object v3, v0

    :try_start_31b
    throw v3
    :try_end_31c
    .catchall {:try_start_31b .. :try_end_31c} :catchall_31c

    :catchall_31c
    move-exception v0

    :try_start_31d
    invoke-static {v2, v3}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_321
    :goto_321
    const/4 v8, 0x1

    goto :goto_387

    :cond_323
    invoke-virtual {v5}, Lokhttp3/Response;->code()I

    move-result v0
    :try_end_327
    .catchall {:try_start_31d .. :try_end_327} :catchall_315

    const/16 v4, 0x194

    const-string v6, ": "

    if-ne v0, v4, :cond_35f

    :try_start_32d
    iget-boolean v0, v2, Lhh/z;->e:Z

    if-eqz v0, :cond_35f

    invoke-virtual {v2}, Lhh/z;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5}, Lokhttp3/Response;->code()I

    move-result v2

    invoke-virtual {v5}, Lokhttp3/Response;->message()Ljava/lang/String;

    move-result-object v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    if-eqz p4, :cond_35d

    invoke-virtual/range {p4 .. p4}, Lhh/j;->invoke()Ljava/lang/Object;

    :cond_35d
    const/4 v8, 0x0

    goto :goto_387

    :cond_35f
    invoke-virtual {v2}, Lhh/z;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5}, Lokhttp3/Response;->code()I

    move-result v2

    invoke-virtual {v5}, Lokhttp3/Response;->message()Ljava/lang/String;

    move-result-object v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z
    :try_end_386
    .catchall {:try_start_32d .. :try_end_386} :catchall_315

    goto :goto_321

    :goto_387
    invoke-interface {v5}, Ljava/io/Closeable;->close()V

    return v8

    :goto_38b
    :try_start_38b
    throw v2
    :try_end_38c
    .catchall {:try_start_38b .. :try_end_38c} :catchall_38c

    :catchall_38c
    move-exception v0

    invoke-static {v5, v2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_391
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, v5}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    :try_start_39e
    invoke-virtual {v4, v2}, Lah/b0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0
    :try_end_3a8
    .catchall {:try_start_39e .. :try_end_3a8} :catchall_3ac

    invoke-static {v2, v9}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return v0

    :catchall_3ac
    move-exception v0

    move-object v3, v0

    :try_start_3ae
    throw v3
    :try_end_3af
    .catchall {:try_start_3ae .. :try_end_3af} :catchall_3af

    :catchall_3af
    move-exception v0

    invoke-static {v2, v3}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method
