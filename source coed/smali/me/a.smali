###### Class me.a (me.a)
.class public final Lme/a;
.super Lk7/c;


# static fields
.field public static final a:Ljava/util/logging/Logger;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-class v0, Lme/a;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lme/a;->a:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static t(Lce/a;Ljava/net/InetAddress;)Lce/a;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_61

    :try_start_5
    new-instance v1, Ljava/net/InetSocketAddress;

    const/16 v2, 0x35

    invoke-direct {v1, p1, v2}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    const/16 p1, 0x1388

    invoke-virtual {v0, v1, p1}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    invoke-virtual {v0, p1}, Ljava/net/Socket;->setSoTimeout(I)V

    new-instance p1, Ljava/io/DataOutputStream;

    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {p0}, Lce/a;->e()[B

    move-result-object v1

    new-instance v2, Ljava/io/DataOutputStream;

    invoke-direct {v2, p1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    array-length v3, v1

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->writeShort(I)V

    invoke-virtual {v2, v1}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {p1}, Ljava/io/DataOutputStream;->flush()V

    new-instance p1, Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v1

    new-array v2, v1, [B

    const/4 v3, 0x0

    :goto_40
    if-ge v3, v1, :cond_4c

    sub-int v4, v1, v3

    invoke-virtual {p1, v2, v3, v4}, Ljava/io/DataInputStream;->read([BII)I

    move-result v4

    add-int/2addr v3, v4

    goto :goto_40

    :catchall_4a
    move-exception p0

    goto :goto_63

    :cond_4c
    new-instance p1, Lce/a;

    invoke-direct {p1, v2}, Lce/a;-><init>([B)V

    iget v1, p1, Lce/a;->a:I

    iget v2, p0, Lce/a;->a:I
    :try_end_55
    .catchall {:try_start_5 .. :try_end_55} :catchall_4a

    if-ne v1, v2, :cond_5b

    invoke-virtual {v0}, Ljava/net/Socket;->close()V

    return-object p1

    :cond_5b
    :try_start_5b
    new-instance v1, Lyd/c$b;

    invoke-direct {v1, p0, p1}, Lyd/c$b;-><init>(Lce/a;Lce/a;)V

    throw v1
    :try_end_61
    .catchall {:try_start_5b .. :try_end_61} :catchall_4a

    :catchall_61
    move-exception p0

    const/4 v0, 0x0

    :goto_63
    if-eqz v0, :cond_68

    invoke-virtual {v0}, Ljava/net/Socket;->close()V

    :cond_68
    throw p0
.end method

.method public static u(Lce/a;Ljava/net/InetAddress;)Lce/a;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lce/a;->e()[B

    move-result-object v0

    new-instance v1, Ljava/net/DatagramPacket;

    array-length v2, v0

    const/16 v3, 0x35

    invoke-direct {v1, v0, v2, p1, v3}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    const/16 p1, 0x4d0

    new-array v0, p1, [B

    :try_start_10
    new-instance v2, Ljava/net/DatagramSocket;

    invoke-direct {v2}, Ljava/net/DatagramSocket;-><init>()V
    :try_end_15
    .catchall {:try_start_10 .. :try_end_15} :catchall_40

    const/16 v3, 0x1388

    :try_start_17
    invoke-virtual {v2, v3}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    invoke-virtual {v2, v1}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    new-instance v1, Ljava/net/DatagramPacket;

    invoke-direct {v1, v0, p1}, Ljava/net/DatagramPacket;-><init>([BI)V

    invoke-virtual {v2, v1}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V

    new-instance p1, Lce/a;

    invoke-virtual {v1}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v0

    invoke-direct {p1, v0}, Lce/a;-><init>([B)V

    iget v0, p1, Lce/a;->a:I

    iget v1, p0, Lce/a;->a:I
    :try_end_32
    .catchall {:try_start_17 .. :try_end_32} :catchall_3e

    if-ne v0, v1, :cond_38

    invoke-virtual {v2}, Ljava/net/DatagramSocket;->close()V

    return-object p1

    :cond_38
    :try_start_38
    new-instance v0, Lyd/c$b;

    invoke-direct {v0, p0, p1}, Lyd/c$b;-><init>(Lce/a;Lce/a;)V

    throw v0
    :try_end_3e
    .catchall {:try_start_38 .. :try_end_3e} :catchall_3e

    :catchall_3e
    move-exception p0

    goto :goto_42

    :catchall_40
    move-exception p0

    const/4 v2, 0x0

    :goto_42
    if-eqz v2, :cond_47

    invoke-virtual {v2}, Ljava/net/DatagramSocket;->close()V

    :cond_47
    throw p0
.end method


# virtual methods
.method public final s(Lce/a;Ljava/net/InetAddress;)Lee/d;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    :try_start_6
    invoke-static {p1, p2}, Lme/a;->u(Lce/a;Ljava/net/InetAddress;)Lce/a;

    move-result-object v1
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_a} :catch_b

    goto :goto_10

    :catch_b
    move-exception v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x0

    :goto_10
    if-eqz v1, :cond_1c

    iget-boolean v2, v1, Lce/a;->f:Z

    if-nez v2, :cond_1c

    new-instance p1, Lee/d;

    invoke-direct {p1, v1}, Lee/c;-><init>(Lce/a;)V

    goto :goto_45

    :cond_1c
    sget-object v2, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    const/4 v3, 0x0

    if-eqz v1, :cond_24

    const-string v4, "response is truncated"

    goto :goto_28

    :cond_24
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    :goto_28
    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v4, v5, v3

    sget-object v3, Lme/a;->a:Ljava/util/logging/Logger;

    const-string v4, "Fallback to TCP because {0}"

    invoke-virtual {v3, v2, v4, v5}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;[Ljava/lang/Object;)V

    :try_start_34
    invoke-static {p1, p2}, Lme/a;->t(Lce/a;Ljava/net/InetAddress;)Lce/a;

    move-result-object v1
    :try_end_38
    .catch Ljava/io/IOException; {:try_start_34 .. :try_end_38} :catch_39

    goto :goto_40

    :catch_39
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v0}, Lne/d;->a(Ljava/util/ArrayList;)V

    :goto_40
    new-instance p1, Lee/d;

    invoke-direct {p1, v1}, Lee/c;-><init>(Lce/a;)V

    :goto_45
    return-object p1
.end method
