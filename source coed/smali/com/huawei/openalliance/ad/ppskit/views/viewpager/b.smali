###### Class com.huawei.openalliance.ad.ppskit.views.viewpager.b (com.huawei.openalliance.ad.ppskit.views.viewpager.b)
.class Lcom/huawei/openalliance/ad/ppskit/views/viewpager/b;
.super Landroid/view/View$AccessibilityDelegate;


# instance fields
.field private a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;)V
    .registers 2

    invoke-direct {p0}, Landroid/view/View$AccessibilityDelegate;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/b;->a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;

    return-void
.end method

.method private a()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/b;->a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_e

    return v1

    :cond_e
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public onInitializeAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V
    .registers 4

    invoke-super {p0, p1, p2}, Landroid/view/View$AccessibilityDelegate;->onInitializeAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V

    const-class p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityRecord;->setClassName(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/b;->a()Z

    move-result p1

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityRecord;->setScrollable(Z)V

    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result p1

    const/16 v0, 0x1000

    if-ne p1, v0, :cond_36

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/b;->a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    if-eqz p1, :cond_36

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a()I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityRecord;->setItemCount(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/b;->a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;

    iget p1, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityRecord;->setFromIndex(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/b;->a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;

    iget p1, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityRecord;->setToIndex(I)V

    :cond_36
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 4

    invoke-super {p0, p1, p2}, Landroid/view/View$AccessibilityDelegate;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    const-class p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/b;->a()Z

    move-result p1

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setScrollable(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/b;->a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->canScrollHorizontally(I)Z

    move-result p1

    if-eqz p1, :cond_21

    const/16 p1, 0x1000

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    :cond_21
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/b;->a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->canScrollHorizontally(I)Z

    move-result p1

    if-eqz p1, :cond_2f

    const/16 p1, 0x2000

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    :cond_2f
    return-void
.end method

.method public performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z
    .registers 5

    invoke-super {p0, p1, p2, p3}, Landroid/view/View$AccessibilityDelegate;->performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z

    move-result p1

    const/4 p3, 0x1

    if-eqz p1, :cond_8

    return p3

    :cond_8
    const/16 p1, 0x1000

    const/4 v0, 0x0

    if-eq p2, p1, :cond_25

    const/16 p1, 0x2000

    if-eq p2, p1, :cond_12

    return v0

    :cond_12
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/b;->a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->canScrollHorizontally(I)Z

    move-result p1

    if-eqz p1, :cond_24

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/b;->a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;

    iget p2, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    sub-int/2addr p2, p3

    :goto_20
    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->setCurrentItem(I)V

    return p3

    :cond_24
    return v0

    :cond_25
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/b;->a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->canScrollHorizontally(I)Z

    move-result p1

    if-eqz p1, :cond_33

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/b;->a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;

    iget p2, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    add-int/2addr p2, p3

    goto :goto_20

    :cond_33
    return v0
.end method
