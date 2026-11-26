###### Class com.huawei.openalliance.ad.ppskit.jl (com.huawei.openalliance.ad.ppskit.jl)
.class Lcom/huawei/openalliance/ad/ppskit/jl;
.super Ljava/lang/Object;


# instance fields
.field a:I

.field b:Landroid/graphics/Bitmap;

.field c:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ILandroid/graphics/Bitmap;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/jl;->a:I

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/jl;->b:Landroid/graphics/Bitmap;

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/jl;->c:I

    return-void
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/jl;
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/jl;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/jl;-><init>()V

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/jl;->a:I

    iput v1, v0, Lcom/huawei/openalliance/ad/ppskit/jl;->a:I

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/jl;->c:I

    iput v1, v0, Lcom/huawei/openalliance/ad/ppskit/jl;->c:I

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GifFrame{frameIndex="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/jl;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", delay="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/jl;->c:I

    const/16 v2, 0x7d

    invoke-static {v0, v1, v2}, Landroidx/appcompat/widget/y;->f(Ljava/lang/StringBuilder;IC)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
