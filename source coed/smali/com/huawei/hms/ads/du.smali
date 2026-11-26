###### Class com.huawei.hms.ads.du (com.huawei.hms.ads.du)
.class Lcom/huawei/hms/ads/du;
.super Ljava/lang/Object;


# instance fields
.field Code:I

.field I:I

.field V:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ILandroid/graphics/Bitmap;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/huawei/hms/ads/du;->Code:I

    iput-object p2, p0, Lcom/huawei/hms/ads/du;->V:Landroid/graphics/Bitmap;

    iput p3, p0, Lcom/huawei/hms/ads/du;->I:I

    return-void
.end method


# virtual methods
.method public Code()Lcom/huawei/hms/ads/du;
    .registers 3

    new-instance v0, Lcom/huawei/hms/ads/du;

    invoke-direct {v0}, Lcom/huawei/hms/ads/du;-><init>()V

    iget v1, p0, Lcom/huawei/hms/ads/du;->Code:I

    iput v1, v0, Lcom/huawei/hms/ads/du;->Code:I

    iget v1, p0, Lcom/huawei/hms/ads/du;->I:I

    iput v1, v0, Lcom/huawei/hms/ads/du;->I:I

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GifFrame{frameIndex="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/huawei/hms/ads/du;->Code:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", delay="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/huawei/hms/ads/du;->I:I

    const/16 v2, 0x7d

    invoke-static {v0, v1, v2}, Landroidx/appcompat/widget/y;->f(Ljava/lang/StringBuilder;IC)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
