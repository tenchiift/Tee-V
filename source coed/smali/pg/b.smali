###### Class pg.b (pg.b)
.class public final Lpg/b;
.super Lk6/d;


# static fields
.field public static final g:Lxc/g;

.field public static final h:Lxc/g;

.field public static final i:Lxc/g;


# instance fields
.field public final f:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    const-wide v0, 0x61f400000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    const-wide v0, 0x622200000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    const-wide v0, 0x625000000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    new-instance v0, Lxc/g;

    const-wide v1, 0x627e00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lxc/g;-><init>(Ljava/lang/String;)V

    sput-object v0, Lpg/b;->g:Lxc/g;

    new-instance v0, Lxc/g;

    const-wide v1, 0x62c700000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lxc/g;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lpg/b;->h:Lxc/g;

    new-instance v0, Lxc/g;

    const-wide v4, 0x638400000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v2}, Lxc/g;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lpg/b;->i:Lxc/g;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Lk6/d;-><init>()V

    iput-object p1, p0, Lpg/b;->f:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final bridge synthetic a(Landroid/net/Uri;Lc7/k;)Ljava/lang/Object;
    .registers 3

    invoke-virtual {p0, p1, p2}, Lpg/b;->d(Landroid/net/Uri;Ljava/io/InputStream;)Lk6/c;

    move-result-object p1

    return-object p1
.end method

.method public final d(Landroid/net/Uri;Ljava/io/InputStream;)Lk6/c;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide v0, 0x60c200000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x60c600000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lpg/b;->f:Ljava/lang/String;

    if-nez v0, :cond_23

    invoke-super {p0, p1, p2}, Lk6/d;->d(Landroid/net/Uri;Ljava/io/InputStream;)Lk6/c;

    move-result-object p1

    const-wide v0, 0x60d200000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object p1

    :cond_23
    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    :try_start_28
    new-instance p2, Ljava/io/BufferedReader;

    invoke-direct {p2, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2d
    .catchall {:try_start_28 .. :try_end_2d} :catchall_119

    const/16 v3, 0x2000

    :try_start_2f
    new-array v3, v3, [C

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_38
    invoke-virtual {p2, v3}, Ljava/io/Reader;->read([C)I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_57

    add-int/2addr v6, v7

    const/high16 v8, 0xa00000

    if-gt v6, v8, :cond_48

    invoke-virtual {v4, v3, v5, v7}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    goto :goto_38

    :cond_48
    new-instance p1, Ljava/io/IOException;

    const-wide v3, 0x619a00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_57
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide v6, 0x61c800000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v6, 0x60dd00000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_85

    const-wide v6, 0x60e900000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-nez v4, :cond_92

    goto :goto_85

    :catchall_82
    move-exception p1

    goto/16 :goto_122

    :cond_85
    :goto_85
    sget-object v4, Lpg/b;->g:Lxc/g;

    new-instance v5, Lah/k4;

    const/16 v6, 0x8

    invoke-direct {v5, p0, v6}, Lah/k4;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v4, v3, v5}, Lxc/g;->b(Ljava/lang/String;Lpc/l;)Ljava/lang/String;

    move-result-object v3

    :cond_92
    const-wide v4, 0x60f700000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-static {v3, v4, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-nez v4, :cond_f0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "<ContentProtection schemeIdUri=\"urn:uuid:e2719d58-a985-b3c9-781a-b030af78d30e\" cenc:default_KID=\""

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\"/>"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-wide v6, 0x612500000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-nez v4, :cond_e4

    const-wide v6, 0x615300000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_d7

    goto :goto_e4

    :cond_d7
    sget-object v4, Lpg/b;->i:Lxc/g;

    new-instance v5, Lhh/e0;

    const/4 v6, 0x2

    invoke-direct {v5, v0, v6}, Lhh/e0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v4, v3, v5}, Lxc/g;->b(Ljava/lang/String;Lpc/l;)Ljava/lang/String;

    move-result-object v3

    goto :goto_f0

    :cond_e4
    :goto_e4
    sget-object v4, Lpg/b;->h:Lxc/g;

    new-instance v5, Ljh/e;

    const/4 v6, 0x3

    invoke-direct {v5, v0, v6}, Ljh/e;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v4, v3, v5}, Lxc/g;->b(Ljava/lang/String;Lpc/l;)Ljava/lang/String;

    move-result-object v3

    :cond_f0
    :goto_f0
    new-instance v0, Ljava/io/ByteArrayInputStream;

    sget-object v4, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    const-wide v4, 0x618100000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_103
    .catchall {:try_start_2f .. :try_end_103} :catchall_82

    :try_start_103
    invoke-super {p0, p1, v0}, Lk6/d;->d(Landroid/net/Uri;Ljava/io/InputStream;)Lk6/c;

    move-result-object p1

    const-wide v3, 0x618f00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;
    :try_end_10f
    .catchall {:try_start_103 .. :try_end_10f} :catchall_11b

    :try_start_10f
    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->close()V
    :try_end_112
    .catchall {:try_start_10f .. :try_end_112} :catchall_82

    :try_start_112
    invoke-virtual {p2}, Ljava/io/BufferedReader;->close()V
    :try_end_115
    .catchall {:try_start_112 .. :try_end_115} :catchall_119

    invoke-virtual {v1}, Ljava/io/InputStreamReader;->close()V

    return-object p1

    :catchall_119
    move-exception p1

    goto :goto_128

    :catchall_11b
    move-exception p1

    :try_start_11c
    throw p1
    :try_end_11d
    .catchall {:try_start_11c .. :try_end_11d} :catchall_11d

    :catchall_11d
    move-exception v2

    :try_start_11e
    invoke-static {v0, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_122
    .catchall {:try_start_11e .. :try_end_122} :catchall_82

    :goto_122
    :try_start_122
    throw p1
    :try_end_123
    .catchall {:try_start_122 .. :try_end_123} :catchall_123

    :catchall_123
    move-exception v0

    :try_start_124
    invoke-static {p2, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_128
    .catchall {:try_start_124 .. :try_end_128} :catchall_119

    :goto_128
    :try_start_128
    throw p1
    :try_end_129
    .catchall {:try_start_128 .. :try_end_129} :catchall_129

    :catchall_129
    move-exception p2

    invoke-static {v1, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2
.end method
