###### Class bg.d (bg.d)
.class public final synthetic Lbg/d;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lbg/d;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    iget v0, p0, Lbg/d;->a:I

    const/4 v1, 0x3

    const/4 v2, 0x0

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x1

    packed-switch v0, :pswitch_data_290

    check-cast p1, Lkg/k;

    sget-boolean p1, Lkg/v0$a;->o:Z

    if-eqz p1, :cond_1a

    sget-object p1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p1

    if-eqz p1, :cond_1a

    const/4 v4, 0x1

    :cond_1a
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_1f
    check-cast p1, Lkg/k;

    sget-object p1, Lkg/g3;->k0:Lkg/g3;

    invoke-virtual {p1}, Lkg/g3;->p()I

    move-result p1

    if-ne p1, v1, :cond_2a

    const/4 v4, 0x1

    :cond_2a
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_2f
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300e8

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_3f
    check-cast p1, Lkg/k;

    const-string p1, "DVR"

    return-object p1

    :pswitch_44
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13049c

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_54
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130479

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_64
    check-cast p1, Lkg/k;

    sget-boolean p1, Lvh/m1;->a:Z

    sget-object p1, Lkg/f3;->H:Lcg/z;

    invoke-virtual {p1}, Lcg/z;->d()I

    move-result p1

    sub-int/2addr p1, v5

    invoke-static {p1}, Lvh/m1;->s(I)I

    move-result p1

    new-instance v0, Lgg/a;

    invoke-direct {v0, p1}, Lgg/a;-><init>(I)V

    return-object v0

    :pswitch_79
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130180

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcc/j;

    const-string v2, "-1"

    invoke-direct {v0, v2, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x7f130074

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lcc/j;

    const-string v3, "0"

    invoke-direct {v2, v3, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x7f1301eb

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v3, Lcc/j;

    const-string v6, "1"

    invoke-direct {v3, v6, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array p1, v1, [Lcc/j;

    aput-object v0, p1, v4

    aput-object v2, p1, v5

    const/4 v0, 0x2

    aput-object v3, p1, v0

    invoke-static {p1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_c1
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1301dd

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_d1
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300e2

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_e1
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1304be

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_f1
    check-cast p1, Lkg/k;

    sget-object p1, Lkg/e1;->x:Lkg/z0;

    const/16 p1, 0x69f

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_fc
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1302e4

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f130428

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, " (\u2190 "

    const-string v2, ")"

    invoke-static {p1, v1, v0, v2}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_11f
    check-cast p1, Lkg/k;

    const-wide v0, 0x875400000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-nez v0, :cond_167

    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->g:Z

    if-eqz v0, :cond_132

    goto :goto_167

    :cond_132
    sget-object v0, Lkg/g3;->r0:Lkg/g3;

    invoke-virtual {v0, v5}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_15a

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_141

    goto :goto_15a

    :cond_141
    new-instance v1, Lsh/e0;

    const-wide v6, 0x875800000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lag/e;

    invoke-direct {v3, v5, v0, p1}, Lag/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v1, v2, v3}, Lsh/e0;-><init>(Ljava/lang/String;Lpc/l;)V

    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v1, p1}, Lsh/e0;->m(Landroid/app/Activity;)V

    goto :goto_164

    :cond_15a
    :goto_15a
    new-instance v0, Lkg/l;

    invoke-direct {v0}, Lkg/l;-><init>()V

    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v0, p1, v2}, Lkg/z0;->a(Landroid/app/Activity;Lkg/z0;)V

    :goto_164
    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_169

    :cond_167
    :goto_167
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_169
    return-object p1

    :pswitch_16a
    check-cast p1, Lkg/k;

    const-wide v0, 0x894500000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130491

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x894900000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object p1

    :pswitch_18a
    check-cast p1, Lkg/k;

    const-wide v0, 0x88b200000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->e:Lah/i0;

    sget-object v0, Lkg/f3;->o:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object p1

    if-nez p1, :cond_1a8

    const/4 v4, 0x1

    :cond_1a8
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_1ad
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const-string p1, " (xml, xml.gz)"

    const v0, 0x7f13051a

    invoke-static {v0, p1}, Lcom/applovin/impl/mediation/ads/d;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1bb
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130183

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1cb
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13012a

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1db
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1304ec

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1eb
    check-cast p1, Lkg/k;

    const/16 p1, 0x8fd

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_1f4
    check-cast p1, Lkg/k;

    const/16 p1, 0x24a

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_1fd
    check-cast p1, Lkg/k;

    const-wide v0, 0xb78500000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p1, Lkg/k;->a:Landroid/app/Activity;

    iget-object p1, p1, Lkg/k;->j:Lpc/a;

    new-instance v1, Lmg/h;

    const/16 v3, 0xc

    invoke-direct {v1, v0, v2, p1, v3}, Lmg/h;-><init>(Landroid/app/Activity;Ljava/lang/String;Lpc/a;I)V

    invoke-virtual {v1}, Lmg/h;->e()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_218
    check-cast p1, Lkg/k;

    const/16 p1, 0x51b

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_221
    check-cast p1, Lkg/k;

    sget-boolean v0, Lkg/a;->a:Z

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    sget-object v0, Lvh/f1;->a:Lcc/n;

    const-wide v0, 0xea300000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    invoke-static {v1, v0, v2}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v0

    const-wide v1, 0xeaf00000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v0, v0, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    invoke-static {v0, p1}, Lvh/m1;->u(Landroid/net/Uri;Landroid/app/Activity;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_251
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x15

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_25b
    check-cast p1, Lkg/k;

    sget-object p1, Lkg/g3;->Q0:Lkg/g3;

    invoke-virtual {p1, v5}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_26b

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_26c

    :cond_26b
    const/4 v4, 0x1

    :cond_26c
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_271
    check-cast p1, Lah/d1$a;

    invoke-interface {p1}, Lah/d1$a;->e()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_279
    check-cast p1, Lfh/c$a;

    sget-object p1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p1

    xor-int/2addr p1, v5

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_287
    check-cast p1, Lokhttp3/Request$Builder;

    invoke-virtual {p1}, Lokhttp3/Request$Builder;->head()Lokhttp3/Request$Builder;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_290
    .packed-switch 0x0
        :pswitch_287
        :pswitch_279
        :pswitch_271
        :pswitch_25b
        :pswitch_251
        :pswitch_221
        :pswitch_218
        :pswitch_1fd
        :pswitch_1f4
        :pswitch_1eb
        :pswitch_1db
        :pswitch_1cb
        :pswitch_1bb
        :pswitch_1ad
        :pswitch_18a
        :pswitch_16a
        :pswitch_11f
        :pswitch_fc
        :pswitch_f1
        :pswitch_e1
        :pswitch_d1
        :pswitch_c1
        :pswitch_79
        :pswitch_64
        :pswitch_54
        :pswitch_44
        :pswitch_3f
        :pswitch_2f
        :pswitch_1f
    .end packed-switch
.end method
