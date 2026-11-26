###### Class com.huawei.openalliance.ad.inter.data.g (com.huawei.openalliance.ad.inter.data.g)
.class public interface abstract Lcom/huawei/openalliance/ad/inter/data/g;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/data/d;
.implements Ljava/io/Serializable;


# virtual methods
.method public abstract B()Lcom/huawei/openalliance/ad/inter/data/u;
.end method

.method public abstract I()Lcom/huawei/openalliance/ad/inter/data/k;
.end method

.method public abstract Z()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/k;",
            ">;"
        }
    .end annotation
.end method

.method public abstract d_()Z
.end method

.method public abstract f_()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;",
            ">;"
        }
    .end annotation
.end method

.method public abstract l()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract o()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

###### Class com.huawei.openalliance.ad.inter.data.g.a (com.huawei.openalliance.ad.inter.data.g$a)
.class public Lcom/huawei/openalliance/ad/inter/data/g$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public static Code(Ljava/lang/String;)Lcom/huawei/openalliance/ad/inter/data/g;
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/as;->V(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p0

    instance-of v0, p0, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_10

    new-instance v0, Lcom/huawei/openalliance/ad/inter/data/m;

    check-cast p0, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/inter/data/m;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-object v0

    :cond_10
    const/4 p0, 0x0

    return-object p0
.end method

.method public static Code(Lcom/huawei/openalliance/ad/inter/data/g;)Ljava/lang/String;
    .registers 2

    instance-of v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_d

    check-cast p0, Lcom/huawei/openalliance/ad/inter/data/m;

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/as;->Code(Ljava/io/Serializable;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_d
    const/4 p0, 0x0

    return-object p0
.end method
