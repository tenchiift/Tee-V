###### Class a5.k (a5.k)
.class public final La5/k;
.super Ljava/lang/Object;

# interfaces
.implements La5/r;


# static fields
.field public static final m:Ljava/util/regex/Pattern;

.field public static final n:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "[B>;"
        }
    .end annotation
.end field


# instance fields
.field public final a:I

.field public final b:I

.field public final c:Ljava/lang/String;

.field public final d:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final e:La5/j;

.field public f:Ljava/net/HttpURLConnection;

.field public g:Ljava/io/InputStream;

.field public h:Z

.field public i:J

.field public j:J

.field public k:J

.field public l:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "^bytes (\\d+)-(\\d+)/(\\d+)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, La5/k;->m:Ljava/util/regex/Pattern;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    sput-object v0, La5/k;->n:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;La5/j;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1b

    iput-object p1, p0, La5/k;->c:Ljava/lang/String;

    iput-object p2, p0, La5/k;->e:La5/j;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, La5/k;->d:Ljava/util/HashMap;

    const/16 p1, 0x1f40

    iput p1, p0, La5/k;->a:I

    iput p1, p0, La5/k;->b:I

    return-void

    :cond_1b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method


# virtual methods
.method public final a(La5/g;)J
    .registers 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            La5/n;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v10, p1

    const-string v11, "Unable to connect to "

    const-wide/16 v12, 0x0

    iput-wide v12, v1, La5/k;->l:J

    iput-wide v12, v1, La5/k;->k:J

    :try_start_c
    new-instance v2, Ljava/net/URL;

    iget-object v0, v10, La5/g;->a:Landroid/net/Uri;

    iget v14, v10, La5/g;->f:I

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    iget-wide v4, v10, La5/g;->c:J

    iget-wide v6, v10, La5/g;->d:J

    and-int/lit8 v0, v14, 0x1

    const/4 v15, 0x1

    if-eqz v0, :cond_24

    const/4 v8, 0x1

    goto :goto_26

    :cond_24
    const/4 v0, 0x0

    const/4 v8, 0x0

    :goto_26
    const/4 v9, 0x1

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v9}, La5/k;->c(Ljava/net/URL;[BJJZZ)Ljava/net/HttpURLConnection;

    move-result-object v0

    iput-object v0, v1, La5/k;->f:Ljava/net/HttpURLConnection;
    :try_end_2e
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_2e} :catch_153

    :try_start_2e
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_32} :catch_137

    const/16 v2, 0xc8

    if-lt v0, v2, :cond_128

    const/16 v3, 0x12b

    if-gt v0, v3, :cond_128

    iget-object v3, v1, La5/k;->f:Ljava/net/HttpURLConnection;

    invoke-virtual {v3}, Ljava/net/URLConnection;->getContentType()Ljava/lang/String;

    if-ne v0, v2, :cond_48

    iget-wide v2, v10, La5/g;->c:J

    cmp-long v0, v2, v12

    if-eqz v0, :cond_48

    goto :goto_49

    :cond_48
    move-wide v2, v12

    :goto_49
    iput-wide v2, v1, La5/k;->i:J

    and-int/lit8 v0, v14, 0x1

    if-nez v0, :cond_106

    iget-object v0, v1, La5/k;->f:Ljava/net/HttpURLConnection;

    const-string v2, "Inconsistent headers ["

    const-string v3, "Content-Length"

    invoke-virtual {v0, v3}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    const-string v7, "]"

    const-string v8, "DefaultHttpDataSource"

    if-nez v4, :cond_80

    :try_start_63
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v16
    :try_end_67
    .catch Ljava/lang/NumberFormatException; {:try_start_63 .. :try_end_67} :catch_6c

    move-wide/from16 v5, v16

    :goto_69
    const-wide/16 v16, -0x1

    goto :goto_83

    :catch_6c
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v9, "Unexpected Content-Length ["

    invoke-direct {v4, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_80
    const-wide/16 v5, -0x1

    goto :goto_69

    :goto_83
    const-string v4, "Content-Range"

    invoke-virtual {v0, v4}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_f1

    sget-object v4, La5/k;->m:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v9

    if-eqz v9, :cond_f1

    const/4 v9, 0x2

    :try_start_9c
    invoke-virtual {v4, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v18

    invoke-virtual {v4, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v20

    sub-long v18, v18, v20

    const-wide/16 v20, 0x1

    move-wide/from16 v22, v12

    add-long v12, v18, v20

    cmp-long v4, v5, v22

    if-gez v4, :cond_ba

    move-wide v5, v12

    goto :goto_f1

    :cond_ba
    cmp-long v4, v5, v12

    if-eqz v4, :cond_f1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "] ["

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v5, v6, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5
    :try_end_dc
    .catch Ljava/lang/NumberFormatException; {:try_start_9c .. :try_end_dc} :catch_dd

    goto :goto_f1

    :catch_dd
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected Content-Range ["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f1
    :goto_f1
    iget-wide v2, v10, La5/g;->d:J

    cmp-long v0, v2, v16

    if-eqz v0, :cond_f9

    move-wide v5, v2

    goto :goto_103

    :cond_f9
    cmp-long v0, v5, v16

    if-eqz v0, :cond_101

    iget-wide v2, v1, La5/k;->i:J

    sub-long/2addr v5, v2

    goto :goto_103

    :cond_101
    move-wide/from16 v5, v16

    :goto_103
    iput-wide v5, v1, La5/k;->j:J

    goto :goto_10a

    :cond_106
    iget-wide v2, v10, La5/g;->d:J

    iput-wide v2, v1, La5/k;->j:J

    :goto_10a
    :try_start_10a
    iget-object v0, v1, La5/k;->f:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, v1, La5/k;->g:Ljava/io/InputStream;
    :try_end_112
    .catch Ljava/io/IOException; {:try_start_10a .. :try_end_112} :catch_11e

    iput-boolean v15, v1, La5/k;->h:Z

    iget-object v0, v1, La5/k;->e:La5/j;

    if-eqz v0, :cond_11b

    invoke-virtual {v0}, La5/j;->d()V

    :cond_11b
    iget-wide v2, v1, La5/k;->j:J

    return-wide v2

    :catch_11e
    move-exception v0

    invoke-virtual {v1}, La5/k;->b()V

    new-instance v2, La5/n;

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :cond_128
    iget-object v2, v1, La5/k;->f:Ljava/net/HttpURLConnection;

    invoke-virtual {v2}, Ljava/net/URLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v1}, La5/k;->b()V

    new-instance v3, La5/o;

    invoke-direct {v3, v0, v2}, La5/o;-><init>(ILjava/util/Map;)V

    throw v3

    :catch_137
    move-exception v0

    invoke-virtual {v1}, La5/k;->b()V

    new-instance v2, La5/n;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v10, La5/g;->a:Landroid/net/Uri;

    invoke-virtual {v4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :catch_153
    move-exception v0

    new-instance v2, La5/n;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v10, La5/g;->a:Landroid/net/Uri;

    invoke-virtual {v4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method public final b()V
    .registers 4

    iget-object v0, p0, La5/k;->f:Ljava/net/HttpURLConnection;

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

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_10
    const/4 v0, 0x0

    iput-object v0, p0, La5/k;->f:Ljava/net/HttpURLConnection;

    :cond_13
    return-void
.end method

.method public final c(Ljava/net/URL;[BJJZZ)Ljava/net/HttpURLConnection;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    iget v0, p0, La5/k;->a:I

    invoke-virtual {p1, v0}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    iget v0, p0, La5/k;->b:I

    invoke-virtual {p1, v0}, Ljava/net/URLConnection;->setReadTimeout(I)V

    iget-object v0, p0, La5/k;->d:Ljava/util/HashMap;

    monitor-enter v0

    :try_start_13
    iget-object v1, p0, La5/k;->d:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v3, v2}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1d

    :catchall_39
    move-exception p1

    goto :goto_a7

    :cond_3b
    monitor-exit v0
    :try_end_3c
    .catchall {:try_start_13 .. :try_end_3c} :catchall_39

    const-wide/16 v0, 0x0

    const-wide/16 v2, -0x1

    cmp-long v4, p3, v0

    if-nez v4, :cond_48

    cmp-long v0, p5, v2

    if-eqz v0, :cond_68

    :cond_48
    const-string v0, "bytes="

    const-string v1, "-"

    invoke-static {v0, p3, p4, v1}, Landroidx/appcompat/app/s;->e(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    cmp-long v1, p5, v2

    if-eqz v1, :cond_63

    invoke-static {v0}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-long/2addr p3, p5

    const-wide/16 p5, 0x1

    sub-long/2addr p3, p5

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_63
    const-string p3, "Range"

    invoke-virtual {p1, p3, v0}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_68
    const-string p3, "User-Agent"

    iget-object p4, p0, La5/k;->c:Ljava/lang/String;

    invoke-virtual {p1, p3, p4}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p7, :cond_78

    const-string p3, "Accept-Encoding"

    const-string p4, "identity"

    invoke-virtual {p1, p3, p4}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_78
    invoke-virtual {p1, p8}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    if-eqz p2, :cond_7f

    const/4 p3, 0x1

    goto :goto_80

    :cond_7f
    const/4 p3, 0x0

    :goto_80
    invoke-virtual {p1, p3}, Ljava/net/URLConnection;->setDoOutput(Z)V

    if-eqz p2, :cond_a3

    const-string p3, "POST"

    invoke-virtual {p1, p3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    array-length p3, p2

    if-nez p3, :cond_91

    invoke-virtual {p1}, Ljava/net/URLConnection;->connect()V

    return-object p1

    :cond_91
    array-length p3, p2

    invoke-virtual {p1, p3}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    invoke-virtual {p1}, Ljava/net/URLConnection;->connect()V

    invoke-virtual {p1}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V

    return-object p1

    :cond_a3
    invoke-virtual {p1}, Ljava/net/URLConnection;->connect()V

    return-object p1

    :goto_a7
    :try_start_a7
    monitor-exit v0
    :try_end_a8
    .catchall {:try_start_a7 .. :try_end_a8} :catchall_39

    throw p1
.end method

.method public final close()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            La5/n;
        }
    .end annotation

    iget-object v0, p0, La5/k;->e:La5/j;

    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_4
    iget-object v3, p0, La5/k;->g:Ljava/io/InputStream;

    if-eqz v3, :cond_28

    iget-object v3, p0, La5/k;->f:Ljava/net/HttpURLConnection;

    iget-wide v4, p0, La5/k;->j:J

    const-wide/16 v6, -0x1

    cmp-long v8, v4, v6

    if-nez v8, :cond_13

    goto :goto_16

    :cond_13
    iget-wide v6, p0, La5/k;->l:J

    sub-long/2addr v4, v6

    :goto_16
    invoke-static {v3, v4, v5}, Lb5/r;->k(Ljava/net/HttpURLConnection;J)V
    :try_end_19
    .catchall {:try_start_4 .. :try_end_19} :catchall_1f

    :try_start_19
    iget-object v3, p0, La5/k;->g:Ljava/io/InputStream;

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_1e} :catch_21
    .catchall {:try_start_19 .. :try_end_1e} :catchall_1f

    goto :goto_28

    :catchall_1f
    move-exception v3

    goto :goto_39

    :catch_21
    move-exception v3

    :try_start_22
    new-instance v4, La5/n;

    invoke-direct {v4, v3}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v4
    :try_end_28
    .catchall {:try_start_22 .. :try_end_28} :catchall_1f

    :cond_28
    :goto_28
    iput-object v2, p0, La5/k;->g:Ljava/io/InputStream;

    invoke-virtual {p0}, La5/k;->b()V

    iget-boolean v2, p0, La5/k;->h:Z

    if-eqz v2, :cond_38

    iput-boolean v1, p0, La5/k;->h:Z

    if-eqz v0, :cond_38

    invoke-virtual {v0}, La5/j;->c()V

    :cond_38
    return-void

    :goto_39
    iput-object v2, p0, La5/k;->g:Ljava/io/InputStream;

    invoke-virtual {p0}, La5/k;->b()V

    iget-boolean v2, p0, La5/k;->h:Z

    if-eqz v2, :cond_49

    iput-boolean v1, p0, La5/k;->h:Z

    if-eqz v0, :cond_49

    invoke-virtual {v0}, La5/j;->c()V

    :cond_49
    throw v3
.end method

.method public final d()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-wide v0, p0, La5/k;->k:J

    iget-wide v2, p0, La5/k;->i:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_9

    return-void

    :cond_9
    const/4 v0, 0x0

    sget-object v1, La5/k;->n:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_18

    const/16 v0, 0x1000

    new-array v0, v0, [B

    :cond_18
    :goto_18
    iget-wide v2, p0, La5/k;->k:J

    iget-wide v4, p0, La5/k;->i:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_52

    sub-long/2addr v4, v2

    array-length v2, v0

    int-to-long v2, v2

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v3, v2

    iget-object v2, p0, La5/k;->g:Ljava/io/InputStream;

    const/4 v4, 0x0

    invoke-virtual {v2, v0, v4, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v3

    if-nez v3, :cond_4c

    const/4 v3, -0x1

    if-eq v2, v3, :cond_46

    iget-wide v3, p0, La5/k;->k:J

    int-to-long v5, v2

    add-long/2addr v3, v5

    iput-wide v3, p0, La5/k;->k:J

    iget-object v3, p0, La5/k;->e:La5/j;

    if-eqz v3, :cond_18

    invoke-virtual {v3, v2}, La5/j;->b(I)V

    goto :goto_18

    :cond_46
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    :cond_4c
    new-instance v0, Ljava/io/InterruptedIOException;

    invoke-direct {v0}, Ljava/io/InterruptedIOException;-><init>()V

    throw v0

    :cond_52
    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public final getUri()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, La5/k;->f:Ljava/net/HttpURLConnection;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Ljava/net/URLConnection;->getURL()Ljava/net/URL;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final read([BII)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            La5/n;
        }
    .end annotation

    :try_start_0
    invoke-virtual {p0}, La5/k;->d()V

    if-nez p3, :cond_7

    const/4 p1, 0x0

    return p1

    :cond_7
    iget-object v0, p0, La5/k;->g:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_26

    iget-wide v0, p0, La5/k;->j:J

    const-wide/16 v2, -0x1

    cmp-long p1, v0, v2

    if-eqz p1, :cond_25

    iget-wide v2, p0, La5/k;->l:J

    cmp-long p1, v0, v2

    if-nez p1, :cond_1f

    goto :goto_25

    :cond_1f
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    :cond_25
    :goto_25
    return p2

    :cond_26
    iget-wide p2, p0, La5/k;->l:J

    int-to-long v0, p1

    add-long/2addr p2, v0

    iput-wide p2, p0, La5/k;->l:J

    iget-object p2, p0, La5/k;->e:La5/j;

    if-eqz p2, :cond_33

    invoke-virtual {p2, p1}, La5/j;->b(I)V
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_33} :catch_34

    :cond_33
    return p1

    :catch_34
    move-exception p1

    new-instance p2, La5/n;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method
