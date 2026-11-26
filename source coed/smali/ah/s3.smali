###### Class ah.s3 (ah.s3)
.class public final synthetic Lah/s3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lah/s3;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 12

    iget v0, p0, Lah/s3;->a:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    const/4 v5, 0x1

    packed-switch v0, :pswitch_data_27a

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    return-object v0

    :pswitch_1a
    const-wide v0, 0x105e00000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_24
    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->d()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.telephony"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_33

    goto :goto_56

    :cond_33
    invoke-static {}, Lvh/p;->j()Z

    move-result v0

    if-eqz v0, :cond_3a

    goto :goto_56

    :cond_3a
    invoke-static {}, Lvh/p;->b()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/telephony/TelephonyManager;

    if-eqz v1, :cond_4b

    move-object v2, v0

    check-cast v2, Landroid/telephony/TelephonyManager;

    :cond_4b
    if-eqz v2, :cond_52

    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getPhoneType()I

    move-result v0

    goto :goto_53

    :cond_52
    const/4 v0, 0x0

    :goto_53
    if-eqz v0, :cond_56

    const/4 v3, 0x1

    :cond_56
    :goto_56
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_5b
    sget-object v0, Lkg/f3;->t:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->a()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_66
    new-instance v0, Lag/y;

    invoke-direct {v0}, Lag/y;-><init>()V

    return-object v0

    :pswitch_6c
    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v1, Lkg/g3;->A4:Lkg/g3;

    invoke-virtual {v1, v5}, Lkg/g3;->l(Z)Z

    move-result v2

    xor-int/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_7f
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130335

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x688300000000L

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v0

    :pswitch_95
    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->f()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    return-object v0

    :pswitch_a3
    sget-object v0, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v0, :cond_ac

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_b8

    :cond_ac
    sget-object v0, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v0, v5}, Lkg/g3;->l(Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_b8
    if-nez v0, :cond_e0

    sget-object v0, Lkg/g3;->y0:Lkg/g3;

    invoke-virtual {v0, v5}, Lkg/g3;->t(Z)J

    move-result-wide v0

    long-to-int v1, v0

    if-gez v1, :cond_c4

    goto :goto_e0

    :cond_c4
    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v0

    if-eqz v0, :cond_d6

    const-wide v0, 0x900800000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_e9

    :cond_d6
    const-wide v0, 0x900f00000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_e9

    :cond_e0
    :goto_e0
    const-wide v0, 0x900200000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_e9
    return-object v0

    :pswitch_ea
    const-wide v6, 0x8a5400000000L

    invoke-static {v6, v7, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v6, 0x7f130157

    invoke-virtual {v2, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v6, 0x8a5700000000L

    invoke-static {v6, v7, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v6, Lcc/j;

    invoke-direct {v6, v0, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v7, 0x8a6600000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const v2, 0x7f13046a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v7, 0x8a6900000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v4, Lcc/j;

    invoke-direct {v4, v0, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v0, v1, [Lcc/j;

    aput-object v6, v0, v3

    aput-object v4, v0, v5

    invoke-static {v0}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v0

    new-instance v2, Luc/f;

    const/16 v3, 0x14

    invoke-direct {v2, v1, v3, v5}, Luc/d;-><init>(III)V

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-static {v1}, Ldc/a0;->c(I)I

    move-result v1

    const/16 v3, 0x10

    if-ge v1, v3, :cond_14d

    const/16 v1, 0x10

    :cond_14d
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v1}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {v2}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_156
    move-object v2, v1

    check-cast v2, Luc/e;

    iget-boolean v2, v2, Luc/e;->c:Z

    if-eqz v2, :cond_170

    move-object v2, v1

    check-cast v2, Luc/e;

    invoke-virtual {v2}, Luc/e;->nextInt()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_156

    :cond_170
    invoke-static {v0, v3}, Ldc/b0;->i(Ljava/util/Map;Ljava/util/Map;)Ljava/util/LinkedHashMap;

    move-result-object v0

    return-object v0

    :pswitch_175
    const-wide v0, 0x8b0c00000000L    # 7.55345621752E-310

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_17f
    new-instance v0, Lgg/a;

    const/16 v1, 0x5b

    invoke-direct {v0, v1}, Lgg/a;-><init>(I)V

    return-object v0

    :pswitch_187
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    return-object v0

    :pswitch_18f
    :try_start_18f
    new-instance v0, Ljava/io/File;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v4, "imgepg"

    invoke-direct {v0, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1ab

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_1ee

    :catch_1a9
    move-exception v0

    goto :goto_1e9

    :cond_1ab
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    const/4 v1, 0x7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v6

    sub-long/2addr v4, v6

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1e4

    array-length v1, v0

    const/4 v6, 0x0

    :goto_1c6
    if-ge v3, v1, :cond_1e3

    aget-object v7, v0, v3

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_1e0

    invoke-virtual {v7}, Ljava/io/File;->lastModified()J

    move-result-wide v8

    cmp-long v10, v8, v4

    if-gez v10, :cond_1e0

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    move-result v7

    if-eqz v7, :cond_1e0

    add-int/lit8 v6, v6, 0x1

    :cond_1e0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c6

    :cond_1e3
    move v3, v6

    :cond_1e4
    if-lez v3, :cond_1ec

    sget-object v0, Lag/g0;->c:Lcc/n;
    :try_end_1e8
    .catch Ljava/lang/Exception; {:try_start_18f .. :try_end_1e8} :catch_1a9

    goto :goto_1ec

    :goto_1e9
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_1ec
    :goto_1ec
    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_1ee
    return-object v0

    :pswitch_1ef
    const-wide v5, 0x1fce00000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->k()Z

    move-result v3

    if-eqz v3, :cond_20a

    const-wide v2, 0x1fd100000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_233

    :cond_20a
    invoke-static {}, Lvh/p;->i()Z

    move-result v3

    if-eqz v3, :cond_21a

    const-wide v2, 0x1fd400000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_233

    :cond_21a
    invoke-static {v2}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_22a

    const-wide v2, 0x1fd700000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_233

    :cond_22a
    const-wide v2, 0x1fdd00000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_233
    invoke-static {v0, v2}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    sget-object v2, Lfh/n;->a:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lch/o;

    const-wide v5, 0x1fdf00000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lah/o5;

    invoke-direct {v5, v1}, Lah/o5;-><init>(I)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v6, 0x83b700000000L

    invoke-static {v6, v7, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v6, 0x83be00000000L

    invoke-static {v6, v7, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v6, 0x83c500000000L

    invoke-static {v6, v7, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v2, v3, v0, v5}, Lch/o;->c(Ljava/lang/String;Ljava/util/Map;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_26e
    invoke-static {}, Lcg/r$a;->values()[Lcg/r$a;

    move-result-object v0

    return-object v0

    :pswitch_273
    sget-object v0, Lkg/g3;->Z:Lkg/g3;

    invoke-virtual {v0, v5}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_data_27a
    .packed-switch 0x0
        :pswitch_273
        :pswitch_26e
        :pswitch_1ef
        :pswitch_18f
        :pswitch_187
        :pswitch_17f
        :pswitch_175
        :pswitch_ea
        :pswitch_a3
        :pswitch_95
        :pswitch_7f
        :pswitch_6c
        :pswitch_66
        :pswitch_5b
        :pswitch_24
        :pswitch_1a
    .end packed-switch
.end method
