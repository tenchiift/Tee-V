###### Class com.huawei.hms.ads.cn (com.huawei.hms.ads.cn)
.class public Lcom/huawei/hms/ads/cn;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/cw;


# static fields
.field private static final I:Ljava/lang/String; = "BaseDeviceImpl"


# instance fields
.field protected Code:Landroid/content/Context;

.field protected V:Lcom/huawei/openalliance/ad/utils/ap;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/cn;->Code:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/ap;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/cn;->V:Lcom/huawei/openalliance/ad/utils/ap;

    return-void
.end method


# virtual methods
.method public B()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public C()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public Code(Landroid/view/View;)I
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public Code()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public Code(Landroid/content/Context;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public Code(Ljava/lang/String;)Z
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

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public I()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public S()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public V()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public Z()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method
