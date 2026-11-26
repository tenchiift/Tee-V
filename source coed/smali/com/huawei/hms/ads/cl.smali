###### Class com.huawei.hms.ads.cl (com.huawei.hms.ads.cl)
.class public Lcom/huawei/hms/ads/cl;
.super Ljava/lang/Object;


# static fields
.field private static final B:[B

.field private static final Code:Ljava/lang/String; = "DeviceManager"

.field private static final I:Ljava/lang/String; = "02"

.field private static final V:Ljava/lang/String; = "ro.build.2b2c.partner.ext_channel"

.field private static volatile Z:Lcom/huawei/hms/ads/cw;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/cl;->B:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static B(Landroid/content/Context;)Z
    .registers 1

    invoke-static {p0}, Lcom/huawei/hms/ads/cl;->V(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_f

    invoke-static {}, Lcom/huawei/hms/ads/cl;->Code()Z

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

.method private static C(Landroid/content/Context;)Z
    .registers 8

    const-string v0, "DeviceManager"

    const-string v1, "HONOR"

    const-string v2, "HUAWEI"

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/ap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/utils/ap;->Z()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_22

    invoke-static {v5}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_22
    const/4 v3, 0x0

    :try_start_23
    sget-object v4, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_46

    sget-object v6, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v6, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_46

    invoke-virtual {v4, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_46

    invoke-virtual {v6, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1
    :try_end_3d
    .catch Ljava/lang/RuntimeException; {:try_start_23 .. :try_end_3d} :catch_44
    .catchall {:try_start_23 .. :try_end_3d} :catchall_42

    if-eqz v1, :cond_40

    goto :goto_46

    :cond_40
    const/4 v1, 0x0

    goto :goto_47

    :catchall_42
    move-exception v1

    goto :goto_78

    :catch_44
    move-exception v1

    goto :goto_8b

    :cond_46
    :goto_46
    const/4 v1, 0x1

    :goto_47
    if-nez v1, :cond_96

    :try_start_49
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/d;->I()Z

    move-result v2

    if-eqz v2, :cond_5e

    const-string v2, "com.hihonor.android.os.Build$VERSION"

    :goto_51
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    goto :goto_61

    :catchall_56
    move-exception v2

    move v3, v1

    move-object v1, v2

    goto :goto_78

    :catch_5a
    move-exception v2

    move v3, v1

    move-object v1, v2

    goto :goto_8b

    :cond_5e
    const-string v2, "com.huawei.android.os.BuildEx$VERSION"

    goto :goto_51

    :goto_61
    const-string v4, "EMUI_SDK_INT"

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_72
    .catch Ljava/lang/RuntimeException; {:try_start_49 .. :try_end_72} :catch_5a
    .catchall {:try_start_49 .. :try_end_72} :catchall_56

    if-lez v0, :cond_75

    goto :goto_76

    :cond_75
    const/4 v5, 0x0

    :goto_76
    move v1, v5

    goto :goto_96

    :goto_78
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "isHuaweiPhone Error:"

    :goto_82
    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    move v1, v3

    goto :goto_96

    :goto_8b
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "isHuaweiPhone RuntimeException:"

    goto :goto_82

    :cond_96
    :goto_96
    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/utils/ap;->V(Z)V

    return v1
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;
    .registers 3

    sget-object v0, Lcom/huawei/hms/ads/cl;->Z:Lcom/huawei/hms/ads/cw;

    if-nez v0, :cond_39

    sget-object v0, Lcom/huawei/hms/ads/cl;->B:[B

    monitor-enter v0

    :try_start_7
    sget-object v1, Lcom/huawei/hms/ads/cl;->Z:Lcom/huawei/hms/ads/cw;

    if-nez v1, :cond_35

    invoke-static {p0}, Lcom/huawei/hms/ads/cl;->I(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-static {p0}, Lcom/huawei/hms/ads/ct;->V(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object p0

    :goto_15
    sput-object p0, Lcom/huawei/hms/ads/cl;->Z:Lcom/huawei/hms/ads/cw;

    goto :goto_35

    :catchall_18
    move-exception p0

    goto :goto_37

    :cond_1a
    invoke-static {p0}, Lcom/huawei/hms/ads/cl;->Z(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-static {p0}, Lcom/huawei/hms/ads/cr;->V(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object p0

    goto :goto_15

    :cond_25
    invoke-static {}, Lcom/huawei/hms/ads/cl;->Code()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-static {p0}, Lcom/huawei/hms/ads/cq;->V(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object p0

    goto :goto_15

    :cond_30
    invoke-static {p0}, Lcom/huawei/hms/ads/cv;->V(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object p0

    goto :goto_15

    :cond_35
    :goto_35
    monitor-exit v0

    goto :goto_39

    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_7 .. :try_end_38} :catchall_18

    throw p0

    :cond_39
    :goto_39
    sget-object p0, Lcom/huawei/hms/ads/cl;->Z:Lcom/huawei/hms/ads/cw;

    return-object p0
.end method

.method private static Code()Z
    .registers 2

    const-string v0, "ro.build.2b2c.partner.ext_channel"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_16

    const-string v1, "02"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

.method public static I(Landroid/content/Context;)Z
    .registers 5

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/ap;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/utils/ap;->L()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_18

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_18
    invoke-static {p0}, Lcom/huawei/hms/ads/cl;->V(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-static {p0}, Lcom/huawei/hms/ads/cl;->Z(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_25

    goto :goto_26

    :cond_25
    const/4 v3, 0x0

    :goto_26
    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/utils/ap;->Z(Z)V

    return v3
.end method

.method public static V(Landroid/content/Context;)Z
    .registers 1

    invoke-static {p0}, Lcom/huawei/hms/ads/cl;->C(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static Z(Landroid/content/Context;)Z
    .registers 5

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/ap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/utils/ap;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_18

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_18
    const/4 v0, 0x0

    :try_start_19
    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string v3, "HONOR"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_32

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt v1, v3, :cond_32

    sget v1, Lcom/hihonor/android/os/Build$VERSION;->MAGIC_SDK_INT:I
    :try_end_2b
    .catchall {:try_start_19 .. :try_end_2b} :catchall_30

    const/16 v3, 0x21

    if-lt v1, v3, :cond_32

    goto :goto_33

    :catchall_30
    move-exception v1

    goto :goto_35

    :cond_32
    const/4 v2, 0x0

    :goto_33
    move v0, v2

    goto :goto_48

    :goto_35
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "isHonor6UpPhone Error:"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "DeviceManager"

    invoke-static {v2, v1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    :goto_48
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/utils/ap;->B(Z)V

    return v0
.end method
