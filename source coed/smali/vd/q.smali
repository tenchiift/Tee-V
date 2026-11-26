###### Class vd.q (vd.q)
.class public final Lvd/q;
.super Ljava/lang/Object;

# interfaces
.implements Lvd/i0;


# instance fields
.field public final a:Lvd/c0;

.field public final b:Ljava/util/zip/Inflater;

.field public c:I

.field public d:Z


# direct methods
.method public constructor <init>(Lvd/c0;Ljava/util/zip/Inflater;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvd/q;->a:Lvd/c0;

    iput-object p2, p0, Lvd/q;->b:Ljava/util/zip/Inflater;

    return-void
.end method

.method public constructor <init>(Lvd/i0;Ljava/util/zip/Inflater;)V
    .registers 4

    new-instance v0, Lvd/c0;

    invoke-direct {v0, p1}, Lvd/c0;-><init>(Lvd/i0;)V

    invoke-direct {p0, v0, p2}, Lvd/q;-><init>(Lvd/c0;Ljava/util/zip/Inflater;)V

    return-void
.end method


# virtual methods
.method public final a(Lvd/e;J)J
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lvd/q;->b:Ljava/util/zip/Inflater;

    const-wide/16 v1, 0x0

    cmp-long v3, p2, v1

    if-ltz v3, :cond_87

    iget-boolean v4, p0, Lvd/q;->d:Z

    if-nez v4, :cond_7f

    if-nez v3, :cond_f

    goto :goto_78

    :cond_f
    const/4 v3, 0x1

    :try_start_10
    invoke-virtual {p1, v3}, Lvd/e;->p(I)Lvd/d0;

    move-result-object v3

    iget v4, v3, Lvd/d0;->c:I

    rsub-int v4, v4, 0x2000

    int-to-long v4, v4

    invoke-static {p2, p3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    long-to-int p3, p2

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result p2
    :try_end_22
    .catch Ljava/util/zip/DataFormatException; {:try_start_10 .. :try_end_22} :catch_67

    iget-object v4, p0, Lvd/q;->a:Lvd/c0;

    if-nez p2, :cond_27

    goto :goto_3e

    :cond_27
    :try_start_27
    invoke-virtual {v4}, Lvd/c0;->exhausted()Z

    move-result p2

    if-eqz p2, :cond_2e

    goto :goto_3e

    :cond_2e
    iget-object p2, v4, Lvd/c0;->b:Lvd/e;

    iget-object p2, p2, Lvd/e;->a:Lvd/d0;

    iget v5, p2, Lvd/d0;->c:I

    iget v6, p2, Lvd/d0;->b:I

    sub-int/2addr v5, v6

    iput v5, p0, Lvd/q;->c:I

    iget-object p2, p2, Lvd/d0;->a:[B

    invoke-virtual {v0, p2, v6, v5}, Ljava/util/zip/Inflater;->setInput([BII)V

    :goto_3e
    iget-object p2, v3, Lvd/d0;->a:[B

    iget v5, v3, Lvd/d0;->c:I

    invoke-virtual {v0, p2, v5, p3}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result p2

    iget p3, p0, Lvd/q;->c:I

    if-nez p3, :cond_4b

    goto :goto_59

    :cond_4b
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->getRemaining()I

    move-result v0

    sub-int/2addr p3, v0

    iget v0, p0, Lvd/q;->c:I

    sub-int/2addr v0, p3

    iput v0, p0, Lvd/q;->c:I

    int-to-long v5, p3

    invoke-virtual {v4, v5, v6}, Lvd/c0;->skip(J)V

    :goto_59
    if-lez p2, :cond_69

    iget p3, v3, Lvd/d0;->c:I

    add-int/2addr p3, p2

    iput p3, v3, Lvd/d0;->c:I

    iget-wide v0, p1, Lvd/e;->b:J

    int-to-long p2, p2

    add-long/2addr v0, p2

    iput-wide v0, p1, Lvd/e;->b:J

    return-wide p2

    :catch_67
    move-exception p1

    goto :goto_79

    :cond_69
    iget p2, v3, Lvd/d0;->b:I

    iget p3, v3, Lvd/d0;->c:I

    if-ne p2, p3, :cond_78

    invoke-virtual {v3}, Lvd/d0;->a()Lvd/d0;

    move-result-object p2

    iput-object p2, p1, Lvd/e;->a:Lvd/d0;

    invoke-static {v3}, Lvd/e0;->a(Lvd/d0;)V
    :try_end_78
    .catch Ljava/util/zip/DataFormatException; {:try_start_27 .. :try_end_78} :catch_67

    :cond_78
    :goto_78
    return-wide v1

    :goto_79
    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_7f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_87
    const-string p1, "byteCount < 0: "

    invoke-static {p2, p3, p1}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lvd/q;->d:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lvd/q;->b:Ljava/util/zip/Inflater;

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lvd/q;->d:Z

    iget-object v0, p0, Lvd/q;->a:Lvd/c0;

    invoke-virtual {v0}, Lvd/c0;->close()V

    return-void
.end method

.method public final read(Lvd/e;J)J
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    invoke-virtual {p0, p1, p2, p3}, Lvd/q;->a(Lvd/e;J)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_b

    return-wide v0

    :cond_b
    iget-object v0, p0, Lvd/q;->b:Ljava/util/zip/Inflater;

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->finished()Z

    move-result v1

    if-nez v1, :cond_2b

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsDictionary()Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_2b

    :cond_1a
    iget-object v0, p0, Lvd/q;->a:Lvd/c0;

    invoke-virtual {v0}, Lvd/c0;->exhausted()Z

    move-result v0

    if-nez v0, :cond_23

    goto :goto_0

    :cond_23
    new-instance p1, Ljava/io/EOFException;

    const-string p2, "source exhausted prematurely"

    invoke-direct {p1, p2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2b
    :goto_2b
    const-wide/16 p1, -0x1

    return-wide p1
.end method

.method public final timeout()Lvd/j0;
    .registers 2

    iget-object v0, p0, Lvd/q;->a:Lvd/c0;

    iget-object v0, v0, Lvd/c0;->a:Lvd/i0;

    invoke-interface {v0}, Lvd/i0;->timeout()Lvd/j0;

    move-result-object v0

    return-object v0
.end method
