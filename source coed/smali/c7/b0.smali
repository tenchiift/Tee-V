###### Class c7.b0 (c7.b0)
.class public final Lc7/b0;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/i;


# instance fields
.field public final a:Lc7/i;

.field public b:J

.field public c:Landroid/net/Uri;

.field public d:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lc7/i;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lc7/b0;->a:Lc7/i;

    sget-object p1, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    iput-object p1, p0, Lc7/b0;->c:Landroid/net/Uri;

    sget-object p1, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    iput-object p1, p0, Lc7/b0;->d:Ljava/util/Map;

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

    iget-object v0, p0, Lc7/b0;->a:Lc7/i;

    invoke-interface {v0}, Lc7/i;->c()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public final close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lc7/b0;->a:Lc7/i;

    invoke-interface {v0}, Lc7/i;->close()V

    return-void
.end method

.method public final getUri()Landroid/net/Uri;
    .registers 2

    iget-object v0, p0, Lc7/b0;->a:Lc7/i;

    invoke-interface {v0}, Lc7/i;->getUri()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public final h(Lc7/c0;)V
    .registers 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lc7/b0;->a:Lc7/i;

    invoke-interface {v0, p1}, Lc7/i;->h(Lc7/c0;)V

    return-void
.end method

.method public final m(Lc7/l;)J
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p1, Lc7/l;->a:Landroid/net/Uri;

    iput-object v0, p0, Lc7/b0;->c:Landroid/net/Uri;

    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    iput-object v0, p0, Lc7/b0;->d:Ljava/util/Map;

    iget-object v0, p0, Lc7/b0;->a:Lc7/i;

    invoke-interface {v0, p1}, Lc7/i;->m(Lc7/l;)J

    move-result-wide v1

    invoke-interface {v0}, Lc7/i;->getUri()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lc7/b0;->c:Landroid/net/Uri;

    invoke-interface {v0}, Lc7/i;->c()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lc7/b0;->d:Ljava/util/Map;

    return-wide v1
.end method

.method public final read([BII)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lc7/b0;->a:Lc7/i;

    invoke-interface {v0, p1, p2, p3}, Lc7/g;->read([BII)I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_f

    iget-wide p2, p0, Lc7/b0;->b:J

    int-to-long v0, p1

    add-long/2addr p2, v0

    iput-wide p2, p0, Lc7/b0;->b:J

    :cond_f
    return p1
.end method
