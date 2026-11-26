###### Class vd.v (vd.v)
.class public final Lvd/v;
.super Ljava/lang/Object;


# direct methods
.method public static final a(Ljava/net/Socket;)Lvd/g0;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lvd/w;->a:Ljava/util/logging/Logger;

    new-instance v0, Lvd/h0;

    invoke-direct {v0, p0}, Lvd/h0;-><init>(Ljava/net/Socket;)V

    new-instance v1, Lvd/y;

    invoke-virtual {p0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Lvd/y;-><init>(Ljava/io/OutputStream;Lvd/j0;)V

    invoke-virtual {v0, v1}, Lvd/c;->sink(Lvd/g0;)Lvd/g0;

    move-result-object p0

    return-object p0
.end method

.method public static final b(Ljava/io/InputStream;)Lvd/r;
    .registers 3

    sget-object v0, Lvd/w;->a:Ljava/util/logging/Logger;

    new-instance v0, Lvd/r;

    new-instance v1, Lvd/j0;

    invoke-direct {v1}, Lvd/j0;-><init>()V

    invoke-direct {v0, p0, v1}, Lvd/r;-><init>(Ljava/io/InputStream;Lvd/j0;)V

    return-object v0
.end method

.method public static final c(Ljava/net/Socket;)Lvd/i0;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lvd/w;->a:Ljava/util/logging/Logger;

    new-instance v0, Lvd/h0;

    invoke-direct {v0, p0}, Lvd/h0;-><init>(Ljava/net/Socket;)V

    new-instance v1, Lvd/r;

    invoke-virtual {p0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Lvd/r;-><init>(Ljava/io/InputStream;Lvd/j0;)V

    invoke-virtual {v0, v1}, Lvd/c;->source(Lvd/i0;)Lvd/i0;

    move-result-object p0

    return-object p0
.end method
