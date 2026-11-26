###### Class bg.f (bg.f)
.class public final Lbg/f;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lbg/f;

.field public static final b:Ljava/nio/charset/Charset;

.field public static c:Ljava/lang/String;

.field public static d:Ljava/lang/String;

.field public static e:Ljava/lang/String;

.field public static f:Lah/g4;

.field public static g:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final h:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lpc/l<",
            "Lokhttp3/OkHttpClient$Builder;",
            "Lcc/r;",
            ">;>;"
        }
    .end annotation
.end field

.field public static i:Ljava/net/Proxy;

.field public static final j:Lcc/n;

.field public static final k:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lbg/f;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lbg/f;->a:Lbg/f;

    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lbg/f;->b:Ljava/nio/charset/Charset;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lbg/f;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lbg/b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lbg/b;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lbg/f;->j:Lcc/n;

    new-instance v0, Lbg/c;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lbg/c;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lbg/f;->k:Lcc/n;

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;
    .registers 13

    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    and-int/lit8 v1, p3, 0x2

    const/4 v2, 0x0

    if-eqz v1, :cond_c

    move-object p1, v2

    :cond_c
    and-int/lit8 v1, p3, 0x8

    if-eqz v1, :cond_11

    move-object v0, v2

    :cond_11
    and-int/lit8 v1, p3, 0x10

    if-eqz v1, :cond_16

    move-object p2, v2

    :cond_16
    and-int/lit8 p3, p3, 0x20

    const/4 v1, 0x0

    if-eqz p3, :cond_1d

    const/4 p3, 0x1

    goto :goto_1e

    :cond_1d
    const/4 p3, 0x0

    :goto_1e
    invoke-static {p0}, Lbg/f;->i(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3c

    sget-object p1, Lag/g0;->c:Lcc/n;

    new-instance p1, Lbg/f$b;

    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_30

    :cond_2f
    const/4 p2, -0x1

    :goto_30
    const/16 p3, 0xb

    invoke-direct {p1, p2, p3}, Lbg/f$b;-><init>(II)V

    sget-object p2, Lbg/f;->a:Lbg/f;

    invoke-virtual {p2, p0, p1}, Lbg/f;->n(Ljava/lang/String;Lbg/f$b;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3c
    const/4 v3, 0x4

    :try_start_3d
    invoke-static {p0, p1, v2, v3}, Lbg/f;->m(Ljava/lang/String;Ljava/util/Map;Lzf/b;I)Lokhttp3/Request;

    move-result-object p0

    sget-object p1, Lbg/f;->j:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lokhttp3/OkHttpClient;

    invoke-virtual {p1, p0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p0

    invoke-interface {p0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p0

    invoke-virtual {p0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1
    :try_end_55
    .catch Ljava/io/IOException; {:try_start_3d .. :try_end_55} :catch_9d

    if-eqz p1, :cond_10d

    sget-object v3, Lbg/f;->b:Ljava/nio/charset/Charset;

    if-eqz p2, :cond_a5

    :try_start_5b
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    new-instance v0, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->source()Lvd/g;

    move-result-object p1

    invoke-interface {p1}, Lvd/g;->inputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v0, p1, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    :try_end_71
    .catch Ljava/io/IOException; {:try_start_5b .. :try_end_71} :catch_9d

    const/16 p1, 0x200

    :try_start_73
    new-array p1, p1, [C

    :goto_75
    invoke-virtual {v0, p1}, Ljava/io/Reader;->read([C)I

    move-result v3

    if-ltz v3, :cond_8b

    invoke-virtual {p0, p1, v1, v3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ge v3, v4, :cond_8b

    goto :goto_75

    :catchall_89
    move-exception p0

    goto :goto_9f

    :cond_8b
    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_8d
    .catchall {:try_start_73 .. :try_end_8d} :catchall_89

    :try_start_8d
    invoke-virtual {v0}, Ljava/io/InputStreamReader;->close()V

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p0, p1}, Lxc/o;->q0(Ljava/lang/CharSequence;I)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_9c
    .catch Ljava/io/IOException; {:try_start_8d .. :try_end_9c} :catch_9d

    return-object p0

    :catch_9d
    move-exception p0

    goto :goto_108

    :goto_9f
    :try_start_9f
    throw p0
    :try_end_a0
    .catchall {:try_start_9f .. :try_end_a0} :catchall_a0

    :catchall_a0
    move-exception p1

    :try_start_a1
    invoke-static {v0, p0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1

    :cond_a5
    if-eqz v0, :cond_103

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->contentLength()J

    move-result-wide v4

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p2

    const/high16 v6, 0x100000

    mul-int p2, p2, v6

    int-to-long v7, p2

    cmp-long p2, v4, v7

    if-lez p2, :cond_c3

    sget-object p1, Lag/g0;->c:Lcc/n;

    new-instance p1, Ljava/lang/Throwable;

    invoke-direct {p1}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {p0}, Lokhttp3/Response;->close()V

    return-object v2

    :cond_c3
    const/16 p0, 0x2000

    new-array p2, p0, [C

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, p0}, Ljava/lang/StringBuilder;-><init>(I)V

    new-instance p0, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->source()Lvd/g;

    move-result-object p1

    invoke-interface {p1}, Lvd/g;->inputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {p0, p1, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    :try_end_d9
    .catch Ljava/io/IOException; {:try_start_a1 .. :try_end_d9} :catch_9d

    :cond_d9
    :try_start_d9
    invoke-virtual {p0, p2}, Ljava/io/Reader;->read([C)I

    move-result p1

    if-ltz p1, :cond_f3

    invoke-virtual {v4, p2, v1, p1}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    mul-int v3, v3, v6

    if-lt p1, v3, :cond_d9

    sget-object p1, Lag/g0;->c:Lcc/n;

    goto :goto_f3

    :catchall_f1
    move-exception p1

    goto :goto_fd

    :cond_f3
    :goto_f3
    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_f5
    .catchall {:try_start_d9 .. :try_end_f5} :catchall_f1

    :try_start_f5
    invoke-virtual {p0}, Ljava/io/InputStreamReader;->close()V

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_fc
    .catch Ljava/io/IOException; {:try_start_f5 .. :try_end_fc} :catch_9d

    return-object p0

    :goto_fd
    :try_start_fd
    throw p1
    :try_end_fe
    .catchall {:try_start_fd .. :try_end_fe} :catchall_fe

    :catchall_fe
    move-exception p2

    :try_start_ff
    invoke-static {p0, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2

    :cond_103
    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p0
    :try_end_107
    .catch Ljava/io/IOException; {:try_start_ff .. :try_end_107} :catch_9d

    return-object p0

    :goto_108
    if-eqz p3, :cond_10d

    invoke-static {p0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_10d
    return-object v2
.end method

.method public static b(Ljava/util/LinkedHashMap;Ljava/lang/String;)Lcc/j;
    .registers 4

    new-instance v0, Lbg/d;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lbg/d;-><init>(I)V

    invoke-static {p1, p0, v0}, Lbg/f;->l(Ljava/lang/String;Ljava/util/Map;Lpc/l;)Lokhttp3/Request;

    move-result-object p0

    :try_start_a
    sget-object p1, Lbg/f;->j:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lokhttp3/OkHttpClient;

    invoke-virtual {p1, p0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p0

    invoke-interface {p0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p0
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_1a} :catch_3a

    :try_start_1a
    invoke-virtual {p0}, Lokhttp3/Response;->code()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Headers;->toMultimap()Ljava/util/Map;

    move-result-object v0

    new-instance v1, Lcc/j;

    invoke-direct {v1, p1, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_2f
    .catchall {:try_start_1a .. :try_end_2f} :catchall_33

    :try_start_2f
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_32} :catch_3a

    return-object v1

    :catchall_33
    move-exception p1

    :try_start_34
    throw p1
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_35

    :catchall_35
    move-exception v0

    :try_start_36
    invoke-static {p0, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_3a
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_3a} :catch_3a

    :catch_3a
    sget-object p0, Lag/g0;->c:Lcc/n;

    const/4 p0, -0x1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    new-instance p1, Lcc/j;

    sget-object v0, Ldc/v;->a:Ldc/v;

    invoke-direct {p1, p0, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method

.method public static c(Ljava/lang/String;Ljava/lang/String;ILjava/util/Map;)Ljava/lang/String;
    .registers 8

    and-int/lit8 v0, p2, 0x2

    if-eqz v0, :cond_7

    const-string v0, "application/json; charset=utf-8"

    goto :goto_9

    :cond_7
    const-string v0, "text/plain; charset=utf-8"

    :goto_9
    and-int/lit8 v1, p2, 0x4

    const/4 v2, 0x0

    if-eqz v1, :cond_f

    move-object p1, v2

    :cond_f
    and-int/lit8 v1, p2, 0x8

    if-eqz v1, :cond_14

    move-object p3, v2

    :cond_14
    and-int/lit8 p2, p2, 0x40

    if-eqz p2, :cond_1a

    const/4 p2, 0x0

    goto :goto_1b

    :cond_1a
    const/4 p2, 0x1

    :goto_1b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_22

    return-object v2

    :cond_22
    :try_start_22
    new-instance v1, Lbg/e;

    const/4 v3, 0x0

    invoke-direct {v1, p1, v0, p3, v3}, Lbg/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {p0, v2, v1}, Lbg/f;->l(Ljava/lang/String;Ljava/util/Map;Lpc/l;)Lokhttp3/Request;

    move-result-object p0

    sget-object p1, Lbg/f;->j:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lokhttp3/OkHttpClient;

    invoke-virtual {p1, p0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p0

    invoke-interface {p0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p0
    :try_end_3c
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_3c} :catch_4a

    if-eqz p2, :cond_4e

    :try_start_3e
    invoke-virtual {p0}, Lokhttp3/Response;->code()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1
    :try_end_46
    .catchall {:try_start_3e .. :try_end_46} :catchall_4c

    :try_start_46
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_46 .. :try_end_49} :catch_4a

    return-object p1

    :catch_4a
    move-exception p0

    goto :goto_64

    :catchall_4c
    move-exception p1

    goto :goto_5e

    :cond_4e
    :try_start_4e
    invoke-virtual {p0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    if-eqz p1, :cond_59

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1
    :try_end_58
    .catchall {:try_start_4e .. :try_end_58} :catchall_4c

    goto :goto_5a

    :cond_59
    move-object p1, v2

    :goto_5a
    :try_start_5a
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_5d
    .catch Ljava/io/IOException; {:try_start_5a .. :try_end_5d} :catch_4a

    return-object p1

    :goto_5e
    :try_start_5e
    throw p1
    :try_end_5f
    .catchall {:try_start_5e .. :try_end_5f} :catchall_5f

    :catchall_5f
    move-exception p2

    :try_start_60
    invoke-static {p0, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2
    :try_end_64
    .catch Ljava/io/IOException; {:try_start_60 .. :try_end_64} :catch_4a

    :goto_64
    invoke-static {p0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-object v2
.end method

.method public static d(Ljava/lang/String;Lpc/l;)V
    .registers 4

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {p0}, Lbg/f;->i(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    const/4 v0, 0x4

    const/4 v1, 0x0

    :try_start_b
    invoke-static {p0, v1, v1, v0}, Lbg/f;->m(Ljava/lang/String;Ljava/util/Map;Lzf/b;I)Lokhttp3/Request;

    move-result-object p0

    sget-object v0, Lbg/f;->j:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lokhttp3/OkHttpClient;

    invoke-virtual {v0, p0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p0

    new-instance v0, Lbg/g;

    invoke-direct {v0, p1}, Lbg/g;-><init>(Ljava/lang/Object;)V

    invoke-interface {p0, v0}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_23} :catch_24

    return-void

    :catch_24
    move-exception p0

    invoke-static {p0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

.method public static e(Lbg/f;I)Ljava/lang/String;
    .registers 13

    const/4 p0, 0x1

    and-int/2addr p1, p0

    const/4 v0, 0x0

    if-eqz p1, :cond_7

    const/4 p1, 0x1

    goto :goto_8

    :cond_7
    const/4 p1, 0x0

    :goto_8
    sget-object v1, Lbg/f;->c:Ljava/lang/String;

    sget-object v2, Lbg/f;->d:Ljava/lang/String;

    sget-object v3, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    const-string v4, "Android "

    invoke-static {v4, v3}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz p1, :cond_1b

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    goto :goto_1c

    :cond_1b
    const/4 p1, 0x0

    :goto_1c
    const/4 v4, 0x3

    new-array v4, v4, [Ljava/io/Serializable;

    aput-object v3, v4, v0

    aput-object p1, v4, p0

    sget-object p0, Lbg/f;->e:Ljava/lang/String;

    const/4 p1, 0x2

    aput-object p0, v4, p1

    invoke-static {v4}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v5

    const/4 v9, 0x0

    const/16 v10, 0x3e

    const-string v6, "; "

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " (Linux;"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static f(Ljava/lang/String;Ljava/util/LinkedHashMap;Lpc/l;)Lbg/f$a;
    .registers 6

    const-string v0, "://"

    invoke-static {p0, v0}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ftp"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_22

    invoke-static {p0}, Lbg/f;->j(Ljava/lang/String;)Ljava/net/URLConnection;

    move-result-object p0

    invoke-virtual {p0}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-interface {p2, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p0, Lbg/f$a;

    const/16 p1, 0xc8

    invoke-direct {p0, v1, p1}, Lbg/f$a;-><init>(Lokhttp3/Headers;I)V

    return-object p0

    :cond_22
    const/4 v0, 0x4

    invoke-static {p0, p1, v1, v0}, Lbg/f;->m(Ljava/lang/String;Ljava/util/Map;Lzf/b;I)Lokhttp3/Request;

    move-result-object p0

    sget-object p1, Lbg/f;->j:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lokhttp3/OkHttpClient;

    invoke-virtual {p1, p0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p0

    invoke-interface {p0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p0

    new-instance p1, Lbg/f$a;

    invoke-virtual {p0}, Lokhttp3/Response;->code()I

    move-result v0

    invoke-virtual {p0}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object v2

    invoke-direct {p1, v2, v0}, Lbg/f$a;-><init>(Lokhttp3/Headers;I)V

    invoke-virtual {p0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_67

    invoke-virtual {p0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p0

    if-eqz p0, :cond_66

    invoke-virtual {p0}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object p0

    if-eqz p0, :cond_66

    :try_start_56
    invoke-interface {p2, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p2, Lcc/r;->a:Lcc/r;
    :try_end_5b
    .catchall {:try_start_56 .. :try_end_5b} :catchall_5f

    invoke-interface {p0}, Ljava/io/Closeable;->close()V

    return-object p1

    :catchall_5f
    move-exception p1

    :try_start_60
    throw p1
    :try_end_61
    .catchall {:try_start_60 .. :try_end_61} :catchall_61

    :catchall_61
    move-exception p2

    invoke-static {p0, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2

    :cond_66
    return-object p1

    :cond_67
    invoke-virtual {p0}, Lokhttp3/Response;->close()V

    invoke-interface {p2, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public static g(ILjava/lang/String;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x5

    if-lt p0, v0, :cond_4

    goto :goto_16

    :cond_4
    invoke-static {p1}, Lbg/f;->j(Ljava/lang/String;)Ljava/net/URLConnection;

    move-result-object v0

    const/16 v1, 0x7530

    invoke-virtual {v0, v1}, Ljava/net/URLConnection;->setReadTimeout(I)V

    const/16 v1, 0x3a98

    invoke-virtual {v0, v1}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    instance-of v1, v0, Ljava/net/HttpURLConnection;

    if-nez v1, :cond_17

    :goto_16
    return-object p1

    :cond_17
    :try_start_17
    move-object p1, v0

    check-cast p1, Ljava/net/HttpURLConnection;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 v1, 0x12e

    if-eq p1, v1, :cond_3d

    const/16 v1, 0x12d

    if-eq p1, v1, :cond_3d

    const/16 v1, 0x12f

    if-eq p1, v1, :cond_3d

    move-object p0, v0

    check-cast p0, Ljava/net/HttpURLConnection;

    invoke-virtual {p0}, Ljava/net/URLConnection;->getURL()Ljava/net/URL;

    move-result-object p0

    invoke-virtual {p0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_35
    .catchall {:try_start_17 .. :try_end_35} :catchall_3b

    :goto_35
    check-cast v0, Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object p0

    :catchall_3b
    move-exception p0

    goto :goto_4a

    :cond_3d
    :try_start_3d
    const-string p1, "Location"

    invoke-virtual {v0, p1}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    add-int/lit8 p0, p0, 0x1

    invoke-static {p0, p1}, Lbg/f;->g(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_49
    .catchall {:try_start_3d .. :try_end_49} :catchall_3b

    goto :goto_35

    :goto_4a
    check-cast v0, Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p0
.end method

.method public static i(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "file://"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_13

    const/16 v0, 0x2f

    invoke-static {p0, v0}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result p0

    if-eqz p0, :cond_12

    goto :goto_13

    :cond_12
    return v1

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0
.end method

.method public static j(Ljava/lang/String;)Ljava/net/URLConnection;
    .registers 4

    new-instance v0, Ljava/net/URL;

    const-string v1, "://"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_12

    :cond_c
    const-string v1, "http://"

    invoke-static {v1, p0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_12
    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    sget-object p0, Lbg/f;->i:Ljava/net/Proxy;

    if-eqz p0, :cond_1e

    invoke-virtual {v0, p0}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object p0

    return-object p0

    :cond_1e
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    return-object p0
.end method

.method public static k(Ljava/lang/String;)Lcc/o;
    .registers 7

    invoke-static {p0}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "socks5://"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    const-string v2, "://"

    if-nez v0, :cond_2a

    const-string v0, "socks://"

    invoke-static {p0, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1c

    goto :goto_2a

    :cond_1c
    const-string v0, "http://"

    invoke-static {p0, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2e

    invoke-static {p0, v2}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2e

    :cond_2a
    :goto_2a
    invoke-static {p0, v2}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_2e
    :goto_2e
    const/16 v0, 0x40

    invoke-static {p0, v0}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v2

    const/16 v3, 0x3a

    if-eqz v2, :cond_58

    invoke-static {p0, v0}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, p0, p0}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Lcc/j;

    invoke-static {v2, v3}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v4

    const-string v5, "UTF-8"

    invoke-static {v4, v5}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v2, v2}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v5}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v4, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_59

    :cond_58
    const/4 v0, 0x0

    :goto_59
    invoke-static {p0, v3}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, p0, p0}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/16 v3, 0xa

    invoke-static {v3, p0}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_6e

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_75

    :cond_6e
    if-eqz v1, :cond_73

    const/16 p0, 0x438

    goto :goto_75

    :cond_73
    const/16 p0, 0x1f90

    :goto_75
    if-eqz v1, :cond_7a

    sget-object v1, Ljava/net/Proxy$Type;->SOCKS:Ljava/net/Proxy$Type;

    goto :goto_7c

    :cond_7a
    sget-object v1, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    :goto_7c
    new-instance v3, Lcc/o;

    new-instance v4, Ljava/net/InetSocketAddress;

    invoke-direct {v4, v2, p0}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-direct {v3, v1, v4, v0}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v3
.end method

.method public static l(Ljava/lang/String;Ljava/util/Map;Lpc/l;)Lokhttp3/Request;
    .registers 7

    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->url(Ljava/net/URL;)Lokhttp3/Request$Builder;

    move-result-object v0

    if-eqz p1, :cond_34

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_18
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_18

    :cond_34
    const-string v1, "User-Agent"

    if-eqz p1, :cond_40

    invoke-interface {p1, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    const/4 v2, 0x1

    if-ne p1, v2, :cond_40

    goto :goto_49

    :cond_40
    sget-object p1, Lbg/f;->a:Lbg/f;

    invoke-virtual {p1}, Lbg/f;->h()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    :goto_49
    const-string p1, "//"

    invoke-static {p0, p1}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "/"

    invoke-static {p0, p1}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x40

    invoke-static {p0, p1}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_5f

    goto :goto_60

    :cond_5f
    move-object p0, v2

    :goto_60
    if-eqz p0, :cond_7e

    invoke-static {p0, p1}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x3a

    invoke-static {v1, v3}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, p1}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0, p0}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x4

    invoke-static {v1, p0, v2, p1, v2}, Lokhttp3/Credentials;->basic$default(Ljava/lang/String;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "Authorization"

    invoke-virtual {v0, p1, p0}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    :cond_7e
    if-eqz p2, :cond_84

    invoke-interface {p2, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_87

    :cond_84
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    :goto_87
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic m(Ljava/lang/String;Ljava/util/Map;Lzf/b;I)Lokhttp3/Request;
    .registers 6

    and-int/lit8 v0, p3, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p1, v1

    :cond_6
    and-int/lit8 p3, p3, 0x4

    if-eqz p3, :cond_b

    move-object p2, v1

    :cond_b
    invoke-static {p0, p1, p2}, Lbg/f;->l(Ljava/lang/String;Ljava/util/Map;Lpc/l;)Lokhttp3/Request;

    move-result-object p0

    return-object p0
.end method

.method public static o(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/io/BufferedReader;
    .registers 11

    and-int/lit8 v0, p3, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p1, v1

    :cond_6
    and-int/lit8 p3, p3, 0x8

    if-eqz p3, :cond_b

    move-object p2, v1

    :cond_b
    const-string p3, "content "

    invoke-static {p0}, Lbg/f;->i(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3d

    const/16 p1, 0x2f

    invoke-static {p0, p1}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result p1

    if-eqz p1, :cond_1c

    goto :goto_24

    :cond_1c
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p0

    :goto_24
    sget-object p1, Lag/g0;->c:Lcc/n;

    new-instance p1, Ljava/io/BufferedReader;

    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sget-object p0, Lxc/a;->b:Ljava/nio/charset/Charset;

    new-instance p3, Ljava/io/InputStreamReader;

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p3, v0, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {p1, p3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    return-object p1

    :cond_3d
    const/4 v0, 0x4

    :try_start_3e
    invoke-static {p0, p1, v1, v0}, Lbg/f;->m(Ljava/lang/String;Ljava/util/Map;Lzf/b;I)Lokhttp3/Request;

    move-result-object p1

    sget-object v0, Lbg/f;->j:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lokhttp3/OkHttpClient;

    invoke-virtual {v0, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_ac

    if-eqz p2, :cond_94

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->contentLength()J

    move-result-wide v2

    const/high16 v4, 0x100000

    int-to-long v4, v4

    div-long/2addr v2, v4

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    int-to-long v4, v4

    cmp-long v6, v2, v4

    if-lez v6, :cond_94

    sget-object v0, Lbg/f;->f:Lah/g4;

    if-eqz v0, :cond_90

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, "Mb too large ("

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, "Mb allowed)"

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lah/g4;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_90

    :catch_8c
    move-exception p1

    goto :goto_b0

    :catch_8e
    move-exception p1

    goto :goto_b6

    :cond_90
    :goto_90
    invoke-virtual {p1}, Lokhttp3/Response;->close()V

    return-object v1

    :cond_94
    new-instance p2, Ljava/io/BufferedReader;

    new-instance p3, Lbg/h;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->source()Lvd/g;

    move-result-object v0

    invoke-interface {v0}, Lvd/g;->inputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p3, v2, p1}, Lbg/h;-><init>(Ljava/io/InputStreamReader;Lokhttp3/Response;)V

    invoke-direct {p2, p3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    return-object p2

    :cond_ac
    invoke-virtual {p1}, Lokhttp3/Response;->close()V
    :try_end_af
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_af} :catch_8e
    .catch Ljava/security/GeneralSecurityException; {:try_start_3e .. :try_end_af} :catch_8c

    return-object v1

    :goto_b0
    sget-object p2, Lag/g0;->c:Lcc/n;

    invoke-static {p1, p0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_bb

    :goto_b6
    sget-object p2, Lag/g0;->c:Lcc/n;

    invoke-static {p1, p0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_bb
    return-object v1
.end method

.method public static p(Ljava/lang/String;Ljava/util/Map;ZLpc/p;Lah/e4;Lvg/f0;Lpc/l;I)V
    .registers 11

    and-int/lit8 v0, p7, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p1, v1

    :cond_6
    and-int/lit8 v0, p7, 0x4

    if-eqz v0, :cond_b

    const/4 p2, 0x0

    :cond_b
    and-int/lit8 v0, p7, 0x8

    if-eqz v0, :cond_10

    move-object p3, v1

    :cond_10
    and-int/lit8 v0, p7, 0x10

    if-eqz v0, :cond_15

    move-object p4, v1

    :cond_15
    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_1a

    move-object p5, v1

    :cond_1a
    invoke-static {p0}, Lbg/f;->i(Ljava/lang/String;)Z

    move-result p7

    if-eqz p7, :cond_61

    invoke-static {p0}, Lbg/f;->i(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_132

    const/16 p1, 0x2f

    invoke-static {p0, p1}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result p1

    if-eqz p1, :cond_2f

    goto :goto_37

    :cond_2f
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p0

    :goto_37
    sget-object p1, Lag/g0;->c:Lcc/n;

    :try_start_39
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sget-object p0, Lxc/a;->b:Ljava/nio/charset/Charset;

    new-instance p2, Ljava/io/InputStreamReader;

    new-instance p3, Ljava/io/FileInputStream;

    invoke-direct {p3, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p2, p3, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    :try_end_4a
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_4a} :catch_53

    :try_start_4a
    invoke-interface {p6, p2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lcc/r;->a:Lcc/r;
    :try_end_4f
    .catchall {:try_start_4a .. :try_end_4f} :catchall_55

    :try_start_4f
    invoke-virtual {p2}, Ljava/io/InputStreamReader;->close()V
    :try_end_52
    .catch Ljava/io/IOException; {:try_start_4f .. :try_end_52} :catch_53

    return-void

    :catch_53
    move-exception p0

    goto :goto_5c

    :catchall_55
    move-exception p0

    :try_start_56
    throw p0
    :try_end_57
    .catchall {:try_start_56 .. :try_end_57} :catchall_57

    :catchall_57
    move-exception p1

    :try_start_58
    invoke-static {p2, p0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
    :try_end_5c
    .catch Ljava/io/IOException; {:try_start_58 .. :try_end_5c} :catch_53

    :goto_5c
    invoke-static {p0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto/16 :goto_132

    :cond_61
    const/4 p7, 0x4

    :try_start_62
    invoke-static {p0, p1, v1, p7}, Lbg/f;->m(Ljava/lang/String;Ljava/util/Map;Lzf/b;I)Lokhttp3/Request;

    move-result-object p1

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p0

    if-eqz p2, :cond_76

    sget-object p2, Lbg/f;->k:Lcc/n;

    goto :goto_78

    :catch_73
    move-exception p0

    goto/16 :goto_12d

    :cond_76
    sget-object p2, Lbg/f;->j:Lcc/n;

    :goto_78
    invoke-virtual {p2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lokhttp3/OkHttpClient;

    invoke-virtual {p2, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Response;->isSuccessful()Z

    move-result p2

    if-nez p2, :cond_9d

    if-eqz p3, :cond_9d

    invoke-virtual {p1}, Lokhttp3/Response;->code()I

    move-result p0

    invoke-virtual {p1}, Lokhttp3/Response;->close()V

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p3, p0, v1}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_9d
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p2

    if-eqz p2, :cond_132

    invoke-virtual {p2}, Lokhttp3/ResponseBody;->source()Lvd/g;

    move-result-object p2

    if-eqz p2, :cond_132

    invoke-interface {p2}, Lvd/g;->inputStream()Ljava/io/InputStream;

    move-result-object p2
    :try_end_ad
    .catch Ljava/io/IOException; {:try_start_62 .. :try_end_ad} :catch_73

    :try_start_ad
    new-instance p7, Ljava/io/InputStreamReader;

    sget-object v0, Lbg/f;->b:Ljava/nio/charset/Charset;

    invoke-direct {p7, p2, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    :try_end_b4
    .catchall {:try_start_ad .. :try_end_b4} :catchall_df

    :try_start_b4
    invoke-virtual {p1}, Lokhttp3/Response;->request()Lokhttp3/Request;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e3

    sget-object v2, Lag/g0;->c:Lcc/n;

    if-eqz p0, :cond_e3

    if-eqz p5, :cond_e3

    invoke-virtual {p5, p0, v0}, Lvg/f0;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_d6
    .catchall {:try_start_b4 .. :try_end_d6} :catchall_e1

    if-eqz p0, :cond_e3

    :try_start_d8
    invoke-virtual {p7}, Ljava/io/InputStreamReader;->close()V
    :try_end_db
    .catchall {:try_start_d8 .. :try_end_db} :catchall_df

    :try_start_db
    invoke-interface {p2}, Ljava/io/Closeable;->close()V
    :try_end_de
    .catch Ljava/io/IOException; {:try_start_db .. :try_end_de} :catch_73

    return-void

    :catchall_df
    move-exception p0

    goto :goto_127

    :catchall_e1
    move-exception p0

    goto :goto_121

    :cond_e3
    if-eqz p4, :cond_115

    :try_start_e5
    const-string p0, "Set-Cookie"

    invoke-virtual {p1, p0}, Lokhttp3/Response;->headers(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_ef
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_115

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/net/HttpCookie;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_105
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p5

    if-eqz p5, :cond_ef

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/net/HttpCookie;

    invoke-virtual {p4, p5}, Lah/e4;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_105

    :cond_115
    invoke-interface {p6, p7}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lcc/r;->a:Lcc/r;
    :try_end_11a
    .catchall {:try_start_e5 .. :try_end_11a} :catchall_e1

    :try_start_11a
    invoke-virtual {p7}, Ljava/io/InputStreamReader;->close()V
    :try_end_11d
    .catchall {:try_start_11a .. :try_end_11d} :catchall_df

    :try_start_11d
    invoke-interface {p2}, Ljava/io/Closeable;->close()V
    :try_end_120
    .catch Ljava/io/IOException; {:try_start_11d .. :try_end_120} :catch_73

    return-void

    :goto_121
    :try_start_121
    throw p0
    :try_end_122
    .catchall {:try_start_121 .. :try_end_122} :catchall_122

    :catchall_122
    move-exception p1

    :try_start_123
    invoke-static {p7, p0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
    :try_end_127
    .catchall {:try_start_123 .. :try_end_127} :catchall_df

    :goto_127
    :try_start_127
    throw p0
    :try_end_128
    .catchall {:try_start_127 .. :try_end_128} :catchall_128

    :catchall_128
    move-exception p1

    :try_start_129
    invoke-static {p2, p0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
    :try_end_12d
    .catch Ljava/io/IOException; {:try_start_129 .. :try_end_12d} :catch_73

    :goto_12d
    if-eqz p3, :cond_132

    invoke-interface {p3, v1, p0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_132
    :goto_132
    return-void
.end method


# virtual methods
.method public final h()Ljava/lang/String;
    .registers 2

    sget-object v0, Lbg/f;->g:Lpc/a;

    if-eqz v0, :cond_d

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_d

    return-object v0

    :cond_d
    const/4 v0, 0x3

    invoke-static {p0, v0}, Lbg/f;->e(Lbg/f;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final n(Ljava/lang/String;Lbg/f$b;)Ljava/lang/String;
    .registers 19

    move-object/from16 v0, p2

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    new-instance v1, Ljava/net/URL;

    move-object/from16 v2, p1

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    iget v2, v0, Lbg/f$b;->b:I

    iget-object v3, v0, Lbg/f$b;->c:[C

    sget-object v4, Lbg/f;->i:Ljava/net/Proxy;

    if-eqz v4, :cond_1b

    invoke-virtual {v1, v4}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object v4

    goto :goto_1f

    :cond_1b
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v4

    :goto_1f
    const/16 v5, 0x7530

    invoke-virtual {v4, v5}, Ljava/net/URLConnection;->setReadTimeout(I)V

    const/16 v6, 0x3a98

    invoke-virtual {v4, v6}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    invoke-virtual/range {p0 .. p0}, Lbg/f;->h()Ljava/lang/String;

    move-result-object v7

    const-string v8, "User-Agent"

    invoke-virtual {v4, v8, v7}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    instance-of v7, v4, Ljava/net/HttpURLConnection;

    const/4 v9, 0x0

    if-nez v7, :cond_39

    goto/16 :goto_f0

    :cond_39
    invoke-virtual {v1}, Ljava/net/URL;->getUserInfo()Ljava/lang/String;

    move-result-object v7

    const-string v10, "Basic "

    const-string v11, "Authorization"

    const-string v12, "UTF-8"

    if-eqz v7, :cond_6d

    invoke-static {v7}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_4c

    goto :goto_6d

    :cond_4c
    invoke-virtual {v1}, Ljava/net/URL;->getUserInfo()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v12}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    sget-object v13, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v7, v13}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    invoke-static {v7, v9}, Landroid/util/Base64;->encode([BI)[B

    move-result-object v7

    new-instance v14, Ljava/lang/String;

    invoke-direct {v14, v7, v13}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    move-object v7, v4

    check-cast v7, Ljava/net/HttpURLConnection;

    invoke-virtual {v10, v14}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7, v11, v13}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6d
    :goto_6d
    const/4 v7, 0x0

    :goto_6e
    const/4 v13, 0x2

    if-ge v7, v13, :cond_f0

    check-cast v4, Ljava/net/HttpURLConnection;

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v13

    const/16 v14, 0x12e

    if-eq v13, v14, :cond_84

    const/16 v14, 0x12d

    if-eq v13, v14, :cond_84

    const/16 v14, 0x12f

    if-eq v13, v14, :cond_84

    goto :goto_ec

    :cond_84
    const-string v13, "Location"

    invoke-virtual {v4, v13}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    sget-object v14, Lag/g0;->c:Lcc/n;

    if-eqz v13, :cond_ec

    invoke-static {v13}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_95

    goto :goto_ec

    :cond_95
    const-string v14, "Set-Cookie"

    invoke-virtual {v4, v14}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    invoke-static {v13}, Lbg/f;->j(Ljava/lang/String;)Ljava/net/URLConnection;

    move-result-object v4

    check-cast v4, Ljava/net/HttpURLConnection;

    const-string v13, "Cookie"

    invoke-virtual {v4, v13, v14}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/net/URLConnection;->setReadTimeout(I)V

    invoke-virtual {v4, v6}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    sget-object v13, Lbg/f;->a:Lbg/f;

    invoke-virtual {v13}, Lbg/f;->h()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v4, v8, v13}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v13, "Referer"

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v4, v13, v14}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->getUserInfo()Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_ec

    invoke-static {v13}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_ce

    goto :goto_ec

    :cond_ce
    invoke-virtual {v1}, Ljava/net/URL;->getUserInfo()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13, v12}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    sget-object v14, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v13, v14}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v13

    invoke-static {v13, v9}, Landroid/util/Base64;->encode([BI)[B

    move-result-object v13

    new-instance v15, Ljava/lang/String;

    invoke-direct {v15, v13, v14}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v10, v15}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v4, v11, v13}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_ec
    :goto_ec
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_6e

    :cond_f0
    :goto_f0
    invoke-virtual {v4}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    iget-object v5, v0, Lbg/f$b;->a:Ljava/lang/StringBuilder;

    if-nez v5, :cond_10f

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/net/URLConnection;->getContentLength()I

    move-result v4

    const/16 v6, 0x2000

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v4

    const v6, 0xf4240

    invoke-static {v6, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    goto :goto_116

    :cond_10f
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    invoke-virtual {v5, v9, v4}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    :goto_116
    iput-object v5, v0, Lbg/f$b;->a:Ljava/lang/StringBuilder;

    new-instance v4, Ljava/io/InputStreamReader;

    sget-object v0, Lbg/f;->b:Ljava/nio/charset/Charset;

    invoke-direct {v4, v1, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    :cond_11f
    :try_start_11f
    invoke-virtual {v4, v3}, Ljava/io/Reader;->read([C)I

    move-result v0

    if-ltz v0, :cond_13a

    invoke-virtual {v5, v3, v9, v0}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    if-lez v2, :cond_11f

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/high16 v1, 0x100000

    mul-int v1, v1, v2

    if-lt v0, v1, :cond_11f

    sget-object v0, Lag/g0;->c:Lcc/n;

    goto :goto_13a

    :catchall_137
    move-exception v0

    move-object v1, v0

    goto :goto_14c

    :cond_13a
    :goto_13a
    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_13c
    .catchall {:try_start_11f .. :try_end_13c} :catchall_137

    invoke-virtual {v4}, Ljava/io/InputStreamReader;->close()V

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :goto_14c
    :try_start_14c
    throw v1
    :try_end_14d
    .catchall {:try_start_14c .. :try_end_14d} :catchall_14d

    :catchall_14d
    move-exception v0

    invoke-static {v4, v1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method

###### Class bg.f.a (bg.f$a)
.class public final Lbg/f$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public final b:Lokhttp3/Headers;


# direct methods
.method public constructor <init>(Lokhttp3/Headers;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lbg/f$a;->a:I

    iput-object p1, p0, Lbg/f$a;->b:Lokhttp3/Headers;

    return-void
.end method

###### Class bg.f.b (bg.f$b)
.class public final Lbg/f$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public a:Ljava/lang/StringBuilder;

.field public final b:I

.field public final c:[C


# direct methods
.method public constructor <init>(II)V
    .registers 4

    and-int/lit8 p2, p2, 0x4

    if-eqz p2, :cond_6

    const/16 p1, 0xa

    :cond_6
    const/16 p2, 0x2000

    new-array p2, p2, [C

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lbg/f$b;->a:Ljava/lang/StringBuilder;

    iput p1, p0, Lbg/f$b;->b:I

    iput-object p2, p0, Lbg/f$b;->c:[C

    return-void
.end method
