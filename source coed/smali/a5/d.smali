###### Class a5.d (a5.d)
.class public final La5/d;
.super Ljava/lang/Object;

# interfaces
.implements La5/r;


# instance fields
.field public final a:Landroid/content/ContentResolver;

.field public final b:La5/j;

.field public c:Landroid/content/res/AssetFileDescriptor;

.field public d:Ljava/io/FileInputStream;

.field public e:Ljava/lang/String;

.field public f:J

.field public g:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;La5/j;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, La5/d;->a:Landroid/content/ContentResolver;

    iput-object p2, p0, La5/d;->b:La5/j;

    return-void
.end method


# virtual methods
.method public final a(La5/g;)J
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            La5/d$a;
        }
    .end annotation

    :try_start_0
    iget-object v0, p1, La5/g;->a:Landroid/net/Uri;

    iget-wide v1, p1, La5/g;->c:J

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, La5/d;->e:Ljava/lang/String;

    iget-object v0, p0, La5/d;->a:Landroid/content/ContentResolver;

    iget-object v3, p1, La5/g;->a:Landroid/net/Uri;

    const-string v4, "r"

    invoke-virtual {v0, v3, v4}, Landroid/content/ContentResolver;->openAssetFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v0

    iput-object v0, p0, La5/d;->c:Landroid/content/res/AssetFileDescriptor;

    new-instance v0, Ljava/io/FileInputStream;

    iget-object v3, p0, La5/d;->c:Landroid/content/res/AssetFileDescriptor;

    invoke-virtual {v3}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    iput-object v0, p0, La5/d;->d:Ljava/io/FileInputStream;

    invoke-virtual {v0, v1, v2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-ltz v0, :cond_56

    iget-wide v0, p1, La5/g;->d:J

    const-wide/16 v2, -0x1

    cmp-long p1, v0, v2

    if-eqz p1, :cond_38

    iput-wide v0, p0, La5/d;->f:J

    goto :goto_49

    :catch_36
    move-exception p1

    goto :goto_5c

    :cond_38
    iget-object p1, p0, La5/d;->d:Ljava/io/FileInputStream;

    invoke-virtual {p1}, Ljava/io/InputStream;->available()I

    move-result p1

    int-to-long v0, p1

    iput-wide v0, p0, La5/d;->f:J

    const-wide/16 v4, 0x0

    cmp-long p1, v0, v4

    if-nez p1, :cond_49

    iput-wide v2, p0, La5/d;->f:J
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_49} :catch_36

    :cond_49
    :goto_49
    const/4 p1, 0x1

    iput-boolean p1, p0, La5/d;->g:Z

    iget-object p1, p0, La5/d;->b:La5/j;

    if-eqz p1, :cond_53

    invoke-virtual {p1}, La5/j;->d()V

    :cond_53
    iget-wide v0, p0, La5/d;->f:J

    return-wide v0

    :cond_56
    :try_start_56
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
    :try_end_5c
    .catch Ljava/io/IOException; {:try_start_56 .. :try_end_5c} :catch_36

    :goto_5c
    new-instance v0, La5/d$a;

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public final close()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            La5/d$a;
        }
    .end annotation

    iget-object v0, p0, La5/d;->b:La5/j;

    const/4 v1, 0x0

    iput-object v1, p0, La5/d;->e:Ljava/lang/String;

    const/4 v2, 0x0

    :try_start_6
    iget-object v3, p0, La5/d;->d:Ljava/io/FileInputStream;

    if-eqz v3, :cond_12

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_d} :catch_10
    .catchall {:try_start_6 .. :try_end_d} :catchall_e

    goto :goto_12

    :catchall_e
    move-exception v3

    goto :goto_48

    :catch_10
    move-exception v3

    goto :goto_42

    :cond_12
    :goto_12
    iput-object v1, p0, La5/d;->d:Ljava/io/FileInputStream;

    :try_start_14
    iget-object v3, p0, La5/d;->c:Landroid/content/res/AssetFileDescriptor;

    if-eqz v3, :cond_20

    invoke-virtual {v3}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1b} :catch_1e
    .catchall {:try_start_14 .. :try_end_1b} :catchall_1c

    goto :goto_20

    :catchall_1c
    move-exception v3

    goto :goto_34

    :catch_1e
    move-exception v3

    goto :goto_2e

    :cond_20
    :goto_20
    iput-object v1, p0, La5/d;->c:Landroid/content/res/AssetFileDescriptor;

    iget-boolean v1, p0, La5/d;->g:Z

    if-eqz v1, :cond_2d

    iput-boolean v2, p0, La5/d;->g:Z

    if-eqz v0, :cond_2d

    invoke-virtual {v0}, La5/j;->c()V

    :cond_2d
    return-void

    :goto_2e
    :try_start_2e
    new-instance v4, La5/d$a;

    invoke-direct {v4, v3}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v4
    :try_end_34
    .catchall {:try_start_2e .. :try_end_34} :catchall_1c

    :goto_34
    iput-object v1, p0, La5/d;->c:Landroid/content/res/AssetFileDescriptor;

    iget-boolean v1, p0, La5/d;->g:Z

    if-eqz v1, :cond_41

    iput-boolean v2, p0, La5/d;->g:Z

    if-eqz v0, :cond_41

    invoke-virtual {v0}, La5/j;->c()V

    :cond_41
    throw v3

    :goto_42
    :try_start_42
    new-instance v4, La5/d$a;

    invoke-direct {v4, v3}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v4
    :try_end_48
    .catchall {:try_start_42 .. :try_end_48} :catchall_e

    :goto_48
    iput-object v1, p0, La5/d;->d:Ljava/io/FileInputStream;

    :try_start_4a
    iget-object v4, p0, La5/d;->c:Landroid/content/res/AssetFileDescriptor;

    if-eqz v4, :cond_56

    invoke-virtual {v4}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_51
    .catch Ljava/io/IOException; {:try_start_4a .. :try_end_51} :catch_54
    .catchall {:try_start_4a .. :try_end_51} :catchall_52

    goto :goto_56

    :catchall_52
    move-exception v3

    goto :goto_6a

    :catch_54
    move-exception v3

    goto :goto_64

    :cond_56
    :goto_56
    iput-object v1, p0, La5/d;->c:Landroid/content/res/AssetFileDescriptor;

    iget-boolean v1, p0, La5/d;->g:Z

    if-eqz v1, :cond_63

    iput-boolean v2, p0, La5/d;->g:Z

    if-eqz v0, :cond_63

    invoke-virtual {v0}, La5/j;->c()V

    :cond_63
    throw v3

    :goto_64
    :try_start_64
    new-instance v4, La5/d$a;

    invoke-direct {v4, v3}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v4
    :try_end_6a
    .catchall {:try_start_64 .. :try_end_6a} :catchall_52

    :goto_6a
    iput-object v1, p0, La5/d;->c:Landroid/content/res/AssetFileDescriptor;

    iget-boolean v1, p0, La5/d;->g:Z

    if-eqz v1, :cond_77

    iput-boolean v2, p0, La5/d;->g:Z

    if-eqz v0, :cond_77

    invoke-virtual {v0}, La5/j;->c()V

    :cond_77
    throw v3
.end method

.method public final getUri()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, La5/d;->e:Ljava/lang/String;

    return-object v0
.end method

.method public final read([BII)I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            La5/d$a;
        }
    .end annotation

    iget-wide v0, p0, La5/d;->f:J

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
    iget-object v0, p0, La5/d;->d:Ljava/io/FileInputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_1d} :catch_31

    if-lez p1, :cond_30

    iget-wide p2, p0, La5/d;->f:J

    cmp-long v0, p2, v2

    if-eqz v0, :cond_29

    int-to-long v0, p1

    sub-long/2addr p2, v0

    iput-wide p2, p0, La5/d;->f:J

    :cond_29
    iget-object p2, p0, La5/d;->b:La5/j;

    if-eqz p2, :cond_30

    invoke-virtual {p2, p1}, La5/j;->b(I)V

    :cond_30
    return p1

    :catch_31
    move-exception p1

    new-instance p2, La5/d$a;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

###### Class a5.d.a (a5.d$a)
.class public final La5/d$a;
.super Ljava/io/IOException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation
