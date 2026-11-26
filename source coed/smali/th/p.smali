###### Class th.p (th.p)
.class public final Lth/p;
.super Lth/c;


# instance fields
.field public final i:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lpc/a;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lpc/a<",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Lth/c;-><init>(Landroid/app/Activity;Lpc/a;)V

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const p2, 0x7f1300be

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lth/p;->i:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final i()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lth/p;->i:Ljava/lang/String;

    return-object v0
.end method

.method public final r(Ljava/util/ArrayList;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->k()Z

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1}, Lah/k5;->b(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_14
    :goto_14
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcg/v$a;

    iget-byte v3, v2, Lcg/v$a;->b:B

    iget-object v2, v2, Lcg/v$a;->f:Lfg/c;

    const/4 v4, 0x1

    if-eq v3, v4, :cond_2a

    const/4 v4, 0x2

    if-ne v3, v4, :cond_14

    :cond_2a
    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->e:Lah/i0;

    iget-object v4, v2, Lfg/c;->i:Ljava/lang/String;

    invoke-static {v3, v4}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v3

    if-nez v3, :cond_3a

    goto :goto_14

    :cond_3a
    if-nez v0, :cond_42

    invoke-virtual {v3}, Lng/e;->r()Z

    move-result v3

    if-nez v3, :cond_14

    :cond_42
    new-instance v3, Lng/h;

    invoke-direct {v3, v2}, Lng/h;-><init>(Lfg/c;)V

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_4b
    return-void
.end method
