###### Class com.huawei.openalliance.ad.uriaction.d (com.huawei.openalliance.ad.uriaction.d)
.class public Lcom/huawei/openalliance/ad/uriaction/d;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "BtnUriActionFactory"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/Map;Ljava/util/List;)Lcom/huawei/openalliance/ad/uriaction/q;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/openalliance/ad/inter/data/AdContentData;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)",
            "Lcom/huawei/openalliance/ad/uriaction/q;"
        }
    .end annotation

    if-eqz p0, :cond_39

    if-eqz p1, :cond_39

    if-nez p2, :cond_7

    goto :goto_39

    :cond_7
    invoke-static {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/uriaction/d;->V(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/Map;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_33

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_33

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 p2, 0x0

    :goto_18
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/huawei/openalliance/ad/uriaction/q;

    if-eqz p2, :cond_29

    invoke-virtual {p2, p3}, Lcom/huawei/openalliance/ad/uriaction/q;->Code(Lcom/huawei/openalliance/ad/uriaction/q;)V

    :cond_29
    move-object p2, p3

    goto :goto_18

    :cond_2b
    const/4 p1, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/uriaction/q;

    return-object p0

    :cond_33
    new-instance p0, Lcom/huawei/openalliance/ad/uriaction/k;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/uriaction/k;-><init>()V

    return-object p0

    :cond_39
    :goto_39
    new-instance p0, Lcom/huawei/openalliance/ad/uriaction/k;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/uriaction/k;-><init>()V

    return-object p0
.end method

.method private static V(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/Map;Ljava/util/List;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/openalliance/ad/inter/data/AdContentData;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/uriaction/q;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p3, :cond_54

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_54

    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_16
    :goto_16
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_53

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz v3, :cond_48

    const/16 v4, 0xe

    if-eq v3, v4, :cond_41

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "unsupport action:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "BtnUriActionFactory"

    invoke-static {v3, v2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    move-object v2, v0

    goto :goto_4d

    :cond_41
    new-instance v2, Lcom/huawei/openalliance/ad/uriaction/f;

    const/4 v3, 0x1

    invoke-direct {v2, p0, p1, v3, p2}, Lcom/huawei/openalliance/ad/uriaction/f;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZLjava/util/Map;)V

    goto :goto_4d

    :cond_48
    new-instance v2, Lcom/huawei/openalliance/ad/uriaction/k;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/uriaction/k;-><init>()V

    :goto_4d
    if-eqz v2, :cond_16

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_16

    :cond_53
    return-object v1

    :cond_54
    return-object v0
.end method
