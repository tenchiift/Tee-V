###### Class pd.k (pd.k)
.class public final Lpd/k;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lpd/j;

.field public final synthetic b:Ljava/net/InetAddress;

.field public final synthetic c:Lnd/f;


# direct methods
.method public constructor <init>(Lpd/j;Ljava/net/InetAddress;Lnd/f;)V
    .registers 4

    iput-object p1, p0, Lpd/k;->a:Lpd/j;

    iput-object p2, p0, Lpd/k;->b:Ljava/net/InetAddress;

    iput-object p3, p0, Lpd/k;->c:Lnd/f;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "receive ssdp search response from "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lpd/k;->b:Ljava/net/InetAddress;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lpd/k;->a:Lpd/j;

    iget-object v1, v1, Lpd/j;->c:Lpd/q;

    iget-object v1, v1, Lpd/q;->a:Ljava/net/InterfaceAddress;

    invoke-virtual {v1}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ":\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lpd/k;->c:Lnd/f;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
