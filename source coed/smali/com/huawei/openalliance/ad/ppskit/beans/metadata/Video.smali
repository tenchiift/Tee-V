###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.Video (com.huawei.openalliance.ad.ppskit.beans.metadata.Video)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Video;
.super Ljava/lang/Object;


# instance fields
.field private maxDuration:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Video;->maxDuration:I

    return-void
.end method


# virtual methods
.method public a()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Video;->maxDuration:I

    return v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Video;->maxDuration:I

    return-void
.end method
