###### Class com.huawei.openalliance.ad.ppskit.views.viewpager.f (com.huawei.openalliance.ad.ppskit.views.viewpager.f)
.class Lcom/huawei/openalliance/ad/ppskit/views/viewpager/f;
.super Landroid/database/DataSetObserver;


# instance fields
.field private a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;)V
    .registers 2

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/f;->a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;

    return-void
.end method


# virtual methods
.method public onChanged()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/f;->a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b()V

    return-void
.end method

.method public onInvalidated()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/f;->a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b()V

    return-void
.end method
