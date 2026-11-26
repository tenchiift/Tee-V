###### Class pd.j (pd.j)
.class public final Lpd/j;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lpd/m;

.field public b:Lld/h;

.field public final c:Lpd/q;


# direct methods
.method public constructor <init>(Lqd/d;Lpd/a;Ljava/net/NetworkInterface;)V
    .registers 6

    new-instance v0, Lpd/q;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, p3, v1}, Lpd/q;-><init>(Lqd/d;Lpd/a;Ljava/net/NetworkInterface;I)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lpd/j;->c:Lpd/q;

    sget-object p1, Lpd/m;->a:Lpd/m;

    iput-object p1, p0, Lpd/j;->a:Lpd/m;

    new-instance p1, Lpd/j$a;

    invoke-direct {p1, p0}, Lpd/j$a;-><init>(Lpd/j;)V

    iput-object p1, v0, Lpd/q;->c:Lkotlin/jvm/internal/m;

    return-void
.end method

###### Class pd.j.a (pd.j$a)
.class public final Lpd/j$a;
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
.field public final synthetic a:Lpd/j;


# direct methods
.method public constructor <init>(Lpd/j;)V
    .registers 2

    iput-object p1, p0, Lpd/j$a;->a:Lpd/j;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    check-cast p1, Ljava/net/InetAddress;

    check-cast p2, [B

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    iget-object v0, p0, Lpd/j$a;->a:Lpd/j;

    :try_start_c
    iget-object v1, v0, Lpd/j;->c:Lpd/q;

    iget-object v1, v1, Lpd/q;->a:Ljava/net/InterfaceAddress;

    invoke-virtual {v1}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    sget-object v2, Lkd/l;->c:Lkd/l$a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkd/l$a;->a()Lkd/l;

    move-result-object v2

    new-instance v3, Ljava/io/ByteArrayInputStream;

    const/4 v4, 0x0

    invoke-direct {v3, p2, v4, p3}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    iget-object p2, v2, Lkd/l;->b:Lnd/c;

    invoke-virtual {p2, v3}, Lnd/c;->f(Ljava/io/InputStream;)V

    new-instance p2, Lnd/f;

    new-instance p3, Lnd/d;

    invoke-direct {p3, v2, v1}, Lnd/d;-><init>(Lkd/j;Ljava/net/InetAddress;)V

    invoke-direct {p2, p3}, Lnd/f;-><init>(Lnd/d;)V

    new-instance p3, Lpd/k;

    invoke-direct {p3, v0, p1, p2}, Lpd/k;-><init>(Lpd/j;Ljava/net/InetAddress;Lnd/f;)V

    iget-object p3, v0, Lpd/j;->a:Lpd/m;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Ld7/j;->j(Lkd/q;)Z

    move-result p3

    if-eqz p3, :cond_43

    goto :goto_51

    :cond_43
    invoke-static {p2, p1}, Ld7/j;->h(Lkd/q;Ljava/net/InetAddress;)Z

    move-result p1

    if-eqz p1, :cond_4a

    goto :goto_51

    :cond_4a
    iget-object p1, v0, Lpd/j;->b:Lld/h;

    if-eqz p1, :cond_51

    invoke-virtual {p1, p2}, Lld/h;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_51
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_51} :catch_51

    :catch_51
    :cond_51
    :goto_51
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
