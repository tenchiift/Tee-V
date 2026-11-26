###### Class ag.d (ag.d)
.class public final synthetic Lag/d;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lag/d;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lqh/a;Lcc/n;)V
    .registers 3

    const/16 p1, 0x10

    iput p1, p0, Lag/d;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 19

    move-object/from16 v0, p0

    iget v1, v0, Lag/d;->a:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v6, 0x1

    packed-switch v1, :pswitch_data_3c8

    sget-object v1, Lxa/f;->a:[Ljava/lang/String;

    const-wide v7, 0xbe00000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lzf/f;

    invoke-direct {v8}, Lzf/e;-><init>()V

    new-instance v9, Lcc/j;

    invoke-direct {v9, v7, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v7, 0xc200000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lzf/i;

    const-wide v10, 0xc600000000L

    invoke-static {v10, v11, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v8, v10}, Lzf/i;-><init>(Ljava/lang/String;)V

    new-instance v10, Lcc/j;

    invoke-direct {v10, v7, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v7, 0xec00000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lzf/i;

    const-wide v11, 0xf000000000L

    invoke-static {v11, v12, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v8, v11}, Lzf/i;-><init>(Ljava/lang/String;)V

    new-instance v11, Lcc/j;

    invoke-direct {v11, v7, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v7, 0x10d00000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lzf/i;

    const-wide v12, 0x11100000000L

    invoke-static {v12, v13, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v8, v1}, Lzf/i;-><init>(Ljava/lang/String;)V

    new-instance v1, Lcc/j;

    invoke-direct {v1, v7, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v4, v4, [Lcc/j;

    aput-object v9, v4, v5

    aput-object v10, v4, v6

    aput-object v11, v4, v3

    aput-object v1, v4, v2

    invoke-static {v4}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_90
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_ab

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_90

    :cond_ab
    new-instance v1, Lzf/h$a;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Ldc/s;->y0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Collections;->shuffle(Ljava/util/List;)V

    invoke-direct {v1, v2}, Lzf/h$a;-><init>(Ljava/util/List;)V

    return-object v1

    :pswitch_be
    const-wide v1, 0x2a4d00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_ca
    const-wide v1, 0xefd00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_d6
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Lvh/p$a;

    const-string v11, "android.settings.SETTINGS"

    const/16 v10, 0x30

    const-string v7, "settings"

    const/16 v8, 0x49

    const-string v9, "Device Settings"

    invoke-direct/range {v6 .. v11}, Lvh/p$a;-><init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v7, Lvh/p$a;

    const-string v12, "android.intent.action.MAIN"

    const/16 v11, 0x20

    const-string v8, "home"

    const/16 v9, 0x5c

    const-string v10, "Launcher (Home)"

    invoke-direct/range {v7 .. v12}, Lvh/p$a;-><init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v8, Lvh/p$a;

    const-string v13, "android.settings.WIRELESS_SETTINGS"

    const/16 v12, 0x30

    const-string v9, "wifi"

    const/16 v10, 0x3e

    const-string v11, "WiFi Settings"

    invoke-direct/range {v8 .. v13}, Lvh/p$a;-><init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v2, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->f()Z

    move-result v2

    if-eqz v2, :cond_12b

    new-instance v6, Lvh/p$a;

    const-string v11, "com.amazon.tv.action.NAVIGATE_TO_RECENTS"

    const/16 v10, 0x10

    const-string v7, "am_recent"

    const/16 v8, 0x1e

    const-string v9, "Recent"

    invoke-direct/range {v6 .. v11}, Lvh/p$a;-><init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_12b
    invoke-static {}, Lvh/p;->b()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "development_settings_enabled"

    invoke-static {v2, v3, v5}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-eqz v2, :cond_14d

    new-instance v3, Lvh/p$a;

    const-string v8, "android.settings.APPLICATION_DEVELOPMENT_SETTINGS"

    const/16 v7, 0x30

    const-string v4, "dev"

    const/16 v5, 0x53

    const-string v6, "Developer Options"

    invoke-direct/range {v3 .. v8}, Lvh/p$a;-><init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_14d
    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    return-object v1

    :pswitch_152
    const-wide v1, 0x28e400000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_15e
    sget-object v1, Ldc/u;->a:Ldc/u;

    sput-object v1, Lah/k5;->a:Ljava/util/List;

    sget-object v1, Lcg/l;->m:Lcg/l;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcg/k;->h(Lcg/l;Ljava/lang/String;)V

    sget-object v1, Lstudio/scillarium/ottnavigator/a$a;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    const-string v1, "arch/continue"

    invoke-static {v1}, Lstudio/scillarium/ottnavigator/a$a;->b(Ljava/lang/String;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_175
    sget-object v1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v1

    if-eqz v1, :cond_17e

    goto :goto_186

    :cond_17e
    sget-object v1, Lkg/g3;->R1:Lkg/g3;

    invoke-virtual {v1, v6}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_187

    :goto_186
    const/4 v5, 0x1

    :cond_187
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_18c
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130413

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_19a
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_19d
    :try_start_19d
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lag/g0;->a:J

    add-long/2addr v1, v3

    const/16 v3, 0x1e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v3

    sub-long/2addr v1, v3

    sget-object v3, Log/d0;->a:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_1ec

    array-length v4, v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_1c2
    if-ge v6, v4, :cond_1eb

    aget-object v8, v3, v6

    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v9

    if-eqz v9, :cond_1e8

    invoke-virtual {v8}, Ljava/io/File;->lastModified()J

    move-result-wide v9

    cmp-long v11, v9, v1

    if-ltz v11, :cond_1e0

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, ".tmp"

    invoke-static {v9, v10, v5}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_1e8

    :cond_1e0
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    move-result v8

    if-eqz v8, :cond_1e8

    add-int/lit8 v7, v7, 0x1

    :cond_1e8
    add-int/lit8 v6, v6, 0x1

    goto :goto_1c2

    :cond_1eb
    move v5, v7

    :cond_1ec
    if-lez v5, :cond_1f3

    sget-object v1, Lag/g0;->c:Lcc/n;
    :try_end_1f0
    .catch Ljava/lang/Exception; {:try_start_19d .. :try_end_1f0} :catch_1f1

    goto :goto_1f3

    :catch_1f1
    sget-object v1, Lag/g0;->c:Lcc/n;

    :cond_1f3
    :goto_1f3
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1f6
    sget-object v1, Lfh/m;->a:Ljava/lang/Integer;

    if-nez v1, :cond_1fb

    goto :goto_204

    :cond_1fb
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x19

    if-ne v1, v2, :cond_204

    const/4 v5, 0x1

    :cond_204
    :goto_204
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_209
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v7, Lxa/k;->a:[Ljava/lang/String;

    const-wide v8, 0x220600000000L

    invoke-static {v8, v9, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcc/j;

    invoke-direct {v9, v1, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-wide v10, 0x220c00000000L

    invoke-static {v10, v11, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v10, Lcc/j;

    invoke-direct {v10, v1, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-wide v11, 0x221600000000L

    invoke-static {v11, v12, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v11, Lcc/j;

    invoke-direct {v11, v1, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-wide v12, 0x221e00000000L

    invoke-static {v12, v13, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v12, Lcc/j;

    invoke-direct {v12, v1, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const-wide v13, 0x222500000000L

    invoke-static {v13, v14, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v13, Lcc/j;

    invoke-direct {v13, v8, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v1, v1, [Lcc/j;

    aput-object v9, v1, v5

    aput-object v10, v1, v6

    aput-object v11, v1, v3

    aput-object v12, v1, v2

    aput-object v13, v1, v4

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_277
    sget-object v1, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    sget-object v1, Lah/b3;->b:Ldg/a;

    invoke-static {v1}, Lah/b3;->b(Ldg/a;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_284
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    return-object v1

    :pswitch_28a
    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    sget-object v2, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v2

    if-eqz v2, :cond_29e

    const-wide v2, 0x904c00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2a7

    :cond_29e
    const-wide v2, 0x905100000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_2a7
    return-object v1

    :pswitch_2a8
    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v2, 0x8adc00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_2bd
    const-wide v1, 0x8b2100000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_2c9
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1303f9

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_2d7
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130336

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_2e5
    sget v1, Lstudio/scillarium/ottnavigator/AppStd;->j:I

    new-instance v5, Log/v;

    sget-object v1, Lxa/a;->a:[Ljava/lang/String;

    const-wide v2, 0x6304fedd409a10bcL    # 9.904558487381366E168

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide v2, 0x6304fed8409a10bcL    # 9.90452249607101E168

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v9, Lcg/f;

    invoke-direct {v9, v4}, Lcg/f;-><init>(I)V

    const/16 v16, 0x0

    const v17, 0x1ffcc

    const/4 v8, 0x0

    const/16 v10, 0x10

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-direct/range {v5 .. v17}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    return-object v1

    :pswitch_317
    new-instance v1, Ljava/util/HashMap;

    const/16 v2, 0xc8

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    return-object v1

    :pswitch_31f
    const-string v12, "4k"

    const-string v13, "orig"

    const-string v3, "sd"

    const-string v4, "hd"

    const-string v5, "hd 50"

    const-string v6, "hd 50fps"

    const-string v7, "hd premium+"

    const-string v8, "hd orig"

    const-string v9, "hd 50 orig"

    const-string v10, "fhd"

    const-string v11, "uhd"

    filled-new-array/range {v3 .. v13}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Lgh/l$a;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-static {v1, v2}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Ldc/s;->p0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    return-object v1

    :pswitch_34f
    new-array v1, v4, [Ldh/f;

    sget-object v4, Ldh/f$b;->c:Ldh/f$b;

    aput-object v4, v1, v5

    sget-object v4, Ldh/f$d;->c:Ldh/f$d;

    aput-object v4, v1, v6

    sget-object v4, Ldh/f$c;->c:Ldh/f$c;

    aput-object v4, v1, v3

    sget-object v3, Ldh/f$a;->c:Ldh/f$a;

    aput-object v3, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_370
    :goto_370
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_385

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ldh/f;

    iget-boolean v4, v4, Ldh/f;->b:Z

    if-nez v4, :cond_370

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_370

    :cond_385
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    :goto_392
    if-ge v5, v3, :cond_3a2

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v5, v5, 0x1

    check-cast v4, Ldh/f;

    iget-object v4, v4, Ldh/f;->a:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_392

    :cond_3a2
    const-string v2, "ads_pack"

    invoke-static {v1, v2}, Ldc/s;->m0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_3aa
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_3b7
    const-string v1, "on"

    const-string v2, "yes"

    const-string v3, "1"

    const-string v4, "true"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    return-object v1

    :pswitch_data_3c8
    .packed-switch 0x0
        :pswitch_3b7
        :pswitch_3aa
        :pswitch_34f
        :pswitch_31f
        :pswitch_317
        :pswitch_2e5
        :pswitch_2d7
        :pswitch_2c9
        :pswitch_2bd
        :pswitch_2a8
        :pswitch_28a
        :pswitch_284
        :pswitch_277
        :pswitch_209
        :pswitch_1f6
        :pswitch_19d
        :pswitch_19a
        :pswitch_18c
        :pswitch_175
        :pswitch_15e
        :pswitch_152
        :pswitch_d6
        :pswitch_ca
        :pswitch_be
    .end packed-switch
.end method
