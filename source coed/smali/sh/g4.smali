###### Class sh.g4 (sh.g4)
.class public final Lsh/g4;
.super Lsh/d;


# instance fields
.field public final e:Z

.field public final f:Lng/c;

.field public final g:Lng/e;

.field public final h:Lpc/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/p<",
            "Lng/e;",
            "Lng/c;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final i:Lpc/q;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/q<",
            "Lng/h;",
            "Lng/e;",
            "Lng/c;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final j:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final k:Z

.field public final l:Lcc/n;


# direct methods
.method public synthetic constructor <init>(Lng/c;Lng/e;Lpc/p;Lpc/q;I)V
    .registers 16

    and-int/lit8 v0, p5, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    move-object v4, v1

    goto :goto_8

    :cond_7
    move-object v4, p1

    :goto_8
    and-int/lit8 p1, p5, 0x4

    if-eqz p1, :cond_e

    move-object v5, v1

    goto :goto_f

    :cond_e
    move-object v5, p2

    :goto_f
    const/4 v9, 0x1

    const/4 v3, 0x0

    const/4 v8, 0x0

    move-object v2, p0

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v2 .. v9}, Lsh/g4;-><init>(ZLng/c;Lng/e;Lpc/p;Lpc/q;Lsh/w1;Z)V

    return-void
.end method

.method public constructor <init>(ZLng/c;Lng/e;Lpc/p;Lpc/q;Lsh/w1;Z)V
    .registers 9

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lsh/d;-><init>(I)V

    iput-boolean p1, p0, Lsh/g4;->e:Z

    iput-object p2, p0, Lsh/g4;->f:Lng/c;

    iput-object p3, p0, Lsh/g4;->g:Lng/e;

    iput-object p4, p0, Lsh/g4;->h:Lpc/p;

    iput-object p5, p0, Lsh/g4;->i:Lpc/q;

    iput-object p6, p0, Lsh/g4;->j:Lpc/a;

    iput-boolean p7, p0, Lsh/g4;->k:Z

    new-instance p1, Lag/d;

    const/16 p2, 0x12

    invoke-direct {p1, p2}, Lag/d;-><init>(I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Lsh/g4;->l:Lcc/n;

    return-void
.end method


# virtual methods
.method public final f(Lkg/e3;)Z
    .registers 3

    sget-object v0, Lkg/e3;->m:Lkg/e3;

    if-ne p1, v0, :cond_6

    const/4 p1, 0x1

    return p1

    :cond_6
    const/4 p1, 0x0

    return p1
.end method

.method public final h()I
    .registers 2

    iget-object v0, p0, Lsh/g4;->l:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_12

    const v0, 0x7f0d01cd

    return v0

    :cond_12
    const v0, 0x7f0d01cc

    return v0
.end method

.method public final k()I
    .registers 2

    const v0, 0x7f0a12a1

    return v0
.end method

.method public final m(Landroid/app/Activity;)V
    .registers 4

    new-instance v0, Ljg/q0;

    const/4 v1, 0x7

    invoke-direct {v0, v1, p0, p1}, Ljg/q0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lsh/d;->e(Landroid/app/Activity;)V

    new-instance v1, Lah/x2;

    invoke-direct {v1, p1, p0, v0}, Lah/x2;-><init>(Landroid/app/Activity;Lsh/g4;Ljg/q0;)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method

.method public final o(Landroid/app/Activity;)Lng/c;
    .registers 11

    const/16 v0, 0x18

    const/4 v1, 0x0

    iget-object v2, p0, Lsh/g4;->f:Lng/c;

    if-eqz v2, :cond_e

    invoke-static {v0, p1, v2, v1, v1}, Lng/b;->a(ILandroid/app/Activity;Lng/c;Lpc/a;Lpc/l;)Z

    move-result v3

    if-nez v3, :cond_e

    return-object v2

    :cond_e
    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    sget-object v3, Lah/e2;->d:Lah/p2;

    const-string v4, "126"

    invoke-static {v3, v4}, Lah/p2;->j(Lah/p2;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-static {v2, v1, v3, v4}, Lah/i0;->g(Lah/i0;Ljava/lang/String;Ljava/lang/String;I)Lng/c;

    move-result-object v3

    const/16 v5, 0x2e

    const/4 v6, 0x0

    if-eqz v3, :cond_34

    invoke-static {v2, v3, v6, v5}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_34

    goto :goto_8b

    :cond_34
    const-string v3, "117"

    invoke-static {v3}, Lah/p2;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v1, v3, v4}, Lah/i0;->g(Lah/i0;Ljava/lang/String;Ljava/lang/String;I)Lng/c;

    move-result-object v3

    if-eqz v3, :cond_5e

    invoke-static {v2, v3, v6, v5}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_5e

    sget-object v7, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->j()Z

    move-result v7

    if-nez v7, :cond_8b

    iget-object v7, v3, Lng/c;->a:Log/i;

    sget-object v8, Log/i;->i:Log/i;

    if-eq v7, v8, :cond_5e

    goto :goto_8b

    :cond_5e
    sget-object v3, Lkg/g3;->L1:Lkg/g3;

    invoke-virtual {v3, v4}, Lkg/g3;->l(Z)Z

    move-result v3

    if-nez v3, :cond_82

    sget-object v3, Lng/b;->a:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lng/c;

    invoke-static {v2, v4, v6, v5}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_82

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lng/c;

    goto :goto_8b

    :cond_82
    sget-object v2, Lng/b;->b:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lng/c;

    :cond_8b
    :goto_8b
    invoke-static {v0, p1, v3, v1, v1}, Lng/b;->a(ILandroid/app/Activity;Lng/c;Lpc/a;Lpc/l;)Z

    move-result p1

    if-nez p1, :cond_92

    return-object v3

    :cond_92
    sget-object p1, Lng/b;->b:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lng/c;

    return-object p1
.end method
