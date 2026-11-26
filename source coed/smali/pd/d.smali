###### Class pd.d (pd.d)
.class public final Lpd/d;
.super Ljava/lang/Object;


# instance fields
.field public a:La1/s;

.field public final b:Lpd/g;

.field public final c:Lpd/q;


# direct methods
.method public constructor <init>(Lqd/d;Lpd/a;Ljava/net/NetworkInterface;)V
    .registers 6

    new-instance v0, Lpd/q;

    const/16 v1, 0x76c

    invoke-direct {v0, p1, p2, p3, v1}, Lpd/q;-><init>(Lqd/d;Lpd/a;Ljava/net/NetworkInterface;I)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lpd/d;->c:Lpd/q;

    sget-object p1, Lpd/g;->a:Lpd/g;

    iput-object p1, p0, Lpd/d;->b:Lpd/g;

    new-instance p1, Lpd/d$a;

    invoke-direct {p1, p0}, Lpd/d$a;-><init>(Lpd/d;)V

    iput-object p1, v0, Lpd/q;->c:Lkotlin/jvm/internal/m;

    return-void
.end method


# virtual methods
.method public final a(I[B)Lnd/e;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lpd/d;->c:Lpd/q;

    iget-object v0, v0, Lpd/q;->a:Ljava/net/InterfaceAddress;

    invoke-virtual {v0}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    new-instance v1, Lkd/k$a;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lkd/k$a;-><init>(I)V

    new-instance v3, Lnd/c;

    const/4 v4, 0x0

    invoke-direct {v3, v1, v4}, Lnd/c;-><init>(Lnd/c$b;Lnd/c;)V

    new-instance v4, Lkd/k;

    invoke-direct {v4, v1, v3}, Lkd/k;-><init>(Lkd/k$a;Lnd/c;)V

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p2, v2, p1}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    invoke-virtual {v3, v1}, Lnd/c;->f(Ljava/io/InputStream;)V

    new-instance p1, Lnd/e;

    new-instance p2, Lnd/d;

    invoke-direct {p2, v4, v0}, Lnd/d;-><init>(Lkd/j;Ljava/net/InetAddress;)V

    invoke-direct {p1, v4, p2}, Lnd/e;-><init>(Lkd/k;Lnd/d;)V

    return-object p1
.end method

###### Class pd.d.a (pd.d$a)
.class public final Lpd/d$a;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/q;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/m;",
        "Lpc/q<",
        "Ljava/net/InetAddress;",
        "[B",
        "Ljava/lang/Integer;",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lpd/d;


# direct methods
.method public constructor <init>(Lpd/d;)V
    .registers 2

    iput-object p1, p0, Lpd/d$a;->a:Lpd/d;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    check-cast p1, Ljava/net/InetAddress;

    check-cast p2, [B

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    iget-object v0, p0, Lpd/d$a;->a:Lpd/d;

    iget-object v1, v0, Lpd/d;->c:Lpd/q;

    iget-object v1, v1, Lpd/q;->f:Lpd/a;

    sget-object v2, Lpd/a;->e:Lpd/a;

    if-ne v1, v2, :cond_17

    instance-of v1, p1, Ljava/net/Inet6Address;

    goto :goto_19

    :cond_17
    instance-of v1, p1, Ljava/net/Inet4Address;

    :goto_19
    if-eqz v1, :cond_22

    new-instance v1, Lpd/e;

    invoke-direct {v1, v0, p1}, Lpd/e;-><init>(Lpd/d;Ljava/net/InetAddress;)V

    const/4 v1, 0x1

    goto :goto_23

    :cond_22
    const/4 v1, 0x0

    :goto_23
    if-eqz v1, :cond_26

    goto :goto_64

    :cond_26
    :try_start_26
    invoke-virtual {v0, p3, p2}, Lpd/d;->a(I[B)Lnd/e;

    move-result-object p2

    new-instance p3, Lpd/f;

    invoke-direct {p3, v0, p1, p2}, Lpd/f;-><init>(Lpd/d;Ljava/net/InetAddress;Lnd/e;)V

    iget-object p3, v0, Lpd/d;->b:Lpd/g;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p3, p2, Lnd/e;->a:Lkd/k;

    iget-object p3, p3, Lkd/k;->c:Lkd/k$a;

    iget-object p3, p3, Lkd/k$a;->a:Ljava/lang/String;

    const-string v1, "M-SEARCH"

    invoke-static {p3, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_43

    goto :goto_64

    :cond_43
    invoke-static {p2}, Ld7/j;->j(Lkd/q;)Z

    move-result p3

    if-eqz p3, :cond_4a

    goto :goto_64

    :cond_4a
    iget-object p3, p2, Lnd/e;->b:Lnd/d;

    iget-object p3, p3, Lnd/d;->c:Ljava/lang/String;

    const-string v1, "ssdp:byebye"

    invoke-static {p3, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_5d

    invoke-static {p2, p1}, Ld7/j;->h(Lkd/q;Ljava/net/InetAddress;)Z

    move-result p1

    if-eqz p1, :cond_5d

    goto :goto_64

    :cond_5d
    iget-object p1, v0, Lpd/d;->a:La1/s;

    if-eqz p1, :cond_64

    invoke-virtual {p1, p2}, La1/s;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_64
    .catch Ljava/io/IOException; {:try_start_26 .. :try_end_64} :catch_64

    :catch_64
    :cond_64
    :goto_64
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
