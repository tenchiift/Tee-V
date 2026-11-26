###### Class ff.d (ff.d)
.class public final Lff/d;
.super Ljava/lang/Object;

# interfaces
.implements Lff/i;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lff/g;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Ljava/lang/String;

.field public final d:J


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/List;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lff/g;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lff/d;->a:Ljava/lang/String;

    iput-object p2, p0, Lff/d;->b:Ljava/util/List;

    const-string v0, "multipart/form-data; boundary="

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lff/d;->c:Ljava/lang/String;

    check-cast p2, Ljava/lang/Iterable;

    instance-of p1, p2, Ljava/util/Collection;

    const-wide/16 v0, -0x1

    const-wide/16 v2, 0x0

    if-eqz p1, :cond_23

    move-object p1, p2

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_23

    goto :goto_3e

    :cond_23
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_27
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lff/g;

    iget-object p2, p2, Lff/g;->a:Lff/i;

    invoke-interface {p2}, Lff/i;->getContentLength()J

    move-result-wide v4

    cmp-long p2, v4, v2

    if-gez p2, :cond_27

    goto :goto_95

    :cond_3e
    :goto_3e
    iget-object p1, p0, Lff/d;->b:Ljava/util/List;

    check-cast p1, Ljava/lang/Iterable;

    sget-object p2, Lff/f;->b:[B

    array-length p2, p2

    int-to-long v4, p2

    iget-object p2, p0, Lff/d;->a:Ljava/lang/String;

    invoke-static {p2}, Lff/f;->b(Ljava/lang/String;)I

    move-result p2

    int-to-long v6, p2

    add-long/2addr v4, v6

    sget-object p2, Lff/f;->a:[B

    array-length p2, p2

    int-to-long v6, p2

    add-long/2addr v4, v6

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_57
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_94

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lff/g;

    sget-object v6, Lff/f;->b:[B

    array-length v6, v6

    int-to-long v6, v6

    add-long/2addr v4, v6

    iget-object v6, p0, Lff/d;->a:Ljava/lang/String;

    invoke-static {v6}, Lff/f;->b(Ljava/lang/String;)I

    move-result v6

    int-to-long v6, v6

    add-long/2addr v4, v6

    sget-object v6, Lff/f;->a:[B

    array-length v7, v6

    int-to-long v7, v7

    add-long/2addr v4, v7

    iget-object v7, p2, Lff/g;->a:Lff/i;

    invoke-interface {v7}, Lff/i;->getContentLength()J

    move-result-wide v8

    cmp-long v10, v8, v2

    if-gez v10, :cond_81

    move-wide v10, v0

    goto :goto_92

    :cond_81
    iget-object p2, p2, Lff/g;->b:Ljava/lang/String;

    invoke-static {p2}, Lff/f;->b(Ljava/lang/String;)I

    move-result p2

    array-length v8, v6

    add-int/2addr p2, v8

    int-to-long v8, p2

    invoke-interface {v7}, Lff/i;->getContentLength()J

    move-result-wide v10

    add-long/2addr v10, v8

    array-length p2, v6

    int-to-long v6, p2

    add-long/2addr v10, v6

    :goto_92
    add-long/2addr v4, v10

    goto :goto_57

    :cond_94
    move-wide v0, v4

    :goto_95
    iput-wide v0, p0, Lff/d;->d:J

    return-void
.end method


# virtual methods
.method public final getContentLength()J
    .registers 3

    iget-wide v0, p0, Lff/d;->d:J

    return-wide v0
.end method

.method public final getContentType()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lff/d;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final writeTo(Ljava/io/OutputStream;)V
    .registers 6

    iget-object v0, p0, Lff/d;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    iget-object v2, p0, Lff/d;->a:Ljava/lang/String;

    if-eqz v1, :cond_32

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lff/g;

    sget-object v3, Lff/f;->b:[B

    invoke-virtual {p1, v3}, Ljava/io/OutputStream;->write([B)V

    invoke-static {p1, v2}, Lff/f;->c(Ljava/io/OutputStream;Ljava/lang/String;)V

    sget-object v2, Lff/f;->a:[B

    invoke-virtual {p1, v2}, Ljava/io/OutputStream;->write([B)V

    iget-object v3, v1, Lff/g;->b:Ljava/lang/String;

    invoke-static {p1, v3}, Lff/f;->c(Ljava/io/OutputStream;Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/io/OutputStream;->write([B)V

    iget-object v1, v1, Lff/g;->a:Lff/i;

    invoke-interface {v1, p1}, Lff/i;->writeTo(Ljava/io/OutputStream;)V

    invoke-virtual {p1, v2}, Ljava/io/OutputStream;->write([B)V

    goto :goto_6

    :cond_32
    sget-object v0, Lff/f;->b:[B

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    invoke-static {p1, v2}, Lff/f;->c(Ljava/io/OutputStream;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method
