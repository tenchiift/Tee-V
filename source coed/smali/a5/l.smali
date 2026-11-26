###### Class a5.l (a5.l)
.class public final La5/l;
.super Ljava/lang/Object;

# interfaces
.implements La5/r;


# instance fields
.field public final a:La5/k;

.field public final b:La5/m;

.field public final c:La5/b;

.field public final d:La5/d;

.field public e:La5/r;


# direct methods
.method public constructor <init>(Landroid/content/Context;La5/j;Ljava/lang/String;)V
    .registers 5

    new-instance v0, La5/k;

    invoke-direct {v0, p3, p2}, La5/k;-><init>(Ljava/lang/String;La5/j;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, La5/l;->a:La5/k;

    new-instance p3, La5/m;

    invoke-direct {p3, p2}, La5/m;-><init>(La5/j;)V

    iput-object p3, p0, La5/l;->b:La5/m;

    new-instance p3, La5/b;

    invoke-direct {p3, p1, p2}, La5/b;-><init>(Landroid/content/Context;La5/j;)V

    iput-object p3, p0, La5/l;->c:La5/b;

    new-instance p3, La5/d;

    invoke-direct {p3, p1, p2}, La5/d;-><init>(Landroid/content/Context;La5/j;)V

    iput-object p3, p0, La5/l;->d:La5/d;

    return-void
.end method


# virtual methods
.method public final a(La5/g;)J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, La5/l;->e:La5/r;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, La1/h;->f(Z)V

    iget-object v0, p1, La5/g;->a:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    sget v2, Lb5/r;->a:I

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    iget-object v4, p0, La5/l;->c:La5/b;

    if-nez v3, :cond_44

    const-string v3, "file"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_27

    goto :goto_44

    :cond_27
    const-string v0, "asset"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    iput-object v4, p0, La5/l;->e:La5/r;

    goto :goto_57

    :cond_32
    const-string v0, "content"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3f

    iget-object v0, p0, La5/l;->d:La5/d;

    iput-object v0, p0, La5/l;->e:La5/r;

    goto :goto_57

    :cond_3f
    iget-object v0, p0, La5/l;->a:La5/k;

    iput-object v0, p0, La5/l;->e:La5/r;

    goto :goto_57

    :cond_44
    :goto_44
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/android_asset/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_53

    iput-object v4, p0, La5/l;->e:La5/r;

    goto :goto_57

    :cond_53
    iget-object v0, p0, La5/l;->b:La5/m;

    iput-object v0, p0, La5/l;->e:La5/r;

    :goto_57
    iget-object v0, p0, La5/l;->e:La5/r;

    invoke-interface {v0, p1}, La5/e;->a(La5/g;)J

    move-result-wide v0

    return-wide v0
.end method

.method public final close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, La5/l;->e:La5/r;

    if-eqz v0, :cond_f

    const/4 v1, 0x0

    :try_start_5
    invoke-interface {v0}, La5/e;->close()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_b

    iput-object v1, p0, La5/l;->e:La5/r;

    return-void

    :catchall_b
    move-exception v0

    iput-object v1, p0, La5/l;->e:La5/r;

    throw v0

    :cond_f
    return-void
.end method

.method public final getUri()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, La5/l;->e:La5/r;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-interface {v0}, La5/r;->getUri()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final read([BII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, La5/l;->e:La5/r;

    invoke-interface {v0, p1, p2, p3}, La5/e;->read([BII)I

    move-result p1

    return p1
.end method
