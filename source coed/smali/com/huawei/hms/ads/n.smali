###### Class com.huawei.hms.ads.n (com.huawei.hms.ads.n)
.class public Lcom/huawei/hms/ads/n;
.super Landroid/graphics/drawable/Drawable;

# interfaces
.implements Lcom/huawei/hms/ads/m;


# static fields
.field private static final Code:Ljava/lang/String; = "DrawableWrapper"


# instance fields
.field private B:Ljava/lang/String;

.field private C:Ljava/lang/String;

.field private F:Landroid/graphics/drawable/Drawable$Callback;

.field private I:Ljava/lang/String;

.field private volatile S:Z

.field private V:Landroid/graphics/drawable/Drawable;

.field private Z:Lcom/huawei/openalliance/ad/inter/data/k;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/data/k;)V
    .registers 3

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/n;->S:Z

    new-instance v0, Lcom/huawei/hms/ads/n$1;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/n$1;-><init>(Lcom/huawei/hms/ads/n;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/n;->F:Landroid/graphics/drawable/Drawable$Callback;

    iput-object p1, p0, Lcom/huawei/hms/ads/n;->Z:Lcom/huawei/openalliance/ad/inter/data/k;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/n;->S:Z

    new-instance v0, Lcom/huawei/hms/ads/n$1;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/n$1;-><init>(Lcom/huawei/hms/ads/n;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/n;->F:Landroid/graphics/drawable/Drawable$Callback;

    iput-object p1, p0, Lcom/huawei/hms/ads/n;->I:Ljava/lang/String;

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/k;)Lcom/huawei/openalliance/ad/beans/inner/SourceParam;
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/k;->Z()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Ljava/lang/String;)V

    const-wide/32 v1, 0x3200000

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->Code(J)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/k;->I()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->V(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/k;->S()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->V(Z)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Z)V

    return-object v0
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/n;)Lcom/huawei/openalliance/ad/inter/data/k;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/n;->Z:Lcom/huawei/openalliance/ad/inter/data/k;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/n;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/hms/ads/n;->S:Z

    return p1
.end method

.method private V()V
    .registers 6

    invoke-static {}, Lcom/huawei/hms/ads/k;->Code()Lcom/huawei/hms/ads/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/k;->Z()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_20

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/hms/ads/n;->S:Z

    iget-object v1, p0, Lcom/huawei/hms/ads/n;->Z:Lcom/huawei/openalliance/ad/inter/data/k;

    invoke-direct {p0, v1}, Lcom/huawei/hms/ads/n;->Code(Lcom/huawei/openalliance/ad/inter/data/k;)Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/hms/ads/n;->B:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/hms/ads/n;->C:Ljava/lang/String;

    new-instance v4, Lcom/huawei/hms/ads/n$2;

    invoke-direct {v4, p0}, Lcom/huawei/hms/ads/n$2;-><init>(Lcom/huawei/hms/ads/n;)V

    invoke-static {v0, v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/utils/z;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/utils/am;)V

    return-void

    :cond_20
    const-string v0, "DrawableWrapper"

    const-string v1, "context is null"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public Code()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->I:Ljava/lang/String;

    return-object v0
.end method

