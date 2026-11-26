###### Class h3.r (h3.r)
.class public final Lh3/r;
.super Ljava/lang/Object;

# interfaces
.implements Lh3/d;


# instance fields
.field public final a:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/view/View;Lzc/k0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh3/r;->a:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lq3/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh3/r;->a:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Lq3/b$a;)Lq3/b$b;
    .registers 22

    move-object/from16 v0, p1

    const-string v1, "TransportRuntime."

    move-object/from16 v2, p0

    iget-object v3, v2, Lh3/r;->a:Ljava/lang/Object;

    check-cast v3, Lq3/b;

    iget-object v4, v0, Lq3/b$a;->a:Ljava/net/URL;

    const-string v5, "CctTransportBackend"

    invoke-static {v5}, Lh3/k;->b(Ljava/lang/String;)Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Making request to: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v4

    check-cast v4, Ljava/net/HttpURLConnection;

    const/16 v6, 0x7530

    invoke-virtual {v4, v6}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    iget v6, v3, Lq3/b;->g:I

    invoke-virtual {v4, v6}, Ljava/net/URLConnection;->setReadTimeout(I)V

    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Ljava/net/URLConnection;->setDoOutput(Z)V

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v6, "POST"

    invoke-virtual {v4, v6}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v6, "User-Agent"

    const-string v7, "datatransport/2.3.3 android/"

    invoke-virtual {v4, v6, v7}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "Content-Encoding"

    const-string v7, "gzip"

    invoke-virtual {v4, v6, v7}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v8, "application/json"

    const-string v9, "Content-Type"

    invoke-virtual {v4, v9, v8}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v8, "Accept-Encoding"

    invoke-virtual {v4, v8, v7}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v8, v0, Lq3/b$a;->c:Ljava/lang/String;

    if-eqz v8, :cond_5b

    const-string v10, "X-Goog-Api-Key"

    invoke-virtual {v4, v10, v8}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5b
    :try_start_5b
    invoke-virtual {v4}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v12
    :try_end_5f
    .catch Ljava/net/ConnectException; {:try_start_5b .. :try_end_5f} :catch_ab
    .catch Ljava/net/UnknownHostException; {:try_start_5b .. :try_end_5f} :catch_a5
    .catch Lu9/b; {:try_start_5b .. :try_end_5f} :catch_a2
    .catch Ljava/io/IOException; {:try_start_5b .. :try_end_5f} :catch_9f

    :try_start_5f
    new-instance v13, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {v13, v12}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_64
    .catchall {:try_start_5f .. :try_end_64} :catchall_163

    :try_start_64
    iget-object v3, v3, Lq3/b;->a:Lea/d;

    iget-object v0, v0, Lq3/b$a;->b:Lr3/i;

    new-instance v15, Ljava/io/BufferedWriter;

    new-instance v14, Ljava/io/OutputStreamWriter;

    invoke-direct {v14, v13}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v15, v14}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    new-instance v14, Lv9/e;

    iget-object v3, v3, Lea/d;->a:Ljava/lang/Object;

    check-cast v3, Lv9/d;

    iget-object v8, v3, Lv9/d;->a:Ljava/util/HashMap;

    iget-object v10, v3, Lv9/d;->b:Ljava/util/HashMap;

    iget-object v11, v3, Lv9/d;->c:Lv9/a;

    iget-boolean v3, v3, Lv9/d;->d:Z

    move/from16 v19, v3

    move-object/from16 v16, v8

    move-object/from16 v17, v10

    move-object/from16 v18, v11

    invoke-direct/range {v14 .. v19}, Lv9/e;-><init>(Ljava/io/BufferedWriter;Ljava/util/HashMap;Ljava/util/HashMap;Lv9/a;Z)V

    invoke-virtual {v14, v0}, Lv9/e;->e(Ljava/lang/Object;)Lv9/e;

    invoke-virtual {v14}, Lv9/e;->g()V

    iget-object v0, v14, Lv9/e;->b:Landroid/util/JsonWriter;

    invoke-virtual {v0}, Landroid/util/JsonWriter;->flush()V
    :try_end_96
    .catchall {:try_start_64 .. :try_end_96} :catchall_165

    :try_start_96
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V
    :try_end_99
    .catchall {:try_start_96 .. :try_end_99} :catchall_163

    if-eqz v12, :cond_ad

    :try_start_9b
    invoke-virtual {v12}, Ljava/io/OutputStream;->close()V
    :try_end_9e
    .catch Ljava/net/ConnectException; {:try_start_9b .. :try_end_9e} :catch_ab
    .catch Ljava/net/UnknownHostException; {:try_start_9b .. :try_end_9e} :catch_a5
    .catch Lu9/b; {:try_start_9b .. :try_end_9e} :catch_a2
    .catch Ljava/io/IOException; {:try_start_9b .. :try_end_9e} :catch_9f

    goto :goto_ad

    :catch_9f
    move-exception v0

    goto/16 :goto_170

    :catch_a2
    move-exception v0

    goto/16 :goto_170

    :catch_a5
    move-exception v0

    :goto_a6
    const-wide/16 v3, 0x0

    const/4 v7, 0x0

    goto/16 :goto_184

    :catch_ab
    move-exception v0

    goto :goto_a6

    :cond_ad
    :goto_ad
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const-string v3, "Status Code: "

    invoke-static {v0, v3}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v8, "Content-Type: "

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v9}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v8, "Content-Encoding: "

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v1, 0x12e

    if-eq v0, v1, :cond_150

    const/16 v1, 0x12d

    if-eq v0, v1, :cond_150

    const/16 v1, 0x133

    if-ne v0, v1, :cond_fd

    goto :goto_150

    :cond_fd
    const/16 v1, 0xc8

    if-eq v0, v1, :cond_10a

    new-instance v1, Lq3/b$b;

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    invoke-direct {v1, v0, v5, v3, v4}, Lq3/b$b;-><init>(ILjava/net/URL;J)V

    return-object v1

    :cond_10a
    invoke-virtual {v4}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    :try_start_10e
    invoke-virtual {v4, v6}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11e

    new-instance v3, Ljava/util/zip/GZIPInputStream;

    invoke-direct {v3, v1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_11d
    .catchall {:try_start_10e .. :try_end_11d} :catchall_13b

    goto :goto_11f

    :cond_11e
    move-object v3, v1

    :goto_11f
    :try_start_11f
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    invoke-direct {v5, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-static {v4}, Lr3/m;->a(Ljava/io/BufferedReader;)Lr3/m;

    move-result-object v4

    iget-wide v4, v4, Lr3/m;->a:J

    new-instance v6, Lq3/b$b;

    const/4 v7, 0x0

    invoke-direct {v6, v0, v7, v4, v5}, Lq3/b$b;-><init>(ILjava/net/URL;J)V
    :try_end_135
    .catchall {:try_start_11f .. :try_end_135} :catchall_143

    if-eqz v3, :cond_13d

    :try_start_137
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_13a
    .catchall {:try_start_137 .. :try_end_13a} :catchall_13b

    goto :goto_13d

    :catchall_13b
    move-exception v0

    goto :goto_14a

    :cond_13d
    :goto_13d
    if-eqz v1, :cond_142

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_142
    return-object v6

    :catchall_143
    move-exception v0

    if-eqz v3, :cond_149

    :try_start_146
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_149
    .catchall {:try_start_146 .. :try_end_149} :catchall_149

    :catchall_149
    :cond_149
    :try_start_149
    throw v0
    :try_end_14a
    .catchall {:try_start_149 .. :try_end_14a} :catchall_13b

    :goto_14a
    if-eqz v1, :cond_14f

    :try_start_14c
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_14f
    .catchall {:try_start_14c .. :try_end_14f} :catchall_14f

    :catchall_14f
    :cond_14f
    throw v0

    :cond_150
    :goto_150
    const-string v1, "Location"

    invoke-virtual {v4, v1}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lq3/b$b;

    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    const-wide/16 v5, 0x0

    invoke-direct {v3, v0, v4, v5, v6}, Lq3/b$b;-><init>(ILjava/net/URL;J)V

    return-object v3

    :catchall_163
    move-exception v0

    goto :goto_16a

    :catchall_165
    move-exception v0

    :try_start_166
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V
    :try_end_169
    .catchall {:try_start_166 .. :try_end_169} :catchall_169

    :catchall_169
    :try_start_169
    throw v0
    :try_end_16a
    .catchall {:try_start_169 .. :try_end_16a} :catchall_163

    :goto_16a
    if-eqz v12, :cond_16f

    :try_start_16c
    invoke-virtual {v12}, Ljava/io/OutputStream;->close()V
    :try_end_16f
    .catchall {:try_start_16c .. :try_end_16f} :catchall_16f

    :catchall_16f
    :cond_16f
    :try_start_16f
    throw v0
    :try_end_170
    .catch Ljava/net/ConnectException; {:try_start_16f .. :try_end_170} :catch_ab
    .catch Ljava/net/UnknownHostException; {:try_start_16f .. :try_end_170} :catch_a5
    .catch Lu9/b; {:try_start_16f .. :try_end_170} :catch_a2
    .catch Ljava/io/IOException; {:try_start_16f .. :try_end_170} :catch_9f

    :goto_170
    const-string v3, "Couldn\'t encode request, returning with 400"

    invoke-virtual {v1, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v0, Lq3/b$b;

    const/16 v1, 0x190

    const-wide/16 v3, 0x0

    const/4 v7, 0x0

    invoke-direct {v0, v1, v7, v3, v4}, Lq3/b$b;-><init>(ILjava/net/URL;J)V

    goto :goto_194

    :goto_184
    const-string v6, "Couldn\'t open connection, returning with 500"

    invoke-virtual {v1, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v0, Lq3/b$b;

    const/16 v1, 0x1f4

    invoke-direct {v0, v1, v7, v3, v4}, Lq3/b$b;-><init>(ILjava/net/URL;J)V

    :goto_194
    return-object v0
.end method
