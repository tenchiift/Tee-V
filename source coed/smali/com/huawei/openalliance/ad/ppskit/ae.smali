###### Class com.huawei.openalliance.ad.ppskit.ae (com.huawei.openalliance.ad.ppskit.ae)
.class public Lcom/huawei/openalliance/ad/ppskit/ae;
.super Lcom/huawei/openalliance/ad/ppskit/y;


# static fields
.field private static final c:Ljava/lang/String; = "HwDeviceImpl"

.field private static final d:Ljava/lang/String; = "156"

.field private static final e:Ljava/lang/String; = "true"

.field private static f:Lcom/huawei/openalliance/ad/ppskit/aj;

.field private static final g:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/ae;->g:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/y;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/ae;)Ljava/lang/String;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/ae;->m()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/ae;->c(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p0

    return-object p0
.end method

.method private b(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_8

    const-string p1, "NOT_FOUND"

    :cond_8
    return-object p1
.end method

.method private static c(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ae;->g:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/ae;->f:Lcom/huawei/openalliance/ad/ppskit/aj;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ae;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/ae;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/ae;->f:Lcom/huawei/openalliance/ad/ppskit/aj;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/ae;->f:Lcom/huawei/openalliance/ad/ppskit/aj;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method private m()Ljava/lang/String;
    .registers 3

    const-string v0, "hw_sc.build.platform.version"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ae;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/w;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public a(Landroid/view/View;)I
    .registers 4

    :try_start_0
    invoke-static {}, Lcom/huawei/android/util/HwNotchSizeUtil;->hasNotchInScreen()Z

    move-result p1

    if-eqz p1, :cond_1a

    invoke-static {}, Lcom/huawei/android/util/HwNotchSizeUtil;->getNotchSize()[I

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x2

    if-lt v0, v1, :cond_1a

    const/4 v0, 0x1

    aget p1, p1, v0
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    return p1

    :catchall_12
    move-exception p1

    const-string v0, "HwDeviceImpl"

    const-string v1, "getNotchHeight error:"

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1a
    const/4 p1, 0x0

    return p1
.end method

.method public a()Z
    .registers 3

    const-string v0, "ro.config.hw_optb"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "156"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public e()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/w;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/ae;->m()Ljava/lang/String;

    move-result-object v0

    goto :goto_21

    :cond_11
    const-string v1, "getHosVersionName"

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_21

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ae$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/ae$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/ae;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    :cond_21
    :goto_21
    const-string v1, "NOT_FOUND"

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2a

    const/4 v0, 0x0

    :cond_2a
    return-object v0
.end method

.method public f()Z
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/ae;->e()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public g()Ljava/lang/Integer;
    .registers 2

    sget v0, Lcom/huawei/openalliance/ad/ppskit/utils/bb$a;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public i()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/w;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->h(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public j()Ljava/lang/String;
    .registers 2

    const-string v0, "ro.hw.vendor"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public k()Ljava/lang/String;
    .registers 2

    const-string v0, "ro.hw.country"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public l()Z
    .registers 3

    const-string v0, "hw_mc.pure_mode.enable"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.ae.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.ae$1)
.class Lcom/huawei/openalliance/ad/ppskit/ae$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/ae;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ae;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ae$1;->a:Lcom/huawei/openalliance/ad/ppskit/ae;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ae$1;->a:Lcom/huawei/openalliance/ad/ppskit/ae;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ae;->a(Lcom/huawei/openalliance/ad/ppskit/ae;)Ljava/lang/String;

    return-void
.end method
