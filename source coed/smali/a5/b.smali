###### Class a5.b (a5.b)
.class public final La5/b;
.super Ljava/lang/Object;

# interfaces
.implements La5/r;


# instance fields
.field public final a:Landroid/content/res/AssetManager;

.field public final b:La5/j;

.field public c:Ljava/lang/String;

.field public d:Ljava/io/InputStream;

.field public e:J

.field public f:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;La5/j;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    iput-object p1, p0, La5/b;->a:Landroid/content/res/AssetManager;

    iput-object p2, p0, La5/b;->b:La5/j;

    return-void
.end method


# virtual methods
.method public final a(La5/g;)J
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            La5/b$a;
        }
    .end annotation

    :try_start_0
    iget-object v0, p1, La5/g;->a:Landroid/net/Uri;

    iget-wide v1, p1, La5/g;->c:J

    iget-object v3, p1, La5/g;->a:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, La5/b;->c:Ljava/lang/String;

    invoke-virtual {v3}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v4, "/android_asset/"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_22

    const/16 v4, 0xf

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_2e

    :catch_20
    move-exception p1

    goto :goto_73

    :cond_22
    const-string v4, "/"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2e

    invoke-virtual {v0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :cond_2e
    :goto_2e
    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, La5/b;->c:Ljava/lang/String;

    iget-object v3, p0, La5/b;->a:Landroid/content/res/AssetManager;

    invoke-virtual {v3, v0, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;I)Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, La5/b;->d:Ljava/io/InputStream;

    invoke-virtual {v0, v1, v2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-ltz v0, :cond_6d

    iget-wide v0, p1, La5/g;->d:J

    const-wide/16 v2, -0x1

    cmp-long p1, v0, v2

    if-eqz p1, :cond_4f

    iput-wide v0, p0, La5/b;->e:J

    goto :goto_61

    :cond_4f
    iget-object p1, p0, La5/b;->d:Ljava/io/InputStream;

    invoke-virtual {p1}, Ljava/io/InputStream;->available()I

    move-result p1

    int-to-long v0, p1

    iput-wide v0, p0, La5/b;->e:J

    const-wide/32 v6, 0x7fffffff

    cmp-long p1, v0, v6

    if-nez p1, :cond_61

    iput-wide v2, p0, La5/b;->e:J
    :try_end_61
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_61} :catch_20

    :cond_61
    :goto_61
    iput-boolean v5, p0, La5/b;->f:Z

    iget-object p1, p0, La5/b;->b:La5/j;

    if-eqz p1, :cond_6a

    invoke-virtual {p1}, La5/j;->d()V

    :cond_6a
    iget-wide v0, p0, La5/b;->e:J

    return-wide v0

    :cond_6d
    :try_start_6d
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
    :try_end_73
    .catch Ljava/io/IOException; {:try_start_6d .. :try_end_73} :catch_20

    :goto_73
    new-instance v0, La5/b$a;

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public final close()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            La5/b$a;
        }
    .end annotation

    iget-object v0, p0, La5/b;->b:La5/j;

    const/4 v1, 0x0

    iput-object v1, p0, La5/b;->c:Ljava/lang/String;

    iget-object v2, p0, La5/b;->d:Ljava/io/InputStream;

    if-eqz v2, :cond_32

    const/4 v3, 0x0

    :try_start_a
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_d} :catch_1d
    .catchall {:try_start_a .. :try_end_d} :catchall_1b

    iput-object v1, p0, La5/b;->d:Ljava/io/InputStream;

    iget-boolean v1, p0, La5/b;->f:Z

    if-eqz v1, :cond_32

    iput-boolean v3, p0, La5/b;->f:Z

    if-eqz v0, :cond_32

    invoke-virtual {v0}, La5/j;->c()V

    return-void

    :catchall_1b
    move-exception v2

    goto :goto_24

    :catch_1d
    move-exception v2

    :try_start_1e
    new-instance v4, La5/b$a;

    invoke-direct {v4, v2}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v4
    :try_end_24
    .catchall {:try_start_1e .. :try_end_24} :catchall_1b

    :goto_24
    iput-object v1, p0, La5/b;->d:Ljava/io/InputStream;

    iget-boolean v1, p0, La5/b;->f:Z

    if-eqz v1, :cond_31

    iput-boolean v3, p0, La5/b;->f:Z

    if-eqz v0, :cond_31

    invoke-virtual {v0}, La5/j;->c()V

    :cond_31
    throw v2

    :cond_32
    return-void
.end method

.method public final getUri()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, La5/b;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final read([BII)I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            La5/b$a;
        }
    .end annotation

    iget-wide v0, p0, La5/b;->e:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_a

    const/4 p1, -0x1

    return p1

    :cond_a
    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_11

    goto :goto_17

    :cond_11
    int-to-long v4, p3

    :try_start_12
    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p3, v0

    :goto_17
    iget-object v0, p0, La5/b;->d:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_1d} :catch_31

    if-lez p1, :cond_30

    iget-wide p2, p0, La5/b;->e:J

    cmp-long v0, p2, v2

    if-eqz v0, :cond_29

    int-to-long v0, p1

    sub-long/2addr p2, v0

    iput-wide p2, p0, La5/b;->e:J

    :cond_29
    iget-object p2, p0, La5/b;->b:La5/j;

    if-eqz p2, :cond_30

    invoke-virtual {p2, p1}, La5/j;->b(I)V

    :cond_30
    return p1

    :catch_31
    move-exception p1

    new-instance p2, La5/b$a;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

###### Class a5.b.a (a5.b$a)
.class public final La5/b$a;
.super Ljava/io/IOException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation
