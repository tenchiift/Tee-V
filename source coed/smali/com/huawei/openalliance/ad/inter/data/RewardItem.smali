###### Class com.huawei.openalliance.ad.inter.data.RewardItem (com.huawei.openalliance.ad.inter.data.RewardItem)
.class public Lcom/huawei/openalliance/ad/inter/data/RewardItem;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation build Lcom/huawei/openalliance/ad/annotations/b;
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1d03cecL


# instance fields
.field amount:I

.field type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/RewardItem;->type:Ljava/lang/String;

    iput p2, p0, Lcom/huawei/openalliance/ad/inter/data/RewardItem;->amount:I

    return-void
.end method


# virtual methods
.method public Code()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/RewardItem;->type:Ljava/lang/String;

    return-object v0
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/data/RewardItem;->amount:I

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/RewardItem;->type:Ljava/lang/String;

    return-void
.end method

.method public V()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/RewardItem;->amount:I

    return v0
.end method
