###### Class com.huawei.openalliance.ad.ppskit.utils.ah (com.huawei.openalliance.ad.ppskit.utils.ah)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/ah;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "DeviceUtil"

.field private static final b:Ljava/lang/String; = "/sys/devices/system/cpu/"

.field private static final c:Ljava/lang/String; = "cpu[0-9]"

.field private static final d:Ljava/lang/String; = "/sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_max_freq"

.field private static final e:Ljava/lang/String; = "/proc/sys/kernel/random/boot_id"

.field private static final f:Ljava/lang/String; = "/data/data"

.field private static final g:Ljava/lang/String; = "."

.field private static final h:Ljava/lang/String; = "UTF-8"

.field private static final i:Ljava/lang/String; = "/proc/meminfo"

.field private static final j:J = 0xbb8L

.field private static final k:Ljava/lang/String; = "KIT_GROY_DeviceUtil"

.field private static final l:Ljava/lang/String; = "KIT_MAGNET_DeviceUtil"

.field private static final m:Ljava/lang/String; = "KIT_ACCELER_DeviceUtil"

.field private static final n:Ljava/lang/String; = "KIT_BARO_DeviceUtil"

.field private static final o:F = 1.5f

.field private static final p:I = 0x1

.field private static final q:I = 0x2

.field private static final r:I = 0x6

.field private static final s:Ljava/lang/String; = "huanglong.product.type.tv"

.field private static final t:Ljava/lang/String; = "com.huawei.hardware.screen.type.eink"

.field private static final u:Ljava/lang/String; = "yyyy-MM-dd HH:mm:ss"

.field private static final v:Ljava/lang/String; = "com.huawei.android.util.SystemInfo"

.field private static final w:Ljava/lang/String; = "getDeviceRam"

.field private static final x:Ljava/lang/String; = "true"

.field private static final y:I = 0x3e8

.field private static final z:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static A(Landroid/content/Context;)I
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->O()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_13

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->O()Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_13
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ag;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->c()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(I)V

    return p0
.end method

