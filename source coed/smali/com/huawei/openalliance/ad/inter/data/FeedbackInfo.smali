###### Class com.huawei.openalliance.ad.inter.data.FeedbackInfo (com.huawei.openalliance.ad.inter.data.FeedbackInfo)
.class public Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation build Lcom/huawei/openalliance/ad/annotations/b;
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1d0b9ecL


# instance fields
.field private id:J

.field private label:Ljava/lang/String;

.field private type:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;->label:Ljava/lang/String;

    return-object v0
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;->type:I

    return-void
.end method

.method public Code(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;->id:J

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;->label:Ljava/lang/String;

    return-void
.end method

.method public I()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;->id:J

    return-wide v0
.end method

.method public V()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;->type:I

    return v0
.end method

.method public Z()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;->label:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_14

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;->type:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_13

    const/4 v2, 0x2

    if-eq v0, v2, :cond_13

    const/4 v2, 0x3

    if-ne v0, v2, :cond_14

    :cond_13
    return v1

    :cond_14
    const/4 v0, 0x0

    return v0
.end method
