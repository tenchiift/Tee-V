###### Class com.huawei.openalliance.ad.ppskit.views.viewpager.i (com.huawei.openalliance.ad.ppskit.views.viewpager.i)
.class Lcom/huawei/openalliance/ad/ppskit/views/viewpager/i;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;
.implements Ljava/util/Comparator;


# static fields
.field private static final a:J = 0x1d0c98cL


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Landroid/view/View;)I
    .registers 5

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;

    iget-boolean v0, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->b:Z

    iget-boolean v1, p2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->b:Z

    if-eq v0, v1, :cond_18

    if-eqz v0, :cond_16

    const/4 p1, 0x1

    return p1

    :cond_16
    const/4 p1, -0x1

    return p1

    :cond_18
    iget p1, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->f:I

    iget p2, p2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->f:I

    sub-int/2addr p1, p2

    return p1
.end method

.method public synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Landroid/view/View;

    check-cast p2, Landroid/view/View;

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/i;->a(Landroid/view/View;Landroid/view/View;)I

    move-result p1

    return p1
.end method
