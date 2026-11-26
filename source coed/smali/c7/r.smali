###### Class c7.r (c7.r)
.class public final Lc7/r;
.super Lc7/e;

# interfaces
.implements Lc7/u;


# instance fields
.field public final e:Z

.field public final f:I

.field public final g:I

.field public final h:Ljava/lang/String;

.field public final i:Lc7/u$d;

.field public final j:Lc7/u$d;

.field public k:Ljava/net/HttpURLConnection;

.field public l:Ljava/io/InputStream;

.field public m:Z

.field public n:I

.field public o:J

.field public p:J


# direct methods
.method public constructor <init>(Ljava/lang/String;IIZLc7/u$d;)V
    .registers 7

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lc7/e;-><init>(Z)V

    iput-object p1, p0, Lc7/r;->h:Ljava/lang/String;

    iput p2, p0, Lc7/r;->f:I

    iput p3, p0, Lc7/r;->g:I

    iput-boolean p4, p0, Lc7/r;->e:Z

    iput-object p5, p0, Lc7/r;->i:Lc7/u$d;

    new-instance p1, Lc7/u$d;

    invoke-direct {p1}, Lc7/u$d;-><init>()V

    iput-object p1, p0, Lc7/r;->j:Lc7/u$d;

    return-void
.end method

.method public static y(Ljava/net/HttpURLConnection;J)V
    .registers 6

    if-eqz p0, :cond_57

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x13

    if-lt v0, v1, :cond_57

    const/16 v1, 0x14

    if-le v0, v1, :cond_d

    goto :goto_57

    :cond_d
    :try_start_d
    invoke-virtual {p0}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    const-wide/16 v0, -0x1

    cmp-long v2, p1, v0

    if-nez v2, :cond_1f

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_26

    goto :goto_57

    :cond_1f
    const-wide/16 v0, 0x800

    cmp-long v2, p1, v0

    if-gtz v2, :cond_26

    goto :goto_57

    :cond_26
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "com.android.okhttp.internal.http.HttpTransport$ChunkedInputStream"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3e

    const-string p2, "com.android.okhttp.internal.http.HttpTransport$FixedLengthInputStream"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_57

    :cond_3e
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p2, "unexpectedEndOfInput"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_57} :catch_57

    :catch_57
    :cond_57
    :goto_57
    return-void
.end method


# virtual methods
.method public final c()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lc7/r;->k:Ljava/net/HttpURLConnection;

    if-nez v0, :cond_7

    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    return-object v0

    :cond_7
    invoke-virtual {v0}, Ljava/net/URLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public final close()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc7/u$b;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_2
    iget-object v2, p0, Lc7/r;->l:Ljava/io/InputStream;

    if-eqz v2, :cond_2a

    iget-wide v3, p0, Lc7/r;->o:J

    const-wide/16 v5, -0x1

    cmp-long v7, v3, v5

    if-nez v7, :cond_f

    goto :goto_13

    :cond_f
    iget-wide v5, p0, Lc7/r;->p:J

    sub-long v5, v3, v5

    :goto_13
    iget-object v3, p0, Lc7/r;->k:Ljava/net/HttpURLConnection;

    invoke-static {v3, v5, v6}, Lc7/r;->y(Ljava/net/HttpURLConnection;J)V
    :try_end_18
    .catchall {:try_start_2 .. :try_end_18} :catchall_1c

    :try_start_18
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_1b} :catch_1e
    .catchall {:try_start_18 .. :try_end_1b} :catchall_1c

    goto :goto_2a

    :catchall_1c
    move-exception v2

    goto :goto_39

    :catch_1e
    move-exception v2

    :try_start_1f
    new-instance v3, Lc7/u$b;

    sget v4, Ld7/j0;->a:I

    const/16 v4, 0x7d0

    const/4 v5, 0x3

    invoke-direct {v3, v2, v4, v5}, Lc7/u$b;-><init>(Ljava/io/IOException;II)V

    throw v3
    :try_end_2a
    .catchall {:try_start_1f .. :try_end_2a} :catchall_1c

    :cond_2a
    :goto_2a
    iput-object v1, p0, Lc7/r;->l:Ljava/io/InputStream;

    invoke-virtual {p0}, Lc7/r;->u()V

    iget-boolean v1, p0, Lc7/r;->m:Z

    if-eqz v1, :cond_38

    iput-boolean v0, p0, Lc7/r;->m:Z

    invoke-virtual {p0}, Lc7/e;->r()V

    :cond_38
    return-void

    :goto_39
    iput-object v1, p0, Lc7/r;->l:Ljava/io/InputStream;

    invoke-virtual {p0}, Lc7/r;->u()V

    iget-boolean v1, p0, Lc7/r;->m:Z

    if-eqz v1, :cond_47

    iput-boolean v0, p0, Lc7/r;->m:Z

    invoke-virtual {p0}, Lc7/e;->r()V

    :cond_47
    throw v2
