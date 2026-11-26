###### Class c7.b (c7.b)
.class public final Lc7/b;
.super Lc7/e;


# instance fields
.field public final e:Landroid/content/res/AssetManager;

.field public f:Landroid/net/Uri;

.field public g:Ljava/io/InputStream;

.field public h:J

.field public i:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lc7/e;-><init>(Z)V

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    iput-object p1, p0, Lc7/b;->e:Landroid/content/res/AssetManager;

    return-void
.end method


# virtual methods
.method public final close()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc7/b$a;
        }
    .end annotation

    const/4 v0, 0x0

    iput-object v0, p0, Lc7/b;->f:Landroid/net/Uri;

    const/4 v1, 0x0

    :try_start_4
    iget-object v2, p0, Lc7/b;->g:Ljava/io/InputStream;

    if-eqz v2, :cond_10

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_b} :catch_e
    .catchall {:try_start_4 .. :try_end_b} :catchall_c

    goto :goto_10

    :catchall_c
    move-exception v2

    goto :goto_24

    :catch_e
    move-exception v2

    goto :goto_1c

    :cond_10
    :goto_10
    iput-object v0, p0, Lc7/b;->g:Ljava/io/InputStream;

    iget-boolean v0, p0, Lc7/b;->i:Z

    if-eqz v0, :cond_1b

    iput-boolean v1, p0, Lc7/b;->i:Z

    invoke-virtual {p0}, Lc7/e;->r()V

    :cond_1b
    return-void

    :goto_1c
    :try_start_1c
    new-instance v3, Lc7/b$a;

    const/16 v4, 0x7d0

    invoke-direct {v3, v2, v4}, Lc7/j;-><init>(Ljava/lang/Exception;I)V

    throw v3
    :try_end_24
    .catchall {:try_start_1c .. :try_end_24} :catchall_c

    :goto_24
    iput-object v0, p0, Lc7/b;->g:Ljava/io/InputStream;

    iget-boolean v0, p0, Lc7/b;->i:Z

    if-eqz v0, :cond_2f

    iput-boolean v1, p0, Lc7/b;->i:Z

    invoke-virtual {p0}, Lc7/e;->r()V

    :cond_2f
    throw v2
.end method

.method public final getUri()Landroid/net/Uri;
    .registers 2

    iget-object v0, p0, Lc7/b;->f:Landroid/net/Uri;

    return-object v0
.end method

.method public final m(Lc7/l;)J
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc7/b$a;
        }
    .end annotation

    :try_start_0
    iget-object v0, p1, Lc7/l;->a:Landroid/net/Uri;

    iget-wide v1, p1, Lc7/l;->e:J

    iput-object v0, p0, Lc7/b;->f:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "/android_asset/"

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_21

    const/16 v3, 0xf

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_2d

    :catch_1d
    move-exception p1

    goto :goto_6e

    :catch_1f
    move-exception p1

    goto :goto_7d

    :cond_21
    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2d

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :cond_2d
    :goto_2d
    invoke-virtual {p0, p1}, Lc7/e;->s(Lc7/l;)V

    iget-object v3, p0, Lc7/b;->e:Landroid/content/res/AssetManager;

    invoke-virtual {v3, v0, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;I)Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lc7/b;->g:Ljava/io/InputStream;

    invoke-virtual {v0, v1, v2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v5

    cmp-long v0, v5, v1

    if-ltz v0, :cond_65

    iget-wide v0, p1, Lc7/l;->f:J

    const-wide/16 v2, -0x1

    cmp-long v5, v0, v2

    if-eqz v5, :cond_4b

    iput-wide v0, p0, Lc7/b;->h:J

    goto :goto_5d

    :cond_4b
    iget-object v0, p0, Lc7/b;->g:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lc7/b;->h:J

    const-wide/32 v5, 0x7fffffff

    cmp-long v7, v0, v5

    if-nez v7, :cond_5d

    iput-wide v2, p0, Lc7/b;->h:J
    :try_end_5d
    .catch Lc7/b$a; {:try_start_0 .. :try_end_5d} :catch_1f
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5d} :catch_1d

    :cond_5d
    :goto_5d
    iput-boolean v4, p0, Lc7/b;->i:Z

    invoke-virtual {p0, p1}, Lc7/e;->t(Lc7/l;)V

    iget-wide v0, p0, Lc7/b;->h:J

    return-wide v0

    :cond_65
    :try_start_65
    new-instance p1, Lc7/b$a;

    const/4 v0, 0x0

    const/16 v1, 0x7d8

    invoke-direct {p1, v0, v1}, Lc7/j;-><init>(Ljava/lang/Exception;I)V

    throw p1
    :try_end_6e
    .catch Lc7/b$a; {:try_start_65 .. :try_end_6e} :catch_1f
    .catch Ljava/io/IOException; {:try_start_65 .. :try_end_6e} :catch_1d

    :goto_6e
    new-instance v0, Lc7/b$a;

    instance-of v1, p1, Ljava/io/FileNotFoundException;

    if-eqz v1, :cond_77

    const/16 v1, 0x7d5

    goto :goto_79

    :cond_77
    const/16 v1, 0x7d0

    :goto_79
    invoke-direct {v0, p1, v1}, Lc7/j;-><init>(Ljava/lang/Exception;I)V

    throw v0

    :goto_7d
    throw p1
.end method

.method public final read([BII)I
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc7/b$a;
        }
    .end annotation

    if-nez p3, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_4
    iget-wide v0, p0, Lc7/b;->h:J

    const-wide/16 v2, 0x0

    const/4 v4, -0x1

    cmp-long v5, v0, v2

    if-nez v5, :cond_e

    goto :goto_25

    :cond_e
    const-wide/16 v2, -0x1

    cmp-long v5, v0, v2

    if-nez v5, :cond_15

    goto :goto_1b

    :cond_15
    int-to-long v5, p3

    :try_start_16
    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p3, v0

    :goto_1b
    iget-object v0, p0, Lc7/b;->g:Ljava/io/InputStream;

    sget v1, Ld7/j0;->a:I

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_23} :catch_34

    if-ne p1, v4, :cond_26

    :goto_25
    return v4

    :cond_26
    iget-wide p2, p0, Lc7/b;->h:J

    cmp-long v0, p2, v2

    if-eqz v0, :cond_30

    int-to-long v0, p1

    sub-long/2addr p2, v0

    iput-wide p2, p0, Lc7/b;->h:J

    :cond_30
    invoke-virtual {p0, p1}, Lc7/e;->q(I)V

    return p1

    :catch_34
    move-exception p1

    new-instance p2, Lc7/b$a;

    const/16 p3, 0x7d0

    invoke-direct {p2, p1, p3}, Lc7/j;-><init>(Ljava/lang/Exception;I)V

    throw p2
.end method

###### Class c7.b.a (c7.b$a)
.class public final Lc7/b$a;
.super Lc7/j;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation
