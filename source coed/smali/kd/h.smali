###### Class kd.h (kd.h)
.class public final Lkd/h;
.super Ljava/lang/Object;


# instance fields
.field public a:Lkd/h$a;

.field public b:Ljava/net/InetAddress;

.field public c:Z


# direct methods
.method public constructor <init>(Z)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lkd/h;->c:Z

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2

    iget-object v0, p0, Lkd/h;->a:Lkd/h$a;

    if-eqz v0, :cond_9

    iget-object v0, v0, Lkd/h$a;->c:Ljava/net/Socket;

    :try_start_6
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_9} :catch_9

    :catch_9
    :cond_9
    const/4 v0, 0x0

    iput-object v0, p0, Lkd/h;->a:Lkd/h$a;

    return-void
.end method

.method public final b(Ljava/net/URL;)Lkd/l;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lkd/k$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lkd/k$a;-><init>(I)V

    new-instance v2, Lnd/c;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, Lnd/c;-><init>(Lnd/c$b;Lnd/c;)V

    new-instance v3, Lkd/k;

    invoke-direct {v3, v0, v2}, Lkd/k;-><init>(Lkd/k$a;Lnd/c;)V

    const-string v2, "GET"

    iput-object v2, v0, Lkd/k$a;->a:Ljava/lang/String;

    invoke-virtual {v3, p1}, Lkd/k;->c(Ljava/net/URL;)V

    const-string p1, "User-Agent"

    sget-object v0, Lkd/n;->a:Ljava/lang/String;

    invoke-virtual {v3, p1, v0}, Lkd/k;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean p1, p0, Lkd/h;->c:Z

    if-eqz p1, :cond_26

    const-string p1, "keep-alive"

    goto :goto_28

    :cond_26
    const-string p1, "close"

    :goto_28
    const-string v0, "Connection"

    invoke-virtual {v3, v0, p1}, Lkd/k;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v3, v1}, Lkd/h;->d(Lkd/k;I)Lkd/l;

    move-result-object p1

    iget-object v0, p1, Lkd/l;->a:Lkd/l$b;

    iget-object v1, p1, Lkd/l;->b:Lnd/c;

    iget-object v0, v0, Lkd/l$b;->a:Lkd/g$a;

    sget-object v2, Lkd/g$a;->d:Lkd/g$a;

    if-ne v0, v2, :cond_42

    invoke-virtual {v1}, Lnd/c;->c()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_42

    return-object p1

    :cond_42
    new-instance v0, Lkd/h$b;

    invoke-direct {v0, p1, v3}, Lkd/h$b;-><init>(Lkd/l;Lkd/k;)V

    new-instance p1, Ljava/io/IOException;

    iget-object v0, v1, Lnd/c;->d:Lnd/c$b;

    invoke-interface {v0}, Lnd/c$b;->b()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final c(Lkd/k;)Lkd/h$a;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    iget-object v1, p1, Lkd/k;->a:Ljava/net/InetAddress;

    if-eqz v1, :cond_26

    new-instance v2, Ljava/net/InetSocketAddress;

    iget p1, p1, Lkd/k;->b:I

    invoke-direct {v2, v1, p1}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    sget p1, Lkd/n;->b:I

    invoke-virtual {v0, v2, p1}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    invoke-virtual {v0, p1}, Ljava/net/Socket;->setSoTimeout(I)V

    invoke-virtual {v0}, Ljava/net/Socket;->getLocalAddress()Ljava/net/InetAddress;

    move-result-object p1

    iput-object p1, p0, Lkd/h;->b:Ljava/net/InetAddress;

    new-instance p1, Lkd/h$a;

    invoke-direct {p1, v0}, Lkd/h$a;-><init>(Ljava/net/Socket;)V

    iput-object p1, p0, Lkd/h;->a:Lkd/h$a;

    return-object p1

    :cond_26
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "address must be set"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final d(Lkd/k;I)Lkd/l;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lkd/h;->a:Lkd/h$a;

    if-eqz v0, :cond_21

    iget-object v0, v0, Lkd/h$a;->c:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-virtual {v0}, Ljava/net/Socket;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v1

    iget-object v2, p1, Lkd/k;->a:Ljava/net/InetAddress;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-virtual {v0}, Ljava/net/Socket;->getPort()I

    move-result v0

    iget v1, p1, Lkd/k;->b:I

    if-ne v0, v1, :cond_21

    goto :goto_24

    :cond_21
    invoke-virtual {p0}, Lkd/h;->a()V

    :goto_24
    :try_start_24
    iget-object v0, p0, Lkd/h;->a:Lkd/h$a;

    const/4 v1, 0x0

    if-nez v0, :cond_43

    invoke-virtual {p0, p1}, Lkd/h;->c(Lkd/k;)Lkd/h$a;

    move-result-object v0

    iget-object v2, v0, Lkd/h$a;->b:Ljava/io/BufferedOutputStream;

    invoke-virtual {p1, v2}, Lkd/k;->a(Ljava/io/OutputStream;)V

    sget-object v2, Lkd/l;->c:Lkd/l$a;

    iget-object v0, v0, Lkd/h$a;->a:Ljava/io/BufferedInputStream;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkd/l$a;->a()Lkd/l;

    move-result-object v2

    iget-object v3, v2, Lkd/l;->b:Lnd/c;

    invoke-virtual {v3, v0}, Lnd/c;->f(Ljava/io/InputStream;)V
    :try_end_42
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_42} :catch_ea

    goto :goto_7d

    :cond_43
    :try_start_43
    iget-object v2, v0, Lkd/h$a;->b:Ljava/io/BufferedOutputStream;

    invoke-virtual {p1, v2}, Lkd/k;->a(Ljava/io/OutputStream;)V

    sget-object v2, Lkd/l;->c:Lkd/l$a;

    iget-object v0, v0, Lkd/h$a;->a:Ljava/io/BufferedInputStream;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkd/l$a;->a()Lkd/l;

    move-result-object v2

    iget-object v3, v2, Lkd/l;->b:Lnd/c;

    invoke-virtual {v3, v0}, Lnd/c;->f(Ljava/io/InputStream;)V
    :try_end_58
    .catch Ljava/io/IOException; {:try_start_43 .. :try_end_58} :catch_59

    goto :goto_7d

    :catch_59
    move-exception v0

    :try_start_5a
    new-instance v2, Lkd/i;

    invoke-direct {v2, v0}, Lkd/i;-><init>(Ljava/io/IOException;)V

    iput-boolean v1, p0, Lkd/h;->c:Z

    invoke-virtual {p0}, Lkd/h;->a()V

    invoke-virtual {p0, p1}, Lkd/h;->c(Lkd/k;)Lkd/h$a;

    move-result-object v0

    iget-object v2, v0, Lkd/h$a;->b:Ljava/io/BufferedOutputStream;

    invoke-virtual {p1, v2}, Lkd/k;->a(Ljava/io/OutputStream;)V

    sget-object v2, Lkd/l;->c:Lkd/l$a;

    iget-object v0, v0, Lkd/h$a;->a:Ljava/io/BufferedInputStream;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkd/l$a;->a()Lkd/l;

    move-result-object v2

    iget-object v3, v2, Lkd/l;->b:Lnd/c;

    invoke-virtual {v3, v0}, Lnd/c;->f(Ljava/io/InputStream;)V
    :try_end_7d
    .catch Ljava/io/IOException; {:try_start_5a .. :try_end_7d} :catch_ea

    :goto_7d
    iget-boolean v0, p0, Lkd/h;->c:Z

    if-eqz v0, :cond_89

    iget-object v0, v2, Lkd/l;->b:Lnd/c;

    invoke-virtual {v0}, Lnd/c;->e()Z

    move-result v0

    if-nez v0, :cond_8c

    :cond_89
    invoke-virtual {p0}, Lkd/h;->a()V

    :cond_8c
    iget-object v0, v2, Lkd/l;->a:Lkd/l$b;

    iget-object v0, v0, Lkd/l$b;->a:Lkd/g$a;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/16 v3, 0x10

    if-eq v0, v3, :cond_9c

    packed-switch v0, :pswitch_data_f0

    goto :goto_e9

    :cond_9c
    :pswitch_9c
    const/4 v0, 0x2

    if-ge p2, v0, :cond_e9

    const-string v0, "LOCATION"

    invoke-virtual {v2, v0}, Lkd/l;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e9

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_ae

    goto :goto_e9

    :cond_ae
    iget-object v2, p1, Lkd/k;->c:Lkd/k$a;

    iget-object v3, v2, Lkd/k$a;->a:Ljava/lang/String;

    iget-object v4, v2, Lkd/k$a;->b:Ljava/lang/String;

    iget-object v2, v2, Lkd/k$a;->c:Ljava/lang/String;

    new-instance v5, Lkd/k$a;

    invoke-direct {v5, v3, v4, v2}, Lkd/k$a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lnd/c;

    iget-object v3, p1, Lkd/k;->d:Lnd/c;

    invoke-direct {v2, v5, v3}, Lnd/c;-><init>(Lnd/c$b;Lnd/c;)V

    new-instance v3, Lkd/k;

    invoke-direct {v3, v5, v2}, Lkd/k;-><init>(Lkd/k$a;Lnd/c;)V

    iget-object v2, p1, Lkd/k;->a:Ljava/net/InetAddress;

    iput-object v2, v3, Lkd/k;->a:Ljava/net/InetAddress;

    iget p1, p1, Lkd/k;->b:I

    iput p1, v3, Lkd/k;->b:I

    new-instance p1, Ljava/net/URL;

    invoke-direct {p1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Lkd/k;->c(Ljava/net/URL;)V

    const-string p1, "Connection"

    const-string v0, "close"

    invoke-virtual {v3, p1, v0}, Lkd/k;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lkd/h;

    invoke-direct {p1, v1}, Lkd/h;-><init>(Z)V

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, v3, p2}, Lkd/h;->d(Lkd/k;I)Lkd/l;

    move-result-object v2

    :cond_e9
    :goto_e9
    return-object v2

    :catch_ea
    move-exception p1

    invoke-virtual {p0}, Lkd/h;->a()V

    throw p1

    nop

    :pswitch_data_f0
    .packed-switch 0xb
        :pswitch_9c
        :pswitch_9c
        :pswitch_9c
    .end packed-switch
.end method

###### Class kd.h.a (kd.h$a)
.class public final Lkd/h$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/io/BufferedInputStream;

.field public final b:Ljava/io/BufferedOutputStream;

.field public final c:Ljava/net/Socket;


# direct methods
.method public constructor <init>(Ljava/net/Socket;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkd/h$a;->c:Ljava/net/Socket;

    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual {p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v0, p0, Lkd/h$a;->a:Ljava/io/BufferedInputStream;

    new-instance v0, Ljava/io/BufferedOutputStream;

    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v0, p0, Lkd/h$a;->b:Ljava/io/BufferedOutputStream;

    return-void
.end method

###### Class kd.h.b (kd.h$b)
.class public final Lkd/h$b;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/m;",
        "Lpc/a<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lkd/l;

.field public final synthetic b:Lkd/k;


# direct methods
.method public constructor <init>(Lkd/l;Lkd/k;)V
    .registers 3

    iput-object p1, p0, Lkd/h$b;->a:Lkd/l;

    iput-object p2, p0, Lkd/h$b;->b:Lkd/k;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "request:\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lkd/h$b;->b:Lkd/k;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\nresponse:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lkd/h$b;->a:Lkd/l;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
