###### Class pd.l (pd.l)
.class public final Lpd/l;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lpd/j;


# direct methods
.method public constructor <init>(Lpd/j;)V
    .registers 2

    iput-object p1, p0, Lpd/l;->a:Lpd/j;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    new-instance v0, Lkd/k$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lkd/k$a;-><init>(I)V

    new-instance v1, Lnd/c;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lnd/c;-><init>(Lnd/c$b;Lnd/c;)V

    new-instance v3, Lkd/k;

    invoke-direct {v3, v0, v1}, Lkd/k;-><init>(Lkd/k$a;Lnd/c;)V

    new-instance v1, Lnd/e;

    new-instance v4, Lnd/d;

    invoke-direct {v4, v3, v2}, Lnd/d;-><init>(Lkd/j;Ljava/net/InetAddress;)V

    invoke-direct {v1, v3, v4}, Lnd/e;-><init>(Lkd/k;Lnd/d;)V

    const-string v2, "M-SEARCH"

    iput-object v2, v0, Lkd/k$a;->a:Ljava/lang/String;

    const-string v2, "*"

    iput-object v2, v0, Lkd/k$a;->b:Ljava/lang/String;

    iget-object v0, p0, Lpd/l;->a:Lpd/j;

    iget-object v0, v0, Lpd/j;->c:Lpd/q;

    iget-object v0, v0, Lpd/q;->f:Lpd/a;

    iget-object v0, v0, Lpd/a;->c:Ljava/lang/String;

    const-string v2, "HOST"

    invoke-interface {v3, v2, v0}, Lkd/j;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "MAN"

    const-string v2, "\"ssdp:discover\""

    invoke-interface {v3, v0, v2}, Lkd/j;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "MX"

    const-string v2, "1"

    invoke-interface {v3, v0, v2}, Lkd/j;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ST"

    const-string v2, "ssdp:all"

    invoke-interface {v3, v0, v2}, Lkd/j;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method
