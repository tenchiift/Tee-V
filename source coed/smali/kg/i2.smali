###### Class kg.i2 (kg.i2)
.class public final synthetic Lkg/i2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lkg/i2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lkg/i2;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    packed-switch v0, :pswitch_data_1da

    check-cast p1, Lqg/d;

    iget-object p1, p1, Lqg/d;->b:Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_14

    goto :goto_16

    :cond_14
    const-string p1, "unknown"

    :goto_16
    return-object p1

    :pswitch_17
    check-cast p1, Ljh/j;

    sget-object p1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_24
    check-cast p1, Log/a0$a;

    const-wide v4, 0x5c0700000000L    # 4.9992098839351E-310

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lvg/x;

    new-instance v2, Lah/a1;

    const/16 v3, 0x9

    invoke-direct {v2, p1, v3}, Lah/a1;-><init>(Ljava/lang/Object;I)V

    const/4 p1, 0x7

    invoke-direct {v0, v1, v1, v2, p1}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    return-object v0

    :pswitch_3c
    check-cast p1, Log/a0$a;

    const-wide v4, 0x5e3b00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lvg/b;

    const/16 v0, 0xf

    invoke-direct {p1, v1, v1, v1, v0}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    return-object p1

    :pswitch_4e
    check-cast p1, Lkg/k;

    const-wide v0, 0x206c00000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lgg/a;

    const/16 v0, 0x43

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_60
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_63
    check-cast p1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_68
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x25

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_72
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130129

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_82
    check-cast p1, Lkg/k;

    const/16 p1, 0x5c5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_8b
    check-cast p1, Lkg/k;

    const-string p1, "#1"

    return-object p1

    :pswitch_90
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1304f4

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_a0
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130339

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_b0
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_b7
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x32

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_c1
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130425

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_d1
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130510

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_e1
    check-cast p1, Lkg/k;

    sget-object p1, Lkg/g3;->Z:Lkg/g3;

    invoke-virtual {p1, v2}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_104

    invoke-virtual {p1}, Lkg/g3;->v()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f6

    goto :goto_104

    :cond_f6
    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130535

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_111

    :cond_104
    :goto_104
    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13039e

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_111
    return-object p1

    :pswitch_112
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_119
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300f4

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_129
    check-cast p1, Lkg/k;

    sget-object p1, Lkg/g3;->i:Lkg/g3$a;

    invoke-static {}, Led/j;->b()Ljava/util/LinkedHashMap;

    move-result-object v0

    invoke-static {p1, v0}, Lkg/g3$a;->b(Lkg/g3$a;Ljava/util/Map;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_137
    check-cast p1, Lkg/k;

    const-string p1, "F9"

    return-object p1

    :pswitch_13c
    check-cast p1, Lkg/k;

    sget-object p1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p1

    xor-int/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_14a
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x2f

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_154
    check-cast p1, Lkg/k;

    const-string p1, "\u140a Back"

    return-object p1

    :pswitch_159
    check-cast p1, Lkg/k;

    const-string p1, "\u2630 Menu"

    return-object p1

    :pswitch_15e
    check-cast p1, Lkg/k;

    const-wide v0, 0x859500000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 p1, 0x48c

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_16f
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13042f

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_17f
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1302e0

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_18f
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1303ad

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcc/j;

    const-string v1, "top"

    invoke-direct {v0, v1, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x7f130424

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcc/j;

    const-string v3, "ctr"

    invoke-direct {v1, v3, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x7f1303ac

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v3, Lcc/j;

    const-string v4, "btm"

    invoke-direct {v3, v4, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x3

    new-array p1, p1, [Lcc/j;

    const/4 v4, 0x0

    aput-object v0, p1, v4

    aput-object v1, p1, v2

    const/4 v0, 0x2

    aput-object v3, p1, v0

    invoke-static {p1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_1da
    .packed-switch 0x0
        :pswitch_18f
        :pswitch_17f
        :pswitch_16f
        :pswitch_15e
        :pswitch_159
        :pswitch_154
        :pswitch_14a
        :pswitch_13c
        :pswitch_137
        :pswitch_129
        :pswitch_119
        :pswitch_112
        :pswitch_e1
        :pswitch_d1
        :pswitch_c1
        :pswitch_b7
        :pswitch_b0
        :pswitch_a0
        :pswitch_90
        :pswitch_8b
        :pswitch_82
        :pswitch_72
        :pswitch_68
        :pswitch_63
        :pswitch_60
        :pswitch_4e
        :pswitch_3c
        :pswitch_24
        :pswitch_17
    .end packed-switch
.end method
