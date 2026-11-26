###### Class og.h0 (og.h0)
.class public final synthetic Log/h0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Log/h0;->a:I

    iput-object p2, p0, Log/h0;->b:Ljava/lang/Object;

    iput-object p3, p0, Log/h0;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 38

    move-object/from16 v1, p0

    iget v0, v1, Log/h0;->a:I

    const/4 v3, 0x3

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    const/16 v5, 0x3e8

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    iget-object v12, v1, Log/h0;->c:Ljava/lang/Object;

    iget-object v13, v1, Log/h0;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_728

    check-cast v13, Lxg/b;

    move-object v14, v12

    check-cast v14, Ljava/lang/String;

    new-instance v2, Ljava/io/File;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    const-string v3, "SHA-256"

    invoke-static {v3}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v3

    sget-object v4, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v14, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, ""

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    array-length v15, v3

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v16, 0x0

    :goto_43
    if-ge v10, v15, :cond_66

    aget-byte v18, v3, v10

    add-int/2addr v11, v8

    if-le v11, v8, :cond_4d

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    :cond_4d
    invoke-static/range {v18 .. v18}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v18

    new-array v6, v8, [Ljava/lang/Object;

    aput-object v18, v6, v7

    invoke-static {v6, v8}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v6

    const-string v8, "%02x"

    invoke-static {v8, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    add-int/lit8 v10, v10, 0x1

    const/4 v8, 0x1

    goto :goto_43

    :cond_66
    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".cc"

    invoke-static {v3, v4}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_94

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    cmp-long v0, v3, v16

    if-lez v0, :cond_94

    :try_start_84
    invoke-static {v2}, Lnc/d;->A(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Lxg/b;->b(Ljava/lang/String;)V
    :try_end_8b
    .catch Ljava/lang/Exception; {:try_start_84 .. :try_end_8b} :catch_8d

    goto/16 :goto_240

    :catch_8d
    move-exception v0

    invoke-static {v0, v9}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_94
    const-string v0, "opensubtitles://"

    invoke-static {v14, v0, v7}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_1eb

    invoke-static {v14, v0}, Lxc/n;->R(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lxg/d;->a:Ljava/lang/String;

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Lxg/d;->a()Z

    move-result v3

    if-nez v3, :cond_ad

    :cond_aa
    :goto_aa
    move-object v0, v9

    goto/16 :goto_1e9

    :cond_ad
    sget-boolean v3, Lkg/a;->l:Z

    if-nez v3, :cond_b2

    goto :goto_aa

    :cond_b2
    sget-object v3, Lxg/d;->d:Lxg/d$a;

    if-nez v3, :cond_b7

    goto :goto_cc

    :cond_b7
    iget v4, v3, Lxg/d$a;->a:I

    if-gtz v4, :cond_cc

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v10, Lag/g0;->a:J

    add-long/2addr v6, v10

    int-to-long v4, v5

    div-long/2addr v6, v4

    long-to-int v4, v6

    int-to-long v4, v4

    iget-wide v6, v3, Lxg/d$a;->b:J

    cmp-long v3, v4, v6

    if-ltz v3, :cond_aa

    :cond_cc
    :goto_cc
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v0}, Lxc/k;->o(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_aa

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    const-string v0, "file_id"

    invoke-virtual {v3, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    const-string v4, "https://api.opensubtitles.com/api/v1/download"

    invoke-virtual {v0, v4}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    const-string v4, "Api-Key"

    const-string v5, "Jm6YYJE5mDtcEPL1fGpsZTZfOYJG44gI"

    invoke-virtual {v0, v4, v5}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    const-string v4, "User-Agent"

    const-string v5, "OttNav TV"

    invoke-virtual {v0, v4, v5}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    const-string v4, "Content-Type"

    const-string v5, "application/json"

    invoke-virtual {v0, v4, v5}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    const-string v4, "Accept"

    invoke-virtual {v0, v4, v5}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    sget-object v4, Lxg/d;->a:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Bearer "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "Authorization"

    invoke-virtual {v0, v6, v4}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    sget-object v4, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v6, Lokhttp3/MediaType;->Companion:Lokhttp3/MediaType$Companion;

    invoke-virtual {v6, v5}, Lokhttp3/MediaType$Companion;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v3

    invoke-virtual {v0, v3}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    sget-object v3, Lxg/d;->c:Lokhttp3/OkHttpClient;

    invoke-virtual {v3, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v4

    :try_start_141
    invoke-virtual {v4}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_154

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_14e

    goto :goto_154

    :cond_14e
    move-object v12, v0

    goto :goto_154

    :catchall_150
    move-exception v0

    move-object v2, v0

    goto/16 :goto_1e3

    :cond_154
    :goto_154
    invoke-virtual {v4}, Lokhttp3/Response;->isSuccessful()Z

    move-result v0
    :try_end_158
    .catchall {:try_start_141 .. :try_end_158} :catchall_150

    if-nez v0, :cond_15f

    invoke-interface {v4}, Ljava/io/Closeable;->close()V

    goto/16 :goto_aa

    :cond_15f
    :try_start_15f
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v12}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "limit"

    const/4 v6, -0x1

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    const-string v7, "remaining"

    invoke-virtual {v0, v7, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    const-string v7, "reset_time"

    const-wide/16 v10, -0x1

    invoke-virtual {v0, v7, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    if-ltz v5, :cond_18f

    if-ltz v6, :cond_18f

    cmp-long v5, v7, v16

    if-ltz v5, :cond_18f

    new-instance v5, Lxg/d$a;

    invoke-direct {v5, v6, v7, v8}, Lxg/d$a;-><init>(IJ)V

    sput-object v5, Lxg/d;->d:Lxg/d$a;
    :try_end_188
    .catchall {:try_start_15f .. :try_end_188} :catchall_150

    if-nez v6, :cond_18f

    invoke-interface {v4}, Ljava/io/Closeable;->close()V

    goto/16 :goto_aa

    :cond_18f
    :try_start_18f
    const-string v5, "link"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1dc

    new-instance v5, Lokhttp3/Request$Builder;

    invoke-direct {v5}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v5, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    invoke-virtual {v3, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v3
    :try_end_1b4
    .catchall {:try_start_18f .. :try_end_1b4} :catchall_150

    :try_start_1b4
    invoke-virtual {v3}, Lokhttp3/Response;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_1d0

    invoke-virtual {v3}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_1c8

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0
    :try_end_1c4
    .catchall {:try_start_1b4 .. :try_end_1c4} :catchall_1c5

    goto :goto_1c9

    :catchall_1c5
    move-exception v0

    move-object v2, v0

    goto :goto_1d6

    :cond_1c8
    move-object v0, v9

    :goto_1c9
    :try_start_1c9
    invoke-interface {v3}, Ljava/io/Closeable;->close()V
    :try_end_1cc
    .catchall {:try_start_1c9 .. :try_end_1cc} :catchall_150

    invoke-interface {v4}, Ljava/io/Closeable;->close()V

    goto :goto_1e9

    :cond_1d0
    :try_start_1d0
    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_1d2
    .catchall {:try_start_1d0 .. :try_end_1d2} :catchall_1c5

    :try_start_1d2
    invoke-interface {v3}, Ljava/io/Closeable;->close()V
    :try_end_1d5
    .catchall {:try_start_1d2 .. :try_end_1d5} :catchall_150

    goto :goto_1dc

    :goto_1d6
    :try_start_1d6
    throw v2
    :try_end_1d7
    .catchall {:try_start_1d6 .. :try_end_1d7} :catchall_1d7

    :catchall_1d7
    move-exception v0

    :try_start_1d8
    invoke-static {v3, v2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_1dc
    :goto_1dc
    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_1de
    .catchall {:try_start_1d8 .. :try_end_1de} :catchall_150

    invoke-interface {v4}, Ljava/io/Closeable;->close()V

    goto/16 :goto_aa

    :goto_1e3
    :try_start_1e3
    throw v2
    :try_end_1e4
    .catchall {:try_start_1e3 .. :try_end_1e4} :catchall_1e4

    :catchall_1e4
    move-exception v0

    invoke-static {v4, v2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :goto_1e9
    move-object v3, v0

    goto :goto_20b

    :cond_1eb
    new-instance v0, Lkotlin/jvm/internal/a0;

    invoke-direct {v0}, Lkotlin/jvm/internal/a0;-><init>()V

    new-instance v3, Lah/e4;

    const/4 v4, 0x7

    invoke-direct {v3, v0, v4}, Lah/e4;-><init>(Ljava/lang/Object;I)V

    const/16 v21, 0x3e

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v20, v3

    invoke-static/range {v14 .. v21}, Lbg/f;->p(Ljava/lang/String;Ljava/util/Map;ZLpc/p;Lah/e4;Lvg/f0;Lpc/l;I)V

    iget-object v0, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    goto :goto_1e9

    :goto_20b
    if-nez v3, :cond_213

    iget-object v0, v13, Lxg/b;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    goto :goto_240

    :cond_213
    :try_start_213
    new-instance v4, Ljava/io/FileWriter;

    invoke-direct {v4, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V
    :try_end_218
    .catch Ljava/lang/Exception; {:try_start_213 .. :try_end_218} :catch_221

    :try_start_218
    invoke-virtual {v4, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_21d
    .catchall {:try_start_218 .. :try_end_21d} :catchall_223

    :try_start_21d
    invoke-interface {v4}, Ljava/io/Closeable;->close()V
    :try_end_220
    .catch Ljava/lang/Exception; {:try_start_21d .. :try_end_220} :catch_221

    goto :goto_22e

    :catch_221
    move-exception v0

    goto :goto_22b

    :catchall_223
    move-exception v0

    move-object v2, v0

    :try_start_225
    throw v2
    :try_end_226
    .catchall {:try_start_225 .. :try_end_226} :catchall_226

    :catchall_226
    move-exception v0

    :try_start_227
    invoke-static {v4, v2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_22b
    .catch Ljava/lang/Exception; {:try_start_227 .. :try_end_22b} :catch_221

    :goto_22b
    invoke-static {v0, v9}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_22e
    :try_start_22e
    new-instance v0, Lah/x1;

    const/16 v2, 0x12

    invoke-direct {v0, v2}, Lah/x1;-><init>(I)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V
    :try_end_238
    .catch Ljava/lang/Exception; {:try_start_22e .. :try_end_238} :catch_239

    goto :goto_23d

    :catch_239
    move-exception v0

    invoke-static {v0, v9}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_23d
    invoke-virtual {v13, v3}, Lxg/b;->b(Ljava/lang/String;)V

    :goto_240
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_243
    check-cast v13, Ljava/lang/String;

    check-cast v12, Lwh/e;

    new-instance v0, Lah/b5;

    const/16 v2, 0xd

    invoke-direct {v0, v2, v13, v12}, Lah/b5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_254
    const-wide/16 v16, 0x0

    check-cast v13, Ljava/lang/String;

    check-cast v12, Lah/c0;

    const/16 v19, -0x1

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :try_start_260
    invoke-static {v13}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v4, Lvh/w0;

    invoke-direct {v4, v12}, Lvh/w0;-><init>(Lah/c0;)V

    cmp-long v5, v2, v16

    if-gtz v5, :cond_280

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2b2

    :catch_27e
    nop

    goto :goto_28c

    :cond_280
    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Handler;

    invoke-virtual {v5, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_28b
    .catch Ljava/net/UnknownHostException; {:try_start_260 .. :try_end_28b} :catch_27e

    goto :goto_2b2

    :goto_28c
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v0, Lvh/x0;

    invoke-direct {v0, v12}, Lvh/x0;-><init>(Lah/c0;)V

    cmp-long v4, v2, v16

    if-gtz v4, :cond_2a7

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2b2

    :cond_2a7
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_2b2
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_2b5
    check-cast v13, Lvh/r0;

    check-cast v12, Ljava/lang/String;

    iget-object v0, v13, Lvh/r0;->b:Log/a0$a;

    iget-object v0, v0, Log/a0$a;->m:Lag/z;

    invoke-virtual {v0, v12}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-wide v5, 0xa5300000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2d4

    invoke-virtual {v0, v12, v9}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2e0

    :cond_2d4
    const-wide v2, 0xa5500000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v12, v2}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_2e0
    invoke-static {v9}, Lvh/r0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_2e6
    const-wide/16 v16, 0x0

    check-cast v13, Lth/h;

    check-cast v12, Lsh/x;

    invoke-static {}, Lth/h;->h()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->e:Lah/i0;

    invoke-static {v4, v3}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v3

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/lang/Iterable;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_311
    :goto_311
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_328

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lng/c;

    iget-object v11, v11, Lng/c;->a:Log/i;

    sget-object v14, Log/i;->q:Log/i;

    if-ne v11, v14, :cond_311

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_311

    :cond_328
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_334
    :goto_334
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_34b

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lng/c;

    iget-object v11, v11, Lng/c;->a:Log/i;

    sget-object v14, Log/i;->f:Log/i;

    if-ne v11, v14, :cond_334

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_334

    :cond_34b
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_357
    :goto_357
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_36e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v10, v8

    check-cast v10, Lng/c;

    iget-object v10, v10, Lng/c;->a:Log/i;

    sget-object v11, Log/i;->o:Log/i;

    if-ne v10, v11, :cond_357

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_357

    :cond_36e
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    sget-object v8, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    sget-wide v14, Lag/g0;->a:J

    add-long/2addr v10, v14

    int-to-long v14, v5

    div-long/2addr v10, v14

    long-to-int v5, v10

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v10, 0x0

    :goto_38c
    if-ge v10, v8, :cond_45b

    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, Lng/c;

    iget-object v14, v11, Lng/c;->c:Ljava/lang/String;

    invoke-interface {v0, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_451

    sget-object v14, Lah/e2;->a:Lah/e2;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v14, Lah/e2;->e:Lah/i0;

    const/16 v15, 0x3e

    invoke-static {v14, v11, v7, v15}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v11

    check-cast v11, Ljava/lang/Iterable;

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_3b6
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_3ce

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    move-object v9, v15

    check-cast v9, Lng/e;

    invoke-virtual {v3, v9}, Ljava/util/AbstractCollection;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3cc

    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3cc
    const/4 v9, 0x0

    goto :goto_3b6

    :cond_3ce
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v11, 0x0

    const/4 v15, 0x0

    :goto_3d4
    if-ge v15, v9, :cond_451

    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v18

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v7, v18

    check-cast v7, Lng/e;

    iget-object v2, v7, Lng/e;->a:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3f6

    iget-object v2, v7, Lng/e;->f:Lng/c;

    if-eqz v2, :cond_3ef

    iget-object v2, v2, Lng/c;->c:Ljava/lang/String;

    goto :goto_3f0

    :cond_3ef
    const/4 v2, 0x0

    :goto_3f0
    invoke-static {v0, v2}, Ldc/s;->U(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3f9

    :cond_3f6
    move-object/from16 v19, v0

    goto :goto_44b

    :cond_3f9
    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v21, Lah/e2;->e:Lah/i0;

    const-wide/16 v24, 0x0

    const/16 v26, 0x6

    const/16 v23, 0x0

    move-object/from16 v22, v7

    invoke-static/range {v21 .. v26}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v2

    move-object/from16 v19, v0

    iget v0, v2, Lng/h;->g:I

    const/4 v1, 0x6

    if-eq v0, v1, :cond_43a

    invoke-virtual {v2}, Lng/h;->q()I

    move-result v0

    const/16 v1, 0x960

    if-lt v0, v1, :cond_43a

    int-to-long v0, v5

    move-wide/from16 v21, v0

    iget v0, v2, Lng/h;->c:I

    int-to-long v0, v0

    sub-long v0, v21, v0

    move-wide/from16 v21, v0

    const/16 v0, 0x64

    int-to-long v0, v0

    mul-long v0, v0, v21

    move-wide/from16 v21, v0

    invoke-virtual {v2}, Lng/h;->q()I

    move-result v0

    int-to-long v0, v0

    div-long v0, v21, v0

    const-wide/16 v21, 0x14

    cmp-long v23, v0, v21

    if-gtz v23, :cond_43a

    goto :goto_43b

    :cond_43a
    const/4 v2, 0x0

    :goto_43b
    if-nez v2, :cond_43e

    goto :goto_44b

    :cond_43e
    invoke-virtual {v3, v7}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    invoke-virtual {v6, v7, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v11, v11, 0x1

    const/16 v0, 0x14

    if-lt v11, v0, :cond_44b

    goto :goto_453

    :cond_44b
    :goto_44b
    move-object/from16 v1, p0

    move-object/from16 v0, v19

    const/4 v7, 0x0

    goto :goto_3d4

    :cond_451
    move-object/from16 v19, v0

    :goto_453
    move-object/from16 v1, p0

    move-object/from16 v0, v19

    const/4 v7, 0x0

    const/4 v9, 0x0

    goto/16 :goto_38c

    :cond_45b
    invoke-static {v3}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Lth/h$b;

    invoke-direct {v1, v6, v3}, Lth/h$b;-><init>(Ljava/util/HashMap;Ljava/util/LinkedHashSet;)V

    invoke-static {v0, v1}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v12}, Lsh/x;->b()V

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/16 v1, 0x32

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lth/h$c;

    invoke-direct {v3, v13, v0}, Lth/h$c;-><init>(Lth/h;Ljava/util/List;)V

    cmp-long v0, v1, v16

    if-gtz v0, :cond_48e

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_499

    :cond_48e
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_499
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_49c
    check-cast v13, Lch/m;

    check-cast v12, Lag/y;

    invoke-virtual {v13, v12}, Lch/m;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_4a6
    check-cast v13, Lpc/a;

    check-cast v12, Landroid/app/Activity;

    if-eqz v13, :cond_4af

    invoke-interface {v13}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_4af
    const/4 v1, 0x0

    invoke-static {v12, v1}, Lkg/v0;->g(Landroid/app/Activity;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_4b6
    check-cast v13, Landroid/app/Activity;

    check-cast v12, Lsh/q1;

    new-instance v0, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1303f2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Llh/r;

    const/16 v4, 0x8

    invoke-direct {v2, v4, v12, v13}, Llh/r;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/4 v4, 0x4

    invoke-direct {v0, v1, v2, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v1, Lsh/a2;->a:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4dc
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_531

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcc/o;

    iget-object v4, v2, Lcc/o;->a:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v2, v2, Lcc/o;->c:Ljava/lang/Object;

    check-cast v2, Lpc/a;

    invoke-interface {v2}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v20, v2

    check-cast v20, Ljava/lang/CharSequence;

    sget-object v2, Lkg/g3;->b1:Lkg/g3;

    const/4 v5, 0x1

    invoke-virtual {v2, v5}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v30

    new-instance v2, Ljg/q1;

    invoke-direct {v2, v4, v12, v13, v3}, Ljg/q1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v36, 0xfbfe

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    move-object/from16 v19, v0

    move-object/from16 v35, v2

    invoke-static/range {v19 .. v36}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_4dc

    :cond_531
    invoke-virtual {v0, v13}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_537
    check-cast v13, Lqh/a;

    check-cast v12, Log/v;

    iget-object v0, v13, Lqh/a;->c:Lmg/s;

    invoke-virtual {v0, v12}, Lmg/s;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_543
    check-cast v13, Loh/d4;

    check-cast v12, Ljh/j;

    const/4 v1, 0x6

    const/4 v2, 0x0

    invoke-static {v13, v12, v2, v1}, Loh/d4;->V(Loh/d4;Ljh/j;Ljh/j;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_54f
    check-cast v13, Landroid/app/Activity;

    check-cast v12, Log/a0$a;

    new-instance v0, Lvh/r0;

    invoke-direct {v0, v13, v12}, Lvh/r0;-><init>(Landroid/app/Activity;Log/a0$a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_55b
    const-wide/16 v16, 0x0

    move-object v1, v13

    check-cast v1, Lsh/x;

    move-object v2, v12

    check-cast v2, Loh/i2;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-static {}, Lvh/s;->a()Ljava/util/List;

    move-result-object v0

    new-instance v5, Ljava/util/LinkedList;

    check-cast v0, Ljava/util/Collection;

    invoke-direct {v5, v0}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    new-instance v7, Ljava/util/LinkedHashSet;

    invoke-direct {v7}, Ljava/util/LinkedHashSet;-><init>()V

    :goto_57d
    invoke-virtual {v5}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    if-nez v0, :cond_5d1

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v7, 0x0

    :goto_58a
    if-ge v7, v0, :cond_5a2

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v7, v7, 0x1

    check-cast v4, Ljava/io/File;

    new-instance v5, Lcc/o;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    invoke-direct {v5, v8, v9, v4}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_58a

    :cond_5a2
    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v19, -0x1

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    new-instance v0, Loh/i2$a;

    invoke-direct {v0, v1, v2, v3}, Loh/i2$a;-><init>(Lsh/x;Loh/i2;Ljava/util/ArrayList;)V

    cmp-long v1, v4, v16

    if-gtz v1, :cond_5c3

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_5ce

    :cond_5c3
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_5ce
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :cond_5d1
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_644

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :try_start_5e2
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0
    :try_end_5e6
    .catch Ljava/lang/Exception; {:try_start_5e2 .. :try_end_5e6} :catch_610

    if-nez v0, :cond_5f0

    const/4 v8, 0x0

    :try_start_5e9
    new-array v0, v8, [Ljava/io/File;
    :try_end_5eb
    .catch Ljava/lang/Exception; {:try_start_5e9 .. :try_end_5eb} :catch_5ec

    goto :goto_5f0

    :catch_5ec
    move-exception v0

    const/4 v9, 0x0

    const/4 v14, 0x0

    goto :goto_647

    :cond_5f0
    :goto_5f0
    :try_start_5f0
    array-length v8, v0

    const/4 v9, 0x0

    :goto_5f2
    if-ge v9, v8, :cond_644

    aget-object v10, v0, v9

    invoke-virtual {v10}, Ljava/io/File;->isDirectory()Z

    move-result v11

    if-eqz v11, :cond_613

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    const-string v12, "."
    :try_end_602
    .catch Ljava/lang/Exception; {:try_start_5f0 .. :try_end_602} :catch_610

    const/4 v14, 0x0

    :try_start_603
    invoke-static {v11, v12, v14}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v11

    if-nez v11, :cond_641

    invoke-virtual {v5, v10}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    goto :goto_641

    :catch_60d
    move-exception v0

    :goto_60e
    const/4 v9, 0x0

    goto :goto_647

    :catch_610
    move-exception v0

    const/4 v14, 0x0

    goto :goto_60e

    :cond_613
    const/4 v14, 0x0

    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v11

    if-eqz v11, :cond_641

    const-wide v11, 0x6bb500000000L

    invoke-static {v11, v12, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    const-wide v12, 0x6bb800000000L

    invoke-static {v12, v13, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v12, 0x6bc500000000L

    invoke-static {v12, v13, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x1

    invoke-static {v11, v12, v13}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v11

    if-eqz v11, :cond_641

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_641
    .catch Ljava/lang/Exception; {:try_start_603 .. :try_end_641} :catch_60d

    :cond_641
    :goto_641
    add-int/lit8 v9, v9, 0x1

    goto :goto_5f2

    :cond_644
    const/4 v14, 0x0

    goto/16 :goto_57d

    :goto_647
    invoke-static {v0, v9}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto/16 :goto_57d

    :pswitch_64c
    const-wide/16 v16, 0x0

    check-cast v13, Loh/p1;

    check-cast v12, Lsh/x;

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iget-object v1, v13, Loh/p1;->b0:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_65f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_698

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljh/j;

    iget-object v2, v2, Ljh/j;->c:Lfg/c;

    invoke-virtual {v2}, Lfg/c;->g()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_65f

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_679
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_65f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_68c

    goto :goto_694

    :cond_68c
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    :goto_694
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_679

    :cond_698
    invoke-virtual {v12}, Lsh/x;->b()V

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    const/4 v5, 0x1

    if-le v1, v5, :cond_6cf

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/16 v19, -0x1

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Loh/b2;

    invoke-direct {v3, v13, v0}, Loh/b2;-><init>(Loh/p1;Ljava/util/LinkedHashSet;)V

    cmp-long v0, v1, v16

    if-gtz v0, :cond_6c3

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_6e6

    :cond_6c3
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_6e6

    :cond_6cf
    sget-boolean v0, Lvh/m1;->a:Z

    invoke-virtual {v13}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130197

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v9, 0x0

    invoke-static {v0, v1, v9}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :goto_6e6
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_6e9
    check-cast v13, Loh/b0;

    check-cast v12, Landroid/app/Activity;

    invoke-virtual {v13, v12}, Loh/b0;->q(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_6f3
    const-wide/16 v16, 0x0

    check-cast v13, Lkotlin/jvm/internal/a0;

    check-cast v12, Lnh/u;

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v19, -0x1

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Log/i0$a$a;

    invoke-direct {v2, v13, v12}, Log/i0$a$a;-><init>(Lkotlin/jvm/internal/a0;Lnh/u;)V

    cmp-long v3, v0, v16

    if-gtz v3, :cond_71a

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_725

    :cond_71a
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_725
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_728
    .packed-switch 0x0
        :pswitch_6f3
        :pswitch_6e9
        :pswitch_64c
        :pswitch_55b
        :pswitch_54f
        :pswitch_543
        :pswitch_537
        :pswitch_4b6
        :pswitch_4a6
        :pswitch_49c
        :pswitch_2e6
        :pswitch_2b5
        :pswitch_254
        :pswitch_243
    .end packed-switch
.end method
