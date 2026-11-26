###### Class a5.m (a5.m)
.class public final La5/m;
.super Ljava/lang/Object;

# interfaces
.implements La5/r;


# instance fields
.field public final a:La5/j;

.field public b:Ljava/io/RandomAccessFile;

.field public c:Ljava/lang/String;

.field public d:J

.field public e:Z


# direct methods
.method public constructor <init>(La5/j;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La5/m;->a:La5/j;

    return-void
.end method


# virtual methods
.method public final a(La5/g;)J
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            La5/m$a;
        }
    .end annotation

    :try_start_0
    iget-object v0, p1, La5/g;->a:Landroid/net/Uri;

    iget-wide v1, p1, La5/g;->c:J

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, La5/m;->c:Ljava/lang/String;

    new-instance v0, Ljava/io/RandomAccessFile;

    iget-object v3, p1, La5/g;->a:Landroid/net/Uri;

    invoke-virtual {v3}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "r"

    invoke-direct {v0, v3, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, La5/m;->b:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    iget-wide v3, p1, La5/g;->d:J

    const-wide/16 v5, -0x1

    cmp-long p1, v3, v5

    if-nez p1, :cond_2e

    iget-object p1, p0, La5/m;->b:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v3

    sub-long/2addr v3, v1

    goto :goto_2e

    :catch_2c
    move-exception p1

    goto :goto_49

    :cond_2e
    :goto_2e
    iput-wide v3, p0, La5/m;->d:J
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_30} :catch_2c

    const-wide/16 v0, 0x0

    cmp-long p1, v3, v0

    if-ltz p1, :cond_43

    const/4 p1, 0x1

    iput-boolean p1, p0, La5/m;->e:Z

    iget-object p1, p0, La5/m;->a:La5/j;

    if-eqz p1, :cond_40

    invoke-virtual {p1}, La5/j;->d()V

    :cond_40
    iget-wide v0, p0, La5/m;->d:J

    return-wide v0

    :cond_43
    :try_start_43
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_43 .. :try_end_49} :catch_2c

    :goto_49
    new-instance v0, La5/m$a;

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public final close()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            La5/m$a;
        }
    .end annotation

    iget-object v0, p0, La5/m;->a:La5/j;

    const/4 v1, 0x0

    iput-object v1, p0, La5/m;->c:Ljava/lang/String;

    iget-object v2, p0, La5/m;->b:Ljava/io/RandomAccessFile;

    if-eqz v2, :cond_32

    const/4 v3, 0x0

    :try_start_a
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_d} :catch_1d
    .catchall {:try_start_a .. :try_end_d} :catchall_1b

    iput-object v1, p0, La5/m;->b:Ljava/io/RandomAccessFile;

    iget-boolean v1, p0, La5/m;->e:Z

    if-eqz v1, :cond_32

    iput-boolean v3, p0, La5/m;->e:Z

    if-eqz v0, :cond_32

    invoke-virtual {v0}, La5/j;->c()V

    return-void

    :catchall_1b
    move-exception v2

    goto :goto_24

    :catch_1d
    move-exception v2

    :try_start_1e
    new-instance v4, La5/m$a;

    invoke-direct {v4, v2}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v4
    :try_end_24
    .catchall {:try_start_1e .. :try_end_24} :catchall_1b

    :goto_24
    iput-object v1, p0, La5/m;->b:Ljava/io/RandomAccessFile;

    iget-boolean v1, p0, La5/m;->e:Z

    if-eqz v1, :cond_31

    iput-boolean v3, p0, La5/m;->e:Z

    if-eqz v0, :cond_31

    invoke-virtual {v0}, La5/j;->c()V

    :cond_31
    throw v2

    :cond_32
    return-void
.end method

.method public final getUri()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, La5/m;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final read([BII)I
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            La5/m$a;
        }
    .end annotation

    iget-wide v0, p0, La5/m;->d:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_a

    const/4 p1, -0x1

    return p1

    :cond_a
    :try_start_a
    iget-object v2, p0, La5/m;->b:Ljava/io/RandomAccessFile;

    int-to-long v3, p3

    invoke-static {v0, v1, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p3, v0

    invoke-virtual {v2, p1, p2, p3}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result p1
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_16} :catch_26

    if-lez p1, :cond_25

    iget-wide p2, p0, La5/m;->d:J

    int-to-long v0, p1

    sub-long/2addr p2, v0

    iput-wide p2, p0, La5/m;->d:J

    iget-object p2, p0, La5/m;->a:La5/j;

    if-eqz p2, :cond_25

    invoke-virtual {p2, p1}, La5/j;->b(I)V

    :cond_25
    return p1

    :catch_26
    move-exception p1

    new-instance p2, La5/m$a;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

###### Class a5.m.a (a5.m$a)
.class public final La5/m$a;
.super Ljava/io/IOException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation
