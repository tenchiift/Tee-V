###### Class ed.w (ed.w)
.class public Led/w;
.super Lzc/a;

# interfaces
.implements Lic/d;


# instance fields
.field public final d:Lgc/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lgc/d<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lgc/d;Lgc/f;)V
    .registers 4

    const/4 v0, 0x1

    invoke-direct {p0, p2, v0}, Lzc/a;-><init>(Lgc/f;Z)V

    iput-object p1, p0, Led/w;->d:Lgc/d;

    return-void
.end method


# virtual methods
.method public final W()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final getCallerFrame()Lic/d;
    .registers 3

    iget-object v0, p0, Led/w;->d:Lgc/d;

    instance-of v1, v0, Lic/d;

    if-eqz v1, :cond_9

    check-cast v0, Lic/d;

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public y(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Led/w;->d:Lgc/d;

    invoke-static {v0}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object v0

    invoke-static {p1}, Lb5/i;->f(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Led/i;->a(Lgc/d;Ljava/lang/Object;)V

    return-void
.end method

.method public z(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Led/w;->d:Lgc/d;

    invoke-static {p1}, Lb5/i;->f(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Lgc/d;->resumeWith(Ljava/lang/Object;)V

    return-void
.end method
