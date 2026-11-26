###### Class com.huawei.openalliance.ad.utils.j (com.huawei.openalliance.ad.utils.j)
.class public Lcom/huawei/openalliance/ad/utils/j;
.super Ljava/lang/Object;


# direct methods
.method public static Code(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;
    .registers 6

    if-eqz p0, :cond_44

    if-nez p1, :cond_5

    goto :goto_44

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/j;->Code(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_1d

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/j;->V(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object p0

    return-object p0

    :cond_1d
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "*"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    new-instance v1, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    float-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    float-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, p0, p1, v0}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)V

    return-object v1

    :cond_44
    :goto_44
    const/4 p0, 0x0

    return-object p0
.end method

.method public static Code(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Integer;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V
    .registers 5

    if-eqz p3, :cond_42

    if-eqz p0, :cond_42

    if-nez p1, :cond_7

    goto :goto_42

    :cond_7
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/d;->a(Landroid/content/Context;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->Code(Ljava/lang/Float;)V

    if-eqz p2, :cond_1b

    invoke-virtual {p3, p2}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->Code(Ljava/lang/Integer;)V

    :cond_1b
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->Z()Ljava/lang/Integer;

    move-result-object p2

    if-nez p2, :cond_26

    sget-object p2, Lcom/huawei/openalliance/ad/constant/w;->cY:Ljava/lang/Integer;

    invoke-virtual {p3, p2}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->Code(Ljava/lang/Integer;)V

    :cond_26
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->Z()Ljava/lang/Integer;

    move-result-object p2

    sget-object v0, Lcom/huawei/openalliance/ad/constant/w;->cY:Ljava/lang/Integer;

    if-ne p2, v0, :cond_42

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/j;->Code(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object p0

    if-eqz p0, :cond_42

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->Code()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->V(Ljava/lang/Integer;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->V()Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p3, p0}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->I(Ljava/lang/Integer;)V

    :cond_42
    :goto_42
    return-void
.end method

.method private static Code(Landroid/view/View;)Z
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_6
    const/4 v2, 0x5

    if-ge v1, v2, :cond_1e

    if-nez p0, :cond_c

    return v0

    :cond_c
    instance-of v2, p0, Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    if-nez v2, :cond_1c

    instance-of v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;

    if-eqz v2, :cond_15

    goto :goto_1c

    :cond_15
    invoke-interface {p0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_1c
    :goto_1c
    const/4 p0, 0x1

    return p0

    :cond_1e
    return v0
.end method

.method private static V(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;
    .registers 7

    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    add-float/2addr v1, v0

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    add-float/2addr p1, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    const/4 v2, 0x0

    :goto_1e
    const/4 v3, 0x5

    if-ge v2, v3, :cond_70

    if-nez p0, :cond_24

    goto :goto_70

    :cond_24
    instance-of v3, p0, Landroid/view/ViewGroup;

    if-eqz v3, :cond_37

    move-object v3, p0

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v1, v4

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr p1, v3

    :cond_37
    instance-of v3, p0, Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    if-nez v3, :cond_47

    instance-of v3, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;

    if-eqz v3, :cond_40

    goto :goto_47

    :cond_40
    invoke-interface {p0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    :cond_47
    :goto_47
    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "*"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    new-instance p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    float-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    float-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, p1, v0}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)V

    return-object p0

    :cond_70
    :goto_70
    const/4 p0, 0x0

    return-object p0
.end method
