###### Class ag.p (ag.p)
.class public final Lag/p;
.super Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static a(Landroid/content/Context;)Z
    .registers 14

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    :try_start_5
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    const/16 v4, 0x64

    const/4 v5, 0x0

    const/high16 v6, 0x100000

    if-lt v2, v3, :cond_73

    const-class v2, Landroid/os/storage/StorageManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/storage/StorageManager;

    if-eqz v2, :cond_8b

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/os/storage/StorageManager;->getUuidForPath(Ljava/io/File;)Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/os/storage/StorageManager;->getAllocatableBytes(Ljava/util/UUID;)J

    move-result-wide v7

    int-to-long v9, v6

    div-long/2addr v7, v9
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_28} :catch_3b

    const/16 v3, 0x1f4

    int-to-long v11, v3

    cmp-long v3, v7, v11

    if-lez v3, :cond_30

    goto :goto_8b

    :cond_30
    int-to-long v3, v4

    cmp-long v6, v7, v3

    if-ltz v6, :cond_40

    mul-long v7, v7, v9

    :try_start_37
    invoke-virtual {v2, v0, v7, v8}, Landroid/os/storage/StorageManager;->allocateBytes(Ljava/util/UUID;J)V
    :try_end_3a
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_3a} :catch_3d
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_3a} :catch_3b

    return v1

    :catch_3b
    move-exception p0

    goto :goto_8d

    :catch_3d
    :try_start_3d
    sget-object p0, Lag/g0;->c:Lcc/n;

    goto :goto_8c

    :cond_40
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    const-wide/16 v6, 0x3e8

    long-to-double v6, v6

    mul-double v2, v2, v6

    double-to-long v2, v2

    new-instance v0, Lag/o;

    invoke-direct {v0, p0}, Lag/o;-><init>(Landroid/content/Context;)V

    const-wide/16 v6, 0x0

    cmp-long p0, v2, v6

    if-gtz p0, :cond_67

    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return v5

    :cond_67
    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return v5

    :cond_73
    new-instance v0, Landroid/os/StatFs;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v2

    int-to-long v6, v6

    div-long/2addr v2, v6
    :try_end_86
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_86} :catch_3b

    int-to-long v6, v4

    cmp-long p0, v2, v6

    if-lez p0, :cond_8c

    :cond_8b
    :goto_8b
    return v1

    :cond_8c
    :goto_8c
    return v5

    :goto_8d
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return v1
.end method

.method public static b(Lstudio/scillarium/ottnavigator/b;)Z
    .registers 3

    const-string v0, "power"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;

    if-nez p0, :cond_b

    goto :goto_1e

    :cond_b
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_16

    invoke-virtual {p0}, Landroid/os/PowerManager;->isDeviceIdleMode()Z

    move-result p0

    return p0

    :cond_16
    invoke-virtual {p0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result p0

    if-nez p0, :cond_1e

    const/4 p0, 0x1

    return p0

    :cond_1e
    :goto_1e
    const/4 p0, 0x0

    return p0
.end method

.method public static c(Landroid/app/Activity;Ljava/lang/String;ZZI)V
    .registers 9

    and-int/lit8 v0, p4, 0x2

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    :cond_a
    and-int/lit8 v0, p4, 0x4

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    const/4 p2, 0x0

    :cond_10
    and-int/lit8 v0, p4, 0x8

    if-eqz v0, :cond_15

    const/4 p3, 0x0

    :cond_15
    and-int/lit8 p4, p4, 0x20

    if-eqz p4, :cond_1b

    const/4 p4, 0x0

    goto :goto_1c

    :cond_1b
    const/4 p4, 0x1

    :goto_1c
    const/4 v0, 0x0

    if-nez p4, :cond_24

    if-eqz p2, :cond_22

    goto :goto_24

    :cond_22
    move-object v2, v0

    goto :goto_2a

    :cond_24
    :goto_24
    const-string v2, "market://details?id="

    invoke-static {v2, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_2a
    if-nez p4, :cond_31

    if-eqz p3, :cond_2f

    goto :goto_31

    :cond_2f
    move-object p3, v0

    goto :goto_37

    :cond_31
    :goto_31
    const-string p3, "appmarket://details?id="

    invoke-static {p3, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    :goto_37
    if-nez p4, :cond_3b

    move-object v3, v0

    goto :goto_41

    :cond_3b
    const-string v3, "https://apps.rustore.ru/app/"

    invoke-static {v3, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_41
    if-nez p4, :cond_45

    if-eqz p2, :cond_4b

    :cond_45
    const-string p2, "https://play.google.com/store/apps/details?id="

    invoke-static {p2, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_4b
    filled-new-array {v2, p3, v3, v0}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    new-instance p2, Ljava/util/ArrayList;

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result p3

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p3

    const/4 p4, 0x0

    :goto_61
    if-ge p4, p3, :cond_7f

    invoke-virtual {p1, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 p4, p4, 0x1

    check-cast v0, Ljava/lang/String;

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v2, v3, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v0, 0x40080000    # 2.125f

    invoke-virtual {v2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_61

    :cond_7f
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_83
    if-ge v1, p1, :cond_93

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    add-int/lit8 v1, v1, 0x1

    check-cast p3, Landroid/content/Intent;

    :try_start_8d
    invoke-virtual {p0, p3}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_90
    .catch Landroid/content/ActivityNotFoundException; {:try_start_8d .. :try_end_90} :catch_91

    goto :goto_93

    :catch_91
    nop

    goto :goto_83

    :cond_93
    :goto_93
    return-void
.end method