.end method

.method public final getUri()Landroid/net/Uri;
    .registers 2

    iget-object v0, p0, Lc7/r;->k:Ljava/net/HttpURLConnection;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Ljava/net/URLConnection;->getURL()Ljava/net/URL;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public final m(Lc7/l;)J
    .registers 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc7/u$b;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-wide/16 v2, 0x0

    iput-wide v2, v1, Lc7/r;->p:J

    iput-wide v2, v1, Lc7/r;->o:J

    invoke-virtual/range {p0 .. p1}, Lc7/e;->s(Lc7/l;)V

    const/4 v4, 0x1

    :try_start_e
    invoke-virtual/range {p0 .. p1}, Lc7/r;->w(Lc7/l;)Ljava/net/HttpURLConnection;

    move-result-object v5

    iget-wide v6, v0, Lc7/l;->e:J

    iget-wide v8, v0, Lc7/l;->f:J

    iput-object v5, v1, Lc7/r;->k:Ljava/net/HttpURLConnection;

    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v10

    iput v10, v1, Lc7/r;->n:I

    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_21} :catch_1d3

    iget v10, v1, Lc7/r;->n:I

    const-string v11, "Content-Range"

    const/16 v12, 0xc8

    const-wide/16 v13, -0x1

    if-lt v10, v12, :cond_2f

    const/16 v15, 0x12b

    if-le v10, v15, :cond_36

    :cond_2f
    move-wide/from16 v16, v2

    move-object v12, v5

    move-wide/from16 v18, v13

    goto/16 :goto_151

    :cond_36
    invoke-virtual {v5}, Ljava/net/URLConnection;->getContentType()Ljava/lang/String;

    iget v10, v1, Lc7/r;->n:I

    if-ne v10, v12, :cond_42

    cmp-long v10, v6, v2

    if-eqz v10, :cond_42

    goto :goto_43

    :cond_42
    move-wide v6, v2

    :goto_43
    const-string v10, "Content-Encoding"

    invoke-virtual {v5, v10}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v12, "gzip"

    invoke-virtual {v12, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_110

    cmp-long v12, v8, v13

    if-eqz v12, :cond_5a

    iput-wide v8, v1, Lc7/r;->o:J

    move-object v12, v5

    goto/16 :goto_113

    :cond_5a
    const-string v8, "Content-Length"

    invoke-virtual {v5, v8}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v11}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    sget-object v11, Lc7/v;->a:Ljava/util/regex/Pattern;

    const-string v11, "Inconsistent headers ["

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    const-string v15, "]"

    move-wide/from16 v16, v2

    const-string v2, "HttpUtil"

    if-nez v12, :cond_93

    :try_start_74
    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v18
    :try_end_78
    .catch Ljava/lang/NumberFormatException; {:try_start_74 .. :try_end_78} :catch_7f

    move-wide/from16 v24, v18

    move-wide/from16 v18, v13

    move-wide/from16 v13, v24

    goto :goto_95

    :catch_7f
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v12, "Unexpected Content-Length ["

    invoke-direct {v3, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ld7/p;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_93
    move-wide/from16 v18, v13

    :goto_95
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_104

    sget-object v3, Lc7/v;->a:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v12

    if-eqz v12, :cond_104

    const/4 v12, 0x2

    :try_start_a8
    invoke-virtual {v3, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v12}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v20

    invoke-virtual {v3, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v22
    :try_end_be
    .catch Ljava/lang/NumberFormatException; {:try_start_a8 .. :try_end_be} :catch_ee

    sub-long v20, v20, v22

    const-wide/16 v22, 0x1

    move-object v12, v5

    add-long v4, v20, v22

    cmp-long v20, v13, v16

    if-gez v20, :cond_cb

    move-wide v13, v4

    goto :goto_105

    :cond_cb
    cmp-long v16, v13, v4

    if-eqz v16, :cond_105

    :try_start_cf
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "] ["

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v13, v14, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v13
    :try_end_ed
    .catch Ljava/lang/NumberFormatException; {:try_start_cf .. :try_end_ed} :catch_ef

    goto :goto_105

    :catch_ee
    move-object v12, v5

    :catch_ef
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Unexpected Content-Range ["

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ld7/p;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_105

    :cond_104
    move-object v12, v5

    :cond_105
    :goto_105
    cmp-long v2, v13, v18

    if-eqz v2, :cond_10b

    sub-long/2addr v13, v6

    goto :goto_10d

    :cond_10b
    move-wide/from16 v13, v18

    :goto_10d
    iput-wide v13, v1, Lc7/r;->o:J

    goto :goto_113

    :cond_110
    move-object v12, v5

    iput-wide v8, v1, Lc7/r;->o:J

    :goto_113
    const/16 v2, 0x7d0

    :try_start_115
    invoke-virtual {v12}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    iput-object v3, v1, Lc7/r;->l:Ljava/io/InputStream;

    if-eqz v10, :cond_126

    new-instance v3, Ljava/util/zip/GZIPInputStream;

    iget-object v4, v1, Lc7/r;->l:Ljava/io/InputStream;

    invoke-direct {v3, v4}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v3, v1, Lc7/r;->l:Ljava/io/InputStream;
    :try_end_126
    .catch Ljava/io/IOException; {:try_start_115 .. :try_end_126} :catch_128

    :cond_126
    const/4 v3, 0x1

    goto :goto_12b

    :catch_128
    move-exception v0

    const/4 v3, 0x1

    goto :goto_148

    :goto_12b
    iput-boolean v3, v1, Lc7/r;->m:Z

    invoke-virtual/range {p0 .. p1}, Lc7/e;->t(Lc7/l;)V

    :try_start_130
    invoke-virtual {v1, v6, v7}, Lc7/r;->z(J)V
    :try_end_133
    .catch Ljava/io/IOException; {:try_start_130 .. :try_end_133} :catch_136

    iget-wide v2, v1, Lc7/r;->o:J

    return-wide v2

    :catch_136
    move-exception v0

    invoke-virtual {v1}, Lc7/r;->u()V

    instance-of v4, v0, Lc7/u$b;

    if-eqz v4, :cond_141

    check-cast v0, Lc7/u$b;

    throw v0

    :cond_141
    new-instance v4, Lc7/u$b;

    const/4 v3, 0x1

    invoke-direct {v4, v0, v2, v3}, Lc7/u$b;-><init>(Ljava/io/IOException;II)V

    throw v4

    :goto_148
    invoke-virtual {v1}, Lc7/r;->u()V

    new-instance v4, Lc7/u$b;

    invoke-direct {v4, v0, v2, v3}, Lc7/u$b;-><init>(Ljava/io/IOException;II)V

    throw v4

    :goto_151
    invoke-virtual {v12}, Ljava/net/URLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v2

    iget v4, v1, Lc7/r;->n:I

    const/16 v5, 0x1a0

    if-ne v4, v5, :cond_195

    invoke-virtual {v12, v11}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v10, Lc7/v;->a:Ljava/util/regex/Pattern;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_16b

    move-wide/from16 v10, v18

    const/4 v3, 0x1

    goto :goto_186

    :cond_16b
    sget-object v10, Lc7/v;->b:Ljava/util/regex/Pattern;

    invoke-virtual {v10, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    move-result v10

    const/4 v3, 0x1

    if-eqz v10, :cond_184

    invoke-virtual {v4, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v10

    goto :goto_186

    :cond_184
    move-wide/from16 v10, v18

    :goto_186
    cmp-long v4, v6, v10

    if-nez v4, :cond_195

    iput-boolean v3, v1, Lc7/r;->m:Z

    invoke-virtual/range {p0 .. p1}, Lc7/e;->t(Lc7/l;)V

    cmp-long v0, v8, v18

    if-eqz v0, :cond_194

    return-wide v8

    :cond_194
    return-wide v16

    :cond_195
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_1b6

    :try_start_19b
    sget v3, Ld7/j0;->a:I

    const/16 v3, 0x1000

    new-array v3, v3, [B

    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    :goto_1a6
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_1b2

    const/4 v7, 0x0

    invoke-virtual {v4, v3, v7, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1a6

    :cond_1b2
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    goto :goto_1bb

    :cond_1b6
    sget v0, Ld7/j0;->a:I
    :try_end_1b8
    .catch Ljava/io/IOException; {:try_start_19b .. :try_end_1b8} :catch_1b9

    goto :goto_1bb

    :catch_1b9
    sget v0, Ld7/j0;->a:I

    :goto_1bb
    invoke-virtual {v1}, Lc7/r;->u()V

    iget v0, v1, Lc7/r;->n:I

    if-ne v0, v5, :cond_1ca

    new-instance v0, Lc7/j;

    const/16 v3, 0x7d8

    invoke-direct {v0, v3}, Lc7/j;-><init>(I)V

    goto :goto_1cb

    :cond_1ca
    const/4 v0, 0x0

    :goto_1cb
    new-instance v3, Lc7/u$c;

    iget v4, v1, Lc7/r;->n:I

    invoke-direct {v3, v4, v0, v2}, Lc7/u$c;-><init>(ILc7/j;Ljava/util/Map;)V

    throw v3

    :catch_1d3
    move-exception v0

    invoke-virtual {v1}, Lc7/r;->u()V

    const/4 v3, 0x1

    invoke-static {v3, v0}, Lc7/u$b;->a(ILjava/io/IOException;)Lc7/u$b;

    move-result-object v0

    throw v0
.end method

.method public final read([BII)I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc7/u$b;
        }
    .end annotation

    if-nez p3, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_4
    :try_start_4
    iget-wide v0, p0, Lc7/r;->o:J

    const-wide/16 v2, -0x1

    const/4 v4, -0x1

    cmp-long v5, v0, v2

    if-eqz v5, :cond_1d

    iget-wide v2, p0, Lc7/r;->p:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v5, v0, v2

    if-nez v5, :cond_17

    goto :goto_27

    :cond_17
    int-to-long v2, p3

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p3, v0

    :cond_1d
    iget-object v0, p0, Lc7/r;->l:Ljava/io/InputStream;

    sget v1, Ld7/j0;->a:I

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    if-ne p1, v4, :cond_28

    :goto_27
    return v4

    :cond_28
    iget-wide p2, p0, Lc7/r;->p:J

    int-to-long v0, p1

    add-long/2addr p2, v0

    iput-wide p2, p0, Lc7/r;->p:J

    invoke-virtual {p0, p1}, Lc7/e;->q(I)V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_31} :catch_32

    return p1

    :catch_32
    move-exception p1

    sget p2, Ld7/j0;->a:I

    const/4 p2, 0x2

    invoke-static {p2, p1}, Lc7/u$b;->a(ILjava/io/IOException;)Lc7/u$b;

    move-result-object p1

    throw p1
.end method

.method public final u()V
    .registers 4

    iget-object v0, p0, Lc7/r;->k:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_13

    :try_start_4
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_7} :catch_8

    goto :goto_10

    :catch_8
    move-exception v0

    const-string v1, "DefaultHttpDataSource"

    const-string v2, "Unexpected error while disconnecting"

    invoke-static {v1, v2, v0}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_10
    const/4 v0, 0x0

    iput-object v0, p0, Lc7/r;->k:Ljava/net/HttpURLConnection;

    :cond_13
    return-void
.end method

.method public final v(Ljava/lang/String;Ljava/net/URL;)Ljava/net/URL;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc7/u$b;
        }
    .end annotation

    const/16 v0, 0x7d1

    if-eqz p1, :cond_66

    :try_start_4
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p2, p1}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/net/MalformedURLException; {:try_start_4 .. :try_end_9} :catch_5f

    invoke-virtual {v1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object p1

    const-string v2, "https"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2a

    const-string v2, "http"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    goto :goto_2a

    :cond_1e
    new-instance p2, Lc7/u$b;

    const-string v1, "Unsupported protocol redirect: "

    invoke-static {v1, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1, v0}, Lc7/j;-><init>(Ljava/lang/String;I)V

    throw p2

    :cond_2a
    :goto_2a
    iget-boolean v2, p0, Lc7/r;->e:Z

    if-nez v2, :cond_5e

    invoke-virtual {p2}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_39

    goto :goto_5e

    :cond_39
    new-instance v1, Lc7/u$b;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Disallowed cross-protocol redirect ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " to "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, v0}, Lc7/j;-><init>(Ljava/lang/String;I)V

    throw v1

    :cond_5e
    :goto_5e
    return-object v1

    :catch_5f
    move-exception p1

    new-instance p2, Lc7/u$b;

    invoke-direct {p2, p1, v0}, Lc7/j;-><init>(Ljava/lang/Exception;I)V

    throw p2

    :cond_66
    new-instance p1, Lc7/u$b;

    const-string p2, "Null location redirect"

    invoke-direct {p1, p2, v0}, Lc7/j;-><init>(Ljava/lang/String;I)V

    throw p1
.end method

.method public final w(Lc7/l;)Ljava/net/HttpURLConnection;
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v11, p1

    new-instance v1, Ljava/net/URL;

    iget-object v2, v11, Lc7/l;->a:Landroid/net/Uri;

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    iget v2, v11, Lc7/l;->b:I

    iget-object v3, v11, Lc7/l;->c:[B

    iget-wide v4, v11, Lc7/l;->e:J

    iget-wide v6, v11, Lc7/l;->f:J

    iget v8, v11, Lc7/l;->h:I

    const/4 v12, 0x1

    and-int/2addr v8, v12

    const/4 v9, 0x0

    if-ne v8, v12, :cond_20

    const/4 v8, 0x1

    goto :goto_21

    :cond_20
    const/4 v8, 0x0

    :goto_21
    iget-boolean v10, v0, Lc7/r;->e:Z

    if-nez v10, :cond_2d

    const/4 v9, 0x1

    iget-object v10, v11, Lc7/l;->d:Ljava/util/Map;

    invoke-virtual/range {v0 .. v10}, Lc7/r;->x(Ljava/net/URL;I[BJJZZLjava/util/Map;)Ljava/net/HttpURLConnection;

    move-result-object v1

    return-object v1

    :cond_2d
    :goto_2d
    add-int/lit8 v13, v9, 0x1

    const/16 v0, 0x14

    if-gt v9, v0, :cond_8b

    const/4 v9, 0x0

    iget-object v10, v11, Lc7/l;->d:Ljava/util/Map;

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v10}, Lc7/r;->x(Ljava/net/URL;I[BJJZZLjava/util/Map;)Ljava/net/HttpURLConnection;

    move-result-object v9

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v10

    const-string v14, "Location"

    invoke-virtual {v9, v14}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const/16 v15, 0x12e

    if-eq v2, v12, :cond_4d

    const/4 v12, 0x3

    if-ne v2, v12, :cond_64

    :cond_4d
    const/16 v12, 0x12c

    if-eq v10, v12, :cond_81

    const/16 v12, 0x12d

    if-eq v10, v12, :cond_81

    if-eq v10, v15, :cond_81

    const/16 v12, 0x12f

    if-eq v10, v12, :cond_81

    const/16 v12, 0x133

    if-eq v10, v12, :cond_81

    const/16 v12, 0x134

    if-ne v10, v12, :cond_64

    goto :goto_81

    :cond_64
    const/4 v3, 0x2

    if-ne v2, v3, :cond_80

    const/16 v12, 0x12c

    if-eq v10, v12, :cond_75

    const/16 v12, 0x12d

    if-eq v10, v12, :cond_75

    if-eq v10, v15, :cond_75

    const/16 v12, 0x12f

    if-ne v10, v12, :cond_80

    :cond_75
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    invoke-virtual {v0, v14, v1}, Lc7/r;->v(Ljava/lang/String;Ljava/net/URL;)Ljava/net/URL;

    move-result-object v1

    const/4 v2, 0x0

    move-object v3, v2

    const/4 v2, 0x1

    goto :goto_88

    :cond_80
    return-object v9

    :cond_81
    :goto_81
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    invoke-virtual {v0, v14, v1}, Lc7/r;->v(Ljava/lang/String;Ljava/net/URL;)Ljava/net/URL;

    move-result-object v1

    :goto_88
    move v9, v13

    const/4 v12, 0x1

    goto :goto_2d

    :cond_8b
    move-object/from16 v0, p0

    new-instance v1, Lc7/u$b;

    new-instance v2, Ljava/net/NoRouteToHostException;

    const-string v3, "Too many redirects: "

    invoke-static {v13, v3}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/net/NoRouteToHostException;-><init>(Ljava/lang/String;)V

    const/16 v3, 0x7d1

    invoke-direct {v1, v2, v3}, Lc7/j;-><init>(Ljava/lang/Exception;I)V

    throw v1
.end method

.method public final x(Ljava/net/URL;I[BJJZZLjava/util/Map;)Ljava/net/HttpURLConnection;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/net/URL;",
            "I[BJJZZ",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/net/HttpURLConnection;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    iget v0, p0, Lc7/r;->f:I

    invoke-virtual {p1, v0}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    iget v0, p0, Lc7/r;->g:I

    invoke-virtual {p1, v0}, Ljava/net/URLConnection;->setReadTimeout(I)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v1, p0, Lc7/r;->i:Lc7/u$d;

    if-eqz v1, :cond_20

    invoke-virtual {v1}, Lc7/u$d;->a()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    :cond_20
    iget-object v1, p0, Lc7/r;->j:Lc7/u$d;

    invoke-virtual {v1}, Lc7/u$d;->a()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    invoke-virtual {v0, p10}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p10

    invoke-interface {p10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p10

    :goto_34
    invoke-interface {p10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_50

    invoke-interface {p10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v1, v0}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_34

    :cond_50
    sget-object p10, Lc7/v;->a:Ljava/util/regex/Pattern;

    const-wide/16 v0, 0x0

    const-wide/16 v2, -0x1

    cmp-long p10, p4, v0

    if-nez p10, :cond_60

    cmp-long p10, p6, v2

    if-nez p10, :cond_60

    const/4 p4, 0x0

    goto :goto_77

    :cond_60
    const-string p10, "bytes="

    const-string v0, "-"

    invoke-static {p10, p4, p5, v0}, Lcom/applovin/impl/mediation/ads/d;->d(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p10

    cmp-long v0, p6, v2

    if-eqz v0, :cond_73

    add-long/2addr p4, p6

    const-wide/16 p6, 0x1

    sub-long/2addr p4, p6

    invoke-virtual {p10, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    :cond_73
    invoke-virtual {p10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    :goto_77
    if-eqz p4, :cond_7e

    const-string p5, "Range"

    invoke-virtual {p1, p5, p4}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7e
    iget-object p4, p0, Lc7/r;->h:Ljava/lang/String;

    if-eqz p4, :cond_87

    const-string p5, "User-Agent"

    invoke-virtual {p1, p5, p4}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_87
    if-eqz p8, :cond_8c

    const-string p4, "gzip"

    goto :goto_8e

    :cond_8c
    const-string p4, "identity"

    :goto_8e
    const-string p5, "Accept-Encoding"

    invoke-virtual {p1, p5, p4}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, p9}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/4 p4, 0x1

    if-eqz p3, :cond_9b

    const/4 p5, 0x1

    goto :goto_9c

    :cond_9b
    const/4 p5, 0x0

    :goto_9c
    invoke-virtual {p1, p5}, Ljava/net/URLConnection;->setDoOutput(Z)V

    if-eq p2, p4, :cond_b3

    const/4 p4, 0x2

    if-eq p2, p4, :cond_b0

    const/4 p4, 0x3

    if-ne p2, p4, :cond_aa

    const-string p2, "HEAD"

    goto :goto_b5

    :cond_aa
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :cond_b0
    const-string p2, "POST"

    goto :goto_b5

    :cond_b3
    const-string p2, "GET"

    :goto_b5
    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    if-eqz p3, :cond_cc

    array-length p2, p3

    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    invoke-virtual {p1}, Ljava/net/URLConnection;->connect()V

    invoke-virtual {p1}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    return-object p1

    :cond_cc
    invoke-virtual {p1}, Ljava/net/URLConnection;->connect()V

    return-object p1
.end method

.method public final z(J)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_7

    goto :goto_47

    :cond_7
    const/16 v2, 0x1000

    new-array v3, v2, [B

    :goto_b
    cmp-long v4, p1, v0

    if-lez v4, :cond_47

    int-to-long v4, v2

    invoke-static {p1, p2, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v5, v4

    iget-object v4, p0, Lc7/r;->l:Ljava/io/InputStream;

    sget v6, Ld7/j0;->a:I

    const/4 v6, 0x0

    invoke-virtual {v4, v3, v6, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v5

    if-nez v5, :cond_39

    const/4 v5, -0x1

    if-eq v4, v5, :cond_31

    int-to-long v5, v4

    sub-long/2addr p1, v5

    invoke-virtual {p0, v4}, Lc7/e;->q(I)V

    goto :goto_b

    :cond_31
    new-instance p1, Lc7/u$b;

    const/16 p2, 0x7d8

    invoke-direct {p1, p2}, Lc7/j;-><init>(I)V

    throw p1

    :cond_39
    new-instance p1, Lc7/u$b;

    new-instance p2, Ljava/io/InterruptedIOException;

    invoke-direct {p2}, Ljava/io/InterruptedIOException;-><init>()V

    const/16 v0, 0x7d0

    const/4 v1, 0x1

    invoke-direct {p1, p2, v0, v1}, Lc7/u$b;-><init>(Ljava/io/IOException;II)V

    throw p1

    :cond_47
    :goto_47
    return-void
.end method

###### Class c7.r.a (c7.r$a)
.class public final Lc7/r$a;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/i$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Lc7/u$d;

.field public b:Lpg/q;

.field public c:Ljava/lang/String;

.field public final d:I

.field public final e:I

.field public f:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lc7/u$d;

    invoke-direct {v0}, Lc7/u$d;-><init>()V

    iput-object v0, p0, Lc7/r$a;->a:Lc7/u$d;

    const/16 v0, 0x1f40

    iput v0, p0, Lc7/r$a;->d:I

    iput v0, p0, Lc7/r$a;->e:I

    return-void
.end method


# virtual methods
.method public final a()Lc7/i;
    .registers 7

    new-instance v0, Lc7/r;

    iget-object v1, p0, Lc7/r$a;->c:Ljava/lang/String;

    iget-boolean v4, p0, Lc7/r$a;->f:Z

    iget-object v5, p0, Lc7/r$a;->a:Lc7/u$d;

    iget v2, p0, Lc7/r$a;->d:I

    iget v3, p0, Lc7/r$a;->e:I

    invoke-direct/range {v0 .. v5}, Lc7/r;-><init>(Ljava/lang/String;IIZLc7/u$d;)V

    iget-object v1, p0, Lc7/r$a;->b:Lpg/q;

    if-eqz v1, :cond_16

    invoke-virtual {v0, v1}, Lc7/e;->h(Lc7/c0;)V

    :cond_16
    return-object v0
.end method
