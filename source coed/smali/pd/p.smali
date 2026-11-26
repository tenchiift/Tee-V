###### Class pd.p (pd.p)
.class public final Lpd/p;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lpd/q;

.field public final synthetic b:Lkd/q;


# direct methods
.method public constructor <init>(Lpd/q;Lkd/q;)V
    .registers 3

    iput-object p1, p0, Lpd/p;->a:Lpd/q;

    iput-object p2, p0, Lpd/p;->b:Lkd/q;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "send from "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lpd/p;->a:Lpd/q;

    iget-object v1, v1, Lpd/q;->a:Ljava/net/InterfaceAddress;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ":\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lpd/p;->b:Lkd/q;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
