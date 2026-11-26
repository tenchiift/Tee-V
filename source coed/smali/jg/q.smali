###### Class jg.q (jg.q)
.class public final synthetic Ljg/q;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lstudio/scillarium/ottnavigator/c;


# direct methods
.method public synthetic constructor <init>(ZLstudio/scillarium/ottnavigator/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Ljg/q;->a:Z

    iput-object p2, p0, Ljg/q;->b:Lstudio/scillarium/ottnavigator/c;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 16

    iget-boolean v0, p0, Ljg/q;->a:Z

    iget-object v1, p0, Ljg/q;->b:Lstudio/scillarium/ottnavigator/c;

    sget-object v2, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    sget-object v5, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->h()Z

    move-result v5

    sget-object v6, Log/a0;->c:Ljava/util/List;

    check-cast v6, Ljava/lang/Iterable;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_20
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v10, 0x0

    const/4 v11, 0x0

    if-eqz v7, :cond_a0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Log/a0$a;

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iget-boolean v9, v7, Log/a0$a;->n:Z

    if-eqz v9, :cond_43

    const-wide v12, 0xb5700000000L

    invoke-static {v12, v13, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_43
    iget-object v9, v7, Log/a0$a;->m:Lag/z;

    const-wide v12, 0xb6200000000L

    invoke-static {v12, v13, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v12}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    const-wide v12, 0xb6700000000L

    invoke-static {v12, v13, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v12}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_77

    iget-object v9, v7, Log/a0$a;->j:Log/m;

    if-eqz v9, :cond_66

    move-object v11, v9

    :cond_66
    invoke-virtual {v11}, Log/m;->a()Log/m$a;

    move-result-object v9

    invoke-virtual {v9}, Log/m$a;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_77

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_77
    new-instance v9, Ljava/util/ArrayList;

    invoke-static {v8}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v11

    invoke-direct {v9, v11}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v11

    :goto_84
    if-ge v10, v11, :cond_9c

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v10, v10, 0x1

    check-cast v12, Ljava/lang/String;

    if-eqz v5, :cond_98

    iget-object v13, v7, Log/a0$a;->d:Ljava/lang/String;

    const-string v14, ": "

    invoke-static {v13, v14, v12}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    :cond_98
    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_84

    :cond_9c
    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_20

    :cond_a0
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    sget-object v4, Lkg/g3;->Y0:Lkg/g3;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lkg/g3;->l(Z)Z

    move-result v4

    const/16 v12, 0x8

    if-eqz v4, :cond_129

    sget v4, Ljg/a;->b:I

    and-int/2addr v4, v12

    if-ne v4, v12, :cond_129

    sget-object v4, Lcg/l;->k:Lcg/l;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4, v11}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v4

    if-eqz v4, :cond_d7

    sget-object v6, Lag/g0;->c:Lcc/n;

    iget v6, v4, Lcg/w;->a:I

    int-to-long v6, v6

    const-wide/16 v8, 0x3e8

    mul-long v6, v6, v8

    const/4 v8, 0x3

    invoke-static {v8, v6, v7}, Landroidx/appcompat/app/q;->b(IJ)J

    move-result-wide v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sget-wide v13, Lag/g0;->a:J

    add-long/2addr v8, v13

    cmp-long v13, v6, v8

    if-gez v13, :cond_d8

    :cond_d7
    move-object v4, v11

    :cond_d8
    if-eqz v4, :cond_ee

    iget-object v4, v4, Lcg/w;->c:Ljava/util/Map;

    if-eqz v4, :cond_ee

    const-wide v6, 0xadb00000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_ef

    :cond_ee
    move-object v2, v11

    :goto_ef
    if-eqz v2, :cond_11e

    sget-object v4, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->c()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_101

    const-string v6, " ("

    const-string v7, ")"

    invoke-static {v2, v6, v4, v7}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_101
    invoke-static {}, Lvh/q1;->a()Z

    move-result v4

    if-eqz v4, :cond_10a

    const-string v4, "  \u2611 VPN"

    goto :goto_10c

    :cond_10a
    const-string v4, "  \u2610 VPN"

    :goto_10c
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_11e
    if-nez v0, :cond_14d

    new-instance v0, Ljg/u;

    invoke-direct {v0, v1, v10}, Ljg/u;-><init>(Lstudio/scillarium/ottnavigator/c;I)V

    invoke-static {v5, v0}, Lvh/y0;->a(ZLjg/u;)V

    goto :goto_14d

    :cond_129
    sget-boolean v0, Lkg/a;->n:Z

    if-eqz v0, :cond_14d

    sget-object v0, Lkg/f3;->m0:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->a()Z

    move-result v0

    const-string v2, "\u2611 VPN"

    if-eqz v0, :cond_144

    invoke-static {}, Lvh/q1;->a()Z

    move-result v0

    if-eqz v0, :cond_13e

    goto :goto_140

    :cond_13e
    const-string v2, "\u2610 VPN"

    :goto_140
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14d

    :cond_144
    invoke-static {}, Lvh/q1;->a()Z

    move-result v0

    if-eqz v0, :cond_14d

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_14d
    :goto_14d
    sget v0, Ljg/a;->b:I

    and-int/2addr v0, v5

    if-ne v0, v5, :cond_162

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f1303a0

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_162
    invoke-virtual {v1}, Landroidx/fragment/app/c;->q()Z

    move-result v0

    if-nez v0, :cond_16b

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :cond_16b
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v0, :cond_170

    move-object v0, v11

    :cond_170
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/c$d;->b:Landroid/widget/TextView;

    sget-boolean v2, Lvh/m1;->a:Z

    sget-object v2, Lkg/f3;->u:Lcg/z;

    invoke-virtual {v2}, Lcg/z;->d()I

    move-result v2

    if-nez v2, :cond_180

    const-string v2, " \u00b7 "

    :goto_17e
    move-object v4, v2

    goto :goto_183

    :cond_180
    const-string v2, "\n"

    goto :goto_17e

    :goto_183
    invoke-virtual {v1}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    if-eqz v2, :cond_192

    const v5, 0x7f040086

    invoke-static {v5, v2}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v2

    move v6, v2

    goto :goto_193

    :cond_192
    const/4 v6, 0x0

    :goto_193
    invoke-virtual {v1}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    if-eqz v2, :cond_1a2

    const v5, 0x7f04027c

    invoke-static {v5, v2}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v2

    move v5, v2

    goto :goto_1a3

    :cond_1a2
    const/4 v5, 0x0

    :goto_1a3
    const-wide v7, 0x3fd999999999999aL    # 0.4

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    const/4 v8, 0x0

    const/16 v9, 0x90

    invoke-static/range {v3 .. v9}, Lvh/m1;->r(Ljava/util/ArrayList;Ljava/lang/String;IILjava/lang/Double;Luc/f;I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v0, :cond_1bb

    move-object v0, v11

    :cond_1bb
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/c$d;->b:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eq v0, v12, :cond_1d6

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v0, :cond_1c8

    goto :goto_1c9

    :cond_1c8
    move-object v11, v0

    :goto_1c9
    iget-object v0, v11, Lstudio/scillarium/ottnavigator/c$d;->b:Landroid/widget/TextView;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1d2

    goto :goto_1d3

    :cond_1d2
    const/4 v10, 0x4

    :goto_1d3
    invoke-virtual {v0, v10}, Landroid/view/View;->setVisibility(I)V

    :cond_1d6
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
