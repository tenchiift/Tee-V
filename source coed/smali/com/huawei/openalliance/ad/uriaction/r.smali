###### Class com.huawei.openalliance.ad.uriaction.r (com.huawei.openalliance.ad.uriaction.r)
.class public Lcom/huawei/openalliance/ad/uriaction/r;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "r"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/Map;)Lcom/huawei/openalliance/ad/uriaction/q;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/openalliance/ad/inter/data/AdContentData;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/huawei/openalliance/ad/uriaction/q;"
        }
    .end annotation

    if-eqz p0, :cond_3d

    if-eqz p1, :cond_3d

    if-nez p2, :cond_7

    goto :goto_3d

    :cond_7
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->p()Ljava/util/List;

    move-result-object v0

    invoke-static {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/uriaction/r;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/Map;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_37

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_37

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 p2, 0x0

    :goto_1c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/uriaction/q;

    if-eqz p2, :cond_2d

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/uriaction/q;->Code(Lcom/huawei/openalliance/ad/uriaction/q;)V

    :cond_2d
    move-object p2, v0

    goto :goto_1c

    :cond_2f
    const/4 p1, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/uriaction/q;

    return-object p0

    :cond_37
    new-instance p0, Lcom/huawei/openalliance/ad/uriaction/k;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/uriaction/k;-><init>()V

    return-object p0

    :cond_3d
    :goto_3d
    new-instance p0, Lcom/huawei/openalliance/ad/uriaction/k;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/uriaction/k;-><init>()V

    return-object p0
.end method

.method private static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/Map;Ljava/util/List;)Ljava/util/List;
    .registers 10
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

    if-eqz p3, :cond_b0

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_b0

    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    move-object v2, v0

    :cond_17
    :goto_17
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_af

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/16 v5, 0x12c

    if-eq v4, v5, :cond_a3

    const/4 v5, 0x1

    packed-switch v4, :pswitch_data_b2

    packed-switch v4, :pswitch_data_ca

    sget-object v2, Lcom/huawei/openalliance/ad/uriaction/r;->Code:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "unsupport action:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    move-object v2, v0

    goto/16 :goto_a8

    :pswitch_48
    new-instance v2, Lcom/huawei/openalliance/ad/uriaction/f;

    invoke-direct {v2, p0, p1, v5, p2}, Lcom/huawei/openalliance/ad/uriaction/f;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZLjava/util/Map;)V

    goto :goto_a8

    :pswitch_4e
    invoke-static {p0}, Lcom/huawei/hms/ads/jo;->Code(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_a8

    new-instance v2, Lcom/huawei/openalliance/ad/uriaction/o;

    invoke-direct {v2, p0, p1}, Lcom/huawei/openalliance/ad/uriaction/o;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    goto :goto_a8

    :pswitch_5a
    new-instance v2, Lcom/huawei/openalliance/ad/uriaction/e;

    invoke-direct {v2, p0, p1}, Lcom/huawei/openalliance/ad/uriaction/e;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    goto :goto_a8

    :pswitch_60
    new-instance v2, Lcom/huawei/openalliance/ad/uriaction/g;

    invoke-direct {v2, p0, p1}, Lcom/huawei/openalliance/ad/uriaction/g;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    goto :goto_a8

    :pswitch_66
    new-instance v2, Lcom/huawei/openalliance/ad/uriaction/p;

    invoke-direct {v2, p0, p1}, Lcom/huawei/openalliance/ad/uriaction/p;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    goto :goto_a8

    :pswitch_6c
    new-instance v2, Lcom/huawei/openalliance/ad/uriaction/m;

    invoke-direct {v2, p0, p1}, Lcom/huawei/openalliance/ad/uriaction/m;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    goto :goto_a8

    :pswitch_72
    new-instance v2, Lcom/huawei/openalliance/ad/uriaction/b;

    invoke-direct {v2, p0, p1}, Lcom/huawei/openalliance/ad/uriaction/b;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    goto :goto_a8

    :pswitch_78
    new-instance v2, Lcom/huawei/openalliance/ad/uriaction/c;

    invoke-direct {v2, p0, p1}, Lcom/huawei/openalliance/ad/uriaction/c;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    goto :goto_a8

    :pswitch_7e
    new-instance v2, Lcom/huawei/openalliance/ad/uriaction/n;

    invoke-direct {v2, p0, p1}, Lcom/huawei/openalliance/ad/uriaction/n;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    goto :goto_a8

    :pswitch_84
    new-instance v2, Lcom/huawei/openalliance/ad/uriaction/j;

    invoke-direct {v2, p0, p1, v5, p2}, Lcom/huawei/openalliance/ad/uriaction/j;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZLjava/util/Map;)V

    goto :goto_a8

    :pswitch_8a
    new-instance v2, Lcom/huawei/openalliance/ad/uriaction/a;

    invoke-direct {v2, p0, p1}, Lcom/huawei/openalliance/ad/uriaction/a;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    goto :goto_a8

    :pswitch_90
    new-instance v2, Lcom/huawei/openalliance/ad/uriaction/i;

    invoke-direct {v2, p0, p1, p2}, Lcom/huawei/openalliance/ad/uriaction/i;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/Map;)V

    goto :goto_a8

    :pswitch_96
    new-instance v2, Lcom/huawei/openalliance/ad/uriaction/j;

    const/4 v3, 0x0

    invoke-direct {v2, p0, p1, v3, p2}, Lcom/huawei/openalliance/ad/uriaction/j;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZLjava/util/Map;)V

    goto :goto_a8

    :pswitch_9d
    new-instance v2, Lcom/huawei/openalliance/ad/uriaction/k;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/uriaction/k;-><init>()V

    goto :goto_a8

    :cond_a3
    new-instance v2, Lcom/huawei/openalliance/ad/uriaction/l;

    invoke-direct {v2, p0, p1, p2}, Lcom/huawei/openalliance/ad/uriaction/l;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/Map;)V

    :cond_a8
    :goto_a8
    if-eqz v2, :cond_17

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_17

    :cond_af
    return-object v1

    :cond_b0
    return-object v0

    nop

    :pswitch_data_b2
    .packed-switch 0x0
        :pswitch_9d
        :pswitch_96
        :pswitch_90
        :pswitch_8a
        :pswitch_84
        :pswitch_7e
        :pswitch_78
        :pswitch_72
        :pswitch_6c
        :pswitch_66
    .end packed-switch

    :pswitch_data_ca
    .packed-switch 0xb
        :pswitch_60
        :pswitch_5a
        :pswitch_4e
        :pswitch_48
    .end packed-switch
.end method
