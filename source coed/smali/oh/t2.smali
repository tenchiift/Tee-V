###### Class oh.t2 (oh.t2)
.class public final Loh/t2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Loh/s2;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Ljava/lang/String;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Loh/s2;Ljava/lang/String;Lpc/l;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Loh/s2;",
            "Ljava/lang/String;",
            "Lpc/l<",
            "-",
            "Ljava/lang/String;",
            "Lcc/r;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/t2;->a:Loh/s2;

    iput-object p2, p0, Loh/t2;->b:Ljava/lang/String;

    iput-object p3, p0, Loh/t2;->c:Lpc/l;

    iput-object p4, p0, Loh/t2;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    sget-object v0, Log/a0;->a:Log/a0;

    iget-object v0, p0, Loh/t2;->b:Ljava/lang/String;

    invoke-static {v0}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v0

    if-eqz v0, :cond_22

    iget-object v1, p0, Loh/t2;->a:Loh/s2;

    iput-object v0, v1, Loh/s2;->W:Log/v;

    invoke-virtual {v1}, Loh/s2;->a0()V

    invoke-virtual {v1}, Loh/s2;->V()V

    iget-object v0, p0, Loh/t2;->c:Lpc/l;

    iget-object v2, p0, Loh/t2;->d:Ljava/lang/String;

    invoke-interface {v0, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Loh/s2;->Y(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :cond_22
    new-instance v0, Ljava/lang/IllegalStateException;

    const-wide v1, 0x6a7500000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
