###### Class sd.b (sd.b)
.class public final Lsd/b;
.super Ljava/lang/Object;


# direct methods
.method public static final a(Ljava/net/NetworkInterface;)Z
    .registers 3

    invoke-virtual {p0}, Ljava/net/NetworkInterface;->getInterfaceAddresses()Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    instance-of v0, p0, Ljava/util/Collection;

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    move-object v0, p0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15

    return v1

    :cond_15
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_19
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/InterfaceAddress;

    invoke-virtual {v0}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    instance-of v0, v0, Ljava/net/Inet4Address;

    if-eqz v0, :cond_19

    const/4 p0, 0x1

    return p0

    :cond_2f
    return v1
.end method

.method public static final b(Ljava/net/NetworkInterface;)Z
    .registers 3

    invoke-virtual {p0}, Ljava/net/NetworkInterface;->getInterfaceAddresses()Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_14

    move-object v0, p0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_36

    :cond_14
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_18
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_36

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/InterfaceAddress;

    invoke-virtual {v0}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    instance-of v1, v0, Ljava/net/Inet6Address;

    if-eqz v1, :cond_18

    check-cast v0, Ljava/net/Inet6Address;

    invoke-virtual {v0}, Ljava/net/Inet6Address;->isLinkLocalAddress()Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_36
    :goto_36
    const/4 p0, 0x0

    return p0
.end method

.method public static final c(Ljava/net/NetworkInterface;)Z
    .registers 3

    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Ljava/net/NetworkInterface;->isLoopback()Z

    move-result v1

    if-nez v1, :cond_15

    invoke-virtual {p0}, Ljava/net/NetworkInterface;->isUp()Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-virtual {p0}, Ljava/net/NetworkInterface;->supportsMulticast()Z

    move-result p0
    :try_end_11
    .catch Ljava/net/SocketException; {:try_start_1 .. :try_end_11} :catch_15

    if-eqz p0, :cond_15

    const/4 p0, 0x1

    return p0

    :catch_15
    :cond_15
    return v0
.end method

.method public static final d(Ljava/net/InetAddress;I)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    instance-of v0, p0, Ljava/net/Inet6Address;

    if-eqz v0, :cond_1e

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    check-cast p0, Ljava/net/Inet6Address;

    invoke-static {p0}, Lsd/b;->e(Ljava/net/Inet6Address;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x5d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_22

    :cond_1e
    invoke-virtual {p0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p0

    :goto_22
    const/16 v0, 0x50

    if-eq p1, v0, :cond_3d

    if-gtz p1, :cond_29

    goto :goto_3d

    :cond_29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x3a

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_3d
    :goto_3d
    return-object p0
.end method

.method public static final e(Ljava/net/Inet6Address;)Ljava/lang/String;
    .registers 10

    invoke-virtual {p0}, Ljava/net/Inet6Address;->getAddress()[B

    move-result-object p0

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object p0

    const/16 v0, 0x8

    new-array v1, v0, [I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_12
    if-ge v3, v0, :cond_21

    invoke-virtual {p0}, Ljava/nio/ShortBuffer;->get()S

    move-result v4

    const v5, 0xffff

    and-int/2addr v4, v5

    aput v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :cond_21
    const/4 p0, -0x1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    new-instance v3, Lsd/c;

    invoke-direct {v3}, Lsd/c;-><init>()V

    new-instance v4, Lsd/c;

    invoke-direct {v4}, Lsd/c;-><init>()V

    const/4 v5, 0x0

    :goto_31
    if-ge v5, v0, :cond_5b

    aget v6, v1, v5

    if-nez v6, :cond_44

    iget v6, v3, Lsd/c;->a:I

    if-gez v6, :cond_3d

    iput v5, v3, Lsd/c;->a:I

    :cond_3d
    iget v6, v3, Lsd/c;->b:I

    add-int/lit8 v6, v6, 0x1

    iput v6, v3, Lsd/c;->b:I

    goto :goto_58

    :cond_44
    iget v6, v3, Lsd/c;->a:I

    if-ltz v6, :cond_58

    iget v6, v3, Lsd/c;->b:I

    iget v7, v4, Lsd/c;->b:I

    if-le v6, v7, :cond_4f

    goto :goto_50

    :cond_4f
    move-object v3, v4

    :goto_50
    new-instance v4, Lsd/c;

    invoke-direct {v4}, Lsd/c;-><init>()V

    move-object v8, v4

    move-object v4, v3

    move-object v3, v8

    :cond_58
    :goto_58
    add-int/lit8 v5, v5, 0x1

    goto :goto_31

    :cond_5b
    iget v5, v3, Lsd/c;->b:I

    iget v6, v4, Lsd/c;->b:I

    if-le v5, v6, :cond_62

    goto :goto_63

    :cond_62
    move-object v3, v4

    :goto_63
    iget v4, v3, Lsd/c;->b:I

    const/4 v5, 0x2

    if-ge v4, v5, :cond_6e

    new-instance v3, Lcc/j;

    invoke-direct {v3, p0, p0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_83

    :cond_6e
    iget p0, v3, Lsd/c;->a:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    iget v4, v3, Lsd/c;->a:I

    iget v3, v3, Lsd/c;->b:I

    add-int/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcc/j;

    invoke-direct {v4, p0, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v3, v4

    :goto_83
    iget-object p0, v3, Lcc/j;->a:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    iget-object v3, v3, Lcc/j;->b:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    :goto_98
    if-ge v2, v0, :cond_c1

    if-lt v2, p0, :cond_a7

    if-lt v2, v3, :cond_9f

    goto :goto_a7

    :cond_9f
    if-ne v2, p0, :cond_be

    const-string v5, "::"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_be

    :cond_a7
    :goto_a7
    if-eqz v2, :cond_b0

    if-eq v2, v3, :cond_b0

    const/16 v5, 0x3a

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_b0
    aget v5, v1, v2

    const/16 v6, 0x10

    invoke-static {v6}, La4/c;->e(I)V

    invoke-static {v5, v6}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_be
    :goto_be
    add-int/lit8 v2, v2, 0x1

    goto :goto_98

    :cond_c1
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
