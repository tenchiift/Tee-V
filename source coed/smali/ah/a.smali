###### Class ah.a (ah.a)
.class public Lah/a;
.super Ljava/lang/Object;

# interfaces
.implements Lg3/d;


# direct methods
.method public static final b(Lcd/y0;Lpc/q;Ljava/lang/Throwable;Lic/c;)Ljava/lang/Object;
    .registers 8

    instance-of v0, p3, Lcd/i;

    if-eqz v0, :cond_13

    move-object v0, p3

    check-cast v0, Lcd/i;

    iget v1, v0, Lcd/i;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/i;->c:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/i;

    invoke-direct {v0, p3}, Lic/c;-><init>(Lgc/d;)V

    :goto_18
    iget-object p3, v0, Lcd/i;->b:Ljava/lang/Object;

    iget v1, v0, Lcd/i;->c:I

    const/4 v2, 0x1

    if-eqz v1, :cond_31

    if-ne v1, v2, :cond_29

    iget-object p2, v0, Lcd/i;->a:Ljava/lang/Throwable;

    :try_start_23
    invoke-static {p3}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_27

    goto :goto_41

    :catchall_27
    move-exception p0

    goto :goto_44

    :cond_29
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_31
    invoke-static {p3}, Lcc/l;->a(Ljava/lang/Object;)V

    :try_start_34
    iput-object p2, v0, Lcd/i;->a:Ljava/lang/Throwable;

    iput v2, v0, Lcd/i;->c:I

    invoke-interface {p1, p0, p2, v0}, Lpc/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_3c
    .catchall {:try_start_34 .. :try_end_3c} :catchall_27

    sget-object p1, Lhc/a;->a:Lhc/a;

    if-ne p0, p1, :cond_41

    return-object p1

    :cond_41
    :goto_41
    sget-object p0, Lcc/r;->a:Lcc/r;

    return-object p0

    :goto_44
    if-eqz p2, :cond_4b

    if-eq p2, p0, :cond_4b

    invoke-static {p0, p2}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :cond_4b
    throw p0
.end method

