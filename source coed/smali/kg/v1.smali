###### Class kg.v1 (kg.v1)
.class public final synthetic Lkg/v1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lkg/v1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lkg/v1;->a:I

    const-string v1, "\u2192 Right"

    const/16 v2, 0x2f

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_2a2

    check-cast p1, Ljh/j;

    iget-object v0, p1, Ljh/j;->b:Lng/j;

    sget-object v1, Lng/j;->o:Lng/j;

    if-ne v0, v1, :cond_18

    iget p1, p1, Ljh/j;->e:I

    if-eqz p1, :cond_18

    const/4 v3, 0x1

    :cond_18
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_1d
    check-cast p1, Log/a0$a;

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v0, 0x5bd300000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lvg/i;

    const-wide v1, 0x5bd600000000L

    invoke-static {v1, v2, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, v3}, Lvg/i;-><init>(Ljava/lang/String;Z)V

    return-object v0

    :pswitch_38
    check-cast p1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    sget-object p1, Lstudio/scillarium/ottnavigator/c$b;->j:Lstudio/scillarium/ottnavigator/c$b;

    iget-boolean p1, p1, Lstudio/scillarium/ottnavigator/c$b;->c:Z

    if-nez p1, :cond_41

    goto :goto_6a

    :cond_41
    sget p1, Ljg/a;->b:I

    const/16 v0, 0x80

    and-int/2addr p1, v0

    if-ne p1, v0, :cond_6a

    sget-object p1, Lkg/g3;->H1:Lkg/g3;

    invoke-virtual {p1, v4}, Lkg/g3;->l(Z)Z

    move-result p1

    if-nez p1, :cond_51

    goto :goto_6a

    :cond_51
    sget-object p1, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz p1, :cond_5a

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_66

    :cond_5a
    sget-object p1, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {p1, v4}, Lkg/g3;->l(Z)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_66
    if-eqz p1, :cond_69

    goto :goto_6a

    :cond_69
    const/4 v3, 0x1

    :cond_6a
    :goto_6a
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_6f
    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    const-wide v1, 0xb2bd00000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    instance-of v1, p1, Ljava/lang/Integer;

    if-eqz v1, :cond_e2

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-nez p1, :cond_8f

    const-wide v1, 0xb2c000000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_a1

    :cond_8f
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-wide v1, 0xb2c100000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_a1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_e6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v3

    if-eqz v3, :cond_c7

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    const-wide v5, 0xb2d000000000L

    invoke-static {v5, v6, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v2, v3}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    goto :goto_cb

    :cond_c7
    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    :goto_cb
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-wide v2, 0xb2e000000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_e6

    :cond_e2
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_e6
    :goto_e6
    return-object p1

    :pswitch_e7
    check-cast p1, Lkg/k;

    sget-object v0, Lkg/f3;->C:Lcg/z;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcg/z;->e(Ljava/lang/Object;)V

    sget-object v0, Lkg/f3;->D:Lcg/z;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcg/z;->e(Ljava/lang/Object;)V

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    invoke-static {p1}, Lvh/m1;->o(Landroid/app/Activity;)Lstudio/scillarium/ottnavigator/c;

    move-result-object p1

    if-eqz p1, :cond_106

    invoke-static {p1}, Lstudio/scillarium/ottnavigator/c;->V(Lstudio/scillarium/ottnavigator/c;)V

    :cond_106
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_109
    check-cast p1, Lkg/k;

    iget-boolean p1, p1, Lkg/k;->f:Z

    if-nez p1, :cond_118

    sget-object p1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p1

    if-nez p1, :cond_118

    const/4 v3, 0x1

    :cond_118
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_11d
    check-cast p1, Lkg/k;

    sget-object v0, Lkg/x2;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, p1, Lkg/k;->a:Landroid/app/Activity;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1304f0

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lkg/f3;->Y:Lcg/z;

    iget-object p1, p1, Lkg/k;->j:Lpc/a;

    invoke-static {v0, v1, v2, p1}, Lkg/x2;->a(Landroid/app/Activity;Ljava/lang/String;Lcg/z;Lpc/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_13a
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1301e4

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_14a
    check-cast p1, Lkg/k;

    const-string p1, "Huge"

    const-string v0, "Giant"

    const-string v1, "Small"

    filled-new-array {v1, p1, v0}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :pswitch_15b
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_162
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130426

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_172
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_179
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x31

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_183
    check-cast p1, Lkg/k;

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v0, 0xba4e00000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0xba5100000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_199
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130457

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1a9
    check-cast p1, Lkg/k;

    sget-object v0, Lah/x3;->a:Lcc/n;

    iget-object v0, p1, Lkg/k;->a:Landroid/app/Activity;

    iget-object p1, p1, Lkg/k;->j:Lpc/a;

    sget-object v1, Lah/x3;->a:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_1d3

    sget-object v2, Lah/x3;->b:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d3

    new-instance v1, Lah/w3;

    invoke-direct {v1, v3, v0, p1}, Lah/w3;-><init>(ILandroid/app/Activity;Lpc/a;)V

    const/4 p1, 0x2

    invoke-static {v0, p1, v3, v1}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    goto :goto_1d6

    :cond_1d3
    invoke-static {v4, v0, p1}, Lah/x3;->g(ILandroid/app/Activity;Lpc/a;)V

    :goto_1d6
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1d9
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    invoke-direct {p1, v2}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_1e1
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    invoke-direct {p1, v2}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_1e9
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130154

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1f9
    check-cast p1, Lkg/k;

    sget-object p1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p1

    xor-int/2addr p1, v4

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_207
    check-cast p1, Lkg/k;

    return-object v1

    :pswitch_20a
    check-cast p1, Lkg/k;

    return-object v1

    :pswitch_20d
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_214
    check-cast p1, Lkg/k;

    const-wide v0, 0x86e300000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lgg/a;

    const/16 v0, 0xf

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_228
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130175

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_238
    check-cast p1, Lkg/k;

    iget-boolean p1, p1, Lkg/k;->h:Z

    xor-int/2addr p1, v4

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_242
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13041e

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f1302d3

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    const-string v2, "/\u2026"

    invoke-static {p1, v1, v0, v2}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_265
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130049

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_275
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130500

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f130327

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, " ("

    const-string v2, ")"

    invoke-static {p1, v1, v0, v2}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_298
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x27

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_data_2a2
    .packed-switch 0x0
        :pswitch_298
        :pswitch_275
        :pswitch_265
        :pswitch_242
        :pswitch_238
        :pswitch_228
        :pswitch_214
        :pswitch_20d
        :pswitch_20a
        :pswitch_207
        :pswitch_1f9
        :pswitch_1e9
        :pswitch_1e1
        :pswitch_1d9
        :pswitch_1a9
        :pswitch_199
        :pswitch_183
        :pswitch_179
        :pswitch_172
        :pswitch_162
        :pswitch_15b
        :pswitch_14a
        :pswitch_13a
        :pswitch_11d
        :pswitch_109
        :pswitch_e7
        :pswitch_6f
        :pswitch_38
        :pswitch_1d
    .end packed-switch
.end method
