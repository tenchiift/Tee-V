###### Class ah.k2 (ah.k2)
.class public final Lah/k2;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "studio.scillarium.ottnavigator.model.PostProcessChannelsTask$placeShortcutsApi25$result$1"
    f = "PostProcessChannelsTask.kt"
    l = {
        0x52
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:I

.field public final synthetic b:Lstudio/scillarium/ottnavigator/b;

.field public final synthetic c:Lh3/g;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/b;Lh3/g;Lgc/d;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lstudio/scillarium/ottnavigator/b;",
            "Lh3/g;",
            "Lgc/d<",
            "-",
            "Lah/k2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lah/k2;->b:Lstudio/scillarium/ottnavigator/b;

    iput-object p2, p0, Lah/k2;->c:Lh3/g;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "*>;)",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    new-instance p1, Lah/k2;

    iget-object v0, p0, Lah/k2;->b:Lstudio/scillarium/ottnavigator/b;

    iget-object v1, p0, Lah/k2;->c:Lh3/g;

    invoke-direct {p1, v0, v1, p2}, Lah/k2;-><init>(Lstudio/scillarium/ottnavigator/b;Lh3/g;Lgc/d;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Lah/k2;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Lah/k2;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Lah/k2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iget v0, p0, Lah/k2;->a:I

    const/4 v1, 0x1

    if-eqz v0, :cond_1c

    if-ne v0, v1, :cond_b

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    return-object p1

    :cond_b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-wide v0, 0x162c00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1c
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, Lah/k2;->b:Lstudio/scillarium/ottnavigator/b;

    invoke-static {p1}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object p1

    iput v1, p0, Lah/k2;->a:I

    iget-object v0, p0, Lah/k2;->c:Lh3/g;

    invoke-interface {p1, v0, p0}, Ly2/d;->c(Lh3/g;Lic/i;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_32

    return-object v0

    :cond_32
    return-object p1
.end method
