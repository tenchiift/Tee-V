###### Class qe.j (qe.j)
.class public final Lqe/j;
.super Ljava/io/InputStream;


# instance fields
.field public a:Ljava/io/InputStream;

.field public final b:Lte/a;

.field public c:Ljava/io/IOException;

.field public final d:[B


# direct methods
.method public constructor <init>(Ljava/io/InputStream;I)V
    .registers 4

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lqe/j;->c:Ljava/io/IOException;

    const/4 v0, 0x1

    new-array v0, v0, [B

    iput-object v0, p0, Lqe/j;->d:[B

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lqe/j;->a:Ljava/io/InputStream;

    new-instance p1, Lte/a;

    invoke-direct {p1, p2}, Lte/a;-><init>(I)V

    iput-object p1, p0, Lqe/j;->b:Lte/a;

    return-void
.end method


# virtual methods
.method public final available()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/j;->a:Ljava/io/InputStream;

    if-eqz v0, :cond_e

    iget-object v1, p0, Lqe/j;->c:Ljava/io/IOException;

    if-nez v1, :cond_d

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    return v0

    :cond_d
    throw v1

    :cond_e
    new-instance v0, Lqe/b0;

    const-string v1, "Stream closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/j;->a:Ljava/io/InputStream;

    if-eqz v0, :cond_f

    const/4 v1, 0x0

    :try_start_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_b

    iput-object v1, p0, Lqe/j;->a:Ljava/io/InputStream;

    return-void

    :catchall_b
    move-exception v0

    iput-object v1, p0, Lqe/j;->a:Ljava/io/InputStream;

    throw v0

    :cond_f
    return-void
.end method

.method public final read()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    iget-object v1, p0, Lqe/j;->d:[B

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v0}, Lqe/j;->read([BII)I

    move-result v0

    const/4 v3, -0x1

    if-ne v0, v3, :cond_c

    return v3

    :cond_c
    aget-byte v0, v1, v2

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public final read([BII)I
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p3, :cond_4

    return v0

    :cond_4
    iget-object v1, p0, Lqe/j;->a:Ljava/io/InputStream;

    if-eqz v1, :cond_54

    iget-object v2, p0, Lqe/j;->c:Ljava/io/IOException;

    if-nez v2, :cond_53

    :try_start_c
    invoke-virtual {v1, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p3
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_10} :catch_4f

    const/4 v1, -0x1

    if-ne p3, v1, :cond_14

    return v1

    :cond_14
    iget-object v1, p0, Lqe/j;->b:Lte/a;

    iget-object v2, v1, Lte/a;->b:[B

    iget v1, v1, Lte/a;->a:I

    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x0

    :goto_1f
    if-ge v4, v3, :cond_2e

    add-int v5, p2, v4

    aget-byte v6, p1, v5

    aget-byte v7, v2, v4

    add-int/2addr v6, v7

    int-to-byte v6, v6

    aput-byte v6, p1, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_1f

    :cond_2e
    :goto_2e
    if-ge v4, p3, :cond_3f

    add-int v3, p2, v4

    aget-byte v5, p1, v3

    sub-int v6, v3, v1

    aget-byte v6, p1, v6

    add-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, p1, v3

    add-int/lit8 v4, v4, 0x1

    goto :goto_2e

    :cond_3f
    if-lt p3, v1, :cond_47

    add-int/2addr p2, p3

    sub-int/2addr p2, v1

    invoke-static {p1, p2, v2, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return p3

    :cond_47
    sub-int/2addr v1, v4

    invoke-static {v2, v4, v2, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {p1, p2, v2, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return p3

    :catch_4f
    move-exception p1

    iput-object p1, p0, Lqe/j;->c:Ljava/io/IOException;

    throw p1

    :cond_53
    throw v2

    :cond_54
    new-instance p1, Lqe/b0;

    const-string p2, "Stream closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
