###### Class com.huawei.openalliance.ad.utils.af (com.huawei.openalliance.ad.utils.af)
.class public Lcom/huawei/openalliance/ad/utils/af;
.super Ljava/lang/Object;


# static fields
.field private static B:Lcom/huawei/openalliance/ad/beans/metadata/Location; = null

.field private static final C:[B

.field private static final Code:Ljava/lang/String; = "LocationUtils"

.field private static final D:I = 0x2

.field private static final F:I = 0x1

.field private static I:Landroid/location/LocationManager; = null

.field private static final L:I = 0x1

.field private static S:J = -0x1L

.field private static final V:J = 0x7530L

.field private static Z:Ljava/lang/String; = null

.field private static a:J = 0x1b7740L

.field private static volatile b:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/utils/af;->C:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static B(Landroid/content/Context;)V
    .registers 5

    const-string v0, "loc_tag sendAsyncLocation go!"

    const-string v1, "LocationUtils"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/af;->I(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_e

    return-void

    :cond_e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcom/huawei/openalliance/ad/utils/af;->S:J

    const-string v0, "update lastRefreshTime"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/utils/af$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/utils/af$2;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static C(Landroid/content/Context;)V
    .registers 4

    const-string v0, "loc_tag getLocationByKit"

    const-string v1, "LocationUtils"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_7
    new-instance v0, Lcom/huawei/openalliance/ad/utils/ae;

    new-instance v2, Lcom/huawei/openalliance/ad/utils/af$5;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/utils/af$5;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, p0, v2}, Lcom/huawei/openalliance/ad/utils/ae;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/utils/ae$a;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/utils/ae;->Code()V
    :try_end_14
    .catchall {:try_start_7 .. :try_end_14} :catchall_15

    return-void

    :catchall_15
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "loc_tag getLocationByKit, exception = "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/beans/inner/b;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/af;->F(Landroid/content/Context;)Lcom/huawei/openalliance/ad/beans/inner/b;

    move-result-object p0

    return-object p0
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/hms/ads/RequestOptions;Lcom/huawei/openalliance/ad/beans/metadata/Location;)Lcom/huawei/openalliance/ad/beans/metadata/Location;
    .registers 8

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/af;->V(Landroid/content/Context;Lcom/huawei/hms/ads/RequestOptions;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "LocationUtils"

    const-string v4, "loc_tag media allow: %s"

    invoke-static {v0, v4, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/af;->F(Landroid/content/Context;)Lcom/huawei/openalliance/ad/beans/inner/b;

    move-result-object v2

    if-eqz p1, :cond_22

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/beans/inner/b;->Z()Z

    move-result p1

    if-eqz p1, :cond_22

    const/4 v3, 0x1

    :cond_22
    const/4 p1, 0x0

    if-eqz v3, :cond_47

    if-nez p2, :cond_34

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/af;->B(Landroid/content/Context;)V

    sget-object p0, Lcom/huawei/openalliance/ad/utils/af;->B:Lcom/huawei/openalliance/ad/beans/metadata/Location;

    if-nez p0, :cond_2f

    goto :goto_4c

    :cond_2f
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/beans/metadata/Location;->Code()Lcom/huawei/openalliance/ad/beans/metadata/Location;

    move-result-object p1

    goto :goto_4c

    :cond_34
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/beans/metadata/Location;->Code()Lcom/huawei/openalliance/ad/beans/metadata/Location;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/beans/metadata/Location;->Code(Ljava/lang/Long;)V

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/beans/metadata/Location;->Code(I)V

    goto :goto_4c

    :cond_47
    const-string p0, "loc_tag isLocationAvailable = false, return null"

    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :goto_4c
    if-nez p1, :cond_53

    new-instance p1, Lcom/huawei/openalliance/ad/beans/metadata/Location;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/beans/metadata/Location;-><init>()V

    :cond_53
    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/beans/metadata/Location;->Code(Lcom/huawei/openalliance/ad/beans/inner/b;)V

    return-object p1
.end method

.method public static Code(Landroid/location/Location;)Lcom/huawei/openalliance/ad/beans/metadata/Location;
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    sget-object v0, Lcom/huawei/openalliance/ad/utils/af;->C:[B

    monitor-enter v0

    :try_start_7
    sget-object v1, Lcom/huawei/openalliance/ad/utils/af;->B:Lcom/huawei/openalliance/ad/beans/metadata/Location;

    if-nez v1, :cond_15

    new-instance v1, Lcom/huawei/openalliance/ad/beans/metadata/Location;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/beans/metadata/Location;-><init>()V

    sput-object v1, Lcom/huawei/openalliance/ad/utils/af;->B:Lcom/huawei/openalliance/ad/beans/metadata/Location;

    goto :goto_15

    :catchall_13
    move-exception p0

    goto :goto_40

    :cond_15
    :goto_15
    sget-object v1, Lcom/huawei/openalliance/ad/utils/af;->B:Lcom/huawei/openalliance/ad/beans/metadata/Location;

    invoke-virtual {p0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/beans/metadata/Location;->Code(Ljava/lang/Double;)V

    sget-object v1, Lcom/huawei/openalliance/ad/utils/af;->B:Lcom/huawei/openalliance/ad/beans/metadata/Location;

    invoke-virtual {p0}, Landroid/location/Location;->getLatitude()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/huawei/openalliance/ad/beans/metadata/Location;->V(Ljava/lang/Double;)V

    sget-object p0, Lcom/huawei/openalliance/ad/utils/af;->B:Lcom/huawei/openalliance/ad/beans/metadata/Location;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/beans/metadata/Location;->Code(Ljava/lang/Long;)V

    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_7 .. :try_end_3d} :catchall_13

    sget-object p0, Lcom/huawei/openalliance/ad/utils/af;->B:Lcom/huawei/openalliance/ad/beans/metadata/Location;

    return-object p0

    :goto_40
    :try_start_40
    monitor-exit v0
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_13

    throw p0
.end method

.method public static synthetic Code(Landroid/content/Context;I)V
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/af;->V(Landroid/content/Context;I)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/hms/ads/RequestOptions;)V
    .registers 3

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/af;->V(Landroid/content/Context;Lcom/huawei/hms/ads/RequestOptions;)Z

    move-result p1

    if-eqz p1, :cond_22

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/af;->I(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_22

    :cond_d
    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result p1

    if-eqz p1, :cond_1a

    const-string p1, "LocationUtils"

    const-string v0, "loc_tag sendAsyncLocationByNative go!"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1a
    new-instance p1, Lcom/huawei/openalliance/ad/utils/af$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/utils/af$1;-><init>(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    :cond_22
    :goto_22
    return-void
.end method

.method public static synthetic Code(Landroid/location/LocationListener;)V
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/af;->V(Landroid/location/LocationListener;)V

    return-void
.end method

.method public static synthetic Code()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/openalliance/ad/utils/af;->b:Z

    return v0
.end method

.method private static D(Landroid/content/Context;)Lcom/huawei/openalliance/ad/beans/inner/b;
    .registers 8

    const-string v0, "LocationUtils"

    invoke-static {p0}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/hms/ads/cw;->I()Z

    move-result v1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/af;->b(Landroid/content/Context;)Z

    move-result v2

    const/4 v3, 0x0

    :try_start_f
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/af;->a(Landroid/content/Context;)Z

    move-result p0
    :try_end_13
    .catchall {:try_start_f .. :try_end_13} :catchall_14

    goto :goto_27

    :catchall_14
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string v4, "loc_tag hasLocationPermission = "

    invoke-virtual {v4, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    :goto_27
    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_55

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    new-array v6, v5, [Ljava/lang/Object;

    aput-object v4, v6, v3

    const-string v4, "loc_tag isBaseLocationSwitch = %s"

    invoke-static {v0, v4, v6}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    new-array v6, v5, [Ljava/lang/Object;

    aput-object v4, v6, v3

    const-string v4, "loc_tag isGpsSwitchOpen = %s"

    invoke-static {v0, v4, v6}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    new-array v6, v5, [Ljava/lang/Object;

    aput-object v4, v6, v3

    const-string v4, "loc_tag hasLocationPermission = %s"

    invoke-static {v0, v4, v6}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_55
    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/b;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/b;-><init>()V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/b;->Code(I)V

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/beans/inner/b;->V(I)V

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/beans/inner/b;->I(I)V

    if-eqz v1, :cond_6a

    if-eqz v2, :cond_6a

    if-eqz p0, :cond_6a

    const/4 v3, 0x1

    :cond_6a
    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/beans/inner/b;->V(Z)V

    return-object v0
.end method

.method private static F(Landroid/content/Context;)Lcom/huawei/openalliance/ad/beans/inner/b;
    .registers 5

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/af;->D(Landroid/content/Context;)Lcom/huawei/openalliance/ad/beans/inner/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/inner/b;->B()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_24

    invoke-static {p0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ec;->B()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v2

    const-string v1, "LocationUtils"

    const-string v2, "loc_tag isSdkServerLocationSwitch = %s"

    invoke-static {v1, v2, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    move v2, p0

    :cond_24
    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/beans/inner/b;->Code(Z)V

    return-object v0
.end method

.method private static I(Landroid/content/Context;)Z
    .registers 6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/huawei/openalliance/ad/utils/af;->S:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    invoke-static {p0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ec;->S()J

    move-result-wide v2

    sput-wide v2, Lcom/huawei/openalliance/ad/utils/af;->a:J

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "loc_tag isRefreshOk intervalRefreshTime = "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-wide v2, Lcom/huawei/openalliance/ad/utils/af;->a:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", intervalTime = "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "LocationUtils"

    invoke-static {v2, p0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    sget-wide v3, Lcom/huawei/openalliance/ad/utils/af;->a:J

    cmp-long p0, v0, v3

    if-gez p0, :cond_3f

    const-string p0, "loc_tag isRefreshOk = false, too frequently (no ok)"

    invoke-static {v2, p0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_3f
    const/4 p0, 0x1

    return p0
.end method

.method private static L(Landroid/content/Context;)Z
    .registers 5

    const/4 v0, 0x0

    const-string v1, "LocationUtils"

    if-nez p0, :cond_b

    const-string p0, "loc_tag isGpsSwitchOpen Context is null"

    :goto_7
    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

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

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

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

.method private static S(Landroid/content/Context;)Z
    .registers 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_2
    const-string v2, "com.huawei.hms.location.LocationServices"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    const-string v2, "com.huawei.hms.location.FusedLocationProviderClient"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_c
    .catchall {:try_start_2 .. :try_end_c} :catchall_e

    const/4 v2, 0x1

    goto :goto_16

    :catchall_e
    const-string v2, "LocationUtils"

    const-string v3, "loc_tag check location sdk available error"

    invoke-static {v2, v3}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    :goto_16
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/f;->I(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/huawei/openalliance/ad/utils/f;->Code(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz v2, :cond_23

    if-eqz p0, :cond_23

    goto :goto_24

    :cond_23
    const/4 v0, 0x0

    :goto_24
    return v0
.end method

.method public static synthetic V(Landroid/content/Context;)V
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/af;->Z(Landroid/content/Context;)V

    return-void
.end method

.method private static V(Landroid/content/Context;I)V
    .registers 9

    const-string v0, "loc_tag getLocationByNative"

    const-string v1, "LocationUtils"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "location"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/location/LocationManager;

    sput-object p0, Lcom/huawei/openalliance/ad/utils/af;->I:Landroid/location/LocationManager;

    if-nez p0, :cond_19

    const-string p0, "loc_tag getLocationByNative, nativeLocationManager is null, return"

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_19
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/location/LocationManager;->getProviders(Z)Ljava/util/List;

    move-result-object p0

    const-string v2, "network"

    invoke-interface {p0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_29

    :goto_26
    sput-object v2, Lcom/huawei/openalliance/ad/utils/af;->Z:Ljava/lang/String;

    goto :goto_32

    :cond_29
    const-string v2, "gps"

    invoke-interface {p0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_be

    goto :goto_26

    :goto_32
    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result p0

    const/4 v2, 0x0

    if-eqz p0, :cond_44

    new-array p0, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/huawei/openalliance/ad/utils/af;->Z:Ljava/lang/String;

    aput-object v3, p0, v2

    const-string v3, "loc_tag native location provider is: %s"

    invoke-static {v1, v3, p0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_44
    :try_start_44
    sget-object p0, Lcom/huawei/openalliance/ad/utils/af;->Z:Ljava/lang/String;

    if-eqz p0, :cond_ab

    const/4 v3, 0x2

    if-ne v0, p1, :cond_82

    sget-object p1, Lcom/huawei/openalliance/ad/utils/af;->I:Landroid/location/LocationManager;

    invoke-virtual {p1, p0}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object p0

    if-eqz p0, :cond_7c

    const-string p1, "loc_tag getLocationByNative getLastKnownLocation lat = %s, lon = %s"

    invoke-virtual {p0}, Landroid/location/Location;->getLatitude()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v4, v3, v2

    aput-object v5, v3, v0

    invoke-static {v1, p1, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/af;->Code(Landroid/location/Location;)Lcom/huawei/openalliance/ad/beans/metadata/Location;

    return-void

    :catchall_7a
    move-exception p0

    goto :goto_ac

    :cond_7c
    const-string p0, "loc_tag getLocationByNative, but location is null"

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_82
    if-ne v3, p1, :cond_a6

    const-string p0, "loc_tag getLocationByNative requestLocationUpdates"

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    sput-boolean v2, Lcom/huawei/openalliance/ad/utils/af;->b:Z

    new-instance p0, Lcom/huawei/openalliance/ad/utils/af$3;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/af$3;-><init>()V

    sget-object p1, Lcom/huawei/openalliance/ad/utils/af;->I:Landroid/location/LocationManager;

    sget-object v0, Lcom/huawei/openalliance/ad/utils/af;->Z:Ljava/lang/String;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-virtual {p1, v0, p0, v2}, Landroid/location/LocationManager;->requestSingleUpdate(Ljava/lang/String;Landroid/location/LocationListener;Landroid/os/Looper;)V

    new-instance p1, Lcom/huawei/openalliance/ad/utils/af$4;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/utils/af$4;-><init>(Landroid/location/LocationListener;)V

    const-wide/16 v2, 0x7530

    invoke-static {p1, v2, v3}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;J)V

    return-void

    :cond_a6
    const-string p0, "loc_tag requestLocationByNative not correct type"

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_ab
    .catchall {:try_start_44 .. :try_end_ab} :catchall_7a

    :cond_ab
    return-void

    :goto_ac
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "loc_tag getLocationByNative, exception = "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_be
    const-string p0, "loc_tag nativeLocationProvider wrong, return"

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static V(Landroid/location/LocationListener;)V
    .registers 5

    sget-boolean v0, Lcom/huawei/openalliance/ad/utils/af;->b:Z

    if-eqz v0, :cond_5

    goto :goto_2e

    :cond_5
    sget-object v0, Lcom/huawei/openalliance/ad/utils/af;->I:Landroid/location/LocationManager;

    if-eqz v0, :cond_2e

    if-eqz p0, :cond_2e

    const-string v0, "loc_tag remove native location updates"

    const-string v1, "LocationUtils"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    :try_start_13
    sget-object v2, Lcom/huawei/openalliance/ad/utils/af;->I:Landroid/location/LocationManager;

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

    invoke-static {v1, p0, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_2c
    sput-boolean v0, Lcom/huawei/openalliance/ad/utils/af;->b:Z

    :cond_2e
    :goto_2e
    return-void
.end method

.method private static V()Z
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

.method private static V(Landroid/content/Context;Lcom/huawei/hms/ads/RequestOptions;)Z
    .registers 3

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/huawei/hms/ads/RequestOptions;->I()Ljava/lang/Boolean;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {p1}, Lcom/huawei/hms/ads/RequestOptions;->I()Ljava/lang/Boolean;

    move-result-object p0

    :goto_c
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_11
    invoke-static {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/inter/IHiAd;->getRequestConfiguration()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object p0

    if-eqz p0, :cond_26

    invoke-virtual {p0}, Lcom/huawei/hms/ads/RequestOptions;->I()Ljava/lang/Boolean;

    move-result-object p1

    if-eqz p1, :cond_26

    invoke-virtual {p0}, Lcom/huawei/hms/ads/RequestOptions;->I()Ljava/lang/Boolean;

    move-result-object p0

    goto :goto_c

    :cond_26
    const/4 p0, 0x1

    return p0
.end method

.method private static Z(Landroid/content/Context;)V
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/af;->S(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x2

    const-string v2, "LocationUtils"

    if-eqz v0, :cond_2c

    const-string v0, "loc_tag asyncLocation has location-sdk"

    invoke-static {v2, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_e
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/af;->C(Landroid/content/Context;)V
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_12

    return-void

    :catchall_12
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "loc_tag get location by kit error, "

    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x5

    invoke-static {v2, v0}, Lcom/huawei/hms/ads/ex;->Code(ILjava/lang/Throwable;)V

    :goto_28
    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/utils/af;->V(Landroid/content/Context;I)V

    return-void

    :cond_2c
    const-string v0, "loc_tag asyncLocation has not location-sdk"

    invoke-static {v2, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_28
.end method

.method private static a(Landroid/content/Context;)Z
    .registers 7
    .annotation build Landroid/annotation/TargetApi;
        value = 0x17
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/af;->V()Z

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

    invoke-static {p0, v5}, Lcom/huawei/openalliance/ad/utils/ao;->Code(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_20

    return v0

    :cond_31
    return v2
.end method

.method private static b(Landroid/content/Context;)Z
    .registers 3

    :try_start_0
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/af;->L(Landroid/content/Context;)Z

    move-result p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return p0

    :catchall_5
    move-exception p0

    const-string v0, "LocationUtils"

    const-string v1, "get location service switch exception: "

    invoke-static {v1, v0, p0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return p0
.end method

###### Class com.huawei.openalliance.ad.utils.af.AnonymousClass1 (com.huawei.openalliance.ad.utils.af$1)
.class final Lcom/huawei/openalliance/ad/utils/af$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/af$1;->Code:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/af$1;->Code:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/af;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/beans/inner/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/inner/b;->Z()Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/af$1;->Code:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/af;->Code(Landroid/content/Context;I)V

    return-void

    :cond_13
    const-string v0, "LocationUtils"

    const-string v1, "loc_tag sendAsyncLocationByNative failed because switch is off"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.af.AnonymousClass2 (com.huawei.openalliance.ad.utils.af$2)
.class final Lcom/huawei/openalliance/ad/utils/af$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/af$2;->Code:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/af$2;->Code:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/af;->V(Landroid/content/Context;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    return-void

    :catchall_6
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "loc_tag asyncLocation exception: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "LocationUtils"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.af.AnonymousClass3 (com.huawei.openalliance.ad.utils.af$3)
.class final Lcom/huawei/openalliance/ad/utils/af$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocationChanged(Landroid/location/Location;)V
    .registers 9

    const/4 v0, 0x1

    const/4 v1, 0x0

    const-string v2, "LocationUtils"

    if-eqz p1, :cond_30

    :try_start_6
    const-string v3, "loc_tag getLocationByNative Listener lat = %s, lon = %s"

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v4, v6, v1

    aput-object v5, v6, v0

    invoke-static {v2, v3, v6}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/af;->Code(Landroid/location/Location;)Lcom/huawei/openalliance/ad/beans/metadata/Location;

    goto :goto_47

    :catchall_2e
    move-exception p1

    goto :goto_36

    :cond_30
    const-string p1, "loc_tag getLocationByNative Listener, but location is null"

    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_35
    .catchall {:try_start_6 .. :try_end_35} :catchall_2e

    goto :goto_47

    :goto_36
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v1

    const-string p1, "onLocationChanged ex: %s"

    invoke-static {v2, p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_47
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/af;->Code(Landroid/location/LocationListener;)V

    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .registers 3

    const-string p1, "LocationUtils"

    const-string v0, "loc_tag getLocationByNative onProviderDisabled"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/af;->Code(Landroid/location/LocationListener;)V

    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .registers 3

    const-string p1, "LocationUtils"

    const-string v0, "loc_tag getLocationByNative onProviderEnabled"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/af;->Code(Landroid/location/LocationListener;)V

    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .registers 4

    const-string p1, "LocationUtils"

    const-string p2, "loc_tag getLocationByNative onStatusChanged"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/af;->Code(Landroid/location/LocationListener;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.af.AnonymousClass4 (com.huawei.openalliance.ad.utils.af$4)
.class final Lcom/huawei/openalliance/ad/utils/af$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/location/LocationListener;


# direct methods
.method public constructor <init>(Landroid/location/LocationListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/af$4;->Code:Landroid/location/LocationListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/af;->Code()Z

    move-result v0

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/af$4;->Code:Landroid/location/LocationListener;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/af;->Code(Landroid/location/LocationListener;)V

    :cond_b
    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.af.AnonymousClass5 (com.huawei.openalliance.ad.utils.af$5)
.class final Lcom/huawei/openalliance/ad/utils/af$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/utils/ae$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/af$5;->Code:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/af$5;->Code:Landroid/content/Context;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/af;->Code(Landroid/content/Context;I)V
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return-void

    :catchall_7
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "LocationUtils"

    const-string v2, "onLocationAcquireFailed ex: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public Code(Landroid/location/Location;)V
    .registers 4

    :try_start_0
    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/af;->Code(Landroid/location/Location;)Lcom/huawei/openalliance/ad/beans/metadata/Location;
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    return-void

    :catchall_4
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "LocationUtils"

    const-string v1, "onLocationAcquired ex: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
