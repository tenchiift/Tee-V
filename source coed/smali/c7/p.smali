###### Class c7.p (c7.p)
.class public final Lc7/p;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/i;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/util/ArrayList;

.field public final c:Lc7/i;

.field public d:Lc7/t;

.field public e:Lc7/b;

.field public f:Lc7/f;

.field public g:Lc7/i;

.field public h:Lc7/d0;

.field public i:Lc7/h;

.field public j:Lc7/a0;

.field public k:Lc7/i;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lc7/i;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lc7/p;->a:Landroid/content/Context;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p2, p0, Lc7/p;->c:Lc7/i;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lc7/p;->b:Ljava/util/ArrayList;

    return-void
.end method

.method public static q(Lc7/i;Lc7/c0;)V
    .registers 2

    if-eqz p0, :cond_5

    invoke-interface {p0, p1}, Lc7/i;->h(Lc7/c0;)V

    :cond_5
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

    iget-object v0, p0, Lc7/p;->k:Lc7/i;

    if-nez v0, :cond_7

    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    return-object v0

    :cond_7
    invoke-interface {v0}, Lc7/i;->c()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public final close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lc7/p;->k:Lc7/i;

    if-eqz v0, :cond_f

    const/4 v1, 0x0

    :try_start_5
    invoke-interface {v0}, Lc7/i;->close()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_b

    iput-object v1, p0, Lc7/p;->k:Lc7/i;

    return-void

    :catchall_b
    move-exception v0

    iput-object v1, p0, Lc7/p;->k:Lc7/i;

    throw v0

    :cond_f
    return-void
.end method