.method public static final c(Landroid/content/Context;)Lze/h;
    .registers 23

    new-instance v0, Lze/h;

    sget-object v1, Lze/i;->c:Lze/k;

    if-eqz v1, :cond_8

    move-object v3, v1

    goto :goto_9

    :cond_8
    const/4 v3, 0x0

    :goto_9
    iget-object v3, v3, Lze/k;->b:Ljava/lang/String;

    if-eqz v1, :cond_f

    move-object v4, v1

    goto :goto_10

    :cond_f
    const/4 v4, 0x0

    :goto_10
    iget-wide v4, v4, Lze/k;->c:J

    if-eqz v1, :cond_16

    move-object v6, v1

    goto :goto_17

    :cond_16
    const/4 v6, 0x0

    :goto_17
    iget-object v6, v6, Lze/k;->a:Ljava/lang/String;

    if-eqz v1, :cond_1d

    move-object v7, v1

    goto :goto_1e

    :cond_1d
    const/4 v7, 0x0

    :goto_1e
    iget-object v7, v7, Lze/k;->e:Ljava/lang/String;

    if-eqz v1, :cond_23

    goto :goto_24

    :cond_23
    const/4 v1, 0x0

    :goto_24
    iget-object v1, v1, Lze/k;->d:Ljava/lang/String;

    move-wide v8, v4

    move-object v5, v7

    sget-object v7, Lkf/a;->a:Ljava/lang/String;

    move-wide v9, v8

    sget-object v8, Landroid/os/Build;->MODEL:Ljava/lang/String;

    sget-object v4, Ldf/a;->b:Ljava/lang/String;

    if-eqz v4, :cond_33

    :goto_31
    move-wide v11, v9

    goto :goto_49

    :cond_33
    sget-object v4, Ldf/a;->a:Ljava/lang/Object;

    monitor-enter v4

    :try_start_36
    sget-object v11, Ldf/a;->b:Ljava/lang/String;
    :try_end_38
    .catchall {:try_start_36 .. :try_end_38} :catchall_236

    if-eqz v11, :cond_3d

    monitor-exit v4

    :goto_3b
    move-object v4, v11

    goto :goto_31

    :cond_3d
    :try_start_3d
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v11

    invoke-static {v11}, Ldf/a;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    sput-object v11, Ldf/a;->b:Ljava/lang/String;
    :try_end_47
    .catchall {:try_start_3d .. :try_end_47} :catchall_236

    monitor-exit v4

    goto :goto_3b

    :goto_49
    sget-object v10, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    new-instance v13, Landroid/app/ActivityManager$RunningAppProcessInfo;

    invoke-direct {v13}, Landroid/app/ActivityManager$RunningAppProcessInfo;-><init>()V

    invoke-static {v13}, Landroid/app/ActivityManager;->getMyMemoryState(Landroid/app/ActivityManager$RunningAppProcessInfo;)V

    iget v13, v13, Landroid/app/ActivityManager$RunningAppProcessInfo;->importance:I

    const/16 v14, 0x64

    const/4 v15, 0x1

    if-eq v13, v14, :cond_67

    const/16 v14, 0xc8

    if-ne v13, v14, :cond_65

    goto :goto_67

    :cond_65
    const/4 v13, 0x0

    goto :goto_68

    :cond_67
    :goto_67
    const/4 v13, 0x1

    :goto_68
    xor-int/2addr v13, v15

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v14

    const-string v15, "android_id"

    invoke-static {v14, v15}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "sdk"

    sget-object v2, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    invoke-virtual {v15, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_8a

    const-string v15, "google_sdk"

    invoke-virtual {v15, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8a

    if-nez v14, :cond_88

    goto :goto_8a

    :cond_88
    const/4 v2, 0x0

    goto :goto_8b

    :cond_8a
    :goto_8a
    const/4 v2, 0x1

    :goto_8b
    sget-object v14, Landroid/os/Build;->TAGS:Ljava/lang/String;

    if-nez v2, :cond_9e

    if-eqz v14, :cond_9e

    const-string v15, "test-keys"

    move-object/from16 v18, v0

    const/4 v0, 0x0

    invoke-static {v14, v15, v0}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v14

    if-eqz v14, :cond_a0

    :goto_9c
    const/4 v0, 0x1

    goto :goto_bf

    :cond_9e
    move-object/from16 v18, v0

    :cond_a0
    new-instance v0, Ljava/io/File;

    const-string v14, "/system/app/Superuser.apk"

    invoke-direct {v0, v14}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_ae

    goto :goto_9c

    :cond_ae
    new-instance v0, Ljava/io/File;

    const-string v14, "/system/xbin/su"

    invoke-direct {v0, v14}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    if-nez v2, :cond_be

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_be

    goto :goto_9c

    :cond_be
    const/4 v0, 0x0

    :goto_bf
    new-instance v2, Lec/c;

    invoke-direct {v2}, Lec/c;-><init>()V

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v14

    instance-of v15, v14, Lze/e;

    if-eqz v15, :cond_d7

    :try_start_cc
    check-cast v14, Lze/e;

    invoke-interface {v14}, Lze/e;->a()Ljava/util/Map;

    move-result-object v14

    invoke-virtual {v2, v14}, Lec/c;->putAll(Ljava/util/Map;)V
    :try_end_d5
    .catchall {:try_start_cc .. :try_end_d5} :catchall_d6

    goto :goto_d7

    :catchall_d6
    nop

    :cond_d7
    :goto_d7
    const-string v14, "board"

    sget-object v15, Landroid/os/Build;->BOARD:Ljava/lang/String;

    invoke-virtual {v2, v14, v15}, Lec/c;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v14, "brand"

    sget-object v15, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v2, v14, v15}, Lec/c;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v14, "cpuABI"

    const-string v15, ", "

    move/from16 v19, v0

    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    invoke-static {v15, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v14, v0}, Lec/c;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "device"

    sget-object v14, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v2, v0, v14}, Lec/c;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "manufacturer"

    sget-object v14, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v2, v0, v14}, Lec/c;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "model"

    sget-object v14, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v2, v0, v14}, Lec/c;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "cpuCount"

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v14

    invoke-static {v14}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v2, v0, v14}, Lec/c;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "osVersionSdkInt"

    sget v14, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v14}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v2, v0, v14}, Lec/c;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "osVersionRelease"

    sget-object v14, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v2, v0, v14}, Lec/c;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Ljf/a;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_140

    move-object/from16 v20, v1

    move-object/from16 v21, v3

    const/4 v0, 0x0

    goto :goto_15c

    :cond_140
    const/16 v15, 0x3a

    move-object/from16 v20, v1

    const/4 v1, 0x6

    move-object/from16 v21, v3

    const/4 v3, 0x0

    invoke-static {v0, v15, v3, v1}, Lxc/n;->G(Ljava/lang/CharSequence;CII)I

    move-result v1

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v15

    if-ne v1, v15, :cond_15c

    invoke-static {v0, v14, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v14

    if-eqz v14, :cond_15c

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :cond_15c
    :goto_15c
    if-eqz v0, :cond_166

    const-string v1, "processName"

    invoke-virtual {v2, v1, v0}, Lec/c;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :cond_166
    const-string v0, "phone"

    move-object/from16 v1, p0

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v3, v0, Landroid/telephony/TelephonyManager;

    if-eqz v3, :cond_175

    check-cast v0, Landroid/telephony/TelephonyManager;

    goto :goto_176

    :cond_175
    const/4 v0, 0x0

    :goto_176
    if-eqz v0, :cond_17d

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;

    move-result-object v0

    goto :goto_17e

    :cond_17d
    const/4 v0, 0x0

    :goto_17e
    if-eqz v0, :cond_188

    const-string v3, "operatorName"

    invoke-virtual {v2, v3, v0}, Lec/c;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :cond_188
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcf/b;->b(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_19b

    const-string v1, "installer"

    invoke-virtual {v2, v1, v0}, Lec/c;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_19b
    invoke-virtual {v2}, Lec/c;->k()Lec/c;

    move-result-object v14

    sget-object v0, Ld7/j;->c:Lec/g;

    if-nez v0, :cond_1e4

    new-instance v0, Lec/g;

    invoke-direct {v0}, Lec/g;-><init>()V

    :try_start_1a8
    new-instance v1, Lze/m;

    invoke-direct {v1}, Lze/m;-><init>()V

    const/4 v2, 0x1

    new-array v2, v2, [Lpf/a;

    const/16 v17, 0x0

    aput-object v1, v2, v17

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1
    :try_end_1bc
    .catchall {:try_start_1a8 .. :try_end_1bc} :catchall_1d9

    :goto_1bc
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1ca

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Lec/g;->add(Ljava/lang/Object;)Z

    goto :goto_1bc

    :cond_1ca
    sput-object v0, Ld7/j;->c:Lec/g;

    iget-object v1, v0, Lec/g;->a:Lec/c;

    invoke-virtual {v1}, Lec/c;->k()Lec/c;

    iget v1, v1, Lec/c;->i:I

    if-lez v1, :cond_1d6

    goto :goto_1e4

    :cond_1d6
    sget-object v0, Lec/g;->b:Lec/g;

    goto :goto_1e4

    :catchall_1d9
    move-exception v0

    new-instance v1, Ljava/util/ServiceConfigurationError;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/util/ServiceConfigurationError;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :cond_1e4
    :goto_1e4
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Lec/g;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1f1
    move-object v2, v0

    check-cast v2, Lec/c$d;

    invoke-virtual {v2}, Lec/c$d;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_21e

    move-object v2, v0

    check-cast v2, Lec/c$e;

    invoke-virtual {v2}, Lec/c$e;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lpf/a;

    new-instance v3, Lze/f;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "ru.ok.tracer"

    const-string v15, "1.1.2"

    move-object/from16 p0, v0

    const-string v0, "release"

    move-object/from16 v16, v4

    const/4 v4, 0x0

    invoke-direct {v3, v2, v15, v4, v0}, Lze/f;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p0

    move-object/from16 v4, v16

    goto :goto_1f1

    :cond_21e
    move-object/from16 v16, v4

    invoke-static {v1}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v15

    move-object v4, v6

    move-wide v2, v11

    move v12, v13

    move-object/from16 v0, v18

    move/from16 v13, v19

    move-object/from16 v6, v20

    move-object/from16 v1, v21

    move-object v11, v9

    move-object/from16 v9, v16

    invoke-direct/range {v0 .. v15}, Lze/h;-><init>(Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/util/Map;Ljava/util/Set;)V

    return-object v0

    :catchall_236
    move-exception v0

    monitor-exit v4

    throw v0
.end method

.method public static d(ILandroid/view/View;)I
    .registers 4

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p0, p1}, Li9/b;->c(Landroid/content/Context;ILjava/lang/String;)Landroid/util/TypedValue;

    move-result-object p0

    iget p1, p0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_1d

    invoke-static {p1, v0}, Lj0/a;->b(ILandroid/content/Context;)I

    move-result p0

    return p0

    :cond_1d
    iget p0, p0, Landroid/util/TypedValue;->data:I

    return p0
.end method

.method public static e(Landroid/content/Context;II)I
    .registers 4

    invoke-static {p1, p0}, Li9/b;->a(ILandroid/content/Context;)Landroid/util/TypedValue;

    move-result-object p1

    if-eqz p1, :cond_16

    iget v0, p1, Landroid/util/TypedValue;->resourceId:I

    if-eqz v0, :cond_f

    invoke-static {v0, p0}, Lj0/a;->b(ILandroid/content/Context;)I

    move-result p0

    goto :goto_11

    :cond_f
    iget p0, p1, Landroid/util/TypedValue;->data:I

    :goto_11
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_17

    :cond_16
    const/4 p0, 0x0

    :goto_17
    if-eqz p0, :cond_1e

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_1e
    return p2
.end method

.method public static f(J[Ljava/lang/String;)Ljava/lang/String;
    .registers 14

    const-wide v0, 0xffffffffL

    and-long/2addr v0, p0

    const/16 v2, 0x21

    ushr-long v2, v0, v2

    xor-long/2addr v0, v2

    const-wide v2, 0x62a9d9ed799705f5L    # 1.905503099867627E167

    mul-long v0, v0, v2

    const/16 v2, 0x1c

    ushr-long v2, v0, v2

    xor-long/2addr v0, v2

    const-wide v2, -0x34db2f5a3773ca4dL    # -9.968418789810265E53

    mul-long v0, v0, v2

    const/16 v2, 0x20

    ushr-long/2addr v0, v2

    invoke-static {v0, v1}, La4/b;->k(J)J

    move-result-wide v0

    ushr-long v3, v0, v2

    const-wide/32 v5, 0xffff

    and-long/2addr v3, v5

    invoke-static {v0, v1}, La4/b;->k(J)J

    move-result-wide v0

    const/16 v7, 0x10

    ushr-long v7, v0, v7

    const-wide/32 v9, -0x10000

    and-long/2addr v7, v9

    ushr-long/2addr p0, v2

    xor-long/2addr p0, v3

    xor-long/2addr p0, v7

    long-to-int p1, p0

    invoke-static {v0, v1}, La4/b;->k(J)J

    move-result-wide v0

    div-int/lit16 p0, p1, 0x1fff

    aget-object p0, p2, p0

    rem-int/lit16 v3, p1, 0x1fff

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result p0

    int-to-long v3, p0

    shl-long/2addr v3, v2

    xor-long/2addr v0, v3

    ushr-long v3, v0, v2

    and-long/2addr v3, v5

    long-to-int p0, v3

    new-array v3, p0, [C

    const/4 v4, 0x0

    :goto_53
    if-ge v4, p0, :cond_74

    add-int v7, p1, v4

    add-int/lit8 v7, v7, 0x1

    invoke-static {v0, v1}, La4/b;->k(J)J

    move-result-wide v0

    div-int/lit16 v8, v7, 0x1fff

    aget-object v8, p2, v8

    rem-int/lit16 v7, v7, 0x1fff

    invoke-virtual {v8, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    int-to-long v7, v7

    shl-long/2addr v7, v2

    xor-long/2addr v0, v7

    ushr-long v7, v0, v2

    and-long/2addr v7, v5

    long-to-int v8, v7

    int-to-char v7, v8

    aput-char v7, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_53

    :cond_74
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v3}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method

.method public static g(IFI)I
    .registers 4

    invoke-static {p2}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p2, p1}, Ll0/a;->i(II)I

    move-result p1

    invoke-static {p1, p0}, Ll0/a;->g(II)I

    move-result p0

    return p0
.end method

.method public static h(Ljava/util/Set;)V
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    sget-object v2, Loe/g;->b:Loe/g$b;

    new-instance v3, Lorg/msgpack/core/buffer/OutputStreamBufferOutput;

    iget v4, v2, Loe/g$b;->c:I

    invoke-direct {v3, v1, v4}, Lorg/msgpack/core/buffer/OutputStreamBufferOutput;-><init>(Ljava/io/OutputStream;I)V

    new-instance v4, Loe/i;

    invoke-direct {v4, v3, v2}, Loe/i;-><init>(Lorg/msgpack/core/buffer/MessageBufferOutput;Loe/g$b;)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_14} :catch_3e

    :try_start_14
    new-instance v2, Lag/n;

    invoke-direct {v2, v4}, Lag/n;-><init>(Loe/i;)V

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lag/n;->c(B)V

    invoke-static {p0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v2, p0}, Lag/n;->a(Ljava/util/List;)V

    sget-object p0, Lcc/r;->a:Lcc/r;
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_40

    :try_start_26
    invoke-virtual {v4}, Loe/i;->close()V

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_2d} :catch_3e

    sget-object v1, Lcg/l;->t:Lcg/l;

    new-instance v2, Lcg/w;

    new-instance v3, Lcg/s;

    invoke-direct {v3, p0}, Lcg/s;-><init>([B)V

    const/4 p0, 0x7

    invoke-direct {v2, v0, v0, v3, p0}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {v1, v2}, Lcg/l;->a(Lcg/w;)V

    return-void

    :catch_3e
    move-exception p0

    goto :goto_47

    :catchall_40
    move-exception p0

    :try_start_41
    throw p0
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_42

    :catchall_42
    move-exception v1

    :try_start_43
    invoke-static {v4, p0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_47} :catch_3e

    :goto_47
    invoke-static {p0, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public shutdown()V
    .registers 1

    return-void
.end method
