###### Class c7.d0 (c7.d0)
.class public final Lc7/d0;
.super Lc7/e;


# instance fields
.field public final e:I

.field public final f:[B

.field public final g:Ljava/net/DatagramPacket;

.field public h:Landroid/net/Uri;

.field public i:Ljava/net/DatagramSocket;

.field public j:Ljava/net/MulticastSocket;

.field public k:Ljava/net/InetAddress;

.field public l:Ljava/net/InetSocketAddress;

.field public m:Z

.field public n:I


# direct methods
.method public constructor <init>(II)V
    .registers 5

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lc7/e;-><init>(Z)V

    iput p2, p0, Lc7/d0;->e:I

    new-array p2, p1, [B

    iput-object p2, p0, Lc7/d0;->f:[B

    new-instance v0, Ljava/net/DatagramPacket;

    const/4 v1, 0x0

    invoke-direct {v0, p2, v1, p1}, Ljava/net/DatagramPacket;-><init>([BII)V

    iput-object v0, p0, Lc7/d0;->g:Ljava/net/DatagramPacket;

    return-void
.end method


# virtual methods
.method public final close()V
    .registers 4

    const/4 v0, 0x0

    iput-object v0, p0, Lc7/d0;->h:Landroid/net/Uri;

    iget-object v1, p0, Lc7/d0;->j:Ljava/net/MulticastSocket;

    if-eqz v1, :cond_e

    :try_start_7
    iget-object v2, p0, Lc7/d0;->k:Ljava/net/InetAddress;

    invoke-virtual {v1, v2}, Ljava/net/MulticastSocket;->leaveGroup(Ljava/net/InetAddress;)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_c} :catch_c

    :catch_c
    iput-object v0, p0, Lc7/d0;->j:Ljava/net/MulticastSocket;

    :cond_e
    iget-object v1, p0, Lc7/d0;->i:Ljava/net/DatagramSocket;

    if-eqz v1, :cond_17

    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V

    iput-object v0, p0, Lc7/d0;->i:Ljava/net/DatagramSocket;

    :cond_17
    iput-object v0, p0, Lc7/d0;->k:Ljava/net/InetAddress;

    iput-object v0, p0, Lc7/d0;->l:Ljava/net/InetSocketAddress;

    const/4 v0, 0x0

    iput v0, p0, Lc7/d0;->n:I

    iget-boolean v1, p0, Lc7/d0;->m:Z

    if-eqz v1, :cond_27

    iput-boolean v0, p0, Lc7/d0;->m:Z

    invoke-virtual {p0}, Lc7/e;->r()V

    :cond_27
    return-void
.end method

.method public final getUri()Landroid/net/Uri;
    .registers 2

    iget-object v0, p0, Lc7/d0;->h:Landroid/net/Uri;

    return-object v0
.end method

.method public final m(Lc7/l;)J
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc7/d0$a;
        }
    .end annotation

    iget-object v0, p1, Lc7/l;->a:Landroid/net/Uri;

    iput-object v0, p0, Lc7/d0;->h:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lc7/d0;->h:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->getPort()I

    move-result v1

    invoke-virtual {p0, p1}, Lc7/e;->s(Lc7/l;)V

    :try_start_11
    invoke-static {v0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    iput-object v0, p0, Lc7/d0;->k:Ljava/net/InetAddress;

    new-instance v0, Ljava/net/InetSocketAddress;

    iget-object v2, p0, Lc7/d0;->k:Ljava/net/InetAddress;

    invoke-direct {v0, v2, v1}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    iput-object v0, p0, Lc7/d0;->l:Ljava/net/InetSocketAddress;

    iget-object v0, p0, Lc7/d0;->k:Ljava/net/InetAddress;

    invoke-virtual {v0}, Ljava/net/InetAddress;->isMulticastAddress()Z

    move-result v0

    if-eqz v0, :cond_3f

    new-instance v0, Ljava/net/MulticastSocket;

    iget-object v1, p0, Lc7/d0;->l:Ljava/net/InetSocketAddress;

    invoke-direct {v0, v1}, Ljava/net/MulticastSocket;-><init>(Ljava/net/SocketAddress;)V

    iput-object v0, p0, Lc7/d0;->j:Ljava/net/MulticastSocket;

    iget-object v1, p0, Lc7/d0;->k:Ljava/net/InetAddress;

    invoke-virtual {v0, v1}, Ljava/net/MulticastSocket;->joinGroup(Ljava/net/InetAddress;)V

    iget-object v0, p0, Lc7/d0;->j:Ljava/net/MulticastSocket;

    iput-object v0, p0, Lc7/d0;->i:Ljava/net/DatagramSocket;

    goto :goto_48

    :catch_3b
    move-exception p1

    goto :goto_58

    :catch_3d
    move-exception p1

    goto :goto_60

    :cond_3f
    new-instance v0, Ljava/net/DatagramSocket;

    iget-object v1, p0, Lc7/d0;->l:Ljava/net/InetSocketAddress;

    invoke-direct {v0, v1}, Ljava/net/DatagramSocket;-><init>(Ljava/net/SocketAddress;)V

    iput-object v0, p0, Lc7/d0;->i:Ljava/net/DatagramSocket;

    :goto_48
    iget-object v0, p0, Lc7/d0;->i:Ljava/net/DatagramSocket;

    iget v1, p0, Lc7/d0;->e:I

    invoke-virtual {v0, v1}, Ljava/net/DatagramSocket;->setSoTimeout(I)V
    :try_end_4f
    .catch Ljava/lang/SecurityException; {:try_start_11 .. :try_end_4f} :catch_3d
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_4f} :catch_3b

    const/4 v0, 0x1

    iput-boolean v0, p0, Lc7/d0;->m:Z

    invoke-virtual {p0, p1}, Lc7/e;->t(Lc7/l;)V

    const-wide/16 v0, -0x1

    return-wide v0

    :goto_58
    new-instance v0, Lc7/d0$a;

    const/16 v1, 0x7d1

    invoke-direct {v0, p1, v1}, Lc7/j;-><init>(Ljava/lang/Exception;I)V

    throw v0

    :goto_60
    new-instance v0, Lc7/d0$a;

    const/16 v1, 0x7d6

    invoke-direct {v0, p1, v1}, Lc7/j;-><init>(Ljava/lang/Exception;I)V

    throw v0
.end method

.method public final read([BII)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc7/d0$a;
        }
    .end annotation

    if-nez p3, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_4
    iget v0, p0, Lc7/d0;->n:I

    iget-object v1, p0, Lc7/d0;->g:Ljava/net/DatagramPacket;

    if-nez v0, :cond_2d

    :try_start_a
    iget-object v0, p0, Lc7/d0;->i:Ljava/net/DatagramSocket;

    invoke-virtual {v0, v1}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V
    :try_end_f
    .catch Ljava/net/SocketTimeoutException; {:try_start_a .. :try_end_f} :catch_1b
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_f} :catch_19

    invoke-virtual {v1}, Ljava/net/DatagramPacket;->getLength()I

    move-result v0

    iput v0, p0, Lc7/d0;->n:I

    invoke-virtual {p0, v0}, Lc7/e;->q(I)V

    goto :goto_2d

    :catch_19
    move-exception p1

    goto :goto_1d

    :catch_1b
    move-exception p1

    goto :goto_25

    :goto_1d
    new-instance p2, Lc7/d0$a;

    const/16 p3, 0x7d1

    invoke-direct {p2, p1, p3}, Lc7/j;-><init>(Ljava/lang/Exception;I)V

    throw p2

    :goto_25
    new-instance p2, Lc7/d0$a;

    const/16 p3, 0x7d2

    invoke-direct {p2, p1, p3}, Lc7/j;-><init>(Ljava/lang/Exception;I)V

    throw p2

    :cond_2d
    :goto_2d
    invoke-virtual {v1}, Ljava/net/DatagramPacket;->getLength()I

    move-result v0

    iget v1, p0, Lc7/d0;->n:I

    sub-int/2addr v0, v1

    invoke-static {v1, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    iget-object v1, p0, Lc7/d0;->f:[B

    invoke-static {v1, v0, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lc7/d0;->n:I

    sub-int/2addr p1, p3

    iput p1, p0, Lc7/d0;->n:I

    return p3
.end method

###### Class c7.d0.a (c7.d0$a)
.class public final Lc7/d0$a;
.super Lc7/j;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation
