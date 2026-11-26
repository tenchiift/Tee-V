###### Class kg.z1 (kg.z1)
.class public final synthetic Lkg/z1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lkg/z1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 38

    move-object/from16 v0, p0

    iget v1, v0, Lkg/z1;->a:I

    const/16 v2, 0xe

    const-string v5, " "

    const/4 v6, 0x0

    const/16 v7, 0xc

    const/16 v8, 0xb

    const/16 v9, 0xf

    const/16 v10, 0x2f

    const/16 v11, 0x10

    const/16 v12, 0x9

    const/16 v13, 0x8

    const/4 v14, 0x7

    const/4 v15, 0x6

    const/16 v16, 0x4

    const/16 v17, 0x3

    const/16 v18, 0x1e

    const/16 v3, 0xa

    const/16 v19, 0x5

    const/16 v20, 0x2

    const/16 v21, 0x0

    const/16 v22, 0x1

    const/16 v23, 0x14

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    packed-switch v1, :pswitch_data_466

    move-object/from16 v1, p1

    check-cast v1, Lng/e;

    const-wide v2, 0x3e5c00000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v1, v1, Lng/e;->h:Ljava/lang/String;

    if-eqz v1, :cond_42

    const/16 v21, 0x1

    :cond_42
    invoke-static/range {v21 .. v21}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_47
    move-object/from16 v1, p1

    check-cast v1, Lnh/u;

    new-instance v2, Lsh/r2;

    iget-object v3, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/4 v6, 0x0

    const/16 v7, 0x76

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v7}, Lsh/r2;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lah/q;I)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_5a
    move-object/from16 v1, p1

    check-cast v1, Lng/e;

    const-wide v2, 0x73ac00000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v1}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_6b
    move-object/from16 v1, p1

    check-cast v1, Log/a0$a;

    const-wide v1, 0x5c0900000000L    # 4.9996342830933E-310

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v1, Lvg/q;

    invoke-direct {v1}, Lvg/q;-><init>()V

    return-object v1

    :pswitch_7d
    move-object/from16 v1, p1

    check-cast v1, Log/a0$a;

    const-wide v1, 0x5e3e00000000L

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v1, Lvg/e1;

    const/16 v2, 0x3f

    invoke-direct {v1, v6, v2}, Lvg/e1;-><init>(Ljava/lang/String;I)V

    return-object v1

    :pswitch_91
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v1, 0x206f00000000L

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v1, Log/h;->i:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-static {v3}, Ldc/a0;->c(I)I

    move-result v3

    if-ge v3, v11, :cond_ae

    goto :goto_af

    :cond_ae
    move v11, v3

    :goto_af
    invoke-direct {v2, v11}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_c7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b6

    :cond_c7
    return-object v2

    :pswitch_c8
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v2, Lkg/f3;->C:Lcg/z;

    const/16 v3, -0x63

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcg/z;->e(Ljava/lang/Object;)V

    sget-object v2, Lkg/f3;->D:Lcg/z;

    invoke-virtual {v2, v6}, Lcg/z;->e(Ljava/lang/Object;)V

    sget-boolean v2, Lvh/m1;->a:Z

    iget-object v1, v1, Lkg/k;->a:Landroid/app/Activity;

    invoke-static {v1}, Lvh/m1;->o(Landroid/app/Activity;)Lstudio/scillarium/ottnavigator/c;

    move-result-object v1

    if-eqz v1, :cond_e9

    invoke-static {v1}, Lstudio/scillarium/ottnavigator/c;->V(Lstudio/scillarium/ottnavigator/c;)V

    :cond_e9
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_ec
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    const/16 v2, 0x20

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_f8
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v2, Lkg/x2;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v2, v1, Lkg/k;->a:Landroid/app/Activity;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f130053

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lkg/f3;->Z:Lcg/z;

    iget-object v1, v1, Lkg/k;->j:Lpc/a;

    invoke-static {v2, v3, v4, v1}, Lkg/x2;->a(Landroid/app/Activity;Ljava/lang/String;Lcg/z;Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_117
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    const/16 v2, 0x22

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_123
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    const/16 v2, 0x1c

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_12f
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13012a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_141
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130426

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

    :pswitch_166
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    invoke-static {v1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_16f
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1304e9

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_181
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    const/16 v24, 0x28

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    const/16 v25, 0x32

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    const/16 v26, 0x3c

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    const/16 v27, 0x50

    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    const/16 v28, 0x64

    invoke-static/range {v28 .. v28}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v28

    const/16 v29, 0x78

    invoke-static/range {v29 .. v29}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    const/16 v30, 0x96

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    new-array v2, v2, [Ljava/lang/Integer;

    aput-object v1, v2, v21

    aput-object v4, v2, v22

    aput-object v6, v2, v20

    aput-object v10, v2, v17

    aput-object v9, v2, v16

    aput-object v23, v2, v19

    aput-object v18, v2, v15

    aput-object v24, v2, v14

    aput-object v25, v2, v13

    aput-object v26, v2, v12

    aput-object v27, v2, v3

    aput-object v28, v2, v8

    aput-object v29, v2, v7

    const/16 v1, 0xd

    aput-object v30, v2, v1

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-static {v2}, Ldc/a0;->c(I)I

    move-result v2

    if-ge v2, v11, :cond_1fd

    const/16 v2, 0x10

    :cond_1fd
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_206
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_245

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    sget-object v18, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const/16 v24, 0xc

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    const/16 v25, 0xb

    const v8, 0x7f13033c

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v9, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v7, 0xc

    const/16 v8, 0xb

    goto :goto_206

    :cond_245
    const/16 v24, 0xc

    const/16 v25, 0xb

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    new-array v3, v3, [Ljava/lang/Integer;

    aput-object v1, v3, v21

    aput-object v2, v3, v22

    aput-object v6, v3, v20

    aput-object v7, v3, v17

    aput-object v8, v3, v16

    aput-object v9, v3, v19

    aput-object v18, v3, v15

    aput-object v10, v3, v14

    aput-object v23, v3, v13

    aput-object v24, v3, v12

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-static {v2}, Ldc/a0;->c(I)I

    move-result v2

    if-ge v2, v11, :cond_290

    goto :goto_291

    :cond_290
    move v11, v2

    :goto_291
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2, v11}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_29a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2d3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    mul-int/lit8 v6, v3, 0x3c

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    const v8, 0x7f1302d0

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v6, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_29a

    :cond_2d3
    invoke-static {v4, v2}, Ldc/b0;->i(Ljava/util/Map;Ljava/util/Map;)Ljava/util/LinkedHashMap;

    move-result-object v1

    return-object v1

    :pswitch_2d8
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-string v1, "\ud83d\udd0e Search"

    return-object v1

    :pswitch_2df
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    invoke-direct {v1, v10}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_2e9
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13047a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_2fb
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    invoke-direct {v1, v10}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_305
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-string v1, "F5"

    return-object v1

    :pswitch_30c
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    invoke-static {v1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_315
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    invoke-direct {v1, v10}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_31f
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    invoke-direct {v1, v10}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_329
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v1, 0x859800000000L

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130117

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x859c00000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v1

    :pswitch_34b
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    const/16 v2, 0x39

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_357
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13049d

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_369
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13010f

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_37b
    const/16 v24, 0xc

    const/16 v25, 0xb

    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v28

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v31

    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    const/16 v32, 0x19

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v32

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    const/16 v33, 0xe

    const/16 v2, 0x3e7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v34

    const/16 v35, 0xa

    new-array v3, v11, [Ljava/lang/Integer;

    aput-object v1, v3, v21

    aput-object v4, v3, v22

    aput-object v6, v3, v20

    aput-object v7, v3, v17

    aput-object v8, v3, v16

    aput-object v10, v3, v19

    aput-object v26, v3, v15

    aput-object v27, v3, v14

    aput-object v28, v3, v13

    aput-object v29, v3, v12

    aput-object v30, v3, v35

    aput-object v31, v3, v25

    aput-object v23, v3, v24

    const/16 v1, 0xd

    aput-object v32, v3, v1

    aput-object v18, v3, v33

    aput-object v34, v3, v9

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-static {v3}, Ldc/a0;->c(I)I

    move-result v3

    if-ge v3, v11, :cond_400

    goto :goto_401

    :cond_400
    move v11, v3

    :goto_401
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v11}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_40a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_453

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    if-eqz v4, :cond_442

    if-eq v4, v2, :cond_434

    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    const v8, 0x7f130475

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v5, v7}, Landroidx/appcompat/widget/z;->e(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_44f

    :cond_434
    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v7, 0x7f13039b

    invoke-virtual {v4, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_44f

    :cond_442
    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v7, 0x7f130180

    invoke-virtual {v4, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    :goto_44f
    invoke-interface {v3, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_40a

    :cond_453
    return-object v3

    :pswitch_454
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130406

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_data_466
    .packed-switch 0x0
        :pswitch_454
        :pswitch_37b
        :pswitch_369
        :pswitch_357
        :pswitch_34b
        :pswitch_329
        :pswitch_31f
        :pswitch_315
        :pswitch_30c
        :pswitch_305
        :pswitch_2fb
        :pswitch_2e9
        :pswitch_2df
        :pswitch_2d8
        :pswitch_181
        :pswitch_16f
        :pswitch_166
        :pswitch_141
        :pswitch_12f
        :pswitch_123
        :pswitch_117
        :pswitch_f8
        :pswitch_ec
        :pswitch_c8
        :pswitch_91
        :pswitch_7d
        :pswitch_6b
        :pswitch_5a
        :pswitch_47
    .end packed-switch
.end method
