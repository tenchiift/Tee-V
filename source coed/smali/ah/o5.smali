###### Class ah.o5 (ah.o5)
.class public final synthetic Lah/o5;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lah/o5;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 15

    iget v0, p0, Lah/o5;->a:I

    const/4 v1, 0x5

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_330

    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130188

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_19
    check-cast p1, Lkg/k;

    iget-boolean v0, p1, Lkg/k;->h:Z

    if-eqz v0, :cond_20

    goto :goto_32

    :cond_20
    iget-boolean p1, p1, Lkg/k;->g:Z

    if-eqz p1, :cond_31

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result p1

    if-eqz p1, :cond_31

    goto :goto_32

    :cond_31
    const/4 v3, 0x1

    :goto_32
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_37
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1301e7

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_47
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130116

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_57
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300ac

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_67
    check-cast p1, Lkg/k;

    sget-object p1, Lag/g0;->c:Lcc/n;

    sget-object p1, Lkg/g3;->a4:Lkg/g3;

    invoke-virtual {p1, v4}, Lkg/g3;->t(Z)J

    move-result-wide v0

    long-to-int p1, v0

    int-to-long v0, p1

    const-wide/32 v2, 0xea60

    mul-long v0, v0, v2

    sput-wide v0, Lag/g0;->a:J

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_7d
    check-cast p1, Lkg/k;

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v0, 0x7f1301df

    invoke-static {v0, p1, v2}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_8e
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x37

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_98
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x49

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_a2
    check-cast p1, Lkg/k;

    iget-boolean p1, p1, Lkg/k;->d:Z

    xor-int/2addr p1, v4

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_ac
    check-cast p1, Lkg/k;

    sget-boolean p1, Lkg/a;->l:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_b5
    check-cast p1, Lkg/k;

    const-wide v0, 0x8a3a00000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 p1, 0x837

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_c8
    check-cast p1, Lkg/k;

    const-wide v0, 0x891c00000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {p1, v4}, Lkg/g3;->l(Z)Z

    move-result p1

    xor-int/2addr p1, v4

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_e0
    check-cast p1, Lkg/k;

    const-wide v0, 0x884a00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Loh/b0;

    iget-object v1, p1, Lkg/k;->j:Lpc/a;

    invoke-direct {v0, v1, v2, v2}, Loh/b0;-><init>(Lpc/a;Ljava/lang/String;Ljava/util/List;)V

    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Loh/b0;->q(Landroid/app/Activity;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_fb
    check-cast p1, Lkg/k;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->f:Lah/v0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lstudio/scillarium/ottnavigator/a;->c:Landroidx/lifecycle/x;

    invoke-virtual {v0}, Landroidx/lifecycle/w;->d()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_11c

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const-string p1, "\u2026"

    const v0, 0x7f1302eb

    invoke-static {v0, p1}, Lcom/applovin/impl/mediation/ads/d;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_1cb

    :cond_11c
    invoke-static {}, Lah/v0;->i()Lah/v0$a;

    move-result-object v0

    if-nez v0, :cond_126

    const-string p1, ""

    goto/16 :goto_1cb

    :cond_126
    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f1302e3

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-wide v3, v0, Lah/v0$a;->c:J

    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {v3, v4, p1}, Lvh/j1;->d(JLandroid/content/res/Resources;)Ljava/lang/String;

    move-result-object p1

    iget-wide v3, v0, Lah/v0$a;->c:J

    invoke-static {v3, v4}, Lvh/j1;->c(J)Ljava/lang/String;

    move-result-object v3

    iget-wide v4, v0, Lah/v0$a;->c:J

    sget-boolean v6, Lvh/j1;->a:Z

    invoke-static {v4, v5, v6}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v4

    iget v5, v0, Lah/v0$a;->b:I

    const v6, 0x7f130475

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    iget v7, v0, Lah/v0$a;->a:I

    div-int/lit16 v7, v7, 0x3e8

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "  "

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " ("

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "K)"

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v3, Lah/e2;->d:Lah/p2;

    const-string v4, "114"

    invoke-static {v3, v4}, Lah/p2;->h(Lah/p2;Ljava/lang/String;)J

    move-result-wide v3

    iget-wide v5, v0, Lah/v0$a;->c:J

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v0

    add-long/2addr v0, v5

    cmp-long v5, v3, v0

    if-lez v5, :cond_1cb

    const v0, 0x7f1303a2

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    sget-boolean v1, Lvh/j1;->a:Z

    invoke-static {v3, v4, v1}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v1

    const-string v3, ": "

    invoke-static {p1, v2, v0, v3, v1}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_1cb
    :goto_1cb
    return-object p1

    :pswitch_1cc
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300d8

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1dc
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300e1

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1ec
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300df

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1fc
    check-cast p1, Lkg/k;

    const/16 p1, 0x1a8

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_205
    check-cast p1, Lkg/k;

    const/16 p1, 0x7c1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_20e
    check-cast p1, Lkg/k;

    const-wide v0, 0xb97200000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-boolean p1, Lkg/v0$a;->a:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_221
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13032a

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_231
    check-cast p1, Lkg/k;

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    invoke-static {p1}, Lvh/m1;->A(Landroid/app/Activity;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_23d
    check-cast p1, Lkg/k;

    sget-object p1, Lkg/g3;->Q0:Lkg/g3;

    invoke-virtual {p1, v4}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_24d

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_254

    :cond_24d
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x17

    if-lt p1, v0, :cond_254

    const/4 v3, 0x1

    :cond_254
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_259
    check-cast p1, Lng/e;

    sget v0, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    const-wide v0, 0x46900000000L    # 2.395733248E-311

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_26c
    check-cast p1, Lah/d1$a;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const-wide v0, 0x195500000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_280
    check-cast p1, Lng/e;

    iget-object p1, p1, Lng/e;->c:Ljava/lang/String;

    const/16 v0, 0x20

    invoke-static {p1, v0}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_28f
    check-cast p1, Ljava/util/Map;

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    const-wide v5, 0x1fca00000000L

    invoke-static {v5, v6, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lfh/n;->a(Ljava/util/Map;)Lfh/n$a;

    move-result-object p1

    sget-object v5, Lfh/n;->b:Lcg/z;

    if-eqz p1, :cond_311

    sget-object v2, Lag/k;->a:Lcc/n;

    const-wide v6, 0x1a9c00000000L

    invoke-static {v6, v7, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v6, p1, Lfh/n$a;->a:Ljava/lang/String;

    new-instance v7, Lcc/j;

    invoke-direct {v7, v2, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v8, 0x1a9e00000000L

    invoke-static {v8, v9, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v6, p1, Lfh/n$a;->b:Ljava/lang/String;

    new-instance v8, Lcc/j;

    invoke-direct {v8, v2, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v9, 0x1aa000000000L

    invoke-static {v9, v10, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v6, p1, Lfh/n$a;->c:Ljava/lang/String;

    new-instance v9, Lcc/j;

    invoke-direct {v9, v2, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v10, 0x1aa200000000L

    invoke-static {v10, v11, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v6, p1, Lfh/n$a;->d:Ljava/lang/String;

    new-instance v10, Lcc/j;

    invoke-direct {v10, v2, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v11, 0x1aa400000000L

    invoke-static {v11, v12, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object p1, p1, Lfh/n$a;->e:Ljava/lang/String;

    new-instance v2, Lcc/j;

    invoke-direct {v2, v0, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array p1, v1, [Lcc/j;

    aput-object v7, p1, v3

    aput-object v8, p1, v4

    const/4 v0, 0x2

    aput-object v9, p1, v0

    const/4 v0, 0x3

    aput-object v10, p1, v0

    const/4 v0, 0x4

    aput-object v2, p1, v0

    invoke-static {p1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object p1

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_311
    invoke-virtual {v5, v2}, Lcg/z;->e(Ljava/lang/Object;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_317
    check-cast p1, Lfh/c$a;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1302ca

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_327
    check-cast p1, Lah/q5$a;

    iget-boolean p1, p1, Lah/q5$a;->b:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_data_330
    .packed-switch 0x0
        :pswitch_327
        :pswitch_317
        :pswitch_28f
        :pswitch_280
        :pswitch_26c
        :pswitch_259
        :pswitch_23d
        :pswitch_231
        :pswitch_221
        :pswitch_20e
        :pswitch_205
        :pswitch_1fc
        :pswitch_1ec
        :pswitch_1dc
        :pswitch_1cc
        :pswitch_fb
        :pswitch_e0
        :pswitch_c8
        :pswitch_b5
        :pswitch_ac
        :pswitch_a2
        :pswitch_98
        :pswitch_8e
        :pswitch_7d
        :pswitch_67
        :pswitch_57
        :pswitch_47
        :pswitch_37
        :pswitch_19
    .end packed-switch
.end method
