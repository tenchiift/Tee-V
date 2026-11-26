###### Class com.huawei.openalliance.ad.ppskit.utils.bs (com.huawei.openalliance.ad.ppskit.utils.bs)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/bs;
.super Ljava/lang/Object;


# static fields
.field public static final a:I = 0x0

.field private static final b:Ljava/lang/String; = "LocationUtils"

.field private static final c:J = 0x7530L

.field private static d:Landroid/location/LocationManager; = null

.field private static e:Ljava/lang/String; = null

.field private static volatile f:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location; = null

.field private static final g:[B

.field private static final h:I = 0x1

.field private static final i:I = 0x2

.field private static j:J = -0x1L

.field private static k:J = 0x1b7740L

.field private static volatile l:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->g:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)I
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->d(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;
    .registers 4

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->b(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;->c()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->d(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->b(Landroid/content/Context;)V

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->f:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    if-eqz p0, :cond_22

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->f:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    move-result-object p0

    goto :goto_23

    :cond_1b
    const-string p0, "LocationUtils"

    const-string p1, "loc_tag isLocationAvailable = false, return null"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_22
    const/4 p0, 0x0

    :goto_23
    if-nez p0, :cond_2a

    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;-><init>()V

    :cond_2a
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;)V

    return-object p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;
    .registers 9

    const-string v0, "gps"

    const-string v1, "network"

    const-string v2, "LocationUtils"

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;)Z

    move-result p2

    const/4 v3, 0x0

    if-nez p2, :cond_e

    return-object v3

    :cond_e
    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->b(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;->c()Z

    move-result p1

    if-nez p1, :cond_19

    return-object v3

    :cond_19
    if-eqz p3, :cond_1c

    return-object p3

    :cond_1c
    :try_start_1c
    const-string p1, "location"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/location/LocationManager;

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->d:Landroid/location/LocationManager;

    if-nez p0, :cond_31

    const-string p0, "loc_tag getLocationByNative, nativeLocationManager is null, return"

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v3

    :catchall_2e
    move-exception p0

    goto/16 :goto_bc

    :cond_31
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/location/LocationManager;->getProviders(Z)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3f

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->e:Ljava/lang/String;

    goto :goto_47

    :cond_3f
    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b6

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->e:Ljava/lang/String;

    :goto_47
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p0

    const/4 p2, 0x0

    if-eqz p0, :cond_59

    const-string p0, "loc_tag native location provider is: %s"

    new-array p3, p1, [Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->e:Ljava/lang/String;

    aput-object v0, p3, p2

    invoke-static {v2, p0, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_59
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->e:Ljava/lang/String;

    if-eqz p0, :cond_c1

    sget-object p3, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->d:Landroid/location/LocationManager;

    invoke-virtual {p3, p0}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object p0

    if-eqz p0, :cond_c1

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    invoke-direct {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;-><init>()V

    invoke-virtual {p0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->a(Ljava/lang/Double;)V

    invoke-virtual {p0}, Landroid/location/Location;->getLatitude()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    invoke-virtual {p3, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->b(Ljava/lang/Double;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p3, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->a(Ljava/lang/Long;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p0

    if-eqz p0, :cond_b5

    const-string p0, "getLastKnownLocation lat: %s, lon: %s"

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->c()Ljava/lang/Double;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->b()Ljava/lang/Double;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v0, v4, p2

    aput-object v1, v4, p1

    invoke-static {v2, p0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_b5
    return-object p3

    :cond_b6
    const-string p0, "loc_tag nativeLocationProvider wrong, return"

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_bb
    .catchall {:try_start_1c .. :try_end_bb} :catchall_2e

    return-object v3

    :goto_bc
    const-string p1, "loc_tag getLocationByNative, exception = "

    invoke-static {p1, v2, p0}, La9/b;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_c1
    return-object v3
.end method

.method public static synthetic a(Landroid/content/Context;I)V
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->b(Landroid/content/Context;I)V

    return-void
.end method

.method public static synthetic a(Landroid/content/Context;Landroid/location/Location;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->b(Landroid/content/Context;Landroid/location/Location;)V

    return-void
.end method

.method public static synthetic a(Landroid/location/LocationListener;)V
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->b(Landroid/location/LocationListener;)V

    return-void
.end method

.method private static a()Z
    .registers 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;)Z
    .registers 3

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;)Z

    move-result p2

    if-eqz p2, :cond_12

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->b(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;->c()Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;)Z
    .registers 2

    if-eqz p0, :cond_11

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->p()Ljava/lang/Boolean;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->p()Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_11
    const/4 p0, 0x1

    return p0
.end method

.method public static b(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;
    .registers 10

    const-string v0, "LocationUtils"

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/aj;->i()Z

    move-result v1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->e(Landroid/content/Context;)Z

    move-result v2

    const/4 v3, 0x0

    :try_start_f
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->d(Landroid/content/Context;)Z

    move-result v4
    :try_end_13
    .catchall {:try_start_f .. :try_end_13} :catchall_14

    goto :goto_1b

    :catchall_14
    move-exception v4

    const-string v5, "loc_tag hasLocationPermission = "

    invoke-static {v5, v0, v4}, La9/b;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v4, 0x0

    :goto_1b
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_49

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    new-array v7, v6, [Ljava/lang/Object;

    aput-object v5, v7, v3

    const-string v5, "loc_tag isBaseLocationSwitch = %s"

    invoke-static {v0, v5, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    new-array v7, v6, [Ljava/lang/Object;

    aput-object v5, v7, v3

    const-string v5, "loc_tag isGpsSwitchOpen = %s"

    invoke-static {v0, v5, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    new-array v7, v6, [Ljava/lang/Object;

    aput-object v5, v7, v3

    const-string v5, "loc_tag hasLocationPermission = %s"

    invoke-static {v0, v5, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_49
    if-eqz v1, :cond_65

    if-eqz v2, :cond_65

    if-eqz v4, :cond_65

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->ak(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    new-array v4, v6, [Ljava/lang/Object;

    aput-object p1, v4, v3

    const-string p1, "loc_tag isSdkServerLocationSwitch = %s"

    invoke-static {v0, p1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    move v3, p0

    :cond_65
    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;-><init>()V

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;->a(I)V

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;->b(I)V

    invoke-virtual {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;->a(Z)V

    return-object p0
.end method

.method private static b(Landroid/content/Context;)V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->f:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    if-nez v0, :cond_1d

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_11

    const-string v0, "LocationUtils"

    const-string v1, "restoreLastKnownLocation"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/jw;->aB()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    move-result-object p0

    if-eqz p0, :cond_1d

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->f:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    :cond_1d
    return-void
.end method

.method private static b(Landroid/content/Context;I)V
    .registers 10

    const-string v0, "loc_tag getLocationByNative"

    const-string v1, "LocationUtils"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "location"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->d:Landroid/location/LocationManager;

    if-nez v0, :cond_19

    const-string p0, "loc_tag getLocationByNative, nativeLocationManager is null, return"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_19
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/location/LocationManager;->getProviders(Z)Ljava/util/List;

    move-result-object v0

    const-string v3, "network"

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_29

    :goto_26
    sput-object v3, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->e:Ljava/lang/String;

    goto :goto_32

    :cond_29
    const-string v3, "gps"

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b2

    goto :goto_26

    :goto_32
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_44

    new-array v0, v2, [Ljava/lang/Object;

    sget-object v4, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->e:Ljava/lang/String;

    aput-object v4, v0, v3

    const-string v4, "loc_tag native location provider is: %s"

    invoke-static {v1, v4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_44
    :try_start_44
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->e:Ljava/lang/String;

    if-eqz v0, :cond_ab

    const/4 v4, 0x2

    if-ne v2, p1, :cond_82

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->d:Landroid/location/LocationManager;

    invoke-virtual {p1, v0}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object p1

    if-eqz p1, :cond_7c

    const-string v0, "loc_tag getLocationByNative getLastKnownLocation lat = %s, lon = %s"

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v5, v4, v3

    aput-object v6, v4, v2

    invoke-static {v1, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->b(Landroid/content/Context;Landroid/location/Location;)V

    return-void

    :catchall_7a
    move-exception p0

    goto :goto_ac

    :cond_7c
    const-string p0, "loc_tag getLocationByNative, but location is null"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_82
    if-ne v4, p1, :cond_a6

    const-string p1, "loc_tag getLocationByNative requestLocationUpdates"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    sput-boolean v3, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->l:Z

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/bs$2;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bs$2;-><init>(Landroid/content/Context;)V

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->d:Landroid/location/LocationManager;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->e:Ljava/lang/String;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-virtual {p0, v0, p1, v2}, Landroid/location/LocationManager;->requestSingleUpdate(Ljava/lang/String;Landroid/location/LocationListener;Landroid/os/Looper;)V

    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/utils/bs$3;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bs$3;-><init>(Landroid/location/LocationListener;)V

    const-wide/16 v2, 0x7530

    invoke-static {p0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;J)V

    return-void

    :cond_a6
    const-string p0, "loc_tag requestLocationByNative not correct type"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_ab
    .catchall {:try_start_44 .. :try_end_ab} :catchall_7a

    :cond_ab
    return-void

    :goto_ac
    const-string p1, "loc_tag getLocationByNative, exception = "

    invoke-static {p1, v1, p0}, La9/b;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :cond_b2
    const-string p0, "loc_tag nativeLocationProvider wrong, return"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static b(Landroid/content/Context;Landroid/location/Location;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    :cond_3
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->g:[B

    monitor-enter v0

    :try_start_6
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->f:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    if-nez v1, :cond_14

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;-><init>()V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->f:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    goto :goto_14

    :catchall_12
    move-exception p0

    goto :goto_46

    :cond_14
    :goto_14
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->f:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->a(Ljava/lang/Double;)V

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->f:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->b(Ljava/lang/Double;)V

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->f:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->a(Ljava/lang/Long;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object p0

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->f:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    invoke-interface {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/jw;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;)V

    monitor-exit v0

    return-void

    :goto_46
    monitor-exit v0
    :try_end_47
    .catchall {:try_start_6 .. :try_end_47} :catchall_12

    throw p0
.end method

.method private static b(Landroid/location/LocationListener;)V
    .registers 5

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->l:Z

    if-eqz v0, :cond_5

    goto :goto_2e

    :cond_5
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->d:Landroid/location/LocationManager;

    if-eqz v0, :cond_2e

    if-eqz p0, :cond_2e

    const-string v0, "loc_tag remove native location updates"

    const-string v1, "LocationUtils"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    :try_start_13
    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->d:Landroid/location/LocationManager;

    invoke-virtual {v2, p0}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_19

    goto :goto_2c

    :catchall_19
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const-string p0, "loc_tag remove native location updates ex: %s"

    invoke-static {v1, p0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_2c
    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->l:Z

    :cond_2e
    :goto_2e
    return-void
.end method

.method private static c(Landroid/content/Context;)Z
    .registers 5

    const/4 v0, 0x0

    const-string v1, "LocationUtils"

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

.method private static c(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->j:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->am(Ljava/lang/String;)J

    move-result-wide p0

    sput-wide p0, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->k:J

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "loc_tag isRefreshOk intervalRefreshTime = "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-wide v2, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->k:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", intervalTime = "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "LocationUtils"

    invoke-static {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    sget-wide v2, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->k:J

    cmp-long p0, v0, v2

    if-gez p0, :cond_3f

    const-string p0, "loc_tag isRefreshOk = false, too frequently (no ok)"

    invoke-static {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_3f
    const/4 p0, 0x1

    return p0
.end method

.method private static d(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_7

    return-void

    :cond_7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->j:J

    const-string p1, "LocationUtils"

    const-string v0, "update lastRefreshTime"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/bs$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bs$1;-><init>(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static d(Landroid/content/Context;)Z
    .registers 7
    .annotation build Landroid/annotation/TargetApi;
        value = 0x17
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->a()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_c

    return v2

    :cond_c
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v3, "android.permission.ACCESS_FINE_LOCATION"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v3, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :cond_20
    if-ge v4, v3, :cond_31

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Ljava/lang/String;

    invoke-static {p0, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_20

    return v0

    :cond_31
    return v2
.end method

.method private static e(Landroid/content/Context;)Z
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->c(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.bs.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.utils.bs$1)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/bs$1;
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


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bs$1;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bs$1;->a:Landroid/content/Context;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->a(Landroid/content/Context;I)V
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return-void

    :catchall_7
    move-exception v0

    const-string v1, "LocationUtils"

    const-string v2, "loc_tag asyncLocation exception: "

    invoke-static {v2, v1, v0}, La9/b;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.bs.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.utils.bs$2)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/bs$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bs$2;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocationChanged(Landroid/location/Location;)V
    .registers 9

    const/4 v0, 0x1

    const/4 v1, 0x0

    const-string v2, "LocationUtils"

    if-eqz p1, :cond_32

    :try_start_6
    const-string v3, "loc_tag getLocationByNative Listener lat =  %s, lon = %s"

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v4, v6, v1

    aput-object v5, v6, v0

    invoke-static {v2, v3, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bs$2;->a:Landroid/content/Context;

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->a(Landroid/content/Context;Landroid/location/Location;)V

    goto :goto_49

    :catchall_30
    move-exception p1

    goto :goto_38

    :cond_32
    const-string p1, "loc_tag getLocationByNative Listener, but location is null"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_37
    .catchall {:try_start_6 .. :try_end_37} :catchall_30

    goto :goto_49

    :goto_38
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v1

    const-string p1, "onLocationChanged ex: %s"

    invoke-static {v2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_49
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->a(Landroid/location/LocationListener;)V

    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .registers 3

    const-string p1, "LocationUtils"

    const-string v0, "loc_tag getLocationByNative onProviderDisabled"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->a(Landroid/location/LocationListener;)V

    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .registers 3

    const-string p1, "LocationUtils"

    const-string v0, "loc_tag getLocationByNative onProviderEnabled"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->a(Landroid/location/LocationListener;)V

    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .registers 4

    const-string p1, "LocationUtils"

    const-string p2, "loc_tag getLocationByNative onStatusChanged"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->a(Landroid/location/LocationListener;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.bs.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.utils.bs$3)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/bs$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/location/LocationListener;


# direct methods
.method public constructor <init>(Landroid/location/LocationListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bs$3;->a:Landroid/location/LocationListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bs$3;->a:Landroid/location/LocationListener;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->a(Landroid/location/LocationListener;)V

    return-void
.end method
