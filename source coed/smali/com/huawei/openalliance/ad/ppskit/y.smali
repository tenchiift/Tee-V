###### Class com.huawei.openalliance.ad.ppskit.y (com.huawei.openalliance.ad.ppskit.y)
.class public Lcom/huawei/openalliance/ad/ppskit/y;
.super Lcom/huawei/openalliance/ad/ppskit/w;


# static fields
.field private static final c:Ljava/lang/String; = "BaseHwnDeviceImpl"

.field private static final d:Ljava/lang/String; = "display_notch_status"

.field private static final e:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/w;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/y;)Ljava/lang/String;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/y;->n()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/y;)Ljava/lang/String;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/y;->m()Ljava/lang/String;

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

.method private m()Ljava/lang/String;
    .registers 3

    const-string v0, "ro.build.version.magic"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/y;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/w;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->g(Ljava/lang/String;)V

    return-object v0
.end method

.method private n()Ljava/lang/String;
    .registers 3

    const-string v0, "ro.build.version.emui"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/y;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/w;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->f(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public a(Landroid/content/Context;)Z
    .registers 7

    const-string v0, "BaseHwnDeviceImpl"

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_4
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v3, "display_notch_status"

    invoke-static {p1, v3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p1
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_1f

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v4, v1, [Ljava/lang/Object;

    aput-object v3, v4, v2

    const-string v3, "isNotchEnable, displayNotch: %s"

    invoke-static {v0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez p1, :cond_1e

    return v1

    :cond_1e
    return v2

    :catchall_1f
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string v3, "isNotchEnable err:"

    invoke-virtual {v3, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-ge p1, v0, :cond_38

    return v2

    :cond_38
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/w;->a(Landroid/view/View;)I

    move-result p1

    if-lez p1, :cond_40

    goto :goto_41

    :cond_40
    const/4 v1, 0x0

    :goto_41
    return v1
.end method

.method public c()Z
    .registers 4

    const-string v0, "ro.product.locale.region"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "cn"

    if-nez v1, :cond_13

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_13
    const-string v0, "ro.product.locale"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2a

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0

    :cond_2a
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_39

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_39
    const/4 v0, 0x0

    return v0
.end method

.method public d()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/w;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->i()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/y;->n()Ljava/lang/String;

    move-result-object v0

    goto :goto_21

    :cond_11
    const-string v1, "getEmuiVersionName"

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_21

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/y$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/y$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/y;)V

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

.method public h()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/w;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->j()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/y;->m()Ljava/lang/String;

    move-result-object v0

    goto :goto_21

    :cond_11
    const-string v1, "getMagicuiVersionName"

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_21

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/y$2;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/y$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/y;)V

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

###### Class com.huawei.openalliance.ad.ppskit.y.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.y$1)
.class Lcom/huawei/openalliance/ad/ppskit/y$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/y;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/y;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/y$1;->a:Lcom/huawei/openalliance/ad/ppskit/y;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/y$1;->a:Lcom/huawei/openalliance/ad/ppskit/y;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/y;->a(Lcom/huawei/openalliance/ad/ppskit/y;)Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.y.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.y$2)
.class Lcom/huawei/openalliance/ad/ppskit/y$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/y;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/y;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/y$2;->a:Lcom/huawei/openalliance/ad/ppskit/y;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/y$2;->a:Lcom/huawei/openalliance/ad/ppskit/y;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/y;->b(Lcom/huawei/openalliance/ad/ppskit/y;)Ljava/lang/String;

    return-void
.end method
