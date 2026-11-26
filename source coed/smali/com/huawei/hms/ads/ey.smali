###### Class com.huawei.hms.ads.ey (com.huawei.hms.ads.ey)
.class public Lcom/huawei/hms/ads/ey;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "HiAdSDKLog"

.field private static final I:I = 0xa

.field private static final V:Ljava/lang/String; = "HiAdSDK."

.field private static Z:Lcom/huawei/hms/ads/fc;


# instance fields
.field private B:I

.field private C:Ljava/lang/String;

.field private S:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    invoke-static {}, Lcom/huawei/hms/ads/fd;->Code()Lcom/huawei/hms/ads/fc;

    move-result-object v0

    sput-object v0, Lcom/huawei/hms/ads/ey;->Z:Lcom/huawei/hms/ads/fc;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    iput v0, p0, Lcom/huawei/hms/ads/ey;->B:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/ey;->S:Z

    return-void
.end method

.method private I(ILjava/lang/String;Ljava/lang/String;)Lcom/huawei/hms/ads/fe;
    .registers 6

    new-instance v0, Lcom/huawei/hms/ads/fe;

    iget-object v1, p0, Lcom/huawei/hms/ads/ey;->C:Ljava/lang/String;

    invoke-direct {v0, v1, p1, p2}, Lcom/huawei/hms/ads/fe;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v0, p3}, Lcom/huawei/hms/ads/fe;->Code(Ljava/lang/Object;)Lcom/huawei/hms/ads/fe;

    return-object v0
.end method


# virtual methods
.method public Code()Lcom/huawei/hms/ads/fc;
    .registers 2

    sget-object v0, Lcom/huawei/hms/ads/ey;->Z:Lcom/huawei/hms/ads/fc;

    return-object v0
.end method

.method public Code(ILjava/lang/String;Ljava/lang/String;)V
    .registers 4

    iput p1, p0, Lcom/huawei/hms/ads/ey;->B:I

    iput-object p3, p0, Lcom/huawei/hms/ads/ey;->C:Ljava/lang/String;

    sget-object p1, Lcom/huawei/hms/ads/ey;->Z:Lcom/huawei/hms/ads/fc;

    const-string p3, "HiAdSDKLog"

    invoke-interface {p1, p2, p3}, Lcom/huawei/hms/ads/fc;->Code(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/hms/ads/fc;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/hms/ads/ey;->S:Z

    return-void
.end method

.method public Code(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 5

    if-eqz p4, :cond_5

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/ey;->Code(I)Z

    :cond_5
    return-void
.end method

.method public Code(ILjava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    if-eqz p3, :cond_5

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/ey;->Code(I)Z

    :cond_5
    return-void
.end method

.method public Code(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x4

    invoke-direct {p0, v0, p1, p2}, Lcom/huawei/hms/ads/ey;->I(ILjava/lang/String;Ljava/lang/String;)Lcom/huawei/hms/ads/fe;

    move-result-object p2

    sget-object v1, Lcom/huawei/hms/ads/ey;->Z:Lcom/huawei/hms/ads/fc;

    invoke-interface {v1, p2, v0, p1}, Lcom/huawei/hms/ads/fc;->Code(Lcom/huawei/hms/ads/fe;ILjava/lang/String;)V

    return-void
.end method

.method public Code(I)Z
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/hms/ads/ey;->S:Z

    if-eqz v0, :cond_a

    iget v0, p0, Lcom/huawei/hms/ads/ey;->B:I

    if-lt p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method public V(ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/ey;->Code(I)Z

    move-result v0

    if-eqz v0, :cond_15

    const-string v0, "HiAdSDK."

    invoke-static {v0, p2}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/hms/ads/ey;->I(ILjava/lang/String;Ljava/lang/String;)Lcom/huawei/hms/ads/fe;

    move-result-object p3

    sget-object v0, Lcom/huawei/hms/ads/ey;->Z:Lcom/huawei/hms/ads/fc;

    invoke-interface {v0, p3, p1, p2}, Lcom/huawei/hms/ads/fc;->Code(Lcom/huawei/hms/ads/fe;ILjava/lang/String;)V

    :cond_15
    return-void
.end method