.method public final g(Lc7/i;)V
    .registers 5

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lc7/p;->b:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_15

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc7/c0;

    invoke-interface {p1, v1}, Lc7/i;->h(Lc7/c0;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_15
    return-void
.end method

.method public final getUri()Landroid/net/Uri;
    .registers 2

    iget-object v0, p0, Lc7/p;->k:Lc7/i;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-interface {v0}, Lc7/i;->getUri()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public final h(Lc7/c0;)V
    .registers 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lc7/p;->c:Lc7/i;

    invoke-interface {v0, p1}, Lc7/i;->h(Lc7/c0;)V

    iget-object v0, p0, Lc7/p;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lc7/p;->d:Lc7/t;

    invoke-static {v0, p1}, Lc7/p;->q(Lc7/i;Lc7/c0;)V

    iget-object v0, p0, Lc7/p;->e:Lc7/b;

    invoke-static {v0, p1}, Lc7/p;->q(Lc7/i;Lc7/c0;)V

    iget-object v0, p0, Lc7/p;->f:Lc7/f;

    invoke-static {v0, p1}, Lc7/p;->q(Lc7/i;Lc7/c0;)V

    iget-object v0, p0, Lc7/p;->g:Lc7/i;

    invoke-static {v0, p1}, Lc7/p;->q(Lc7/i;Lc7/c0;)V

    iget-object v0, p0, Lc7/p;->h:Lc7/d0;

    invoke-static {v0, p1}, Lc7/p;->q(Lc7/i;Lc7/c0;)V

    iget-object v0, p0, Lc7/p;->i:Lc7/h;

    invoke-static {v0, p1}, Lc7/p;->q(Lc7/i;Lc7/c0;)V

    iget-object v0, p0, Lc7/p;->j:Lc7/a0;

    invoke-static {v0, p1}, Lc7/p;->q(Lc7/i;Lc7/c0;)V

    return-void
.end method

.method public final m(Lc7/l;)J
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lc7/p;->k:Lc7/i;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    invoke-static {v0}, Ld7/a;->d(Z)V

    iget-object v0, p1, Lc7/l;->a:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    sget v3, Ld7/j0;->a:I

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    iget-object v5, p0, Lc7/p;->a:Landroid/content/Context;

    if-nez v4, :cond_102

    const-string v4, "file"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_29

    goto/16 :goto_102

    :cond_29
    const-string v0, "asset"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_45

    iget-object v0, p0, Lc7/p;->e:Lc7/b;

    if-nez v0, :cond_3f

    new-instance v0, Lc7/b;

    invoke-direct {v0, v5}, Lc7/b;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lc7/p;->e:Lc7/b;

    invoke-virtual {p0, v0}, Lc7/p;->g(Lc7/i;)V

    :cond_3f
    iget-object v0, p0, Lc7/p;->e:Lc7/b;

    iput-object v0, p0, Lc7/p;->k:Lc7/i;

    goto/16 :goto_135

    :cond_45
    const-string v0, "content"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_61

    iget-object v0, p0, Lc7/p;->f:Lc7/f;

    if-nez v0, :cond_5b

    new-instance v0, Lc7/f;

    invoke-direct {v0, v5}, Lc7/f;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lc7/p;->f:Lc7/f;

    invoke-virtual {p0, v0}, Lc7/p;->g(Lc7/i;)V

    :cond_5b
    iget-object v0, p0, Lc7/p;->f:Lc7/f;

    iput-object v0, p0, Lc7/p;->k:Lc7/i;

    goto/16 :goto_135

    :cond_61
    const-string v0, "rtmp"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iget-object v3, p0, Lc7/p;->c:Lc7/i;

    if-eqz v0, :cond_a0

    iget-object v0, p0, Lc7/p;->g:Lc7/i;

    if-nez v0, :cond_9a

    :try_start_6f
    const-class v0, Lk5/a;

    sget v1, Lk5/a;->g:I

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc7/i;

    iput-object v0, p0, Lc7/p;->g:Lc7/i;

    invoke-virtual {p0, v0}, Lc7/p;->g(Lc7/i;)V
    :try_end_83
    .catch Ljava/lang/ClassNotFoundException; {:try_start_6f .. :try_end_83} :catch_8d
    .catch Ljava/lang/Exception; {:try_start_6f .. :try_end_83} :catch_84

    goto :goto_94

    :catch_84
    move-exception p1

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Error instantiating RTMP extension"

    invoke-direct {v0, v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_8d
    const-string v0, "DefaultDataSource"

    const-string v1, "Attempting to play RTMP stream without depending on the RTMP extension"

    invoke-static {v0, v1}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :goto_94
    iget-object v0, p0, Lc7/p;->g:Lc7/i;

    if-nez v0, :cond_9a

    iput-object v3, p0, Lc7/p;->g:Lc7/i;

    :cond_9a
    iget-object v0, p0, Lc7/p;->g:Lc7/i;

    iput-object v0, p0, Lc7/p;->k:Lc7/i;

    goto/16 :goto_135

    :cond_a0
    const-string v0, "udp"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c0

    iget-object v0, p0, Lc7/p;->h:Lc7/d0;

    if-nez v0, :cond_ba

    new-instance v0, Lc7/d0;

    const/16 v1, 0x7d0

    const/16 v2, 0x1f40

    invoke-direct {v0, v1, v2}, Lc7/d0;-><init>(II)V

    iput-object v0, p0, Lc7/p;->h:Lc7/d0;

    invoke-virtual {p0, v0}, Lc7/p;->g(Lc7/i;)V

    :cond_ba
    iget-object v0, p0, Lc7/p;->h:Lc7/d0;

    iput-object v0, p0, Lc7/p;->k:Lc7/i;

    goto/16 :goto_135

    :cond_c0
    const-string v0, "data"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_db

    iget-object v0, p0, Lc7/p;->i:Lc7/h;

    if-nez v0, :cond_d6

    new-instance v0, Lc7/h;

    invoke-direct {v0, v1}, Lc7/e;-><init>(Z)V

    iput-object v0, p0, Lc7/p;->i:Lc7/h;

    invoke-virtual {p0, v0}, Lc7/p;->g(Lc7/i;)V

    :cond_d6
    iget-object v0, p0, Lc7/p;->i:Lc7/h;

    iput-object v0, p0, Lc7/p;->k:Lc7/i;

    goto :goto_135

    :cond_db
    const-string v0, "rawresource"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ef

    const-string v0, "android.resource"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ec

    goto :goto_ef

    :cond_ec
    iput-object v3, p0, Lc7/p;->k:Lc7/i;

    goto :goto_135

    :cond_ef
    :goto_ef
    iget-object v0, p0, Lc7/p;->j:Lc7/a0;

    if-nez v0, :cond_fd

    new-instance v0, Lc7/a0;

    invoke-direct {v0, v5}, Lc7/a0;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lc7/p;->j:Lc7/a0;

    invoke-virtual {p0, v0}, Lc7/p;->g(Lc7/i;)V

    :cond_fd
    iget-object v0, p0, Lc7/p;->j:Lc7/a0;

    iput-object v0, p0, Lc7/p;->k:Lc7/i;

    goto :goto_135

    :cond_102
    :goto_102
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_123

    const-string v2, "/android_asset/"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_123

    iget-object v0, p0, Lc7/p;->e:Lc7/b;

    if-nez v0, :cond_11e

    new-instance v0, Lc7/b;

    invoke-direct {v0, v5}, Lc7/b;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lc7/p;->e:Lc7/b;

    invoke-virtual {p0, v0}, Lc7/p;->g(Lc7/i;)V

    :cond_11e
    iget-object v0, p0, Lc7/p;->e:Lc7/b;

    iput-object v0, p0, Lc7/p;->k:Lc7/i;

    goto :goto_135

    :cond_123
    iget-object v0, p0, Lc7/p;->d:Lc7/t;

    if-nez v0, :cond_131

    new-instance v0, Lc7/t;

    invoke-direct {v0, v1}, Lc7/e;-><init>(Z)V

    iput-object v0, p0, Lc7/p;->d:Lc7/t;

    invoke-virtual {p0, v0}, Lc7/p;->g(Lc7/i;)V

    :cond_131
    iget-object v0, p0, Lc7/p;->d:Lc7/t;

    iput-object v0, p0, Lc7/p;->k:Lc7/i;

    :goto_135
    iget-object v0, p0, Lc7/p;->k:Lc7/i;

    invoke-interface {v0, p1}, Lc7/i;->m(Lc7/l;)J

    move-result-wide v0

    return-wide v0
.end method

.method public final read([BII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lc7/p;->k:Lc7/i;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0, p1, p2, p3}, Lc7/g;->read([BII)I

    move-result p1

    return p1
.end method