.method private static A(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 5

    const-string v0, "sensor"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/SensorManager;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    if-eqz v0, :cond_29

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;

    invoke-direct {v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;-><init>(Landroid/hardware/SensorManager;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$3;

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$3;-><init>(Landroid/hardware/SensorManager;Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;)V

    const-string p0, "KIT_ACCELER_DeviceUtil"

    const-wide/16 v1, 0xbb8

    invoke-static {v0, p0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/by;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->B()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_29
    const/4 p0, 0x0

    return-object p0
.end method

.method private static B(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 5

    const-string v0, "sensor"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/SensorManager;

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    if-eqz v0, :cond_29

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;

    invoke-direct {v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;-><init>(Landroid/hardware/SensorManager;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$5;

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$5;-><init>(Landroid/hardware/SensorManager;Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;)V

    const-string p0, "KIT_MAGNET_DeviceUtil"

    const-wide/16 v1, 0xbb8

    invoke-static {v0, p0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/by;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->C()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_29
    const/4 p0, 0x0

    return-object p0
.end method

.method public static B(Landroid/content/Context;)Z
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->U()Ljava/lang/Boolean;

    move-result-object v3

    if-eqz v3, :cond_18

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->U()Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :catchall_15
    move-exception p0

    const/4 v0, 0x1

    goto :goto_35

    :cond_18
    const-string v3, "sensor"

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/SensorManager;

    invoke-virtual {p0, v2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0
    :try_end_24
    .catchall {:try_start_6 .. :try_end_24} :catchall_15

    if-eqz p0, :cond_28

    const/4 p0, 0x1

    goto :goto_29

    :cond_28
    const/4 p0, 0x0

    :goto_29
    :try_start_29
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->b(Ljava/lang/Boolean;)V
    :try_end_30
    .catchall {:try_start_29 .. :try_end_30} :catchall_31

    return p0

    :catchall_31
    move-exception v0

    move-object v4, v0

    move v0, p0

    move-object p0, v4

    :goto_35
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v1

    const-string p0, "DeviceUtil"

    const-string v1, "getHasAccAndRotate err: %s"

    invoke-static {p0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method

.method private static C(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 5

    const-string v0, "sensor"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/SensorManager;

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    if-eqz v0, :cond_29

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;

    invoke-direct {v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;-><init>(Landroid/hardware/SensorManager;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$7;

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$7;-><init>(Landroid/hardware/SensorManager;Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;)V

    const-string p0, "KIT_BARO_DeviceUtil"

    const-wide/16 v1, 0xbb8

    invoke-static {v0, p0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/by;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->D()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_29
    const/4 p0, 0x0

    return-object p0
.end method

.method public static C(Landroid/content/Context;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    :try_start_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/u;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/al;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/al;->j()Z

    move-result p0
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_d

    return p0

    :catchall_d
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p0, v1, v0

    const-string p0, "DeviceUtil"

    const-string v2, "isEinkDevice exception: %s"

    invoke-static {p0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method

.method private static D(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 6

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;-><init>(Landroid/content/Intent;)V

    const-string p0, "level"

    const/4 v0, -0x1

    invoke-virtual {v1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    const-string v2, "scale"

    invoke-virtual {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    int-to-float v2, p0

    int-to-float v3, v1

    div-float/2addr v2, v3

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float v2, v2, v3

    float-to-int v2, v2

    if-eq p0, v0, :cond_34

    if-ne v1, v0, :cond_2b

    goto :goto_34

    :cond_2b
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_36

    :cond_34
    :goto_34
    const-string p0, "NOT_FOUND"

    :goto_36
    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->A(Ljava/lang/String;)V

    return-object p0
.end method

.method public static D(Landroid/content/Context;)Z
    .registers 2

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    if-nez p0, :cond_f

    const-string p0, "DeviceUtil"

    const-string v0, "packageManager is null."

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_f
    const-string v0, "huanglong.product.type.tv"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static E(Landroid/content/Context;)J
    .registers 5

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->d(Landroid/content/Context;)Z

    move-result p0

    const-wide/16 v0, 0x0

    if-eqz p0, :cond_d

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->m()J

    move-result-wide v2

    goto :goto_e

    :cond_d
    move-wide v2, v0

    :goto_e
    cmp-long p0, v2, v0

    if-gtz p0, :cond_17

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->n()J

    move-result-wide v0

    return-wide v0

    :cond_17
    return-wide v2
.end method

.method private static E(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 5

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;-><init>(Landroid/content/Intent;)V

    const-string p0, "status"

    const/4 v0, 0x1

    invoke-virtual {v1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_1e

    const-string p0, "NOT_FOUND"

    goto :goto_26

    :cond_1e
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_26
    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->B(Ljava/lang/String;)V

    return-object p0
.end method

.method private static F(Landroid/content/Context;)J
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/db;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->f(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0

    :cond_13
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private static F(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Z
    .registers 3

    const-string p0, "http.proxyPort"

    invoke-static {p0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "http.proxyHost"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz p0, :cond_f

    goto :goto_11

    :cond_f
    const-string p0, "-1"

    :goto_11
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_20

    const/4 v0, -0x1

    if-eq p0, v0, :cond_20

    const/4 p0, 0x1

    goto :goto_21

    :cond_20
    const/4 p0, 0x0

    :goto_21
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->c(Ljava/lang/Boolean;)V

    return p0
.end method

.method private static G(Landroid/content/Context;)Z
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "android.permission.ACCESS_FINE_LOCATION"

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v2, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_18
    if-ge v3, v2, :cond_29

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/lang/String;

    invoke-static {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_18

    return v0

    :cond_29
    const/4 p0, 0x1

    return p0
.end method

.method private static G(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Z
    .registers 4

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "adb_enabled"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    if-lez p0, :cond_e

    const/4 v1, 0x1

    :cond_e
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->d(Ljava/lang/Boolean;)V

    return v1
.end method

.method private static H(Landroid/content/Context;)Z
    .registers 5

    const/4 v0, 0x0

    const-string v1, "DeviceUtil"

    if-nez p0, :cond_b

    const-string p0, "loc_tag isGpsSwitchOpen Context is null"

    :goto_7
    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_b
    :try_start_b
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v2, "location_mode"

    invoke-static {p0, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0
    :try_end_15
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_b .. :try_end_15} :catch_2c

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "loc_tag isGpsSwitchOpen locationMode is "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x3

    if-ne p0, v1, :cond_2b

    const/4 p0, 0x1

    return p0

    :cond_2b
    return v0

    :catch_2c
    const-string p0, "loc_tag isGpsSwitchOpen SettingNotFoundException"

    goto :goto_7
.end method

.method private static H(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Z
    .registers 8

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;-><init>(Landroid/content/Intent;)V

    const-string p0, "status"

    const/4 v0, -0x1

    invoke-virtual {v1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-eq p0, v4, :cond_23

    const/4 v5, 0x5

    if-ne p0, v5, :cond_21

    goto :goto_23

    :cond_21
    const/4 p0, 0x0

    goto :goto_24

    :cond_23
    :goto_23
    const/4 p0, 0x1

    :goto_24
    const-string v5, "plugged"

    invoke-virtual {v1, v5, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v4, :cond_2e

    const/4 v0, 0x1

    goto :goto_2f

    :cond_2e
    const/4 v0, 0x0

    :goto_2f
    if-eqz p0, :cond_34

    if-eqz v0, :cond_34

    goto :goto_35

    :cond_34
    const/4 v2, 0x0

    :goto_35
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->e(Ljava/lang/Boolean;)V

    return v2
.end method

.method private static I(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/Boolean;
    .registers 3

    const-string v0, "com.huawei.works"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->e(Z)V

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static J(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/Boolean;
    .registers 7

    const-string v0, "DeviceUtil"

    const/4 v1, 0x1

    :try_start_3
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/kz;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kz;

    move-result-object p0

    const-string v2, "queryChildMode"

    const-string v3, ""

    const-class v4, Ljava/lang/String;

    invoke-virtual {p0, v2, v3, v4, v1}, Lcom/huawei/openalliance/ad/ppskit/kz;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;Z)Lcom/huawei/openalliance/ad/ppskit/lb;

    move-result-object p0

    if-eqz p0, :cond_4f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/lb;->b()I

    move-result v2

    const/16 v3, 0xc8

    if-ne v3, v2, :cond_4f

    const-string v2, "query child mode success"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/lb;->a()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_31

    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    :catchall_2f
    move-exception p0

    goto :goto_3d

    :cond_31
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->f(Z)V

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0
    :try_end_3c
    .catchall {:try_start_3 .. :try_end_3c} :catchall_2f

    return-object p0

    :goto_3d
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-array p1, v1, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, p1, v1

    const-string p0, "query child mode err: %s"

    invoke-static {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4f
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0
.end method

.method public static a(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ao;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ks;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/ks;->a()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_f
    const/4 p0, 0x0

    return-object p0
.end method

.method public static a(Landroid/content/Context;J)Ljava/lang/String;
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->q()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object v1

    goto :goto_23

    :cond_13
    const-string v2, "getWifi"

    invoke-static {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_23

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$12;

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$12;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    :cond_23
    :goto_23
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2d

    const/4 p0, 0x0

    return-object p0

    :cond_2d
    return-object v1
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 11

    const-string v0, "DeviceUtil"

    const/4 v1, 0x0

    :try_start_3
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/du;->b(Landroid/content/Context;)Landroid/net/wifi/WifiInfo;

    move-result-object v2

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_21

    const/16 v4, 0x1d

    const-string v5, ""

    const-string v6, "\""

    const-string v7, "<unknown ssid>"

    const-string v8, "NOT_FOUND"

    if-lt v3, v4, :cond_31

    :try_start_15
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->G(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_23

    const-string p0, "get wifi name has no location permission "

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-object v8

    :catchall_21
    move-exception p0

    goto :goto_82

    :cond_23
    if-eqz v2, :cond_71

    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_71

    move-object v1, p0

    goto :goto_71

    :cond_31
    if-eqz v2, :cond_71

    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v2

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v3, "wifi"

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v3

    if-nez v3, :cond_71

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_51
    :goto_51
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_71

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/WifiConfiguration;

    if-eqz v3, :cond_51

    iget v4, v3, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-ne v4, v2, :cond_51

    iget-object v3, v3, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v3, v6, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_51

    move-object v1, v3

    goto :goto_51

    :cond_71
    :goto_71
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_7d

    invoke-virtual {v1, v6, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    move-object v1, p0

    goto :goto_7e

    :cond_7d
    move-object v1, v8

    :goto_7e
    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m(Ljava/lang/String;)V
    :try_end_81
    .catchall {:try_start_15 .. :try_end_81} :catchall_21

    return-object v1

    :goto_82
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, p1, v2

    const-string p0, "getWifi exception: %s"

    invoke-static {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->aC(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_17

    :cond_f
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/t;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ak;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/ak;->a()Ljava/lang/String;

    move-result-object p0

    :goto_17
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 3

    const-string v0, "ro.product.cpu.abi"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_12

    const-string v0, "ro.product.cpu.abilist64"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_12
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1a

    const-string v0, "NOT_FOUND"

    :cond_1a
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o(Ljava/lang/String;)V

    return-object v0
.end method

.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "get"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v5

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_1f

    return-object v0

    :catchall_1f
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "An throwable occurred while reading: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "DeviceUtil"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, ""

    return-object p0
.end method

.method public static a()Z
    .registers 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public static a(Landroid/content/Context;JLjava/lang/String;)Z
    .registers 7

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->Z()Ljava/lang/Boolean;

    move-result-object v1

    if-nez v1, :cond_f

    invoke-static {p0, v0, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_f
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->Z()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v2, "getEmulator"

    invoke-static {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_27

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$14;

    invoke-direct {p1, p0, v0, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$14;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    :cond_27
    return v1
.end method

.method public static synthetic a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;Ljava/lang/String;)Z
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static b(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->c()Z

    move-result v0

    const-string v1, "DeviceUtil"

    if-eqz v0, :cond_36

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->o(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_36

    :cond_13
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->Q()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_26

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->r(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_26
    const-string p0, "use cached udid"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "NOT_FOUND"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_35

    const/4 p0, 0x0

    return-object p0

    :cond_35
    return-object v2

    :cond_36
    :goto_36
    const-string p0, "not enable user info or oobe, skip udid."

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, ""

    return-object p0
.end method

.method public static b(Landroid/content/Context;J)Ljava/lang/String;
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->ai()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object v1

    goto :goto_23

    :cond_13
    const-string v2, "getWifiLevel"

    invoke-static {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_23

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$17;

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$17;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    :cond_23
    :goto_23
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2d

    const/4 p0, 0x0

    return-object p0

    :cond_2d
    return-object v1
.end method

.method public static b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 7

    const-string v0, "DeviceUtil"

    const/4 v1, 0x0

    :try_start_3
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/du;->b(Landroid/content/Context;)Landroid/net/wifi/WifiInfo;

    move-result-object v2

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    if-lt v3, v4, :cond_1d

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->G(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_1d

    const-string p0, "get wifi level has no location permission "

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "NOT_FOUND"

    return-object p0

    :catchall_1b
    move-exception p0

    goto :goto_2b

    :cond_1d
    if-eqz v2, :cond_27

    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    :cond_27
    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->M(Ljava/lang/String;)V
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_1b

    return-object v1

    :goto_2b
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, p1, v2

    const-string p0, "getWifiLevel exception: %s"

    invoke-static {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1
.end method

.method public static b(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    if-eqz p0, :cond_2d

    const/16 v0, 0x80

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1c

    if-lt p1, v0, :cond_1f

    invoke-virtual {p0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1f
    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0
    :try_end_25
    .catchall {:try_start_0 .. :try_end_25} :catchall_26

    return-object p0

    :catchall_26
    const-string p0, "DeviceUtil"

    const-string p1, "fail to get appVerCode"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2d
    const/4 p0, 0x0

    return-object p0
.end method

.method private static b(Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 3

    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/sys/devices/system/cpu/"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$a;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$a;-><init>()V

    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v0

    array-length v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_1a

    goto :goto_22

    :catchall_1a
    const-string v0, "DeviceUtil"

    const-string v1, "get CpuCoreCnt exception"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_22
    if-nez v0, :cond_26

    const-string v0, "NOT_FOUND"

    :cond_26
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->p(Ljava/lang/String;)V

    return-object v0
.end method

.method public static b()Z
    .registers 2

    sget v0, Lcom/huawei/openalliance/ad/ppskit/utils/bb$a;->a:I

    const/16 v1, 0x10

    if-ge v0, v1, :cond_f

    sget v0, Lcom/huawei/openalliance/ad/ppskit/utils/bb$a;->b:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    return v0

    :cond_f
    :goto_f
    const/4 v0, 0x1

    return v0
.end method

.method private static b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;Ljava/lang/String;)Z
    .registers 10

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "/system/lib/libc_malloc_debug_qemu.so"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "/sys/qemu_trace"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "/system/bin/qemu-props"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "/dev/socket/genyd"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "/dev/socket/baseband_genyd"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "/dev/socket/qemud"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "/dev/qemu_pipe"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_2e
    const/4 v4, 0x1

    if-ge v3, v1, :cond_46

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    check-cast v5, Ljava/lang/String;

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_2e

    const/4 v0, 0x1

    goto :goto_47

    :cond_46
    const/4 v0, 0x0

    :goto_47
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p0

    invoke-interface {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->bE(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_6f

    const-string p2, ","

    invoke-virtual {p0, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length p2, p0

    :goto_5c
    if-ge v2, p2, :cond_6f

    aget-object v1, p0, v2

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_6c

    goto :goto_70

    :cond_6c
    add-int/lit8 v2, v2, 0x1

    goto :goto_5c

    :cond_6f
    move v4, v0

    :goto_70
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->f(Ljava/lang/Boolean;)V

    return v4
.end method

.method public static c()Ljava/lang/String;
    .registers 2

    const-string v0, "ro.build.version.emui"

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bb;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static c(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/aj;->e()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string v1, "DeviceUtil"

    const-string v2, "getHMVerion, ver= %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 p0, 0x0

    :cond_1c
    return-object p0
.end method

.method public static c(Landroid/content/Context;J)Ljava/lang/String;
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->r()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->s(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_13
    const-string v2, "NOT_FOUND"

    invoke-static {v2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2d

    const-string v1, "getPdtName"

    invoke-static {v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_2b

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$18;

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$18;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    :cond_2b
    const/4 p0, 0x0

    return-object p0

    :cond_2d
    return-object v1
.end method

.method public static synthetic c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->s(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static c(Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 8

    const-string v0, "DeviceUtil"

    const-string v1, "get CpuSpeed:"

    const/4 v2, 0x0

    :try_start_5
    new-instance v3, Ljava/io/FileReader;

    const-string v4, "/sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_max_freq"

    invoke-direct {v3, v4}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_2c

    :try_start_c
    new-instance v4, Ljava/io/BufferedReader;

    invoke-direct {v4, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_11
    .catchall {:try_start_c .. :try_end_11} :catchall_29

    :try_start_11
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_22

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2
    :try_end_1f
    .catchall {:try_start_11 .. :try_end_1f} :catchall_20

    goto :goto_22

    :catchall_20
    move-exception v5

    goto :goto_2f

    :cond_22
    :goto_22
    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    goto :goto_3f

    :catchall_29
    move-exception v5

    move-object v4, v2

    goto :goto_2f

    :catchall_2c
    move-exception v5

    move-object v3, v2

    move-object v4, v3

    :goto_2f
    :try_start_2f
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3e
    .catchall {:try_start_2f .. :try_end_3e} :catchall_66

    goto :goto_22

    :goto_3f
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v3, "NOT_FOUND"

    if-eqz v1, :cond_48

    goto :goto_62

    :cond_48
    :try_start_48
    invoke-static {v2}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const v2, 0x49742400    # 1000000.0f

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3
    :try_end_5c
    .catch Ljava/lang/NumberFormatException; {:try_start_48 .. :try_end_5c} :catch_5d

    goto :goto_62

    :catch_5d
    const-string v1, "getCpuSpeed toInteger NumberFormatException"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_62
    invoke-virtual {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->q(Ljava/lang/String;)V

    return-object v3

    :catchall_66
    move-exception p0

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p0
.end method

.method public static d(Landroid/content/Context;J)Ljava/lang/Long;
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->v()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->t(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2c

    :cond_13
    const-string v2, "NOT_FOUND"

    invoke-static {v2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2c

    const-string v1, "getTotalMem"

    invoke-static {v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_2b

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$19;

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$19;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    :cond_2b
    const/4 v1, 0x0

    :cond_2c
    :goto_2c
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->h(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public static d()Ljava/lang/String;
    .registers 2

    const-string v0, "ro.build.version.magic"

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bb;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic d(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->t(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static d(Landroid/content/Context;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_b

    const-string p0, "DeviceUtil"

    const-string v1, "context should not be null!"

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_b
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/16 v1, 0x20

    if-ne v1, p0, :cond_1d

    const/4 p0, 0x1

    return p0

    :cond_1d
    return v0
.end method

.method public static e(Landroid/content/Context;J)Ljava/lang/Long;
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->w()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->v(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object v1

    goto :goto_23

    :cond_13
    const-string v2, "getFreeSto"

    invoke-static {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_23

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$20;

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$20;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    :cond_23
    :goto_23
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2c

    const/4 v1, 0x0

    :cond_2c
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->h(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic e(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->v(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static e()Z
    .registers 2

    sget v0, Lcom/huawei/openalliance/ad/ppskit/utils/bb$a;->a:I

    const/16 v1, 0x15

    if-ge v0, v1, :cond_f

    sget v0, Lcom/huawei/openalliance/ad/ppskit/utils/bb$a;->b:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    return v0

    :cond_f
    :goto_f
    const/4 v0, 0x1

    return v0
.end method

.method public static e(Landroid/content/Context;)Z
    .registers 2

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    if-eqz p0, :cond_24

    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p0

    if-eqz p0, :cond_24

    invoke-virtual {p0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-virtual {p0}, Landroid/net/NetworkInfo;->getState()Landroid/net/NetworkInfo$State;

    move-result-object p0

    sget-object v0, Landroid/net/NetworkInfo$State;->CONNECTED:Landroid/net/NetworkInfo$State;

    if-ne p0, v0, :cond_24

    const/4 p0, 0x1

    return p0

    :cond_24
    const/4 p0, 0x0

    return p0
.end method

.method public static f(Landroid/content/Context;)Landroid/content/Context;
    .registers 2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->a()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    :cond_a
    return-object p0
.end method

.method public static f(Landroid/content/Context;J)Ljava/lang/Long;
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->aj()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->w(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object v1

    goto :goto_23

    :cond_13
    const-string v2, "getFreeSdcard"

    invoke-static {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_23

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$21;

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$21;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    :cond_23
    :goto_23
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2c

    const/4 v1, 0x0

    :cond_2c
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->h(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic f(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->w(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static f()Z
    .registers 2

    sget v0, Lcom/huawei/openalliance/ad/ppskit/utils/bb$a;->a:I

    const/16 v1, 0x8

    if-gt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public static g()Ljava/lang/String;
    .registers 2

    const-string v0, "ro.product.model"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_e

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    :cond_e
    return-object v0
.end method

.method public static g(Landroid/content/Context;J)Ljava/lang/String;
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->A()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object v1

    goto :goto_23

    :cond_13
    const-string v2, "getGyro"

    invoke-static {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_23

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$22;

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$22;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    :cond_23
    :goto_23
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2d

    const/4 p0, 0x0

    return-object p0

    :cond_2d
    return-object v1
.end method

.method public static synthetic g(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static g(Landroid/content/Context;)Z
    .registers 12

    const-string v1, "DeviceUtil"

    const/4 v2, 0x0

    if-nez p0, :cond_6

    return v2

    :cond_6
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ag;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->b()Z

    move-result v0

    if-eqz v0, :cond_11

    return v2

    :cond_11
    :try_start_11
    sget v0, Lcom/huawei/openalliance/ad/ppskit/utils/bb$a;->a:I
    :try_end_13
    .catchall {:try_start_11 .. :try_end_13} :catchall_29

    const/16 v3, 0x17

    const-string v4, "location_huawei_ads"

    if-ge v0, v3, :cond_2d

    :try_start_19
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->e(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2d

    :cond_1f
    :goto_1f
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, v4, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    goto/16 :goto_ab

    :catchall_29
    move-exception v0

    move-object p0, v0

    goto/16 :goto_b0

    :cond_2d
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v0

    if-eqz v0, :cond_38

    goto :goto_1f

    :cond_38
    new-instance v0, Landroid/content/Intent;

    const-string v3, "com.huawei.settings.intent.action.SERVICE_AUTH_STATE"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "com.android.settings"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    const/high16 v5, 0x20000

    invoke-virtual {v3, v0, v5}, Landroid/content/pm/PackageManager;->queryIntentContentProviders(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1f

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0
    :try_end_54
    .catchall {:try_start_19 .. :try_end_54} :catchall_29

    if-nez v0, :cond_57

    goto :goto_1f

    :cond_57
    const/4 v0, 0x0

    :try_start_58
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    sget-object v6, Lcom/huawei/openalliance/ad/ppskit/constant/fs;->D:Landroid/net/Uri;

    const-string v8, "com.huawei.opendevice.open.LOCATION_AUTHORITY"

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    if-eqz v0, :cond_97

    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_97

    const-string v3, "isNeedAuth"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3
    :try_end_83
    .catchall {:try_start_58 .. :try_end_83} :catchall_95

    if-eqz v3, :cond_89

    :goto_85
    :try_start_85
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V
    :try_end_88
    .catchall {:try_start_85 .. :try_end_88} :catchall_29

    return v2

    :cond_89
    :try_start_89
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, v4, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_91
    .catchall {:try_start_89 .. :try_end_91} :catchall_95

    :try_start_91
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V
    :try_end_94
    .catchall {:try_start_91 .. :try_end_94} :catchall_29

    goto :goto_ab

    :catchall_95
    move-object p0, v0

    goto :goto_9d

    :cond_97
    :try_start_97
    const-string p0, "cursor is null"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_9c
    .catchall {:try_start_97 .. :try_end_9c} :catchall_95

    goto :goto_85

    :goto_9d
    :try_start_9d
    const-string v0, "get switch status meets exception"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a2
    .catchall {:try_start_9d .. :try_end_a2} :catchall_a6

    :try_start_a2
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return v2

    :catchall_a6
    move-exception v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw v0
    :try_end_ab
    .catchall {:try_start_a2 .. :try_end_ab} :catchall_29

    :goto_ab
    const/4 v0, 0x1

    if-ne p0, v0, :cond_af

    return v0

    :cond_af
    return v2

    :goto_b0
    const-string v0, "get location switch encounter exception: "

    invoke-static {v0, v1, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v2
.end method

.method public static h()Ljava/lang/String;
    .registers 2

    const-string v0, "ro.build.huawei.display.id"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_e

    sget-object v0, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    :cond_e
    return-object v0
.end method

.method public static h(Landroid/content/Context;J)Ljava/lang/String;
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->B()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->A(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object v1

    goto :goto_23

    :cond_13
    const-string v2, "getAcceler"

    invoke-static {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_23

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$2;

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$2;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    :cond_23
    :goto_23
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2d

    const/4 p0, 0x0

    return-object p0

    :cond_2d
    return-object v1
.end method

.method public static synthetic h(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->A(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static h(Landroid/content/Context;)Z
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->G()Z

    move-result v1

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/utils/ah$1;

    invoke-direct {v2, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$1;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return v1
.end method

.method public static i()Ljava/lang/String;
    .registers 1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static i(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/da;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static i(Landroid/content/Context;J)Ljava/lang/String;
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->C()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->B(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object v1

    goto :goto_23

    :cond_13
    const-string v2, "getMagnet"

    invoke-static {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_23

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$4;

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$4;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    :cond_23
    :goto_23
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2d

    const/4 p0, 0x0

    return-object p0

    :cond_2d
    return-object v1
.end method

.method public static synthetic i(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->B(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static j(Landroid/content/Context;J)Ljava/lang/String;
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->D()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->C(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object v1

    goto :goto_23

    :cond_13
    const-string v2, "getBaro"

    invoke-static {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_23

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$6;

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$6;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    :cond_23
    :goto_23
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2d

    const/4 p0, 0x0

    return-object p0

    :cond_2d
    return-object v1
.end method

.method public static synthetic j(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->C(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static j()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "DeviceUtil"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :try_start_7
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    const-string v3, "Install List size: %s"

    invoke-virtual {v2}, Ljava/util/HashSet;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v4, v5, v6

    invoke-static {v0, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v3

    if-nez v3, :cond_45

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V
    :try_end_2a
    .catchall {:try_start_7 .. :try_end_2a} :catchall_46

    :try_start_2a
    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_44

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InnerPackageInfo;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InnerPackageInfo;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_41
    .catchall {:try_start_2a .. :try_end_41} :catchall_42

    goto :goto_2e

    :catchall_42
    move-object v1, v3

    goto :goto_46

    :cond_44
    return-object v3

    :cond_45
    return-object v1

    :catchall_46
    :goto_46
    const-string v2, "get Install List Exception"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public static j(Landroid/content/Context;)Z
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->l(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_f

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->k(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method

.method public static k(Landroid/content/Context;J)Ljava/lang/Integer;
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->E()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->D(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object v1

    goto :goto_23

    :cond_13
    const-string v2, "getBattery"

    invoke-static {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_23

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$8;

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$8;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    :cond_23
    :goto_23
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2c

    const/4 v1, 0x0

    :cond_2c
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static k()Ljava/lang/String;
    .registers 10

    const-string v0, ""

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/io/FileInputStream;

    const-string v3, "/proc/sys/kernel/random/boot_id"

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_3b

    :try_start_a
    new-instance v3, Ljava/io/InputStreamReader;

    const-string v4, "UTF-8"

    invoke-direct {v3, v2, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_36

    :try_start_11
    new-instance v4, Ljava/io/BufferedReader;

    invoke-direct {v4, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_16
    .catchall {:try_start_11 .. :try_end_16} :catchall_31

    :try_start_16
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_27

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_24
    .catchall {:try_start_16 .. :try_end_24} :catchall_25

    goto :goto_27

    :catchall_25
    move-exception v1

    goto :goto_40

    :cond_27
    :goto_27
    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object v0

    :catchall_31
    move-exception v4

    move-object v9, v4

    move-object v4, v1

    move-object v1, v9

    goto :goto_40

    :catchall_36
    move-exception v3

    move-object v4, v1

    move-object v1, v3

    move-object v3, v4

    goto :goto_40

    :catchall_3b
    move-exception v2

    move-object v3, v1

    move-object v4, v3

    move-object v1, v2

    move-object v2, v4

    :goto_40
    :try_start_40
    const-string v5, "DeviceUtil"

    const-string v6, "get boot mark exception: %s"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v1, v7, v8

    invoke-static {v5, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_55
    .catchall {:try_start_40 .. :try_end_55} :catchall_56

    goto :goto_27

    :catchall_56
    move-exception v0

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw v0
.end method

.method public static synthetic k(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->D(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static k(Landroid/content/Context;)Z
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ag;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->a()Ljava/lang/String;

    move-result-object p0

    const-string v0, "0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static l(Landroid/content/Context;J)Ljava/lang/Integer;
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->F()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->E(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object v1

    goto :goto_23

    :cond_13
    const-string v2, "getCharging"

    invoke-static {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_23

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$9;

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$9;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    :cond_23
    :goto_23
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2c

    const/4 v1, 0x0

    :cond_2c
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static l()Ljava/lang/String;
    .registers 5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1b

    if-lt v0, v1, :cond_3d

    :try_start_6
    const-string v0, "/data/data"

    invoke-static {v0}, Landroid/system/Os;->stat(Ljava/lang/String;)Landroid/system/StructStat;

    move-result-object v0

    iget-object v0, v0, Landroid/system/StructStat;->st_atim:Landroid/system/StructTimespec;

    iget-wide v1, v0, Landroid/system/StructTimespec;->tv_nsec:J

    iget-wide v3, v0, Landroid/system/StructTimespec;->tv_sec:J

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "."

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_26
    .catchall {:try_start_6 .. :try_end_26} :catchall_27

    return-object v0

    :catchall_27
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "DeviceUtil"

    const-string v2, "get update mark exception: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3d
    const-string v0, ""

    return-object v0
.end method

.method public static synthetic l(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->E(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static l(Landroid/content/Context;)Z
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ag;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->a()Ljava/lang/String;

    move-result-object p0

    const-string v0, "1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static m()J
    .registers 4

    :try_start_0
    const-string v0, "true"

    const-string v1, "ro.config.vicky_demo_6G"

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-wide v0, 0x180000000L

    return-wide v0

    :cond_14
    const-string v0, "com.huawei.android.util.SystemInfo"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getDeviceRam"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_2b
    .catchall {:try_start_0 .. :try_end_2b} :catchall_30

    const-wide/16 v2, 0x400

    mul-long v0, v0, v2

    return-wide v0

    :catchall_30
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "DeviceUtil"

    const-string v2, "getDeviceRamForHw: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public static m(Landroid/content/Context;)Z
    .registers 4

    :try_start_0
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/u;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/al;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/al;->d()Z

    move-result p0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return p0

    :catchall_9
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string p0, "DeviceUtil"

    const-string v2, "isFoldablePhone exception: %s"

    invoke-static {p0, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1
.end method

.method public static m(Landroid/content/Context;J)Z
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->W()Ljava/lang/Boolean;

    move-result-object v1

    if-nez v1, :cond_f

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->F(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Z

    move-result p0

    return p0

    :cond_f
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->W()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v2, "getProxy"

    invoke-static {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_27

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$10;

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$10;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    :cond_27
    return v1
.end method

.method public static synthetic m(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Z
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->F(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Z

    move-result p0

    return p0
.end method

.method private static n()J
    .registers 11

    const/4 v0, 0x1

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :try_start_4
    new-instance v4, Ljava/io/File;

    const-string v5, "/proc/meminfo"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_74

    if-nez v5, :cond_1b

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-wide v1

    :cond_1b
    :try_start_1b
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_20
    .catchall {:try_start_1b .. :try_end_20} :catchall_74

    :try_start_20
    new-instance v4, Ljava/io/InputStreamReader;

    const-string v6, "UTF-8"

    invoke-direct {v4, v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_27
    .catchall {:try_start_20 .. :try_end_27} :catchall_6f

    :try_start_27
    new-instance v6, Ljava/io/BufferedReader;

    invoke-direct {v6, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2c
    .catchall {:try_start_27 .. :try_end_2c} :catchall_6a

    :try_start_2c
    invoke-virtual {v6}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v7
    :try_end_34
    .catchall {:try_start_2c .. :try_end_34} :catchall_68

    if-eqz v7, :cond_40

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-wide v1

    :cond_40
    :try_start_40
    const-string v7, "\\s+"

    invoke-virtual {v3, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v7, v3
    :try_end_47
    .catchall {:try_start_40 .. :try_end_47} :catchall_68

    const/4 v8, 0x2

    if-ge v7, v8, :cond_54

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-wide v1

    :cond_54
    :try_start_54
    aget-object v3, v3, v0

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_5a
    .catchall {:try_start_54 .. :try_end_5a} :catchall_68

    const-wide/16 v2, 0x400

    mul-long v0, v0, v2

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-wide v0

    :catchall_68
    move-exception v3

    goto :goto_78

    :catchall_6a
    move-exception v6

    move-object v10, v6

    move-object v6, v3

    move-object v3, v10

    goto :goto_78

    :catchall_6f
    move-exception v4

    move-object v6, v3

    :goto_71
    move-object v3, v4

    move-object v4, v6

    goto :goto_78

    :catchall_74
    move-exception v4

    move-object v5, v3

    move-object v6, v5

    goto :goto_71

    :goto_78
    :try_start_78
    const-string v7, "DeviceUtil"

    const-string v8, "getDeviceRamNative: %s"

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v3, v0, v9

    invoke-static {v7, v8, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_8c
    .catchall {:try_start_78 .. :try_end_8c} :catchall_96

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-wide v1

    :catchall_96
    move-exception v0

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw v0
.end method

.method public static n(Landroid/content/Context;)Z
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_2
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/u;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/al;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/al;->c()I

    move-result p0
    :try_end_a
    .catchall {:try_start_2 .. :try_end_a} :catchall_b

    goto :goto_23

    :catchall_b
    move-exception v2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->o(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    aput-object v2, v3, v0

    const-string v2, "DeviceUtil"

    const-string v4, "getFoldableStatus %s"

    invoke-static {v2, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_23
    if-ne p0, v1, :cond_26

    return v1

    :cond_26
    return v0
.end method

.method public static n(Landroid/content/Context;J)Z
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->X()Ljava/lang/Boolean;

    move-result-object v1

    if-nez v1, :cond_f

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->G(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Z

    move-result p0

    return p0

    :cond_f
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->X()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v2, "getDebug"

    invoke-static {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_27

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$11;

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$11;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    :cond_27
    return v1
.end method

.method public static synthetic n(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Z
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->G(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Z

    move-result p0

    return p0
.end method

.method public static o(Landroid/content/Context;)I
    .registers 2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget v0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v0, v0

    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float p0, p0

    div-float/2addr v0, p0

    const/high16 p0, 0x3fc00000    # 1.5f

    cmpl-float p0, v0, p0

    if-lez p0, :cond_17

    const/4 p0, 0x2

    return p0

    :cond_17
    const/4 p0, 0x1

    return p0
.end method

.method public static o(Landroid/content/Context;J)Z
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->Y()Ljava/lang/Boolean;

    move-result-object v1

    if-nez v1, :cond_f

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->H(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Z

    move-result p0

    return p0

    :cond_f
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->Y()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v2, "getUSB"

    invoke-static {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_27

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$13;

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$13;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    :cond_27
    return v1
.end method

.method public static synthetic o(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Z
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->H(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Z

    move-result p0

    return p0
.end method

.method public static synthetic p(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/Boolean;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->I(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static p(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->s()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_13

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_13
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1d

    const/4 p0, 0x0

    return-object p0

    :cond_1d
    return-object v0
.end method

.method public static p(Landroid/content/Context;J)Z
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->M()Ljava/lang/Boolean;

    move-result-object v1

    if-nez v1, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->I(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_13
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->M()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v2, "isWelinkUser"

    invoke-static {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_2b

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$15;

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$15;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    :cond_2b
    return v1
.end method

.method public static synthetic q(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/Boolean;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->J(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static q(Landroid/content/Context;)Ljava/lang/Integer;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->t()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_13

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->b(Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1c

    :cond_13
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1c

    const/4 v0, 0x0

    :cond_1c
    :goto_1c
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static q(Landroid/content/Context;J)Z
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->N()Ljava/lang/Boolean;

    move-result-object v1

    if-nez v1, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->J(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_13
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->N()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v2, "isChildMode"

    invoke-static {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_2b

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$16;

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$16;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    :cond_2b
    return v1
.end method

.method public static r(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->u()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_13

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->c(Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_13
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1d

    const/4 p0, 0x0

    return-object p0

    :cond_1d
    return-object v0
.end method

.method private static r(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 7

    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    :cond_5
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->c()Z

    move-result v1

    const-string v2, "DeviceUtil"

    if-eqz v1, :cond_8c

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->o(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_19

    goto/16 :goto_8c

    :cond_19
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "udid"

    invoke-interface {v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/kl;->A(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2f

    const-string p0, "within udid call time interval"

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_2f
    :try_start_2f
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_3f

    const-string v1, "no cached udid, direct get."

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3f

    :catchall_3b
    move-exception p0

    goto :goto_74

    :catch_3d
    move-exception p0

    goto :goto_7a

    :cond_3f
    :goto_3f
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/kl;->z(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/u;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/al;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/al;->g()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string v1, "getUDID"

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_6e

    move-object v1, p0

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->G(Ljava/lang/String;)V

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_6e
    const-string p0, "NOT_FOUND"

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->G(Ljava/lang/String;)V
    :try_end_73
    .catch Ljava/lang/RuntimeException; {:try_start_2f .. :try_end_73} :catch_3d
    .catchall {:try_start_2f .. :try_end_73} :catchall_3b

    goto :goto_8b

    :goto_74
    const-string p1, "getUDID Exception:"

    invoke-static {p1, v2, p0}, La9/b;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_8b

    :goto_7a
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "getUDID RuntimeException:"

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_8b
    return-object v0

    :cond_8c
    :goto_8c
    const-string p0, "not enable user info or oobe, skip udid."

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static s(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->E(Landroid/content/Context;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static s(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "unified_device_name"

    invoke-static {p0, v0}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string p0, "ro.config.marketing_name"

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_16
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_22

    const-string p0, "ro.product.model"

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_22
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2a

    const-string p0, "NOT_FOUND"

    :cond_2a
    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->n(Ljava/lang/String;)V

    return-object p0
.end method

.method public static t(Landroid/content/Context;)Ljava/lang/Long;
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->x()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->u(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1c

    :cond_13
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1c

    const/4 v1, 0x0

    :cond_1c
    :goto_1c
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->h(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method private static t(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->E(Landroid/content/Context;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_f

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    goto :goto_11

    :cond_f
    const-string p0, "NOT_FOUND"

    :goto_11
    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->r(Ljava/lang/String;)V

    return-object p0
.end method

.method public static u(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->F(Landroid/content/Context;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->c(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static u(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->F(Landroid/content/Context;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string p0, "NOT_FOUND"

    :cond_14
    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->s(Ljava/lang/String;)V

    return-object p0
.end method

.method public static v(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->y()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->x(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_13
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1d

    const/4 p0, 0x0

    return-object p0

    :cond_1d
    return-object v1
.end method

.method private static v(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/db;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->e(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_14

    :cond_13
    const/4 p0, 0x0

    :goto_14
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const-string p0, "NOT_FOUND"

    :cond_1c
    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->t(Ljava/lang/String;)V

    return-object p0
.end method

.method public static w(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->z()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->y(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_13
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1d

    const/4 p0, 0x0

    return-object p0

    :cond_1d
    return-object v1
.end method

.method private static w(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/db;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->e(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_14

    :cond_13
    const/4 p0, 0x0

    :goto_14
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const-string p0, "NOT_FOUND"

    :cond_1c
    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->N(Ljava/lang/String;)V

    return-object p0
.end method

.method private static x(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/aj;->j()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string p0, "NOT_FOUND"

    :cond_14
    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->u(Ljava/lang/String;)V

    return-object p0
.end method

.method public static x(Landroid/content/Context;)Z
    .registers 3

    :try_start_0
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->H(Landroid/content/Context;)Z

    move-result p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return p0

    :catchall_5
    move-exception p0

    const-string v0, "DeviceUtil"

    const-string v1, "get location service switch exception: "

    invoke-static {v1, v0, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static y(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/a;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_b
    const/4 p0, 0x0

    return-object p0
.end method

.method private static y(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/aj;->k()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string p0, "NOT_FOUND"

    :cond_14
    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->v(Ljava/lang/String;)V

    return-object p0
.end method

.method private static z(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 5

    const-string v0, "sensor"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/SensorManager;

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    if-eqz v0, :cond_27

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;

    invoke-direct {v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;-><init>(Landroid/hardware/SensorManager;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$23;

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah$23;-><init>(Landroid/hardware/SensorManager;Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;)V

    const-wide/16 v1, 0xbb8

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/by;->a(Ljava/lang/Runnable;J)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->A()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_27
    const/4 p0, 0x0

    return-object p0
.end method

.method public static z(Landroid/content/Context;)Z
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->L()Ljava/lang/Boolean;

    move-result-object v1

    if-eqz v1, :cond_13

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->L()Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_13
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ag;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->b()Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->d(Z)V

    return p0
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.utils.ah$1)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$1;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$1;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->g(Landroid/content/Context;)Z

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$1;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->c(Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass10 (com.huawei.openalliance.ad.ppskit.utils.ah$10)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$10;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$10;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$10;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$10;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$10;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->m(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass11 (com.huawei.openalliance.ad.ppskit.utils.ah$11)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$11;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$11;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$11;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$11;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$11;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->n(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass12 (com.huawei.openalliance.ad.ppskit.utils.ah$12)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$12;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$12;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$12;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$12;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$12;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass13 (com.huawei.openalliance.ad.ppskit.utils.ah$13)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$13;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$13;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$13;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$13;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$13;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->o(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass14 (com.huawei.openalliance.ad.ppskit.utils.ah$14)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$14;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

.field final synthetic c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$14;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$14;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$14;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$14;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$14;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$14;->c:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;Ljava/lang/String;)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass15 (com.huawei.openalliance.ad.ppskit.utils.ah$15)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$15;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$15;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$15;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$15;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$15;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->p(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/Boolean;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass16 (com.huawei.openalliance.ad.ppskit.utils.ah$16)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$16;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$16;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$16;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$16;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$16;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->q(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/Boolean;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass17 (com.huawei.openalliance.ad.ppskit.utils.ah$17)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$17;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$17;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$17;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$17;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$17;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass18 (com.huawei.openalliance.ad.ppskit.utils.ah$18)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$18;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$18;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$18;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$18;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$18;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass19 (com.huawei.openalliance.ad.ppskit.utils.ah$19)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$19;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$19;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$19;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$19;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$19;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->d(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.utils.ah$2)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$2;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$2;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$2;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$2;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->h(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass20 (com.huawei.openalliance.ad.ppskit.utils.ah$20)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$20;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$20;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$20;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$20;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$20;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->e(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass21 (com.huawei.openalliance.ad.ppskit.utils.ah$21)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$21;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$21;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$21;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$21;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$21;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass22 (com.huawei.openalliance.ad.ppskit.utils.ah$22)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$22;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$22;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$22;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$22;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$22;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->g(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass23 (com.huawei.openalliance.ad.ppskit.utils.ah$23)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$23;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/hardware/SensorManager;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;


# direct methods
.method public constructor <init>(Landroid/hardware/SensorManager;Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$23;->a:Landroid/hardware/SensorManager;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$23;->b:Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$23;->a:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$23;->b:Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.utils.ah$3)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/hardware/SensorManager;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;


# direct methods
.method public constructor <init>(Landroid/hardware/SensorManager;Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$3;->a:Landroid/hardware/SensorManager;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$3;->b:Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$3;->a:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$3;->b:Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.utils.ah$4)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$4;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$4;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$4;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$4;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->i(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.utils.ah$5)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/hardware/SensorManager;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;


# direct methods
.method public constructor <init>(Landroid/hardware/SensorManager;Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$5;->a:Landroid/hardware/SensorManager;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$5;->b:Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$5;->a:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$5;->b:Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.utils.ah$6)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$6;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$6;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$6;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$6;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->j(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass7 (com.huawei.openalliance.ad.ppskit.utils.ah$7)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$7;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/hardware/SensorManager;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;


# direct methods
.method public constructor <init>(Landroid/hardware/SensorManager;Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$7;->a:Landroid/hardware/SensorManager;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$7;->b:Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$7;->a:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$7;->b:Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass8 (com.huawei.openalliance.ad.ppskit.utils.ah$8)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$8;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$8;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$8;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$8;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$8;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->k(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.AnonymousClass9 (com.huawei.openalliance.ad.ppskit.utils.ah$9)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ah$9;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$9;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$9;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$9;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$9;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->l(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.a (com.huawei.openalliance.ad.ppskit.utils.ah$a)
.class Lcom/huawei/openalliance/ad/ppskit/utils/ah$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/FileFilter;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;)Z
    .registers 3

    const-string v0, "cpu[0-9]"

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    const/4 p1, 0x0

    return p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ah.b (com.huawei.openalliance.ad.ppskit.utils.ah$b)
.class Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private a:Landroid/hardware/SensorManager;

.field private b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/hardware/SensorManager;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;->a:Landroid/hardware/SensorManager;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 10

    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const-string v5, ","

    if-ne v0, v1, :cond_55

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, v0, v4

    aget v6, v0, v3

    aget v0, v0, v2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->w(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;->a:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    const-string v0, "KIT_GROY_DeviceUtil"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/by;->a(Ljava/lang/String;)V

    :cond_55
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    if-ne v0, v3, :cond_a4

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, v0, v4

    aget v6, v0, v3

    aget v0, v0, v2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->x(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;->a:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    const-string v0, "KIT_ACCELER_DeviceUtil"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/by;->a(Ljava/lang/String;)V

    :cond_a4
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    if-ne v0, v2, :cond_f3

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, v0, v4

    aget v3, v0, v3

    aget v0, v0, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->y(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;->a:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    const-string v0, "KIT_MAGNET_DeviceUtil"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/by;->a(Ljava/lang/String;)V

    :cond_f3
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_117

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget p1, p1, v4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->z(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ah$b;->a:Landroid/hardware/SensorManager;

    invoke-virtual {p1, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    const-string p1, "KIT_BARO_DeviceUtil"

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/by;->a(Ljava/lang/String;)V

    :cond_117
    return-void
.end method
