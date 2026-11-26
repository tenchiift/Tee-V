###### Class vd.r (vd.r)
.class public final Lvd/r;
.super Ljava/lang/Object;

# interfaces
.implements Lvd/i0;


# instance fields
.field public final a:Ljava/io/InputStream;

.field public final b:Lvd/j0;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;Lvd/j0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvd/r;->a:Ljava/io/InputStream;

    iput-object p2, p0, Lvd/r;->b:Lvd/j0;

    return-void
.end method


# virtual methods
.method public final close()V
    .registers 2

    iget-object v0, p0, Lvd/r;->a:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public final read(Lvd/e;J)J
    .registers 8

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-nez v2, :cond_7

    return-wide v0

    :cond_7
    if-ltz v2, :cond_6f

    const/4 v0, 0x1

    :try_start_a
    iget-object v1, p0, Lvd/r;->b:Lvd/j0;

    invoke-virtual {v1}, Lvd/j0;->throwIfReached()V

    invoke-virtual {p1, v0}, Lvd/e;->p(I)Lvd/d0;

    move-result-object v1

    iget v2, v1, Lvd/d0;->c:I

    rsub-int v2, v2, 0x2000

    int-to-long v2, v2

    invoke-static {p2, p3, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    long-to-int p3, p2

    iget-object p2, p0, Lvd/r;->a:Ljava/io/InputStream;

    iget-object v2, v1, Lvd/d0;->a:[B

    iget v3, v1, Lvd/d0;->c:I

    invoke-virtual {p2, v2, v3, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p2

    const/4 p3, -0x1

    if-ne p2, p3, :cond_3f

    iget p2, v1, Lvd/d0;->b:I

    iget p3, v1, Lvd/d0;->c:I

    if-ne p2, p3, :cond_3c

    invoke-virtual {v1}, Lvd/d0;->a()Lvd/d0;

    move-result-object p2

    iput-object p2, p1, Lvd/e;->a:Lvd/d0;

    invoke-static {v1}, Lvd/e0;->a(Lvd/d0;)V

    goto :goto_3c

    :catch_3a
    move-exception p1

    goto :goto_4b

    :cond_3c
    :goto_3c
    const-wide/16 p1, -0x1

    return-wide p1

    :cond_3f
    iget p3, v1, Lvd/d0;->c:I

    add-int/2addr p3, p2

    iput p3, v1, Lvd/d0;->c:I

    iget-wide v1, p1, Lvd/e;->b:J

    int-to-long p2, p2

    add-long/2addr v1, p2

    iput-wide v1, p1, Lvd/e;->b:J
    :try_end_4a
    .catch Ljava/lang/AssertionError; {:try_start_a .. :try_end_4a} :catch_3a

    return-wide p2

    :goto_4b
    sget-object p2, Lvd/w;->a:Ljava/util/logging/Logger;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    const/4 p3, 0x0

    if-eqz p2, :cond_65

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_61

    const-string v1, "getsockname failed"

    invoke-static {p2, v1, p3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p2

    goto :goto_62

    :cond_61
    const/4 p2, 0x0

    :goto_62
    if-eqz p2, :cond_65

    goto :goto_66

    :cond_65
    const/4 v0, 0x0

    :goto_66
    if-eqz v0, :cond_6e

    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_6e
    throw p1

    :cond_6f
    const-string p1, "byteCount < 0: "

    invoke-static {p2, p3, p1}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final timeout()Lvd/j0;
    .registers 2

    iget-object v0, p0, Lvd/r;->b:Lvd/j0;

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "source("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lvd/r;->a:Ljava/io/InputStream;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
