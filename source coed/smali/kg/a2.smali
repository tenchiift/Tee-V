###### Class kg.a2 (kg.a2)
.class public final synthetic Lkg/a2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lkg/a2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lkg/a2;->a:I

    const v1, 0x7f13048b

    const/4 v2, 0x0

    const/4 v3, 0x1

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    packed-switch v0, :pswitch_data_250

    check-cast p1, Lng/e;

    const-wide v0, 0x73e100000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1b
    check-cast p1, Log/a0$a;

    new-instance p1, Lvg/x;

    const/16 v0, 0xf

    invoke-direct {p1, v2, v2, v2, v0}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    return-object p1

    :pswitch_25
    check-cast p1, Log/a0$a;

    const-wide v0, 0x5a8d00000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lvg/m0;

    const-wide v0, 0x5a9000000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3e

    invoke-direct {p1, v0, v2, v2, v1}, Lvg/m0;-><init>(Ljava/lang/String;Lkg/f2;Log/s;I)V

    return-object p1

    :pswitch_40
    check-cast p1, Log/a0$a;

    const-wide v0, 0x5ad000000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lvg/n;

    invoke-direct {p1, v2}, Lvg/n;-><init>(Ljava/lang/String;)V

    return-object p1

    :pswitch_50
    check-cast p1, Lkg/k;

    const-wide v0, 0x207900000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13014d

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x207d00000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object p1

    :pswitch_70
    check-cast p1, Lkg/k;

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, p1, Lkg/k;->a:Landroid/app/Activity;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v4, 0x7f1301df

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Restart the app ("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v2}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    sget-object v0, Lkg/g3;->m1:Lkg/g3;

    invoke-virtual {v0, v3}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_aa

    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    invoke-static {p1, v0, v3}, Lvh/z;->a(Landroid/content/Context;Ljava/lang/String;Z)Landroid/content/Context;

    :cond_aa
    sget-object p1, Lvh/j1;->n:[Ljava/lang/String;

    invoke-static {p1, v2}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object p1, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance p1, Lkg/s1;

    const/16 v0, 0x1a

    invoke-direct {p1, v0}, Lkg/s1;-><init>(I)V

    invoke-static {p1}, Lah/d1;->b(Lpc/l;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_be
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1303b1

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_ce
    check-cast p1, Lkg/k;

    const-string p1, "#2"

    return-object p1

    :pswitch_d3
    check-cast p1, Lkg/k;

    sget-object p1, Lvh/p;->a:Lcc/n;

    sget-object p1, Lvh/p;->k:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    xor-int/2addr p1, v3

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_e9
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13011d

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_f9
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x33

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_103
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1304ea

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_113
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x31

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_11d
    check-cast p1, Lkg/k;

    const-wide v0, 0xba7000000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0xba7300000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_131
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_13e
    check-cast p1, Lkg/k;

    sget-object v0, Lah/x3;->a:Lcc/n;

    iget-object v0, p1, Lkg/k;->a:Landroid/app/Activity;

    iget-object p1, p1, Lkg/k;->j:Lpc/a;

    sget-object v1, Lah/x3;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    sget-object v2, Lah/x3;->a:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v1, :cond_166

    sget-object v4, Lah/x3;->d:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_176

    :cond_166
    if-eqz v2, :cond_196

    sget-object v1, Lah/x3;->b:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_196

    :cond_176
    new-instance v1, Lag/a;

    invoke-direct {v1, v3, v0, p1}, Lag/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance p1, Lsh/e0;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v4, 0x7f13013d

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v4, La3/b;

    invoke-direct {v4, v1, v3}, La3/b;-><init>(Ljava/lang/Object;I)V

    invoke-direct {p1, v2, v4}, Lsh/e0;-><init>(Ljava/lang/String;Lpc/l;)V

    invoke-virtual {p1, v0}, Lsh/e0;->m(Landroid/app/Activity;)V

    goto :goto_199

    :cond_196
    invoke-static {v3, v0, p1}, Lah/x3;->h(ILandroid/app/Activity;Lpc/a;)V

    :goto_199
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_19c
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_1a3
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300f3

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1b3
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0xc

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_1bd
    check-cast p1, Lkg/k;

    sget-object p1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p1

    xor-int/2addr p1, v3

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_1cb
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_1d2
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x2f

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_1dc
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_1e3
    check-cast p1, Lkg/k;

    const-string p1, "\u25b3 ChUp / Prog+"

    return-object p1

    :pswitch_1e8
    check-cast p1, Lkg/k;

    const-wide v0, 0x85be00000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130118

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x85c200000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object p1

    :pswitch_208
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_215
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130509

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_225
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x5e

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_22f
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130122

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_23f
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1304a3

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_250
    .packed-switch 0x0
        :pswitch_23f
        :pswitch_22f
        :pswitch_225
        :pswitch_215
        :pswitch_208
        :pswitch_1e8
        :pswitch_1e3
        :pswitch_1dc
        :pswitch_1d2
        :pswitch_1cb
        :pswitch_1bd
        :pswitch_1b3
        :pswitch_1a3
        :pswitch_19c
        :pswitch_13e
        :pswitch_131
        :pswitch_11d
        :pswitch_113
        :pswitch_103
        :pswitch_f9
        :pswitch_e9
        :pswitch_d3
        :pswitch_ce
        :pswitch_be
        :pswitch_70
        :pswitch_50
        :pswitch_40
        :pswitch_25
        :pswitch_1b
    .end packed-switch
.end method
