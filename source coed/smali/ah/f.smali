###### Class ah.f (ah.f)
.class public final synthetic Lah/f;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lah/f;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lah/f;->a:I

    const-string v1, "\u2026"

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_2be

    check-cast p1, Lkg/k;

    const/16 p1, 0x2ec

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_14
    check-cast p1, Lkg/k;

    const/16 p1, 0xd4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_1d
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130176

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_2d
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130339

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_3d
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/n1;->a(Lkg/k;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_45
    check-cast p1, Lkg/k;

    const/16 p1, 0x2b

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_4e
    check-cast p1, Lkg/k;

    iget-boolean v0, p1, Lkg/k;->h:Z

    if-nez v0, :cond_61

    iget-boolean p1, p1, Lkg/k;->g:Z

    if-nez p1, :cond_61

    sget-object p1, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->h()Z

    move-result p1

    if-eqz p1, :cond_61

    const/4 v3, 0x1

    :cond_61
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_66
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x37

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_70
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13011e

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_80
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130189

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_90
    check-cast p1, Lkg/k;

    iget-boolean p1, p1, Lkg/k;->h:Z

    xor-int/2addr p1, v4

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_9a
    check-cast p1, Lkg/k;

    iget-object v0, p1, Lkg/k;->a:Landroid/app/Activity;

    iget-object p1, p1, Lkg/k;->j:Lpc/a;

    sget-object v1, Lvh/p;->a:Lcc/n;

    sget-object v1, Lvh/p;->n:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    sget-object v2, Lkg/f3;->P:Lcg/z;

    invoke-virtual {v2}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_be

    const-string v5, ","

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x6

    invoke-static {v2, v5, v3, v6}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v2

    goto :goto_c0

    :cond_be
    sget-object v2, Ldc/u;->a:Ldc/u;

    :goto_c0
    new-instance v3, Llh/t;

    new-instance v5, Lah/v3;

    invoke-direct {v5, p1, v4}, Lah/v3;-><init>(Lpc/a;I)V

    new-instance p1, Lah/j;

    const/16 v4, 0x13

    invoke-direct {p1, v4}, Lah/j;-><init>(I)V

    invoke-direct {v3, v0, v1, v5, p1}, Llh/t;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lpc/l;)V

    check-cast v1, Ljava/lang/Iterable;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_dc
    :goto_dc
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_f5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lvh/p$a;

    iget-object v5, v5, Lvh/p$a;->a:Ljava/lang/String;

    invoke-interface {v2, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_dc

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_dc

    :cond_f5
    new-instance v1, Lkg/d1;

    invoke-direct {v1, v0, v2}, Lkg/d1;-><init>(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v3, p1, v1}, Llh/t;->b(Ljava/util/Collection;Lpc/p;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_100
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1302e4

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f13047b

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ": "

    invoke-static {p1, v1, v0}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_121
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300dd

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_131
    check-cast p1, Lkg/k;

    const-wide v0, 0x8a3d00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->g()Z

    move-result p1

    if-eqz p1, :cond_14e

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-lt p1, v0, :cond_14e

    sget-boolean p1, Lkg/v0$a;->i:Z

    if-eqz p1, :cond_14e

    const/4 v3, 0x1

    :cond_14e
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_153
    check-cast p1, Lkg/k;

    const-wide v0, 0x891f00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300ce

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x892300000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const v0, 0x7f1303e4

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x893300000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string v1, " ("

    const-string v2, ")"

    invoke-static {p1, v1, v0, v2}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_18e
    check-cast p1, Lkg/k;

    const-wide v0, 0x884d00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130492

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x885100000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object p1

    :pswitch_1ae
    check-cast p1, Lkg/k;

    iget-boolean v0, p1, Lkg/k;->h:Z

    if-eqz v0, :cond_1b5

    goto :goto_1c7

    :cond_1b5
    iget-boolean p1, p1, Lkg/k;->g:Z

    if-eqz p1, :cond_1c6

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result p1

    if-eqz p1, :cond_1c6

    goto :goto_1c7

    :cond_1c6
    const/4 v3, 0x1

    :goto_1c7
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_1cc
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13045c

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1dc
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const p1, 0x7f13012a

    invoke-static {p1, v1}, Lcom/applovin/impl/mediation/ads/d;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1e8
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130156

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1f8
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130180

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcc/j;

    const-string v1, "-1"

    invoke-direct {v0, v1, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x7f130187

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcc/j;

    const-string v2, "0"

    invoke-direct {v1, v2, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x2

    new-array p1, p1, [Lcc/j;

    aput-object v0, p1, v3

    aput-object v1, p1, v4

    invoke-static {p1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_22c
    check-cast p1, Lkg/k;

    const-wide v0, 0xb76c00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p1, Lkg/k;->a:Landroid/app/Activity;

    iget-object p1, p1, Lkg/k;->j:Lpc/a;

    new-instance v1, Lmg/h;

    const/4 v2, 0x0

    const/16 v3, 0xc

    invoke-direct {v1, v0, v2, p1, v3}, Lmg/h;-><init>(Landroid/app/Activity;Ljava/lang/String;Lpc/a;I)V

    invoke-virtual {v1, v4}, Lmg/h;->f(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_248
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const p1, 0x7f130469

    invoke-static {p1, v1}, Lcom/applovin/impl/mediation/ads/d;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_254
    check-cast p1, Lkg/k;

    sget-object p1, Lvh/f1;->C:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    :pswitch_25f
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130056

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_26f
    check-cast p1, Lah/d1$a;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const-wide v0, 0x195800000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_281
    check-cast p1, Lah/q5$a;

    iget-boolean p1, p1, Lah/q5$a;->b:Z

    xor-int/2addr p1, v4

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_28b
    check-cast p1, Lah/d1$a;

    invoke-interface {p1}, Lah/d1$a;->g()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_293
    check-cast p1, Lcg/v$a;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    iget-object v1, p1, Lcg/v$a;->f:Lfg/c;

    iget-object v1, v1, Lfg/c;->i:Ljava/lang/String;

    invoke-static {v0, v1}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v0

    if-nez v0, :cond_2a7

    goto :goto_2b9

    :cond_2a7
    iget-boolean v1, v0, Lng/e;->k:Z

    if-eqz v1, :cond_2b9

    invoke-virtual {v0}, Lng/e;->p()J

    move-result-wide v0

    iget-object p1, p1, Lcg/v$a;->f:Lfg/c;

    iget-wide v5, p1, Lfg/c;->g:J

    cmp-long p1, v0, v5

    if-lez p1, :cond_2b8

    goto :goto_2b9

    :cond_2b8
    const/4 v3, 0x1

    :cond_2b9
    :goto_2b9
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_data_2be
    .packed-switch 0x0
        :pswitch_293
        :pswitch_28b
        :pswitch_281
        :pswitch_26f
        :pswitch_25f
        :pswitch_254
        :pswitch_248
        :pswitch_22c
        :pswitch_1f8
        :pswitch_1e8
        :pswitch_1dc
        :pswitch_1cc
        :pswitch_1ae
        :pswitch_18e
        :pswitch_153
        :pswitch_131
        :pswitch_121
        :pswitch_100
        :pswitch_9a
        :pswitch_90
        :pswitch_80
        :pswitch_70
        :pswitch_66
        :pswitch_4e
        :pswitch_45
        :pswitch_3d
        :pswitch_2d
        :pswitch_1d
        :pswitch_14
    .end packed-switch
.end method

###### Class kg.d1 (kg.d1)
.class public final synthetic Lkg/d1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Ljava/util/List;

.field public final synthetic b:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ljava/util/List;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lkg/d1;->a:Ljava/util/List;

    iput-object p1, p0, Lkg/d1;->b:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    check-cast p1, Ljava/util/Collection;

    check-cast p2, Ljava/util/Collection;

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iget-object v1, p0, Lkg/d1;->a:Ljava/util/List;

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v0, v1}, Ljava/util/AbstractCollection;->addAll(Ljava/util/Collection;)Z

    check-cast p1, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_31

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lvh/p$a;

    iget-object v2, v2, Lvh/p$a;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    :cond_31
    invoke-virtual {v0, v1}, Ljava/util/AbstractCollection;->addAll(Ljava/util/Collection;)Z

    check-cast p2, Ljava/lang/Iterable;

    new-instance p1, Ljava/util/ArrayList;

    invoke-static {p2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-direct {p1, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_43
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_55

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvh/p$a;

    iget-object v1, v1, Lvh/p$a;->a:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_43

    :cond_55
    invoke-static {p1}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/AbstractCollection;->removeAll(Ljava/util/Collection;)Z

    sget-object p1, Lkg/f3;->P:Lcg/z;

    const/4 v4, 0x0

    const/16 v5, 0x3e

    const-string v1, ","

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcg/z;->e(Ljava/lang/Object;)V

    sget-boolean p1, Lvh/m1;->a:Z

    iget-object p1, p0, Lkg/d1;->b:Landroid/app/Activity;

    invoke-static {p1}, Lvh/m1;->o(Landroid/app/Activity;)Lstudio/scillarium/ottnavigator/c;

    move-result-object p1

    if-eqz p1, :cond_7b

    const/4 p2, 0x3

    const/4 v0, 0x0

    invoke-static {p1, v0, v0, p2}, Lstudio/scillarium/ottnavigator/c;->k0(Lstudio/scillarium/ottnavigator/c;ZZI)V

    :cond_7b
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
