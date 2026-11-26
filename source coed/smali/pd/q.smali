###### Class pd.q (pd.q)
.class public final Lpd/q;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final a:Ljava/net/InterfaceAddress;

.field public b:Ljava/net/MulticastSocket;

.field public c:Lkotlin/jvm/internal/m;

.field public final d:Lqd/e;

.field public final e:Lqd/d;

.field public final f:Lpd/a;

.field public final g:Ljava/net/NetworkInterface;

.field public final h:I


# direct methods
.method public constructor <init>(Lqd/d;Lpd/a;Ljava/net/NetworkInterface;I)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpd/q;->e:Lqd/d;

    iput-object p2, p0, Lpd/q;->f:Lpd/a;

    iput-object p3, p0, Lpd/q;->g:Ljava/net/NetworkInterface;

    iput p4, p0, Lpd/q;->h:I

    sget-object p4, Lpd/a;->e:Lpd/a;

    if-ne p2, p4, :cond_4c

    invoke-virtual {p3}, Ljava/net/NetworkInterface;->getInterfaceAddresses()Ljava/util/List;

    move-result-object p2

    check-cast p2, Ljava/lang/Iterable;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_19
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_2f

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    move-object v0, p4

    check-cast v0, Ljava/net/InterfaceAddress;

    invoke-virtual {v0}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    instance-of v0, v0, Ljava/net/Inet4Address;

    if-eqz v0, :cond_19

    goto :goto_30

    :cond_2f
    const/4 p4, 0x0

    :goto_30
    check-cast p4, Ljava/net/InterfaceAddress;

    if-eqz p4, :cond_35

    goto :goto_79

    :cond_35
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, " does not have IPv4 address."

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4c
    invoke-virtual {p3}, Ljava/net/NetworkInterface;->getInterfaceAddresses()Ljava/util/List;

    move-result-object p2

    check-cast p2, Ljava/lang/Iterable;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_56
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_74

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    move-object v0, p4

    check-cast v0, Ljava/net/InterfaceAddress;

    invoke-virtual {v0}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    instance-of v1, v0, Ljava/net/Inet6Address;

    if-eqz v1, :cond_56

    check-cast v0, Ljava/net/Inet6Address;

    invoke-virtual {v0}, Ljava/net/Inet6Address;->isLinkLocalAddress()Z

    move-result v0

    if-eqz v0, :cond_56

    goto :goto_75

    :cond_74
    const/4 p4, 0x0

    :goto_75
    check-cast p4, Ljava/net/InterfaceAddress;

    if-eqz p4, :cond_87

    :goto_79
    iput-object p4, p0, Lpd/q;->a:Ljava/net/InterfaceAddress;

    new-instance p2, Lqd/e;

    iget-object p1, p1, Lqd/d;->d:Ljava/lang/Object;

    check-cast p1, Lag/l;

    invoke-direct {p2, p1}, Lqd/e;-><init>(Lag/l;)V

    iput-object p2, p0, Lpd/q;->d:Lqd/e;

    return-void

    :cond_87
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, " does not have IPv6 address."

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a(Ljava/net/MulticastSocket;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x5dc

    new-array v1, v0, [B

    :cond_4
    :goto_4
    iget-object v2, p0, Lpd/q;->d:Lqd/e;

    invoke-virtual {v2}, Lqd/e;->a()Z

    move-result v3

    if-nez v3, :cond_38

    :try_start_c
    new-instance v3, Ljava/net/DatagramPacket;

    invoke-direct {v3, v1, v0}, Ljava/net/DatagramPacket;-><init>([BI)V

    invoke-virtual {p1, v3}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V

    invoke-virtual {v2}, Lqd/e;->a()Z

    move-result v2

    if-eqz v2, :cond_1b

    goto :goto_38

    :cond_1b
    iget-object v2, p0, Lpd/q;->c:Lkotlin/jvm/internal/m;

    if-eqz v2, :cond_4

    invoke-virtual {v3}, Ljava/net/DatagramPacket;->getAddress()Ljava/net/InetAddress;

    move-result-object v4

    invoke-virtual {v3}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v5

    invoke-virtual {v3}, Ljava/net/DatagramPacket;->getLength()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v4, v5, v3}, Lpc/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcc/r;
    :try_end_35
    .catch Ljava/net/SocketTimeoutException; {:try_start_c .. :try_end_35} :catch_36

    goto :goto_4

    :catch_36
    nop

    goto :goto_4

    :cond_38
    :goto_38
    return-void
.end method

.method public final run()V
    .registers 8

    iget-object v0, p0, Lpd/q;->f:Lpd/a;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lpd/q;->h:I

    if-nez v2, :cond_e

    const-string v3, "-ssdp-notify-"

    goto :goto_10

    :cond_e
    const-string v3, "-ssdp-search-"

    :goto_10
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lpd/q;->g:Ljava/net/NetworkInterface;

    invoke-virtual {v3}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "-"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lpd/q;->a:Ljava/net/InterfaceAddress;

    invoke-virtual {v4}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v4

    instance-of v5, v4, Ljava/net/Inet6Address;

    if-eqz v5, :cond_32

    check-cast v4, Ljava/net/Inet6Address;

    invoke-static {v4}, Lsd/b;->e(Ljava/net/Inet6Address;)Ljava/lang/String;

    move-result-object v4

    goto :goto_36

    :cond_32
    invoke-virtual {v4}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v4

    :goto_36
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    iget-object v1, p0, Lpd/q;->d:Lqd/e;

    invoke-virtual {v1}, Lqd/e;->a()Z

    move-result v4

    if-eqz v4, :cond_60

    return-void

    :cond_60
    const/4 v4, 0x0

    :try_start_61
    new-instance v5, Ljava/net/MulticastSocket;

    invoke-direct {v5, v2}, Ljava/net/MulticastSocket;-><init>(I)V

    invoke-virtual {v5, v3}, Ljava/net/MulticastSocket;->setNetworkInterface(Ljava/net/NetworkInterface;)V

    const/4 v3, 0x4

    invoke-virtual {v5, v3}, Ljava/net/MulticastSocket;->setTimeToLive(I)V

    iput-object v5, p0, Lpd/q;->b:Ljava/net/MulticastSocket;

    if-eqz v2, :cond_7b

    iget-object v3, v0, Lpd/a;->a:Ljava/net/InetAddress;

    invoke-virtual {v5, v3}, Ljava/net/MulticastSocket;->joinGroup(Ljava/net/InetAddress;)V

    goto :goto_7b

    :catchall_77
    move-exception v1

    goto :goto_94

    :catch_79
    nop

    goto :goto_a7

    :cond_7b
    :goto_7b
    invoke-virtual {v1}, Lqd/e;->b()V

    invoke-virtual {p0, v5}, Lpd/q;->a(Ljava/net/MulticastSocket;)V
    :try_end_81
    .catch Ljava/io/IOException; {:try_start_61 .. :try_end_81} :catch_79
    .catchall {:try_start_61 .. :try_end_81} :catchall_77

    if-eqz v2, :cond_8c

    iget-object v1, p0, Lpd/q;->b:Ljava/net/MulticastSocket;

    if-eqz v1, :cond_8c

    :goto_87
    iget-object v0, v0, Lpd/a;->a:Ljava/net/InetAddress;

    invoke-virtual {v1, v0}, Ljava/net/MulticastSocket;->leaveGroup(Ljava/net/InetAddress;)V

    :cond_8c
    iget-object v0, p0, Lpd/q;->b:Ljava/net/MulticastSocket;

    invoke-static {v0}, La4/c;->f(Ljava/net/MulticastSocket;)V

    iput-object v4, p0, Lpd/q;->b:Ljava/net/MulticastSocket;

    return-void

    :goto_94
    if-eqz v2, :cond_9f

    iget-object v2, p0, Lpd/q;->b:Ljava/net/MulticastSocket;

    if-eqz v2, :cond_9f

    iget-object v0, v0, Lpd/a;->a:Ljava/net/InetAddress;

    invoke-virtual {v2, v0}, Ljava/net/MulticastSocket;->leaveGroup(Ljava/net/InetAddress;)V

    :cond_9f
    iget-object v0, p0, Lpd/q;->b:Ljava/net/MulticastSocket;

    invoke-static {v0}, La4/c;->f(Ljava/net/MulticastSocket;)V

    iput-object v4, p0, Lpd/q;->b:Ljava/net/MulticastSocket;

    throw v1

    :goto_a7
    if-eqz v2, :cond_8c

    iget-object v1, p0, Lpd/q;->b:Ljava/net/MulticastSocket;

    if-eqz v1, :cond_8c

    goto :goto_87
.end method
