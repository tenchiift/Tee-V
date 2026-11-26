###### Class vd.y (vd.y)
.class public final Lvd/y;
.super Ljava/lang/Object;

# interfaces
.implements Lvd/g0;


# instance fields
.field public final a:Ljava/io/OutputStream;

.field public final b:Lvd/j0;


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;Lvd/j0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvd/y;->a:Ljava/io/OutputStream;

    iput-object p2, p0, Lvd/y;->b:Lvd/j0;

    return-void
.end method


# virtual methods
.method public final close()V
    .registers 2

    iget-object v0, p0, Lvd/y;->a:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return-void
.end method

.method public final flush()V
    .registers 2

    iget-object v0, p0, Lvd/y;->a:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public final timeout()Lvd/j0;
    .registers 2

    iget-object v0, p0, Lvd/y;->b:Lvd/j0;

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sink("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lvd/y;->a:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final write(Lvd/e;J)V
    .registers 10

    iget-wide v0, p1, Lvd/e;->b:J

    const-wide/16 v2, 0x0

    move-wide v4, p2

    invoke-static/range {v0 .. v5}, Lvd/b;->b(JJJ)V

    :cond_8
    :goto_8
    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-lez v2, :cond_43

    iget-object v0, p0, Lvd/y;->b:Lvd/j0;

    invoke-virtual {v0}, Lvd/j0;->throwIfReached()V

    iget-object v0, p1, Lvd/e;->a:Lvd/d0;

    iget v1, v0, Lvd/d0;->c:I

    iget v2, v0, Lvd/d0;->b:I

    sub-int/2addr v1, v2

    int-to-long v1, v1

    invoke-static {p2, p3, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v2, v1

    iget-object v1, v0, Lvd/d0;->a:[B

    iget v3, v0, Lvd/d0;->b:I

    iget-object v4, p0, Lvd/y;->a:Ljava/io/OutputStream;

    invoke-virtual {v4, v1, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    iget v1, v0, Lvd/d0;->b:I

    add-int/2addr v1, v2

    iput v1, v0, Lvd/d0;->b:I

    int-to-long v2, v2

    sub-long/2addr p2, v2

    iget-wide v4, p1, Lvd/e;->b:J

    sub-long/2addr v4, v2

    iput-wide v4, p1, Lvd/e;->b:J

    iget v2, v0, Lvd/d0;->c:I

    if-ne v1, v2, :cond_8

    invoke-virtual {v0}, Lvd/d0;->a()Lvd/d0;

    move-result-object v1

    iput-object v1, p1, Lvd/e;->a:Lvd/d0;

    invoke-static {v0}, Lvd/e0;->a(Lvd/d0;)V

    goto :goto_8

    :cond_43
    return-void
.end method
