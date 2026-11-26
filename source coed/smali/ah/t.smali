###### Class ah.t (ah.t)
.class public final synthetic Lah/t;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lah/t;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lah/t;->a:I

    const/4 v1, 0x5

    const-string v2, "\u2026"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    packed-switch v0, :pswitch_data_29e

    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const p1, 0x7f1303f2

    invoke-static {p1, v2}, Lcom/applovin/impl/mediation/ads/d;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_19
    check-cast p1, Lkg/k;

    iget-boolean p1, p1, Lkg/k;->e:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_22
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x5f

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_2c
    check-cast p1, Lkg/k;

    iget-boolean p1, p1, Lkg/k;->i:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_35
    check-cast p1, Lkg/k;

    sget-object v0, Lkg/g3;->D1:Lkg/g3;

    invoke-virtual {v0, v5}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    invoke-static {p1}, Log/j;->a(Landroid/content/Context;)V

    :cond_44
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_47
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x44

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_51
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300cb

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_61
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13004e

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_71
    check-cast p1, Lkg/k;

    const/16 p1, 0x198

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_7a
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130485

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_8a
    check-cast p1, Lkg/k;

    iget-boolean v0, p1, Lkg/k;->g:Z

    if-eqz v0, :cond_91

    goto :goto_eb

    :cond_91
    iget-boolean p1, p1, Lkg/k;->h:Z

    if-eqz p1, :cond_96

    goto :goto_eb

    :cond_96
    sget-object p1, Lkg/f3;->X:Lcg/z;

    invoke-virtual {p1}, Lcg/z;->a()Z

    move-result p1

    if-eqz p1, :cond_9f

    goto :goto_ea

    :cond_9f
    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->e:Lah/i0;

    invoke-static {p1, v1}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    instance-of v0, p1, Ljava/util/Collection;

    if-eqz v0, :cond_ba

    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_ba

    goto :goto_eb

    :cond_ba
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_be
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_eb

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/c;

    iget-object v1, v0, Lng/c;->b:Ljava/lang/String;

    const/16 v2, 0x7c

    invoke-static {v1, v2}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v1

    if-eqz v1, :cond_d5

    goto :goto_ea

    :cond_d5
    iget-object v1, v0, Lng/c;->b:Ljava/lang/String;

    const/16 v2, 0x5b

    invoke-static {v1, v2}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v1

    if-eqz v1, :cond_e0

    goto :goto_ea

    :cond_e0
    iget-object v0, v0, Lng/c;->b:Ljava/lang/String;

    const/16 v1, 0x3a

    invoke-static {v0, v1}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v0

    if-eqz v0, :cond_be

    :goto_ea
    const/4 v4, 0x1

    :cond_eb
    :goto_eb
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_f0
    check-cast p1, Lkg/k;

    const-string p1, "HTTP User-Agent"

    return-object p1

    :pswitch_f5
    check-cast p1, Lkg/k;

    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->k()Z

    move-result v0

    if-nez v0, :cond_140

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_140

    :try_start_105
    iget-object v0, p1, Lkg/k;->a:Landroid/app/Activity;

    instance-of v2, v0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    if-eqz v2, :cond_10e

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    goto :goto_10f

    :cond_10e
    move-object v0, v3

    :goto_10f
    const/16 v2, 0x3f8

    if-eqz v0, :cond_11d

    new-instance v4, La3/b;

    invoke-direct {v4, p1, v1}, La3/b;-><init>(Ljava/lang/Object;I)V

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->i:Landroid/util/SparseArray;

    invoke-virtual {v0, v2, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_11d
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT_TREE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x41

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    iget-object v1, p1, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_12e
    .catch Landroid/content/ActivityNotFoundException; {:try_start_105 .. :try_end_12e} :catch_13c
    .catch Ljava/lang/Exception; {:try_start_105 .. :try_end_12e} :catch_12f

    goto :goto_14d

    :catch_12f
    sget-boolean v0, Lvh/m1;->a:Z

    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v0, 0x7f130195

    invoke-static {v0, p1, v3}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    goto :goto_14d

    :catch_13c
    invoke-static {p1}, Lvh/t;->a(Lkg/k;)V

    goto :goto_14d

    :cond_140
    invoke-static {}, Lvh/p;->k()Z

    move-result v0

    if-eqz v0, :cond_14a

    invoke-static {p1}, Lvh/t;->b(Lkg/k;)V

    goto :goto_14d

    :cond_14a
    invoke-static {p1}, Lvh/t;->a(Lkg/k;)V

    :goto_14d
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_150
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130490

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f1302eb

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ": "

    invoke-static {p1, v1, v0, v2}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_171
    check-cast p1, Lkg/k;

    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    instance-of v0, p1, Lstudio/scillarium/ottnavigator/MainActivity;

    if-eqz v0, :cond_17c

    move-object v3, p1

    check-cast v3, Lstudio/scillarium/ottnavigator/MainActivity;

    :cond_17c
    if-eqz v3, :cond_189

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/MainActivity;->p()Lstudio/scillarium/ottnavigator/c;

    move-result-object p1

    if-eqz p1, :cond_189

    sget-object v0, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    invoke-virtual {p1, v4, v4}, Lstudio/scillarium/ottnavigator/c;->m0(ZZ)V

    :cond_189
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_18c
    check-cast p1, Lkg/k;

    const-wide v0, 0x884400000000L

    invoke-static {v0, v1, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 p1, 0x4ee

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_19d
    check-cast p1, Lkg/k;

    const-wide v0, 0x89aa00000000L

    invoke-static {v0, v1, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300ad

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x89ae00000000L

    invoke-static {v0, v1, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const v0, 0x7f1300b9

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x89be00000000L

    invoke-static {v1, v2, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string v1, " ("

    const-string v2, ")"

    invoke-static {p1, v1, v0, v2}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1d8
    check-cast p1, Lkg/k;

    const-wide v0, 0x88e400000000L

    invoke-static {v0, v1, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 p1, 0x68d

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_1e9
    check-cast p1, Lkg/k;

    iget-boolean p1, p1, Lkg/k;->h:Z

    xor-int/2addr p1, v5

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_1f3
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130152

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_203
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300e9

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_213
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130329

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_223
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130494

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_233
    check-cast p1, Lkg/k;

    const/16 p1, 0x151

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_23c
    check-cast p1, Lkg/k;

    const-wide v0, 0xb86c00000000L

    invoke-static {v0, v1, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 p1, 0x218

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_24d
    check-cast p1, Lkg/k;

    const-wide v0, 0xb92d00000000L

    invoke-static {v0, v1, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p1, Lkg/k;->a:Landroid/app/Activity;

    iget-object p1, p1, Lkg/k;->j:Lpc/a;

    new-instance v1, Lmg/h;

    const/16 v2, 0xa

    invoke-direct {v1, v0, v3, p1, v2}, Lmg/h;-><init>(Landroid/app/Activity;Ljava/lang/String;Lpc/a;I)V

    invoke-virtual {v1}, Lmg/h;->e()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_268
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130045

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_278
    check-cast p1, Lkg/k;

    const p1, -0x5f5f10

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_282
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 p1, 0x1f4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v1, Lah/s;

    invoke-direct {v1, v4}, Lah/s;-><init>(I)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Lah/e2;->e(Ljava/lang/Number;Lpc/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_29e
    .packed-switch 0x0
        :pswitch_282
        :pswitch_278
        :pswitch_268
        :pswitch_24d
        :pswitch_23c
        :pswitch_233
        :pswitch_223
        :pswitch_213
        :pswitch_203
        :pswitch_1f3
        :pswitch_1e9
        :pswitch_1d8
        :pswitch_19d
        :pswitch_18c
        :pswitch_171
        :pswitch_150
        :pswitch_f5
        :pswitch_f0
        :pswitch_8a
        :pswitch_7a
        :pswitch_71
        :pswitch_61
        :pswitch_51
        :pswitch_47
        :pswitch_35
        :pswitch_2c
        :pswitch_22
        :pswitch_19
    .end packed-switch
.end method
