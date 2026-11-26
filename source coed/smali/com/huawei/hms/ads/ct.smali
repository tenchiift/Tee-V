###### Class com.huawei.hms.ads.ct (com.huawei.hms.ads.ct)
.class public Lcom/huawei/hms/ads/ct;
.super Lcom/huawei/hms/ads/co;


# static fields
.field private static final B:Ljava/lang/String; = "display_notch_status"

.field private static final C:I = 0x0

.field private static final D:[B

.field private static F:Lcom/huawei/hms/ads/cw; = null

.field private static final I:Ljava/lang/String; = "HwDeviceImpl"

.field private static final S:Ljava/lang/String; = "true"

.field private static final Z:Ljava/lang/String; = "156"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/ct;->D:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/co;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/ct;)Ljava/lang/String;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/hms/ads/ct;->F()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private F()Ljava/lang/String;
    .registers 3

    const-string v0, "hw_sc.build.platform.version"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/ct;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/cn;->V:Lcom/huawei/openalliance/ad/utils/ap;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/utils/ap;->V(Ljava/lang/String;)V

    return-object v0
.end method

.method private static I(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;
    .registers 3

    sget-object v0, Lcom/huawei/hms/ads/ct;->D:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/ct;->F:Lcom/huawei/hms/ads/cw;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/hms/ads/ct;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/ct;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/hms/ads/ct;->F:Lcom/huawei/hms/ads/cw;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/hms/ads/ct;->F:Lcom/huawei/hms/ads/cw;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method public static V(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;
    .registers 1

    invoke-static {p0}, Lcom/huawei/hms/ads/ct;->I(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object p0

    return-object p0
.end method

.method private V(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_8

    const-string p1, "NOT_FOUND"

    :cond_8
    return-object p1
.end method


# virtual methods
.method public B()Z
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ct;->Z()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public C()Ljava/lang/String;
    .registers 2

    const-string v0, "ro.hw.country"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public Code(Landroid/view/View;)I
    .registers 6

    const-string p1, "getNotchHeight error:"

    const-string v0, "HwDeviceImpl"

    :try_start_4
    invoke-static {}, Lcom/huawei/android/util/HwNotchSizeUtil;->hasNotchInScreen()Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-static {}, Lcom/huawei/android/util/HwNotchSizeUtil;->getNotchSize()[I

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x2

    if-lt v2, v3, :cond_2d

    const/4 v2, 0x1

    aget p1, v1, v2
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_15} :catch_18
    .catchall {:try_start_4 .. :try_end_15} :catchall_16

    return p1

    :catchall_16
    move-exception v1

    goto :goto_1a

    :catch_18
    move-exception v1

    goto :goto_1e

    :goto_1a
    invoke-static {p1, v0, v1}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2d

    :goto_1e
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2d
    :goto_2d
    const/4 p1, 0x0

    return p1
.end method

.method public Code()Z
    .registers 3

    const-string v0, "ro.config.hw_optb"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "156"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public I()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/cn;->Code:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/m;->Code(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public S()Z
    .registers 3

    const-string v0, "hw_mc.pure_mode.enable"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public Z()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/cn;->V:Lcom/huawei/openalliance/ad/utils/ap;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/utils/ap;->C()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-direct {p0}, Lcom/huawei/hms/ads/ct;->F()Ljava/lang/String;

    move-result-object v0

    goto :goto_19

    :cond_11
    new-instance v1, Lcom/huawei/hms/ads/ct$1;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/ct$1;-><init>(Lcom/huawei/hms/ads/ct;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    :goto_19
    const-string v1, "NOT_FOUND"

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_22

    const/4 v0, 0x0

    :cond_22
    return-object v0
.end method

###### Class com.huawei.hms.ads.ct.AnonymousClass1 (com.huawei.hms.ads.ct$1)
.class Lcom/huawei/hms/ads/ct$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/ct;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ct;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ct$1;->Code:Lcom/huawei/hms/ads/ct;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/ct$1;->Code:Lcom/huawei/hms/ads/ct;

    invoke-static {v0}, Lcom/huawei/hms/ads/ct;->Code(Lcom/huawei/hms/ads/ct;)Ljava/lang/String;

    return-void
.end method
