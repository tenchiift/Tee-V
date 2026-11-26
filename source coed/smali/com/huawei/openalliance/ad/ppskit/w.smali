###### Class com.huawei.openalliance.ad.ppskit.w (com.huawei.openalliance.ad.ppskit.w)
.class public Lcom/huawei/openalliance/ad/ppskit/w;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/aj;


# static fields
.field private static final c:Ljava/lang/String; = "BaseDeviceImpl"


# instance fields
.field protected a:Landroid/content/Context;

.field protected b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/w;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/w;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;)I
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public a()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public a(Landroid/content/Context;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public a(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x1

    :try_start_1
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_5

    return v0

    :catchall_5
    const-string p1, "BaseDeviceImpl"

    const-string v0, "check widget available error"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public b()Ljava/lang/String;
    .registers 3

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

.method public c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public d()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public e()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public f()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public g()Ljava/lang/Integer;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public h()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public i()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public j()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public k()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public l()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
