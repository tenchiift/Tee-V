###### Class ch.b (ch.b)
.class public final synthetic Lch/b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lch/b;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 18

    move-object/from16 v0, p0

    iget v1, v0, Lch/b;->a:I

    const/4 v2, 0x4

    const-string v3, "prov"

    const/4 v4, 0x0

    const/4 v5, 0x3

    const/4 v6, 0x2

    sget-object v7, Lxa/k;->a:[Ljava/lang/String;

    const/4 v8, 0x0

    const/4 v9, 0x1

    packed-switch v1, :pswitch_data_3b8

    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v2, "archive"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_2c

    const v1, 0x7f13032a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    :cond_2c
    return-object v1

    :pswitch_2d
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    iget-boolean v1, v1, Lkg/k;->d:Z

    xor-int/2addr v1, v9

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_39
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13050d

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_4b
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1301e6

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_5d
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v2, Lkg/f3;->G:Lcg/z;

    invoke-virtual {v2}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_87

    const-string v3, "card"

    invoke-static {v2, v3, v8}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-ne v2, v9, :cond_87

    sget-object v2, Lkg/f3;->K:Lcg/z;

    invoke-virtual {v2}, Lcg/z;->d()I

    move-result v2

    const/16 v3, 0x64

    if-ge v2, v3, :cond_87

    sget-boolean v2, Lvh/m1;->a:Z

    iget-object v1, v1, Lkg/k;->a:Landroid/app/Activity;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v2, 0x7f130456

    invoke-static {v2, v1, v4}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    :cond_87
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_8a
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v4, 0x7f130074

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Lcc/j;

    const-string v7, ""

    invoke-direct {v4, v7, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v1, 0x7f130487

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v7, Lcc/j;

    const-string v10, "freq"

    invoke-direct {v7, v10, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v1, 0x7f13048a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    invoke-virtual {v10, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v10, Lcc/j;

    invoke-direct {v10, v3, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v1, 0x7f130488

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcc/j;

    const-string v11, "name"

    invoke-direct {v3, v11, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v1, v2, [Lcc/j;

    aput-object v4, v1, v8

    aput-object v7, v1, v9

    aput-object v10, v1, v6

    aput-object v3, v1, v5

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_e5
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const/16 v1, 0x27a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_f0
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130523

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_102
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v4, 0x7f130180

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Lcc/j;

    const-string v7, "no"

    invoke-direct {v4, v7, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v1, 0x7f13014f

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v7, Lcc/j;

    const-string v10, "auto"

    invoke-direct {v7, v10, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v1, 0x7f1300e6

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    invoke-virtual {v10, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v10, Lcc/j;

    invoke-direct {v10, v3, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v1, 0x7f1300e5

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcc/j;

    const-string v11, "file"

    invoke-direct {v3, v11, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v1, 0x7f1300e4

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v11

    invoke-virtual {v11, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v11, Lcc/j;

    const-string v12, "epg"

    invoke-direct {v11, v12, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x5

    new-array v1, v1, [Lcc/j;

    aput-object v4, v1, v8

    aput-object v7, v1, v9

    aput-object v10, v1, v6

    aput-object v3, v1, v5

    aput-object v11, v1, v2

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_172
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-boolean v1, Lkg/v0$a;->a:Z

    sget-object v1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v1

    xor-int/2addr v1, v9

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_184
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-boolean v1, Lstudio/scillarium/ottnavigator/a;->f:Z

    xor-int/2addr v1, v9

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_190
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13041d

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_1a2
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v2, 0x872d00000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Lsh/b2;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f1304c9

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x873200000000L

    invoke-static {v4, v5, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v4, Lvh/b0;->a:Lcc/n;

    invoke-static {}, Lvh/k;->f()Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x874100000000L

    invoke-static {v5, v6, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v4}, Lvh/b0;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6}, Lstudio/scillarium/ottnavigator/b;->h()Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Ljg/a;->a:Ljg/a;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lbg/f;->e:Ljava/lang/String;

    filled-new-array {v4, v5, v6}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    move-object v10, v4

    check-cast v10, Ljava/lang/Iterable;

    const-wide v4, 0x874f00000000L

    invoke-static {v4, v5, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v14, 0x0

    const/16 v15, 0x3e

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4, v9}, Lsh/b2;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object v1, v1, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v2, v1}, Lsh/b2;->m(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_224
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v1, 0x894200000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v1, 0x68d

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_237
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v1, 0x886300000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0x886600000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f13039e

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x886a00000000L

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v3, Lcc/j;

    invoke-direct {v3, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v1, 0x887900000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v4, 0x7f130535

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v10, 0x887e00000000L

    invoke-static {v10, v11, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v10, Lcc/j;

    invoke-direct {v10, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v1, 0x888d00000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v11, 0x889300000000L

    invoke-static {v11, v12, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const v4, 0x7f13032f

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v11

    invoke-virtual {v11, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v11, 0x88a300000000L

    invoke-static {v11, v12, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string v7, " ("

    const-string v11, ")"

    invoke-static {v2, v7, v4, v11}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lcc/j;

    invoke-direct {v4, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v1, v5, [Lcc/j;

    aput-object v3, v1, v8

    aput-object v10, v1, v9

    aput-object v4, v1, v6

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_2cd
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    iget-object v1, v1, Lkg/k;->a:Landroid/app/Activity;

    sget-object v2, Lah/e2;->a:Lah/e2;

    new-instance v3, Lkg/n;

    invoke-direct {v3, v1, v8}, Lkg/n;-><init>(Landroid/app/Activity;I)V

    invoke-static {v2, v3}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2e0
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13018a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_2f2
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const/16 v1, 0xf4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_2fd
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13047f

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_30f
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    iget-boolean v1, v1, Lkg/k;->f:Z

    xor-int/2addr v1, v9

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_31b
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1300ca

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_32d
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v1, 0xb78200000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v1, 0xd7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_340
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->f()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_34f
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    iget-boolean v1, v1, Lkg/k;->h:Z

    if-eqz v1, :cond_358

    goto :goto_35b

    :cond_358
    sget-boolean v1, Lkg/a;->a:Z

    const/4 v8, 0x1

    :goto_35b
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_360
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-boolean v2, Lvh/m1;->a:Z

    iget-object v1, v1, Lkg/k;->a:Landroid/app/Activity;

    invoke-static {v1, v4}, Lvh/m1;->t(Landroid/app/Activity;Ljava/lang/String;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_36e
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1304b4

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_380
    move-object/from16 v1, p1

    check-cast v1, Lqg/d;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_387
    move-object/from16 v1, p1

    check-cast v1, Lng/e;

    iget-object v1, v1, Lng/e;->f:Lng/c;

    return-object v1

    :pswitch_38e
    move-object/from16 v1, p1

    check-cast v1, Lfh/c$a;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1302c7

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_3a0
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x17

    invoke-static {v2}, La4/c;->e(I)V

    invoke-static {v1, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    int-to-byte v1, v1

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    return-object v1

    nop

    :pswitch_data_3b8
    .packed-switch 0x0
        :pswitch_3a0
        :pswitch_38e
        :pswitch_387
        :pswitch_380
        :pswitch_36e
        :pswitch_360
        :pswitch_34f
        :pswitch_340
        :pswitch_32d
        :pswitch_31b
        :pswitch_30f
        :pswitch_2fd
        :pswitch_2f2
        :pswitch_2e0
        :pswitch_2cd
        :pswitch_237
        :pswitch_224
        :pswitch_1a2
        :pswitch_190
        :pswitch_184
        :pswitch_172
        :pswitch_102
        :pswitch_f0
        :pswitch_e5
        :pswitch_8a
        :pswitch_5d
        :pswitch_4b
        :pswitch_39
        :pswitch_2d
    .end packed-switch
.end method
