###### Class ah.e (ah.e)
.class public final synthetic Lah/e;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lah/e;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 39

    move-object/from16 v0, p0

    iget v1, v0, Lah/e;->a:I

    const/4 v2, 0x0

    const/4 v3, 0x6

    const/4 v4, 0x7

    const/4 v5, 0x4

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    const/4 v7, 0x2

    const/4 v8, 0x5

    const/4 v9, 0x3

    const/4 v10, 0x0

    const/4 v11, 0x1

    packed-switch v1, :pswitch_data_39c

    invoke-static {}, Lxg/c;->a()Ljava/util/HashMap;

    move-result-object v1

    return-object v1

    :pswitch_17
    new-instance v2, Lkg/z0;

    new-instance v1, Log/t;

    invoke-direct {v1, v4}, Log/t;-><init>(I)V

    new-instance v7, Log/u;

    invoke-direct {v7, v3}, Log/u;-><init>(I)V

    new-instance v3, Loh/v3;

    invoke-direct {v3, v4}, Loh/v3;-><init>(I)V

    const/16 v24, 0x0

    const v25, 0x7e7fed

    move-object/from16 v18, v3

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object v4, v1

    invoke-direct/range {v2 .. v25}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    return-object v2

    :pswitch_4d
    const-wide v1, 0x2a1400000000L

    invoke-static {v1, v2, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_57
    sget-object v1, Lvh/f1;->a:Lcc/n;

    const-wide v1, 0xecf00000000L

    invoke-static {v1, v2, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lvh/f1;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    return-object v1

    :pswitch_6b
    sget-object v1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->d()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "org.chromium.arc"

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7b

    const/4 v10, 0x1

    goto :goto_8b

    :cond_7b
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1b

    if-lt v1, v2, :cond_8b

    invoke-static {}, Lvh/p;->d()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "android.hardware.type.pc"

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v10

    :cond_8b
    :goto_8b
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_90
    sget-object v1, Lkg/f3;->y:Lcg/z;

    invoke-virtual {v1, v2}, Lcg/z;->e(Ljava/lang/Object;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_98
    sget-object v1, Lkg/g3;->r4:Lkg/g3;

    invoke-virtual {v1, v11}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_a9

    sget-object v1, Lkg/g3;->t0:Lkg/g3;

    invoke-virtual {v1, v11}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_a9

    const/4 v10, 0x1

    :cond_a9
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_ae
    new-instance v1, Lag/y;

    invoke-direct {v1}, Lag/y;-><init>()V

    return-object v1

    :pswitch_b4
    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    sget-object v2, Lkg/g3;->w4:Lkg/g3;

    invoke-virtual {v2, v11}, Lkg/g3;->l(Z)Z

    move-result v3

    xor-int/2addr v3, v11

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_c7
    new-instance v1, Log/o;

    const-wide v2, 0x5add00000000L

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lah/w;

    const/16 v4, 0xd

    invoke-direct {v3, v4}, Lah/w;-><init>(I)V

    invoke-direct {v1, v2, v3}, Log/o;-><init>(Ljava/lang/String;Lpc/a;)V

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    return-object v1

    :pswitch_e1
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-wide v2, 0x683200000000L

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_107

    const v1, 0x7f13032a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x683b00000000L

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :cond_107
    return-object v1

    :pswitch_108
    sget-object v1, Lstudio/scillarium/ottnavigator/c$b;->d:Lstudio/scillarium/ottnavigator/c$b;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/c$b;->a:Lpc/a;

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    return-object v1

    :pswitch_111
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v2, "vod-video"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_14e

    const v1, 0x7f130527

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_14e

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v4

    if-eqz v4, :cond_146

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-static {v3, v4}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    goto :goto_14a

    :cond_146
    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    :goto_14a
    invoke-static {v2, v3, v1, v11}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    :cond_14e
    return-object v1

    :pswitch_14f
    sget-object v1, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v1, :cond_158

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto :goto_164

    :cond_158
    sget-object v1, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v1, v11}, Lkg/g3;->l(Z)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    sput-object v2, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_164
    if-nez v1, :cond_18c

    sget-object v1, Lkg/g3;->y0:Lkg/g3;

    invoke-virtual {v1, v11}, Lkg/g3;->t(Z)J

    move-result-wide v1

    long-to-int v2, v1

    if-gez v2, :cond_170

    goto :goto_18c

    :cond_170
    sget-object v1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v1

    if-eqz v1, :cond_182

    const-wide v1, 0x901600000000L

    invoke-static {v1, v2, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_195

    :cond_182
    const-wide v1, 0x901800000000L

    invoke-static {v1, v2, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_195

    :cond_18c
    :goto_18c
    const-wide v1, 0x901400000000L

    invoke-static {v1, v2, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_195
    return-object v1

    :pswitch_196
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1302e8

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x8a7900000000L

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v1

    :pswitch_1ac
    const-wide v1, 0x8b0e00000000L

    invoke-static {v1, v2, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_1b6
    sget-boolean v1, Lkg/a;->a:Z

    sget-boolean v1, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz v1, :cond_1be

    goto/16 :goto_282

    :cond_1be
    new-instance v12, Lkg/l2;

    new-instance v13, Lkg/z0;

    new-instance v15, Lkg/a2;

    invoke-direct {v15, v9}, Lkg/a2;-><init>(I)V

    new-instance v1, Lkg/b2;

    invoke-direct {v1, v9}, Lkg/b2;-><init>(I)V

    new-instance v2, Lkg/u1;

    invoke-direct {v2, v8}, Lkg/u1;-><init>(I)V

    new-instance v3, Lkg/y1;

    invoke-direct {v3, v5}, Lkg/y1;-><init>(I)V

    new-instance v4, Lkg/j2;

    invoke-direct {v4, v11}, Lkg/j2;-><init>(I)V

    const/16 v35, 0x0

    const v36, 0x7fafe5

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v27, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    move-object/from16 v17, v1

    move-object/from16 v18, v2

    move-object/from16 v26, v3

    move-object/from16 v28, v4

    invoke-direct/range {v13 .. v36}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    new-instance v14, Lkg/z0;

    new-instance v1, Lkg/o1;

    invoke-direct {v1, v8}, Lkg/o1;-><init>(I)V

    new-instance v2, Lkg/q1;

    invoke-direct {v2, v8}, Lkg/q1;-><init>(I)V

    new-instance v3, Lkg/r1;

    invoke-direct {v3, v8}, Lkg/r1;-><init>(I)V

    new-instance v4, Lkg/f2;

    invoke-direct {v4, v7}, Lkg/f2;-><init>(I)V

    new-instance v6, Lkg/g2;

    invoke-direct {v6, v7}, Lkg/g2;-><init>(I)V

    const/16 v36, 0x0

    const v37, 0x7fafe5

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    move-object/from16 v16, v1

    move-object/from16 v18, v2

    move-object/from16 v19, v3

    move-object/from16 v27, v4

    move-object/from16 v29, v6

    invoke-direct/range {v14 .. v37}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    new-array v1, v7, [Lkg/z0;

    aput-object v13, v1, v10

    aput-object v14, v1, v11

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v26

    new-instance v14, Lkg/s1;

    invoke-direct {v14, v8}, Lkg/s1;-><init>(I)V

    new-instance v1, Lkg/h2;

    invoke-direct {v1, v7}, Lkg/h2;-><init>(I)V

    new-instance v2, Lkg/w1;

    invoke-direct {v2, v5}, Lkg/w1;-><init>(I)V

    new-instance v3, Lkg/x1;

    invoke-direct {v3, v5}, Lkg/x1;-><init>(I)V

    new-instance v4, Lkg/t1;

    invoke-direct {v4, v8}, Lkg/t1;-><init>(I)V

    const v35, 0x7fc7e5

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v27, 0x0

    const/16 v29, 0x0

    const/16 v32, 0x0

    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move-object/from16 v24, v3

    move-object/from16 v25, v4

    invoke-direct/range {v12 .. v35}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    move-object v2, v12

    :goto_282
    return-object v2

    :pswitch_283
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v2, "vod"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_2c0

    const v1, 0x7f130497

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2c0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v4

    if-eqz v4, :cond_2b8

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-static {v3, v4}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    goto :goto_2bc

    :cond_2b8
    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    :goto_2bc
    invoke-static {v2, v3, v1, v11}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    :cond_2c0
    return-object v1

    :pswitch_2c1
    const/16 v1, 0x8

    new-array v2, v1, [B

    fill-array-data v2, :array_3ce

    new-array v4, v4, [B

    fill-array-data v4, :array_3d6

    const/16 v6, 0x9

    new-array v6, v6, [B

    fill-array-data v6, :array_3de

    new-array v3, v3, [B

    fill-array-data v3, :array_3e8

    new-array v1, v1, [B

    fill-array-data v1, :array_3f0

    new-array v8, v8, [[B

    aput-object v2, v8, v10

    aput-object v4, v8, v11

    aput-object v6, v8, v7

    aput-object v3, v8, v9

    aput-object v1, v8, v5

    return-object v8

    :pswitch_2eb
    sget-object v1, Lkg/g3;->Z:Lkg/g3;

    invoke-virtual {v1}, Lkg/g3;->v()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_2f2
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    invoke-static {v1, v2, v2, v9}, Lah/i0;->m(Lah/i0;Lhh/a0;Log/a0$a;I)Z

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2ff
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lah/b2;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_30f
    new-instance v1, Lah/l1;

    const-string v2, "epg"

    invoke-direct {v1, v2}, Lah/l1;-><init>(Ljava/lang/String;)V

    new-instance v2, Lah/h1;

    const-string v6, "sx"

    invoke-direct {v2, v6}, Lah/h1;-><init>(Ljava/lang/String;)V

    new-instance v6, Lah/h1;

    const-string v12, "sy"

    invoke-direct {v6, v12}, Lah/h1;-><init>(Ljava/lang/String;)V

    new-instance v12, Lah/h1;

    const-string v13, "tun"

    invoke-direct {v12, v13}, Lah/h1;-><init>(Ljava/lang/String;)V

    new-instance v13, Lah/l1;

    const-string v14, "epgl"

    invoke-direct {v13, v14}, Lah/l1;-><init>(Ljava/lang/String;)V

    new-instance v14, Lah/h1;

    const-string v15, "vtrk"

    invoke-direct {v14, v15}, Lah/h1;-><init>(Ljava/lang/String;)V

    new-instance v15, Lah/l1;

    const/16 v16, 0x6

    const-string v3, "tags"

    invoke-direct {v15, v3}, Lah/l1;-><init>(Ljava/lang/String;)V

    new-array v3, v4, [Lah/i1;

    aput-object v1, v3, v10

    aput-object v2, v3, v11

    aput-object v6, v3, v7

    aput-object v12, v3, v9

    aput-object v13, v3, v5

    aput-object v14, v3, v8

    aput-object v15, v3, v16

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-static {v2}, Ldc/a0;->c(I)I

    move-result v2

    const/16 v3, 0x10

    if-ge v2, v3, :cond_366

    const/16 v2, 0x10

    :cond_366
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_36f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_382

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lah/i1;

    iget-object v4, v4, Lah/i1;->a:Ljava/lang/String;

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_36f

    :cond_382
    return-object v3

    :pswitch_383
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v4, v9, [Ljava/lang/Integer;

    aput-object v1, v4, v10

    aput-object v2, v4, v11

    aput-object v3, v4, v7

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    return-object v1

    :pswitch_data_39c
    .packed-switch 0x0
        :pswitch_383
        :pswitch_30f
        :pswitch_2ff
        :pswitch_2f2
        :pswitch_2eb
        :pswitch_2c1
        :pswitch_283
        :pswitch_1b6
        :pswitch_1ac
        :pswitch_196
        :pswitch_14f
        :pswitch_111
        :pswitch_108
        :pswitch_e1
        :pswitch_c7
        :pswitch_b4
        :pswitch_ae
        :pswitch_98
        :pswitch_90
        :pswitch_6b
        :pswitch_57
        :pswitch_4d
        :pswitch_17
    .end packed-switch

    :array_3ce
    .array-data 1
        0x37t
        0x25t
        0x11t
        0x4t
        0x68t
        0x3t
        0x51t
        0x44t
    .end array-data

    :array_3d6
    .array-data 1
        0x78t
        0x12t
        0x7ft
        0x4bt
        0x4ft
        0x32t
        0x6at
    .end array-data

    :array_3de
    .array-data 1
        0x3ft
        0x5et
        0x7dt
        0x6ct
        0x7bt
        0x7et
        0x7ct
        0x38t
        0x79t
    .end array-data

    nop

    :array_3e8
    .array-data 1
        0x44t
        0x5at
        0x33t
        0x4ft
        0x8t
        0x6t
    .end array-data

    nop

    :array_3f0
    .array-data 1
        0x5bt
        -0x53t
        -0x36t
        -0x2t
        -0x42t
        -0x11t
        -0x46t
        -0x42t
    .end array-data
.end method
