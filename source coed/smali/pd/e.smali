###### Class pd.e (pd.e)
.class public final Lpd/e;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lpd/d;

.field public final synthetic b:Ljava/net/InetAddress;


# direct methods
.method public constructor <init>(Lpd/d;Ljava/net/InetAddress;)V
    .registers 3

    iput-object p1, p0, Lpd/e;->a:Lpd/d;

    iput-object p2, p0, Lpd/e;->b:Ljava/net/InetAddress;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "IP version mismatch:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lpd/e;->b:Ljava/net/InetAddress;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lpd/e;->a:Lpd/d;

    iget-object v1, v1, Lpd/d;->c:Lpd/q;

    iget-object v1, v1, Lpd/q;->a:Ljava/net/InterfaceAddress;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
