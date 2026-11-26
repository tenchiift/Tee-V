###### Class com.huawei.openalliance.ad.ppskit.views.linkscroll.d (com.huawei.openalliance.ad.ppskit.views.linkscroll.d)
.class public Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/d;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "LinkScrollUtils"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/view/ViewParent;Landroid/view/View;)V
    .registers 3

    instance-of v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;

    if-eqz v0, :cond_9

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;

    invoke-interface {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;->a(Landroid/view/View;)V

    :cond_9
    return-void
.end method

.method public static a(Landroid/view/ViewParent;Landroid/view/View;IIII)V
    .registers 7

    instance-of v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;

    if-eqz v0, :cond_9

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;

    invoke-interface/range {p0 .. p5}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;->a(Landroid/view/View;IIII)V

    :cond_9
    return-void
.end method

.method public static a(Landroid/view/ViewParent;Landroid/view/View;II[I)V
    .registers 6

    instance-of v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;

    if-eqz v0, :cond_9

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;

    invoke-interface {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;->a(Landroid/view/View;II[I)V

    :cond_9
    return-void
.end method

.method public static a(Landroid/view/ViewParent;Landroid/view/View;FF)Z
    .registers 5

    instance-of v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;

    if-eqz v0, :cond_b

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;

    invoke-interface {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;->a(Landroid/view/View;FF)Z

    move-result p0

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method public static a(Landroid/view/ViewParent;Landroid/view/View;FFZ)Z
    .registers 6

    instance-of v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;

    if-eqz v0, :cond_b

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;

    invoke-interface {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;->a(Landroid/view/View;FFZ)Z

    move-result p0

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method public static a(Landroid/view/ViewParent;Landroid/view/View;Landroid/view/View;I)Z
    .registers 5

    instance-of v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;

    if-eqz v0, :cond_b

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;

    invoke-interface {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;->a(Landroid/view/View;Landroid/view/View;I)Z

    move-result p0

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method public static b(Landroid/view/ViewParent;Landroid/view/View;Landroid/view/View;I)V
    .registers 5

    instance-of v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;

    if-eqz v0, :cond_9

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;

    invoke-interface {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;->b(Landroid/view/View;Landroid/view/View;I)V

    :cond_9
    return-void
.end method
