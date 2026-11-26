###### Class nd.d (nd.d)
.class public final Lnd/d;
.super Ljava/lang/Object;

# interfaces
.implements Lkd/q;


# instance fields
.field public final a:J

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;

.field public final e:Lkd/j;

.field public final f:Ljava/net/InetAddress;


# direct methods
.method public constructor <init>(Lkd/j;Ljava/net/InetAddress;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnd/d;->e:Lkd/j;

    iput-object p2, p0, Lnd/d;->f:Ljava/net/InetAddress;

    const/4 v0, 0x0

    const-string v1, ""

    if-nez p2, :cond_17

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lnd/d;->a:J

    iput-object v1, p0, Lnd/d;->b:Ljava/lang/String;

    iput-object v1, p0, Lnd/d;->c:Ljava/lang/String;

    iput-object v0, p0, Lnd/d;->d:Ljava/lang/String;

    return-void

    :cond_17
    const-string p2, "Cache-Control"

    invoke-interface {p1, p2}, Lkd/j;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_25

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :cond_25
    const/16 p2, 0x708

    if-eqz v0, :cond_46

    const-string v2, "max-age"

    const/4 v3, 0x0

    invoke-static {v0, v2, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_34

    goto :goto_46

    :cond_34
    const/16 v2, 0x3d

    invoke-static {v2, v0, v1}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa

    invoke-static {v1, v0}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_46

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p2

    :cond_46
    :goto_46
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    int-to-long v1, p2

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    add-long/2addr v2, v0

    iput-wide v2, p0, Lnd/d;->a:J

    invoke-static {p1}, Lag/w;->n(Lkd/j;)Lcc/j;

    move-result-object p2

    iget-object v0, p2, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object p2, p2, Lcc/j;->b:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    iput-object v0, p0, Lnd/d;->b:Ljava/lang/String;

    const-string p2, "NTS"

    invoke-interface {p1, p2}, Lkd/j;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lnd/d;->c:Ljava/lang/String;

    const-string p2, "LOCATION"

    invoke-interface {p1, p2}, Lkd/j;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lnd/d;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 1

    return-void
.end method

.method public final b()J
    .registers 3

    iget-wide v0, p0, Lnd/d;->a:J

    return-wide v0
.end method

.method public final c()I
    .registers 3

    iget-object v0, p0, Lnd/d;->f:Ljava/net/InetAddress;

    instance-of v1, v0, Ljava/net/Inet6Address;

    if-nez v1, :cond_7

    const/4 v0, 0x0

    :cond_7
    check-cast v0, Ljava/net/Inet6Address;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/net/Inet6Address;->getScopeId()I

    move-result v0

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public final d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lnd/d;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final e()Ljava/lang/String;
    .registers 3

    const-string v0, "X-TelepathyAddress.sony.com"

    iget-object v1, p0, Lnd/d;->e:Lkd/j;

    invoke-interface {v1, v0}, Lkd/j;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final f(Ljava/io/ByteArrayOutputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lnd/d;->e:Lkd/j;

    invoke-interface {v0, p1}, Lkd/j;->a(Ljava/io/OutputStream;)V

    return-void
.end method

.method public final g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lnd/d;->b:Ljava/lang/String;

    return-object v0
.end method

.method public final getLocalAddress()Ljava/net/InetAddress;
    .registers 2

    iget-object v0, p0, Lnd/d;->f:Ljava/net/InetAddress;

    return-object v0
.end method

.method public final getLocation()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lnd/d;->d:Ljava/lang/String;

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lnd/d;->e:Lkd/j;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
