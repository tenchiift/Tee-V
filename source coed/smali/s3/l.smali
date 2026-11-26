###### Class s3.l (s3.l)
.class public abstract Ls3/l;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;


# virtual methods
.method public final close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object v0, p0

    check-cast v0, Ls3/d;

    iget-object v0, v0, Ls3/d;->d:Lbc/a;

    invoke-interface {v0}, Lbc/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ly3/c;

    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    return-void
.end method
