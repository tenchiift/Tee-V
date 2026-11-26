###### Class ib.a (ib.a)
.class public final Lib/a;
.super Lib/c;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(IIII)V
    .registers 5

    invoke-direct {p0}, Lib/c;-><init>()V

    iput p1, p0, Lib/a;->a:I

    iput p2, p0, Lib/a;->b:I

    iput p3, p0, Lib/a;->c:I

    iput p4, p0, Lib/a;->d:I

    return-void
.end method

.method public static g(Lib/a;IIIII)Lib/a;
    .registers 7

    and-int/lit8 v0, p5, 0x1

    if-eqz v0, :cond_6

    iget p1, p0, Lib/a;->a:I

    :cond_6
    and-int/lit8 v0, p5, 0x2

    if-eqz v0, :cond_c

    iget p2, p0, Lib/a;->b:I

    :cond_c
    and-int/lit8 v0, p5, 0x4

    if-eqz v0, :cond_12

    iget p3, p0, Lib/a;->c:I

    :cond_12
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_18

    iget p4, p0, Lib/a;->d:I

    :cond_18
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Lib/a;

    invoke-direct {p0, p1, p2, p3, p4}, Lib/a;-><init>(IIII)V

    return-object p0
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lib/a;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lib/a;

    iget v1, p0, Lib/a;->a:I

    iget v3, p1, Lib/a;->a:I

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget v1, p0, Lib/a;->b:I

    iget v3, p1, Lib/a;->b:I

    if-eq v1, v3, :cond_1a

    return v2

    :cond_1a
    iget v1, p0, Lib/a;->c:I

    iget v3, p1, Lib/a;->c:I

    if-eq v1, v3, :cond_21

    return v2

    :cond_21
    iget v1, p0, Lib/a;->d:I

    iget p1, p1, Lib/a;->d:I

    if-eq v1, p1, :cond_28

    return v2

    :cond_28
    return v0
.end method

.method public final f(Landroid/graphics/Rect;Landroid/view/View;ILcom/rubensousa/dpadrecyclerview/DpadRecyclerView;Landroidx/recyclerview/widget/RecyclerView$z;)V
    .registers 14

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Lab/a;

    iget v0, p2, Lab/a;->g:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_c

    return-void

    :cond_c
    invoke-virtual {p4}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getSpanCount()I

    move-result v1

    invoke-virtual {p4}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v2

    iget-object v2, v2, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget-boolean v2, v2, Lab/c;->j:Z

    invoke-virtual {p5}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result p5

    iget v3, p2, Lab/a;->f:I

    if-nez v2, :cond_22

    move v4, v0

    goto :goto_25

    :cond_22
    add-int/lit8 v4, v1, -0x1

    sub-int/2addr v4, v0

    :goto_25
    iget p2, p2, Lab/a;->h:I

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez p2, :cond_2d

    const/4 p2, 0x1

    goto :goto_2e

    :cond_2d
    const/4 p2, 0x0

    :goto_2e
    sub-int v0, v1, v0

    sub-int/2addr v0, v3

    add-int/2addr v0, p3

    sub-int/2addr p5, v6

    if-lt v0, p5, :cond_36

    const/4 v5, 0x1

    :cond_36
    invoke-virtual {p4}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getOrientation()I

    move-result p3

    iget p4, p0, Lib/a;->a:I

    iget p5, p0, Lib/a;->d:I

    iget v0, p0, Lib/a;->b:I

    iget v7, p0, Lib/a;->c:I

    if-ne p3, v6, :cond_77

    sub-int p3, v1, v4

    add-int/2addr v4, v3

    int-to-float p4, p4

    int-to-float p3, p3

    int-to-float v1, v1

    div-float/2addr p3, v1

    mul-float p3, p3, p4

    int-to-float v3, v4

    div-float/2addr v3, v1

    mul-float v3, v3, p4

    float-to-int p3, p3

    iput p3, p1, Landroid/graphics/Rect;->left:I

    float-to-int p3, v3

    iput p3, p1, Landroid/graphics/Rect;->right:I

    if-eqz p2, :cond_65

    if-nez v2, :cond_60

    iput v0, p1, Landroid/graphics/Rect;->top:I

    iput p5, p1, Landroid/graphics/Rect;->bottom:I

    return-void

    :cond_60
    iput v0, p1, Landroid/graphics/Rect;->bottom:I

    iput p5, p1, Landroid/graphics/Rect;->top:I

    return-void

    :cond_65
    if-eqz v5, :cond_6f

    if-nez v2, :cond_6c

    iput v7, p1, Landroid/graphics/Rect;->bottom:I

    return-void

    :cond_6c
    iput v7, p1, Landroid/graphics/Rect;->top:I

    return-void

    :cond_6f
    if-nez v2, :cond_74

    iput p5, p1, Landroid/graphics/Rect;->bottom:I

    return-void

    :cond_74
    iput p5, p1, Landroid/graphics/Rect;->top:I

    return-void

    :cond_77
    sub-int p3, v1, v4

    add-int/2addr v4, v3

    int-to-float p4, p4

    int-to-float p3, p3

    int-to-float v1, v1

    div-float/2addr p3, v1

    mul-float p3, p3, p4

    int-to-float v3, v4

    div-float/2addr v3, v1

    mul-float v3, v3, p4

    float-to-int p3, p3

    iput p3, p1, Landroid/graphics/Rect;->top:I

    float-to-int p3, v3

    iput p3, p1, Landroid/graphics/Rect;->bottom:I

    if-eqz p2, :cond_98

    if-nez v2, :cond_93

    iput v0, p1, Landroid/graphics/Rect;->left:I

    iput p5, p1, Landroid/graphics/Rect;->right:I

    return-void

    :cond_93
    iput v0, p1, Landroid/graphics/Rect;->right:I

    iput p5, p1, Landroid/graphics/Rect;->left:I

    return-void

    :cond_98
    if-eqz v5, :cond_a2

    if-nez v2, :cond_9f

    iput v7, p1, Landroid/graphics/Rect;->right:I

    return-void

    :cond_9f
    iput v7, p1, Landroid/graphics/Rect;->left:I

    return-void

    :cond_a2
    if-nez v2, :cond_a7

    iput p5, p1, Landroid/graphics/Rect;->right:I

    return-void

    :cond_a7
    iput p5, p1, Landroid/graphics/Rect;->left:I

    return-void
.end method

.method public final hashCode()I
    .registers 3

    iget v0, p0, Lib/a;->a:I

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lib/a;->b:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lib/a;->c:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lib/a;->d:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    const-string v0, ", minEdgeSpacing="

    const-string v1, ", maxEdgeSpacing="

    const-string v2, "DpadGridSpacingDecoration(itemSpacing="

    iget v3, p0, Lib/a;->a:I

    iget v4, p0, Lib/a;->b:I

    invoke-static {v2, v3, v0, v4, v1}, Landroidx/appcompat/widget/z;->f(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lib/a;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", perpendicularItemSpacing="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lib/a;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class ib.a.C0249a (ib.a$a)
.class public final Lib/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(IIII)Lib/a;
    .registers 5

    and-int/lit8 v0, p3, 0x2

    if-eqz v0, :cond_5

    move p1, p0

    :cond_5
    and-int/lit8 p3, p3, 0x4

    if-eqz p3, :cond_a

    move p2, p0

    :cond_a
    new-instance p3, Lib/a;

    invoke-direct {p3, p0, p1, p2, p0}, Lib/a;-><init>(IIII)V

    return-object p3
.end method
