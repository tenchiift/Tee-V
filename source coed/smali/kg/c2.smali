###### Class kg.c2 (kg.c2)
.class public final synthetic Lkg/c2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lkg/c2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 20

    move-object/from16 v0, p0

    iget v1, v0, Lkg/c2;->a:I

    const/4 v2, 0x2

    const/4 v3, 0x3

    const/16 v4, 0x2f

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    sget-object v8, Lxa/k;->a:[Ljava/lang/String;

    packed-switch v1, :pswitch_data_3d2

    move-object/from16 v1, p1

    check-cast v1, Lnh/u;

    invoke-virtual {v1}, Lnh/u;->e()Z

    move-result v2

    if-eqz v2, :cond_2b

    iget-object v3, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v6, v1, Lnh/u;->b:Lng/e;

    iget-object v7, v1, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    const/4 v11, 0x0

    const/16 v12, 0x70

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    invoke-static/range {v3 .. v12}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    :cond_2b
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2e
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    const-wide v1, 0x7efa00000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v1

    :pswitch_3d
    move-object/from16 v1, p1

    check-cast v1, Ljh/e0;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v1

    :pswitch_44
    move-object/from16 v1, p1

    check-cast v1, Lng/e;

    const-wide v2, 0x731000000000L

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v1}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_55
    move-object/from16 v1, p1

    check-cast v1, Log/a0$a;

    const-wide v1, 0x5be100000000L    # 4.9911462999294E-310

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v1, Lvg/i;

    const-wide v2, 0x5be400000000L

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v6}, Lvg/i;-><init>(Ljava/lang/String;Z)V

    return-object v1

    :pswitch_70
    move-object/from16 v1, p1

    check-cast v1, Log/a0$a;

    const-wide v1, 0x5e6300000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v1, Lvg/k;

    invoke-direct {v1}, Lvg/k;-><init>()V

    return-object v1

    :pswitch_82
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v1, 0x205b00000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0x205e00000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_98
    move-object/from16 v1, p1

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v1

    if-eqz v1, :cond_b1

    sget-object v1, Lkg/f3;->T:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->a()Z

    move-result v1

    if-eqz v1, :cond_b1

    const/4 v6, 0x1

    :cond_b1
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_b6
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130454

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_ed

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v4

    if-eqz v4, :cond_e5

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-static {v3, v4}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    goto :goto_e9

    :cond_e5
    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    :goto_e9
    invoke-static {v2, v3, v1, v7}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    :cond_ed
    return-object v1

    :pswitch_ee
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-boolean v2, Lvh/m1;->a:Z

    iget-object v1, v1, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-static {v1}, Lvh/m1;->b(Landroid/view/Window;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_100
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130053

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_112
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lkg/g3;->m1:Lkg/g3;

    invoke-virtual {v1, v7}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_123

    goto :goto_158

    :cond_123
    const-string v3, "en"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13f

    sget-object v2, Lkg/b3;->a:Ljava/lang/Object;

    invoke-virtual {v1, v7}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcc/j;

    if-eqz v1, :cond_158

    iget-object v1, v1, Lcc/j;->a:Ljava/lang/Object;

    move-object v5, v1

    check-cast v5, Ljava/lang/String;

    goto :goto_158

    :cond_13f
    sget-object v2, Lkg/b3;->a:Ljava/lang/Object;

    invoke-virtual {v1, v7}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcc/j;

    if-eqz v1, :cond_152

    iget-object v1, v1, Lcc/j;->a:Ljava/lang/Object;

    move-object v5, v1

    check-cast v5, Ljava/lang/String;

    :cond_152
    const-string v1, "\nChange app language"

    invoke-static {v5, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_158
    :goto_158
    return-object v5

    :pswitch_159
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    iget-object v2, v1, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    sget-object v3, Lkg/g3;->V0:Lkg/g3;

    invoke-virtual {v3}, Lkg/g3;->q()I

    move-result v3

    invoke-virtual {v2, v3, v7}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    sget-boolean v2, Lvh/m1;->a:Z

    sget-object v2, Lvh/m1;->d:Landroid/util/LruCache;

    invoke-virtual {v2}, Landroid/util/LruCache;->evictAll()V

    iget-object v1, v1, Lkg/k;->a:Landroid/app/Activity;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v2, 0x7f1301df

    invoke-static {v2, v1, v5}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_180
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    const/16 v2, 0x33

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_18c
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130423

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f130468

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, " ("

    const-string v4, ")"

    invoke-static {v1, v3, v2, v4}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_1b1
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    invoke-static {v1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_1ba
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lcg/l;->h:Lcg/l;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v5}, Lcg/k;->h(Lcg/l;Ljava/lang/String;)V

    sget-object v1, Lcg/l;->i:Lcg/l;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v5}, Lcg/k;->h(Lcg/l;Ljava/lang/String;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1d1
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13011f

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_1e3
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-string v1, "\u2190 Left"

    return-object v1

    :pswitch_1ea
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    invoke-static {v1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_1f3
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    const/16 v2, 0x43

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_1ff
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    invoke-static {v1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_208
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    invoke-direct {v1, v4}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_212
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    invoke-static {v1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_21b
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    invoke-direct {v1, v4}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_225
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v4, 0x86e600000000L

    invoke-static {v4, v5, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0x86e900000000L

    invoke-static {v4, v5, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f13014f

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v9, 0x86ef00000000L

    invoke-static {v9, v10, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v5, Lcc/j;

    invoke-direct {v5, v1, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v9, 0x86fe00000000L

    invoke-static {v9, v10, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Lcc/j;

    const-string v9, "hls"

    invoke-direct {v4, v9, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v9, 0x870200000000L

    invoke-static {v9, v10, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v8, Lcc/j;

    const-string v9, "ts"

    invoke-direct {v8, v9, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v1, v3, [Lcc/j;

    aput-object v5, v1, v6

    aput-object v4, v1, v7

    aput-object v8, v1, v2

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_281
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v4, 0x7f130475

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v5, "1/10 "

    invoke-virtual {v5, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Lcc/j;

    const-string v8, "100"

    invoke-direct {v5, v8, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v8, "1/5 "

    invoke-virtual {v8, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v8, Lcc/j;

    const-string v9, "200"

    invoke-direct {v8, v9, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v9, "1/3 "

    invoke-virtual {v9, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v9, Lcc/j;

    const-string v10, "333"

    invoke-direct {v9, v10, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v10, "1/2 "

    invoke-virtual {v10, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v10, Lcc/j;

    const-string v11, "500"

    invoke-direct {v10, v11, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v11, "3/2 "

    invoke-virtual {v11, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v11, Lcc/j;

    const-string v12, "750"

    invoke-direct {v11, v12, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v12, "1 "

    invoke-virtual {v12, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v12, Lcc/j;

    const-string v13, "1000"

    invoke-direct {v12, v13, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v13, "1.5 "

    invoke-virtual {v13, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v13, Lcc/j;

    const-string v14, "1500"

    invoke-direct {v13, v14, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v14, "2 "

    invoke-virtual {v14, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v14, Lcc/j;

    const-string v15, "2000"

    invoke-direct {v14, v15, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v15, "3 "

    invoke-virtual {v15, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v15, Lcc/j;

    const/16 v16, 0x2

    const-string v2, "3000"

    invoke-direct {v15, v2, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "4 "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    const/16 v17, 0x3

    const-string v3, "4000"

    invoke-direct {v2, v3, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "5 "

    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcc/j;

    const-string v4, "5000"

    invoke-direct {v3, v4, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0xb

    new-array v1, v1, [Lcc/j;

    aput-object v5, v1, v6

    aput-object v8, v1, v7

    aput-object v9, v1, v16

    aput-object v10, v1, v17

    const/4 v4, 0x4

    aput-object v11, v1, v4

    const/4 v4, 0x5

    aput-object v12, v1, v4

    const/4 v4, 0x6

    aput-object v13, v1, v4

    const/4 v4, 0x7

    aput-object v14, v1, v4

    const/16 v4, 0x8

    aput-object v15, v1, v4

    const/16 v4, 0x9

    aput-object v2, v1, v4

    const/16 v2, 0xa

    aput-object v3, v1, v2

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_39e
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    iget-object v1, v1, Lkg/k;->a:Landroid/app/Activity;

    instance-of v2, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v2, :cond_3ab

    check-cast v1, Lstudio/scillarium/ottnavigator/PlayerActivity;

    goto :goto_3ac

    :cond_3ab
    move-object v1, v5

    :goto_3ac
    if-eqz v1, :cond_3b8

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v1, :cond_3b3

    move-object v5, v1

    :cond_3b3
    if-eqz v5, :cond_3b8

    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->a()V

    :cond_3b8
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_3bb
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    const/16 v2, 0x25

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_3c7
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const/16 v1, 0x81c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_data_3d2
    .packed-switch 0x0
        :pswitch_3c7
        :pswitch_3bb
        :pswitch_39e
        :pswitch_281
        :pswitch_225
        :pswitch_21b
        :pswitch_212
        :pswitch_208
        :pswitch_1ff
        :pswitch_1f3
        :pswitch_1ea
        :pswitch_1e3
        :pswitch_1d1
        :pswitch_1ba
        :pswitch_1b1
        :pswitch_18c
        :pswitch_180
        :pswitch_159
        :pswitch_112
        :pswitch_100
        :pswitch_ee
        :pswitch_b6
        :pswitch_98
        :pswitch_82
        :pswitch_70
        :pswitch_55
        :pswitch_44
        :pswitch_3d
        :pswitch_2e
    .end packed-switch
.end method
