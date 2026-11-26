###### Class ib.b (ib.b)
.class public final Lib/b;
.super Lib/c;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(III)V
    .registers 4

    invoke-direct {p0}, Lib/c;-><init>()V

    iput p1, p0, Lib/b;->a:I

    iput p2, p0, Lib/b;->b:I

    iput p3, p0, Lib/b;->c:I

    return-void
.end method

.method public static g(Lib/b;IIII)Lib/b;
    .registers 6

    and-int/lit8 v0, p4, 0x1

    if-eqz v0, :cond_6

    iget p1, p0, Lib/b;->a:I

    :cond_6
    and-int/lit8 v0, p4, 0x2

    if-eqz v0, :cond_c

    iget p2, p0, Lib/b;->b:I

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget p3, p0, Lib/b;->c:I

    :cond_12
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Lib/b;

    invoke-direct {p0, p1, p2, p3}, Lib/b;-><init>(III)V

    return-object p0
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lib/b;

    if-nez v1, :cond_9

    goto :goto_1f

    :cond_9
    check-cast p1, Lib/b;

    iget v1, p0, Lib/b;->a:I

    iget v2, p1, Lib/b;->a:I

    if-eq v1, v2, :cond_12

    goto :goto_1f

    :cond_12
    iget v1, p0, Lib/b;->b:I

    iget v2, p1, Lib/b;->b:I

    if-eq v1, v2, :cond_19

    goto :goto_1f

    :cond_19
    iget v1, p0, Lib/b;->c:I

    iget p1, p1, Lib/b;->c:I

    if-eq v1, p1, :cond_21

    :goto_1f
    const/4 p1, 0x0

    return p1

    :cond_21
    return v0
.end method

.method public final f(Landroid/graphics/Rect;Landroid/view/View;ILcom/rubensousa/dpadrecyclerview/DpadRecyclerView;Landroidx/recyclerview/widget/RecyclerView$z;)V
    .registers 11

    invoke-virtual {p5}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result p2

    invoke-virtual {p4}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object p5

    iget-object p5, p5, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget-boolean p5, p5, Lab/c;->j:Z

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p3, :cond_1a

    invoke-virtual {p4}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getLoopDirection()Lza/a;

    move-result-object v2

    sget-object v3, Lza/a;->a:Lza/a;

    if-ne v2, v3, :cond_1a

    const/4 v2, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v2, 0x0

    :goto_1b
    sub-int/2addr p2, v1

    if-ne p3, p2, :cond_28

    invoke-virtual {p4}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getLoopDirection()Lza/a;

    move-result-object p2

    sget-object p3, Lza/a;->a:Lza/a;

    if-ne p2, p3, :cond_28

    const/4 p2, 0x1

    goto :goto_29

    :cond_28
    const/4 p2, 0x0

    :goto_29
    invoke-virtual {p4}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getOrientation()I

    move-result p3

    iget p4, p0, Lib/b;->a:I

    iget v3, p0, Lib/b;->b:I

    iget v4, p0, Lib/b;->c:I

    if-ne p3, v1, :cond_59

    iput v0, p1, Landroid/graphics/Rect;->left:I

    iput v0, p1, Landroid/graphics/Rect;->right:I

    if-eqz v2, :cond_47

    if-nez p5, :cond_42

    iput v3, p1, Landroid/graphics/Rect;->top:I

    iput p4, p1, Landroid/graphics/Rect;->bottom:I

    return-void

    :cond_42
    iput v3, p1, Landroid/graphics/Rect;->bottom:I

    iput p4, p1, Landroid/graphics/Rect;->top:I

    return-void

    :cond_47
    if-eqz p2, :cond_51

    if-nez p5, :cond_4e

    iput v4, p1, Landroid/graphics/Rect;->bottom:I

    return-void

    :cond_4e
    iput v4, p1, Landroid/graphics/Rect;->top:I

    return-void

    :cond_51
    if-nez p5, :cond_56

    iput p4, p1, Landroid/graphics/Rect;->bottom:I

    return-void

    :cond_56
    iput p4, p1, Landroid/graphics/Rect;->top:I

    return-void

    :cond_59
    iput v0, p1, Landroid/graphics/Rect;->top:I

    iput v0, p1, Landroid/graphics/Rect;->bottom:I

    if-eqz v2, :cond_6b

    if-nez p5, :cond_66

    iput v3, p1, Landroid/graphics/Rect;->left:I

    iput p4, p1, Landroid/graphics/Rect;->right:I

    return-void

    :cond_66
    iput v3, p1, Landroid/graphics/Rect;->right:I

    iput p4, p1, Landroid/graphics/Rect;->left:I

    return-void

    :cond_6b
    if-eqz p2, :cond_75

    if-nez p5, :cond_72

    iput v4, p1, Landroid/graphics/Rect;->right:I

    return-void

    :cond_72
    iput v4, p1, Landroid/graphics/Rect;->left:I

    return-void

    :cond_75
    if-nez p5, :cond_7a

    iput p4, p1, Landroid/graphics/Rect;->right:I

    return-void

    :cond_7a
    iput p4, p1, Landroid/graphics/Rect;->left:I

    return-void
.end method

.method public final hashCode()I
    .registers 3

    iget v0, p0, Lib/b;->a:I

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lib/b;->b:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lib/b;->c:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    const-string v0, ", minEdgeSpacing="

    const-string v1, ", maxEdgeSpacing="

    const-string v2, "DpadLinearSpacingDecoration(itemSpacing="

    iget v3, p0, Lib/b;->a:I

    iget v4, p0, Lib/b;->b:I

    invoke-static {v2, v3, v0, v4, v1}, Landroidx/appcompat/widget/z;->f(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", perpendicularEdgeSpacing=0)"

    iget v2, p0, Lib/b;->c:I

    invoke-static {v0, v2, v1}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class ib.b.a (ib.b$a)
.class public final Lib/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(IIII)Lib/b;
    .registers 5

    and-int/lit8 v0, p3, 0x2

    if-eqz v0, :cond_5

    move p1, p0

    :cond_5
    and-int/lit8 p3, p3, 0x4

    if-eqz p3, :cond_a

    move p2, p0

    :cond_a
    new-instance p3, Lib/b;

    invoke-direct {p3, p0, p1, p2}, Lib/b;-><init>(III)V

    return-object p3
.end method