.method public Code(Landroid/graphics/drawable/Drawable;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->I:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v2, 0x1

    aput-object v0, v1, v2

    const-string v0, "DrawableWrapper"

    const-string v3, "setDrawable %s for %s"

    invoke-static {v0, v3, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_1e

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    :cond_1e
    iput-object p1, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_5d

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->isVisible()Z

    move-result v0

    invoke-virtual {p1, v0, v2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getLevel()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    instance-of v0, p1, Lcom/huawei/hms/ads/dt;

    if-eqz v0, :cond_4b

    move-object v0, p1

    check-cast v0, Lcom/huawei/hms/ads/dt;

    iget-object v1, p0, Lcom/huawei/hms/ads/n;->F:Landroid/graphics/drawable/Drawable$Callback;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/dt;->Code(Landroid/graphics/drawable/Drawable$Callback;)V

    goto :goto_50

    :cond_4b
    iget-object v0, p0, Lcom/huawei/hms/ads/n;->F:Landroid/graphics/drawable/Drawable$Callback;

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    :goto_50
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_5d

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getLayoutDirection()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setLayoutDirection(I)Z

    :cond_5d
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/n;->B:Ljava/lang/String;

    return-void
.end method

.method public V(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/n;->C:Ljava/lang/String;

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_7
    return-void
.end method

.method public getAlpha()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result v0

    return v0

    :cond_9
    const/16 v0, 0xff

    return v0
.end method

.method public getIntrinsicHeight()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    return v0

    :cond_9
    const/4 v0, -0x1

    return v0
.end method

.method public getIntrinsicWidth()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    return v0

    :cond_9
    const/4 v0, -0x1

    return v0
.end method

.method public getOpacity()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getOpacity()I

    move-result v0

    return v0

    :cond_9
    const/4 v0, -0x2

    return v0
.end method

.method public getOutline(Landroid/graphics/Outline;)V
    .registers 3
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->getOutline(Landroid/graphics/Outline;)V

    return-void

    :cond_8
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->getOutline(Landroid/graphics/Outline;)V

    return-void
.end method

.method public getPadding(Landroid/graphics/Rect;)Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_c

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 p1, 0x1

    return p1

    :cond_c
    const/4 p1, 0x0

    return p1
.end method

.method public isStateful()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public onBoundsChange(Landroid/graphics/Rect;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    :cond_7
    return-void
.end method

.method public onLayoutDirectionChanged(I)Z
    .registers 3
    .annotation build Landroid/annotation/TargetApi;
        value = 0x17
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_c

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setLayoutDirection(I)Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 p1, 0x1

    return p1

    :cond_c
    const/4 p1, 0x0

    return p1
.end method

.method public onLevelChange(I)Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_c

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 p1, 0x1

    return p1

    :cond_c
    const/4 p1, 0x0

    return p1
.end method

.method public onStateChange([I)Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    move-result p1

    if-eqz p1, :cond_19

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/hms/ads/n;->onBoundsChange(Landroid/graphics/Rect;)V

    :cond_19
    return p1

    :cond_1a
    const/4 p1, 0x0

    return p1
.end method

.method public setAlpha(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :cond_7
    return-void
.end method

.method public setBounds(IIII)V
    .registers 6

    invoke-super {p0, p1, p2, p3, p4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_a

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_a
    return-void
.end method

.method public setBounds(Landroid/graphics/Rect;)V
    .registers 3

    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_a

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    :cond_a
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    :cond_7
    return-void
.end method

.method public setHotspot(FF)V
    .registers 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/Drawable;->setHotspot(FF)V

    :cond_7
    return-void
.end method

.method public setHotspotBounds(IIII)V
    .registers 6
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/graphics/drawable/Drawable;->setHotspotBounds(IIII)V

    :cond_7
    return-void
.end method

.method public setTintList(Landroid/content/res/ColorStateList;)V
    .registers 3
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    :cond_7
    return-void
.end method

.method public setTintMode(Landroid/graphics/PorterDuff$Mode;)V
    .registers 3
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V

    :cond_7
    return-void
.end method

.method public setVisible(ZZ)Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_b

    iget-boolean v0, p0, Lcom/huawei/hms/ads/n;->S:Z

    if-nez v0, :cond_b

    invoke-direct {p0}, Lcom/huawei/hms/ads/n;->V()V

    :cond_b
    invoke-super {p0, p1, p2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    move-result v0

    iget-object v1, p0, Lcom/huawei/hms/ads/n;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_1b

    invoke-virtual {v1, p1, p2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    move-result p1

    if-eqz p1, :cond_1b

    const/4 p1, 0x1

    goto :goto_1c

    :cond_1b
    const/4 p1, 0x0

    :goto_1c
    or-int/2addr p1, v0

    return p1
.end method

###### Class com.huawei.hms.ads.n.AnonymousClass1 (com.huawei.hms.ads.n$1)
.class Lcom/huawei/hms/ads/n$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/graphics/drawable/Drawable$Callback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/n;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/n;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/n$1;->Code:Lcom/huawei/hms/ads/n;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/hms/ads/n$1;->Code:Lcom/huawei/hms/ads/n;

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V
    .registers 5

    iget-object p1, p0, Lcom/huawei/hms/ads/n$1;->Code:Lcom/huawei/hms/ads/n;

    invoke-virtual {p1, p2, p3, p4}, Landroid/graphics/drawable/Drawable;->scheduleSelf(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/hms/ads/n$1;->Code:Lcom/huawei/hms/ads/n;

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->unscheduleSelf(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.n.AnonymousClass2 (com.huawei.hms.ads.n$2)
.class Lcom/huawei/hms/ads/n$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/utils/am;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/n;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/n;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/n$2;->Code:Lcom/huawei/hms/ads/n;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    const-string v0, "DrawableWrapper"

    const-string v1, "image load fail"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/n$2;->Code:Lcom/huawei/hms/ads/n;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/n;->Code(Lcom/huawei/hms/ads/n;Z)Z

    return-void
.end method

.method public Code(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/n$2;->Code:Lcom/huawei/hms/ads/n;

    invoke-static {v0}, Lcom/huawei/hms/ads/n;->Code(Lcom/huawei/hms/ads/n;)Lcom/huawei/openalliance/ad/inter/data/k;

    move-result-object v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/huawei/hms/ads/n$2;->Code:Lcom/huawei/hms/ads/n;

    invoke-static {v0}, Lcom/huawei/hms/ads/n;->Code(Lcom/huawei/hms/ads/n;)Lcom/huawei/openalliance/ad/inter/data/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/k;->Z()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_20

    new-instance p1, Lcom/huawei/hms/ads/n$2$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/hms/ads/n$2$1;-><init>(Lcom/huawei/hms/ads/n$2;Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_20
    return-void
.end method

###### Class com.huawei.hms.ads.n.AnonymousClass2.AnonymousClass1 (com.huawei.hms.ads.n$2$1)
.class Lcom/huawei/hms/ads/n$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/graphics/drawable/Drawable;

.field final synthetic V:Lcom/huawei/hms/ads/n$2;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/n$2;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/n$2$1;->V:Lcom/huawei/hms/ads/n$2;

    iput-object p2, p0, Lcom/huawei/hms/ads/n$2$1;->Code:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/n$2$1;->V:Lcom/huawei/hms/ads/n$2;

    iget-object v0, v0, Lcom/huawei/hms/ads/n$2;->Code:Lcom/huawei/hms/ads/n;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/n;->Code(Lcom/huawei/hms/ads/n;Z)Z

    iget-object v0, p0, Lcom/huawei/hms/ads/n$2$1;->V:Lcom/huawei/hms/ads/n$2;

    iget-object v0, v0, Lcom/huawei/hms/ads/n$2;->Code:Lcom/huawei/hms/ads/n;

    iget-object v1, p0, Lcom/huawei/hms/ads/n$2$1;->Code:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/n;->Code(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
