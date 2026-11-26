###### Class com.huawei.openalliance.ad.ppskit.utils.y (com.huawei.openalliance.ad.ppskit.utils.y)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/y;
.super Ljava/lang/Object;


# static fields
.field private static final a:I = 0x5

.field private static final b:Z = true

.field private static final c:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/view/MotionEvent;)I
    .registers 1

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getAction()I

    move-result p0

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public static a(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;
    .registers 8

    const/4 v0, 0x0

    if-eqz p0, :cond_58

    if-nez p1, :cond_6

    goto :goto_58

    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    instance-of v5, p0, Landroid/widget/ImageView;

    if-eqz v5, :cond_39

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/y;->b(Landroid/view/View;)[I

    move-result-object p0

    if-eqz p0, :cond_38

    const/4 v0, 0x0

    aget v0, p0, v0

    const/4 v5, 0x1

    aget p0, p0, v5

    sub-int/2addr v2, v0

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    sub-float/2addr v4, v2

    sub-int/2addr v3, p0

    div-int/lit8 v3, v3, 0x2

    int-to-float v2, v3

    sub-float/2addr p1, v2

    move v3, p0

    move v2, v0

    goto :goto_39

    :cond_38
    return-object v0

    :cond_39
    :goto_39
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "*"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    float-to-int v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    float-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)V

    return-object p0

    :cond_58
    :goto_58
    return-object v0
.end method

.method public static a(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V
    .registers 5

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/y;->a(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;Z)V

    return-void
.end method

.method private static a(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;Z)V
    .registers 6

    if-eqz p3, :cond_49

    if-eqz p0, :cond_49

    if-nez p1, :cond_7

    goto :goto_49

    :cond_7
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->b(Landroid/content/Context;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->a(Ljava/lang/Float;)V

    if-eqz p2, :cond_1b

    invoke-virtual {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->a(Ljava/lang/Integer;)V

    :cond_1b
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->a()Ljava/lang/Integer;

    move-result-object p2

    if-nez p2, :cond_26

    sget-object p2, Lcom/huawei/openalliance/ad/ppskit/constant/aw;->kG:Ljava/lang/Integer;

    invoke-virtual {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->a(Ljava/lang/Integer;)V

    :cond_26
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->a()Ljava/lang/Integer;

    move-result-object p2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/aw;->kG:Ljava/lang/Integer;

    if-ne p2, v0, :cond_49

    if-eqz p4, :cond_35

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/y;->b(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object p0

    goto :goto_39

    :cond_35
    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/y;->a(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object p0

    :goto_39
    if-eqz p0, :cond_49

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->e()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->b(Ljava/lang/Integer;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->f()Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p3, p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->c(Ljava/lang/Integer;)V

    :cond_49
    :goto_49
    return-void
.end method

.method private static a(Landroid/view/View;)Z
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
    instance-of v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    if-nez v2, :cond_1c

    instance-of v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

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

.method public static b(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;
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

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/y;->a(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_1d

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/y;->d(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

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

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    float-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    float-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)V

    return-object v1

    :cond_44
    :goto_44
    const/4 p0, 0x0

    return-object p0
.end method

.method public static b(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V
    .registers 5

    const/4 v0, 0x1

    invoke-static {p0, p1, p2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/y;->a(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;Z)V

    return-void
.end method

.method private static b(Landroid/view/View;)[I
    .registers 5

    instance-of v0, p0, Landroid/widget/ImageView;

    if-eqz v0, :cond_42

    check-cast p0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_42

    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/ImageView;->getImageMatrix()Landroid/graphics/Matrix;

    move-result-object p0

    const/16 v2, 0xa

    new-array v2, v2, [F

    invoke-virtual {p0, v2}, Landroid/graphics/Matrix;->getValues([F)V

    const/4 p0, 0x0

    aget p0, v2, p0

    const/4 v3, 0x4

    aget v2, v2, v3

    int-to-float v0, v0

    mul-float v0, v0, p0

    float-to-int p0, v0

    int-to-float v0, v1

    mul-float v0, v0, v2

    float-to-int v0, v0

    filled-new-array {p0, v0}, [I

    move-result-object p0

    return-object p0

    :cond_42
    const/4 p0, 0x0

    return-object p0
.end method

.method public static c(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 8

    const/4 v0, 0x1

    if-eqz p0, :cond_48

    if-nez p1, :cond_6

    goto :goto_48

    :cond_6
    instance-of v1, p0, Landroid/widget/ImageView;

    const/4 v2, 0x0

    if-eqz v1, :cond_47

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/y;->b(Landroid/view/View;)[I

    move-result-object v1

    if-eqz v1, :cond_47

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    aget v5, v1, v2

    aget v1, v1, v0

    div-int/lit8 v4, v4, 0x2

    int-to-float v4, v4

    sub-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v3

    div-int/lit8 v5, v5, 0x2

    int-to-float v4, v5

    sub-float/2addr v3, v4

    div-int/lit8 p0, p0, 0x2

    int-to-float p0, p0

    sub-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    div-int/lit8 v1, v1, 0x2

    int-to-float p1, v1

    sub-float/2addr p0, p1

    const/4 p1, 0x0

    cmpl-float v1, v3, p1

    if-gtz v1, :cond_46

    cmpl-float p0, p0, p1

    if-lez p0, :cond_47

    :cond_46
    return v0

    :cond_47
    return v2

    :cond_48
    :goto_48
    return v0
.end method

.method private static d(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;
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
    instance-of v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    if-nez v3, :cond_47

    instance-of v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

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

    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    float-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    float-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)V

    return-object p0

    :cond_70
    :goto_70
    const/4 p0, 0x0

    return-object p0
.end method
