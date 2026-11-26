###### Class com.huawei.openalliance.ad.feedback.c (com.huawei.openalliance.ad.feedback.c)
.class public Lcom/huawei/openalliance/ad/feedback/c;
.super Ljava/lang/Object;


# instance fields
.field private I:I

.field private final V:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private Z:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/feedback/c;->V:Ljava/util/List;

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/feedback/c;->Z:I

    return-void
.end method


# virtual methods
.method public Code()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/feedback/c;->I:I

    return v0
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/feedback/c;->Z:I

    return-void
.end method

.method public Code(IIIIII)V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/feedback/c;->V:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_a

    goto/16 :goto_c0

    :cond_a
    const/4 v0, -0x1

    const/4 v1, 0x1

    if-ne p1, v0, :cond_53

    iget p1, p0, Lcom/huawei/openalliance/ad/feedback/c;->Z:I

    sub-int/2addr p5, p1

    add-int/2addr p5, p3

    add-int/2addr p5, p2

    add-int/2addr p5, p6

    iget-object p1, p0, Lcom/huawei/openalliance/ad/feedback/c;->V:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v1

    :goto_1b
    if-ltz p1, :cond_c0

    iget-object p2, p0, Lcom/huawei/openalliance/ad/feedback/c;->V:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/feedback/c;->V:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getMeasuredWidth()I

    move-result p3

    add-int/2addr p3, p5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/feedback/c;->V:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    add-int/2addr v0, p4

    invoke-virtual {p2, p5, p4, p3, v0}, Landroid/view/View;->layout(IIII)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/feedback/c;->V:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    add-int/2addr p2, p6

    add-int/2addr p5, p2

    add-int/lit8 p1, p1, -0x1

    goto :goto_1b

    :cond_53
    if-nez p1, :cond_90

    iget-object p1, p0, Lcom/huawei/openalliance/ad/feedback/c;->V:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v1

    mul-int p1, p1, p6

    add-int/2addr p1, p5

    iget p2, p0, Lcom/huawei/openalliance/ad/feedback/c;->Z:I

    sub-int/2addr p1, p2

    iget-object p2, p0, Lcom/huawei/openalliance/ad/feedback/c;->V:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    add-int/2addr p2, v1

    div-int/2addr p1, p2

    iget-object p2, p0, Lcom/huawei/openalliance/ad/feedback/c;->V:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_70
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p5

    if-eqz p5, :cond_c0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Landroid/view/View;

    add-int/2addr p3, p1

    invoke-virtual {p5}, Landroid/view/View;->getMeasuredWidth()I

    move-result p6

    add-int/2addr p6, p3

    invoke-virtual {p5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    add-int/2addr v0, p4

    invoke-virtual {p5, p3, p4, p6, v0}, Landroid/view/View;->layout(IIII)V

    invoke-virtual {p5}, Landroid/view/View;->getMeasuredWidth()I

    move-result p5

    add-int/2addr p3, p5

    goto :goto_70

    :cond_90
    if-eq p1, v1, :cond_9a

    const-string p1, "FlowLayoutLine"

    const-string p2, "lineMode error"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_9a
    iget-object p1, p0, Lcom/huawei/openalliance/ad/feedback/c;->V:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_c0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result p5

    add-int/2addr p5, p3

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    add-int/2addr v0, p4

    invoke-virtual {p2, p3, p4, p5, v0}, Landroid/view/View;->layout(IIII)V

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    add-int/2addr p2, p6

    add-int/2addr p3, p2

    goto :goto_a0

    :cond_c0
    :goto_c0
    return-void
.end method

.method public Code(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/feedback/c;->V:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v0, p0, Lcom/huawei/openalliance/ad/feedback/c;->I:I

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    if-ge v0, v1, :cond_13

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/feedback/c;->I:I

    :cond_13
    return-void
.end method
