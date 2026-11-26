###### Class com.huawei.openalliance.ad.utils.m (com.huawei.openalliance.ad.utils.m)
.class public Lcom/huawei/openalliance/ad/utils/m;
.super Ljava/lang/Object;


# static fields
.field static final B:Ljava/lang/String; = "CN"

.field private static final C:Ljava/lang/String; = "DeviceUtil"

.field static final Code:Ljava/lang/String; = "content"

.field private static final D:I = 0x1

.field private static final F:F = 1.5f

.field static final I:Ljava/lang/String; = "/switch/query"

.field private static final L:I = 0x2

.field private static final S:Ljava/lang/String; = "com.huawei.hardware.screen.type.eink"

.field static final V:Ljava/lang/String; = "com.huawei.hwid.pps.apiprovider"

.field static final Z:Ljava/lang/String; = "isSwitchChecked"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static B(Landroid/content/Context;)Z
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/l;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/l;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/utils/l;->Code()Ljava/lang/String;

    move-result-object p0

    const-string v0, "1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static C(Landroid/content/Context;)Z
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/l;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/l;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/utils/l;->Code()Ljava/lang/String;

    move-result-object p0

    const-string v0, "0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static Code()Ljava/lang/String;
    .registers 2

    const-string v0, "ro.product.model"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_e

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    :cond_e
    return-object v0
.end method

.method public static Code(Lcom/huawei/openalliance/ad/utils/ap;Landroid/content/Context;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/utils/m$1;

    invoke-direct {v0, p1, p0}, Lcom/huawei/openalliance/ad/utils/m$1;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/utils/ap;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;)Z
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/ap;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/utils/ap;->V()Z

    move-result v1

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/utils/m;->Code(Lcom/huawei/openalliance/ad/utils/ap;Landroid/content/Context;)V

    return v1
.end method

.method public static D(Landroid/content/Context;)I
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->B(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->Z(Landroid/content/Context;)I

    move-result p0

    int-to-float p0, p0

    div-float/2addr v0, p0

    const/high16 p0, 0x3fc00000    # 1.5f

    cmpl-float p0, v0, p0

    if-lez p0, :cond_13

    const/4 p0, 0x2

    return p0

    :cond_13
    const/4 p0, 0x1

    return p0
.end method

.method public static F(Landroid/content/Context;)Z
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_2
    invoke-static {p0}, Lcom/huawei/hms/ads/cm;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cx;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/hms/ads/cx;->S()I

    move-result p0
    :try_end_a
    .catchall {:try_start_2 .. :try_end_a} :catchall_b

    goto :goto_23

    :catchall_b
    move-exception v2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/m;->D(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    aput-object v2, v3, v0

    const-string v2, "DeviceUtil"

    const-string v4, "getFoldableStatus %s"

    invoke-static {v2, v4, v3}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_23
    if-ne p0, v1, :cond_26

    const/4 v0, 0x1

    :cond_26
    return v0
.end method

.method public static I(Landroid/content/Context;)I
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/ap;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/utils/ap;->S()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_13

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/utils/ap;->S()Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_13
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/l;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/l;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/utils/l;->I()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/utils/ap;->Code(I)V

    return p0
.end method

.method public static I()Z
    .registers 1

    :try_start_0
    const-string v0, "com.huawei.hardware.screen.type.eink"

    invoke-static {v0}, Lcom/huawei/android/app/PackageManagerEx;->hasHwSystemFeature(Ljava/lang/String;)Z

    move-result v0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return v0

    :catchall_7
    const/4 v0, 0x0

    return v0
.end method

.method public static L(Landroid/content/Context;)Landroid/content/Context;
    .registers 2

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/m;->V()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    :cond_a
    return-object p0
.end method

.method public static S(Landroid/content/Context;)Z
    .registers 4

    :try_start_0
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/d;->I()Z

    move-result p0

    if-eqz p0, :cond_b

    invoke-static {}, Lcom/hihonor/android/fsm/HwFoldScreenManagerEx;->isFoldable()Z

    move-result p0

    return p0

    :cond_b
    invoke-static {}, Lcom/huawei/android/fsm/HwFoldScreenManagerEx;->isFoldable()Z

    move-result p0
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    return p0

    :catchall_10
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

    invoke-static {p0, v2, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1
.end method

.method public static V()Z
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

.method public static V(Landroid/content/Context;)Z
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/ap;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/utils/ap;->B()Ljava/lang/Boolean;

    move-result-object v1

    if-eqz v1, :cond_13

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/utils/ap;->B()Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_13
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/l;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/l;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/utils/l;->V()Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/utils/ap;->I(Z)V

    return p0
.end method

.method public static Z(Landroid/content/Context;)Z
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/ap;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/utils/ap;->F()Ljava/lang/Boolean;

    move-result-object v3

    if-eqz v3, :cond_18

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/utils/ap;->F()Ljava/lang/Boolean;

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

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Ljava/lang/Boolean;)V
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

    invoke-static {p0, v1, v2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method

###### Class com.huawei.openalliance.ad.utils.m.AnonymousClass1 (com.huawei.openalliance.ad.utils.m$1)
.class final Lcom/huawei/openalliance/ad/utils/m$1;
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

.field final synthetic V:Lcom/huawei/openalliance/ad/utils/ap;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/utils/ap;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/m$1;->Code:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/utils/m$1;->V:Lcom/huawei/openalliance/ad/utils/ap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    const-string v1, "loc_tag isBaseLocationSwitch query error: "

    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    const-string v2, "content"

    invoke-virtual {v0, v2}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v2, "com.huawei.hwid.pps.apiprovider"

    invoke-virtual {v0, v2}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v2, "/switch/query"

    invoke-virtual {v0, v2}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/m$1;->Code:Landroid/content/Context;

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v0

    const-string v8, "DeviceUtil"

    if-nez v0, :cond_2d

    const-string v0, "provider uri invalid."

    invoke-static {v8, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2d
    const/4 v9, 0x0

    :try_start_2e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/m$1;->Code:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v9

    if-eqz v9, :cond_69

    invoke-interface {v9}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0
    :try_end_42
    .catchall {:try_start_2e .. :try_end_42} :catchall_67

    if-eqz v0, :cond_69

    :try_start_44
    const-string v0, "isSwitchChecked"

    invoke-interface {v9, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v9, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/utils/m$1;->V:Lcom/huawei/openalliance/ad/utils/ap;

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Z)V
    :try_end_5d
    .catchall {:try_start_44 .. :try_end_5d} :catchall_61

    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    return-void

    :catchall_61
    :try_start_61
    const-string v0, "loc_tag isBaseLocationSwitch Exception"

    invoke-static {v8, v0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6e

    :catchall_67
    move-exception v0

    goto :goto_74

    :cond_69
    const-string v0, "loc_tag isBaseLocationSwitch, cursor is null"

    invoke-static {v8, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6e
    .catchall {:try_start_61 .. :try_end_6e} :catchall_67

    :goto_6e
    if-eqz v9, :cond_86

    :goto_70
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    goto :goto_86

    :goto_74
    :try_start_74
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_83
    .catchall {:try_start_74 .. :try_end_83} :catchall_8d

    if-eqz v9, :cond_86

    goto :goto_70

    :cond_86
    :goto_86
    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/m$1;->V:Lcom/huawei/openalliance/ad/utils/ap;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Z)V

    return-void

    :catchall_8d
    move-exception v0

    if-eqz v9, :cond_93

    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    :cond_93
    throw v0
.end method
