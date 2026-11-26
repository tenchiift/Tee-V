###### Class com.huawei.openalliance.ad.uriaction.j (com.huawei.openalliance.ad.uriaction.j)
.class public Lcom/huawei/openalliance/ad/uriaction/j;
.super Lcom/huawei/openalliance/ad/uriaction/q;


# static fields
.field private static final V:Ljava/lang/String; = "InnerWebAction"


# instance fields
.field private final C:Z

.field protected Code:Lcom/huawei/hms/ads/ep;

.field private S:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Z)V
    .registers 4

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/uriaction/q;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    new-instance p1, Lcom/huawei/hms/ads/ep;

    invoke-direct {p1}, Lcom/huawei/hms/ads/ep;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/uriaction/j;->Code:Lcom/huawei/hms/ads/ep;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/uriaction/j;->S:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/uriaction/j;->C:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZLjava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/openalliance/ad/inter/data/AdContentData;",
            "Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/uriaction/q;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    new-instance p1, Lcom/huawei/hms/ads/ep;

    invoke-direct {p1}, Lcom/huawei/hms/ads/ep;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/uriaction/j;->Code:Lcom/huawei/hms/ads/ep;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/uriaction/j;->S:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/uriaction/j;->C:Z

    invoke-virtual {p0, p4}, Lcom/huawei/openalliance/ad/uriaction/j;->Code(Ljava/util/Map;)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/q;->Z:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->u()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/jf;->Code(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/q;->I:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/al;->Z(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_1a

    :cond_15
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/uriaction/q;->V()Z

    move-result p1

    return p1

    :cond_1a
    :goto_1a
    const-string v0, "web"

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/uriaction/q;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/q;->I:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/uriaction/j;->Code:Lcom/huawei/hms/ads/ep;

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/uriaction/j;->S:Z

    invoke-static {v0, p1, v1, v2}, Lcom/huawei/hms/ads/ck;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/hms/ads/ep;Z)V

    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public Code(Ljava/util/Map;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "buildLinkedAdConfig"

    const-string v1, "InnerWebAction"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_bb

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    goto/16 :goto_bb

    :cond_11
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    const-string v3, "linked_custom_mute_state"

    const-string v4, "linked_custom_video_progress"

    const-string v5, "linked_custom_return_ad_direct"

    const-string v6, "linked_custom_show_id"

    const-string v7, "linked_custom_linked_video_mode"

    const/4 v8, 0x0

    if-lt v0, v2, :cond_4e

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v7, v0}, Lj$/util/Map$-EL;->getOrDefault(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v6, v2}, Lj$/util/Map$-EL;->getOrDefault(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v6, "false"

    invoke-static {p1, v5, v6}, Lj$/util/Map$-EL;->getOrDefault(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const/4 v6, 0x0

    invoke-static {p1, v4, v6}, Lj$/util/Map$-EL;->getOrDefault(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const-string v6, "n"

    invoke-static {p1, v3, v6}, Lj$/util/Map$-EL;->getOrDefault(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_4b
    check-cast p1, Ljava/lang/String;

    goto :goto_6b

    :cond_4e
    invoke-interface {p1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {p1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_4b

    :goto_6b
    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->F(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_7b

    iget-object v3, p0, Lcom/huawei/openalliance/ad/uriaction/j;->Code:Lcom/huawei/hms/ads/ep;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v3, v0}, Lcom/huawei/hms/ads/ep;->V(I)V

    goto :goto_80

    :cond_7b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/j;->Code:Lcom/huawei/hms/ads/ep;

    invoke-virtual {v0, v8}, Lcom/huawei/hms/ads/ep;->V(I)V

    :goto_80
    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/j;->Code:Lcom/huawei/hms/ads/ep;

    invoke-virtual {v0, v2}, Lcom/huawei/hms/ads/ep;->V(Ljava/lang/String;)V

    invoke-static {v4}, Lcom/huawei/openalliance/ad/utils/ax;->F(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_a6

    iget-object v2, p0, Lcom/huawei/openalliance/ad/uriaction/j;->Code:Lcom/huawei/hms/ads/ep;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/huawei/hms/ads/ep;->Code(I)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "set progress from native view "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_ab

    :cond_a6
    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/j;->Code:Lcom/huawei/hms/ads/ep;

    invoke-virtual {v0, v8}, Lcom/huawei/hms/ads/ep;->Code(I)V

    :goto_ab
    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/j;->Code:Lcom/huawei/hms/ads/ep;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/ep;->Code(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/uriaction/j;->Code:Lcom/huawei/hms/ads/ep;

    const-string v0, "true"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/hms/ads/ep;->Code(Z)V

    :cond_bb
    :goto_bb
    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/uriaction/j;->S:Z

    return-void
.end method

.method public Code()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/q;->Z:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_9

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/uriaction/q;->V()Z

    move-result v0

    return v0

    :cond_9
    const-string v0, "handle inner web action"

    const-string v1, "InnerWebAction"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/q;->Z:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/uriaction/j;->C:Z

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->I(Z)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/uriaction/j;->C:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "needAppDownload: %s"

    invoke-static {v1, v0, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/q;->Z:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->h()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_39

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/uriaction/q;->V()Z

    move-result v0

    return v0

    :cond_39
    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/q;->Z:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/uriaction/j;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    move-result v0

    return v0
.end method
