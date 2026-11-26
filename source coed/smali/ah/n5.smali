###### Class ah.n5 (ah.n5)
.class public final synthetic Lah/n5;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lah/n5;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    iget v0, p0, Lah/n5;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    const/4 v6, 0x0

    const/4 v7, 0x1

    packed-switch v0, :pswitch_data_304

    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v0, "live"

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_26

    const p1, 0x7f13032f

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    :cond_26
    return-object p1

    :pswitch_27
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130485

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_37
    check-cast p1, Lkg/k;

    sget-object p1, Lah/r0;->a:Lah/r0$b;

    invoke-static {}, Lah/r0;->d()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_41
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

    const p1, 0x7f13014f

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcc/j;

    const-string v2, "0"

    invoke-direct {v1, v2, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x7f13002d

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lcc/j;

    const-string v5, "1"

    invoke-direct {v2, v5, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array p1, v3, [Lcc/j;

    aput-object v0, p1, v6

    aput-object v1, p1, v7

    aput-object v2, p1, v4

    invoke-static {p1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_88
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13048a

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcc/j;

    const-string v1, "prov"

    invoke-direct {v0, v1, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x7f130488

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcc/j;

    const-string v2, "name"

    invoke-direct {v1, v2, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array p1, v4, [Lcc/j;

    aput-object v0, p1, v6

    aput-object v1, p1, v7

    invoke-static {p1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_bb
    check-cast p1, Lkg/k;

    new-instance p1, Luc/f;

    const/16 v0, -0x2d0

    const/16 v1, 0x2d0

    invoke-direct {p1, v0, v1, v7}, Luc/d;-><init>(III)V

    const/16 v0, 0x1e

    invoke-static {p1, v0}, Luc/j;->u(Luc/d;I)Luc/d;

    move-result-object p1

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v0

    invoke-static {v0}, Ldc/a0;->c(I)I

    move-result v0

    const/16 v1, 0x10

    if-ge v0, v1, :cond_da

    const/16 v0, 0x10

    :cond_da
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1, v0}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {p1}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_e3
    move-object v0, p1

    check-cast v0, Luc/e;

    iget-boolean v0, v0, Luc/e;->c:Z

    if-eqz v0, :cond_12b

    move-object v0, p1

    check-cast v0, Luc/e;

    invoke-virtual {v0}, Luc/e;->nextInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, -0x80000000

    if-gt v3, v0, :cond_10b

    if-gez v0, :cond_10b

    int-to-long v3, v0

    const-wide/16 v5, -0x3e8

    mul-long v3, v3, v5

    invoke-static {v3, v4}, Lvh/j1;->i(J)Ljava/lang/String;

    move-result-object v0

    const-string v3, "- "

    :goto_106
    invoke-static {v3, v0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_127

    :cond_10b
    if-nez v0, :cond_11b

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v3, 0x7f13039e

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_127

    :cond_11b
    int-to-long v3, v0

    const-wide/16 v5, 0x3e8

    mul-long v3, v3, v5

    invoke-static {v3, v4}, Lvh/j1;->i(J)Ljava/lang/String;

    move-result-object v0

    const-string v3, "+ "

    goto :goto_106

    :goto_127
    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e3

    :cond_12b
    return-object v1

    :pswitch_12c
    check-cast p1, Lkg/k;

    const/16 p1, 0x581

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_135
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300e7

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_145
    check-cast p1, Lkg/k;

    sget-object p1, Lkg/e1;->x:Lkg/z0;

    const-string p1, "System intents"

    return-object p1

    :pswitch_14c
    check-cast p1, Lkg/k;

    sget-boolean v0, Lkg/v0$a;->o:Z

    if-eqz v0, :cond_15f

    iget-boolean p1, p1, Lkg/k;->f:Z

    if-eqz p1, :cond_15f

    sget-object p1, Lkg/g3;->R1:Lkg/g3;

    invoke-virtual {p1, v7}, Lkg/g3;->l(Z)Z

    move-result p1

    if-eqz p1, :cond_15f

    const/4 v6, 0x1

    :cond_15f
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_164
    check-cast p1, Lkg/k;

    const/16 p1, 0x15d

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_16d
    check-cast p1, Lkg/k;

    const-wide v0, 0x87eb00000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 p1, 0x31

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_17e
    check-cast p1, Lkg/k;

    const-wide v0, 0x890900000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300cd

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x890d00000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object p1

    :pswitch_19e
    check-cast p1, Lkg/k;

    const-wide v0, 0x871d00000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lgg/a;

    const/16 v0, 0x48

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_1b0
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1304bf

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1c0
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13011d

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1d0
    check-cast p1, Lkg/k;

    sget-object v0, Lkg/g3;->r0:Lkg/g3;

    invoke-virtual {v0, v7}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1e6

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v4, v2, :cond_1e6

    invoke-static {v3}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1f8

    :cond_1e6
    sget-object v2, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v0}, Lkg/g3;->v()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v0, v3}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    const-string v0, "Code invalid, cleared"

    invoke-static {p1, v0, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :cond_1f8
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1fb
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const-string p1, "\u2026"

    const v0, 0x7f13048b

    invoke-static {v0, p1}, Lcom/applovin/impl/mediation/ads/d;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_209
    check-cast p1, Lkg/k;

    const-string p1, "18+"

    return-object p1

    :pswitch_20e
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300af

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_21e
    check-cast p1, Lkg/k;

    const-wide v0, 0xb96f00000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lgg/a;

    const/16 v0, 0x4b

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_230
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130511

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_240
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x2b

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_24a
    check-cast p1, Lkg/k;

    const-string p1, "TvQuickActions"

    return-object p1

    :pswitch_24f
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/e;->c(Lkg/k;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :pswitch_256
    check-cast p1, Lfg/c;

    iget-wide v0, p1, Lfg/c;->h:J

    const v2, 0xea60

    int-to-long v2, v2

    sub-long/2addr v0, v2

    iget-wide v2, p1, Lfg/c;->g:J

    cmp-long p1, v0, v2

    if-ltz p1, :cond_266

    const/4 v6, 0x1

    :cond_266
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_26b
    check-cast p1, Lfh/c$a;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1302c6

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_27b
    check-cast p1, Lkg/k;

    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    new-instance v0, Landroid/content/Intent;

    const-string v5, "android.search.action.SEARCH_SETTINGS"

    invoke-direct {v0, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v5, "extra_launch_settings_from_app"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v5, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    sget-object v5, Lcc/r;->a:Lcc/r;

    new-instance v5, Landroid/content/Intent;

    const-string v8, "android.settings.SETTINGS"

    invoke-direct {v5, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v9, ":settings:show_fragment"

    const-string v10, "com.android.tv.settings.device.apps.SearchFragment"

    invoke-virtual {v5, v9, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    new-instance v9, Landroid/content/Intent;

    const-string v10, "android.settings.HOME_SETTINGS"

    invoke-direct {v9, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v10, Landroid/content/Intent;

    invoke-direct {v10, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-array v2, v2, [Landroid/content/Intent;

    aput-object v0, v2, v6

    aput-object v5, v2, v7

    aput-object v9, v2, v4

    aput-object v10, v2, v3

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2bd
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2d4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Intent;

    :try_start_2c9
    invoke-virtual {p1, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    const-string v2, "Find \'Searchable apps\' and enable"

    invoke-static {p1, v2, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V
    :try_end_2d1
    .catch Ljava/lang/Exception; {:try_start_2c9 .. :try_end_2d1} :catch_2d2

    goto :goto_2de

    :catch_2d2
    nop

    goto :goto_2bd

    :cond_2d4
    sget-boolean v0, Lvh/m1;->a:Z

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v0, 0x7f130195

    invoke-static {v0, p1, v1}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    :goto_2de
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_2e1
    check-cast p1, Lcg/l;

    iget-boolean p1, p1, Lcg/l;->b:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_2ea
    check-cast p1, Lah/q5$a;

    iget-object p1, p1, Lah/q5$a;->a:Lfg/c;

    iget-wide v0, p1, Lfg/c;->h:J

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    cmp-long p1, v0, v2

    if-gez p1, :cond_2fe

    const/4 v6, 0x1

    :cond_2fe
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_304
    .packed-switch 0x0
        :pswitch_2ea
        :pswitch_2e1
        :pswitch_27b
        :pswitch_26b
        :pswitch_256
        :pswitch_24f
        :pswitch_24a
        :pswitch_240
        :pswitch_230
        :pswitch_21e
        :pswitch_20e
        :pswitch_209
        :pswitch_1fb
        :pswitch_1d0
        :pswitch_1c0
        :pswitch_1b0
        :pswitch_19e
        :pswitch_17e
        :pswitch_16d
        :pswitch_164
        :pswitch_14c
        :pswitch_145
        :pswitch_135
        :pswitch_12c
        :pswitch_bb
        :pswitch_88
        :pswitch_41
        :pswitch_37
        :pswitch_27
    .end packed-switch
.end method
