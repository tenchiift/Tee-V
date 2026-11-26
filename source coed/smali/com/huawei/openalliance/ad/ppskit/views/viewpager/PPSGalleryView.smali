###### Class com.huawei.openalliance.ad.ppskit.views.viewpager.PPSGalleryView (com.huawei.openalliance.ad.ppskit.views.viewpager.PPSGalleryView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;
.super Landroid/view/ViewGroup;


# static fields
.field private static final R:I = -0x1

.field private static final W:I = 0x0

.field private static final aa:I = 0x1

.field private static final ab:I = 0x2

.field private static final al:I = 0x2

.field private static final aq:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/i;

.field public static final c:I = 0x0

.field public static final d:I = 0x1

.field public static final e:I = 0x2

.field private static final f:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;",
            ">;"
        }
    .end annotation
.end field

.field private static final g:Landroid/view/animation/Interpolator;

.field private static final h:Z = false

.field private static final i:I = 0x19

.field private static final j:I = 0x10

.field private static final k:I = 0x190

.field private static final l:I = 0x1

.field private static final m:I = 0x258


# instance fields
.field private A:Landroid/os/Parcelable;

.field private B:F

.field private C:F

.field private D:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/f;

.field private E:I

.field private F:Z

.field private G:Z

.field private H:F

.field private I:F

.field private J:F

.field private K:F

.field private L:I

.field private M:Z

.field private N:Z

.field private O:I

.field private P:I

.field private Q:I

.field private S:Landroid/view/VelocityTracker;

.field private T:I

.field private U:I

.field private V:I

.field a:I

.field private ac:Z

.field private ad:Z

.field private ae:Z

.field private af:I

.field private ag:I

.field private ah:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/views/viewpager/d;",
            ">;"
        }
    .end annotation
.end field

.field private ai:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/g;

.field private aj:I

.field private ak:I

.field private am:Landroid/widget/EdgeEffect;

.field private an:Landroid/widget/EdgeEffect;

.field private ao:I

.field private ap:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final ar:Ljava/lang/Runnable;

.field private as:I

.field b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

.field private n:I

.field private o:I

.field private p:I

.field private q:I

.field private r:Z

.field private s:I

.field private t:I

.field private u:Landroid/widget/Scroller;

.field private final v:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;",
            ">;"
        }
    .end annotation
.end field

.field private final w:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

.field private x:Ljava/lang/ClassLoader;

.field private final y:Landroid/graphics/Rect;

.field private z:Landroid/graphics/drawable/Drawable;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView$1;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView$1;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->f:Ljava/util/Comparator;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView$2;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView$2;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->g:Landroid/view/animation/Interpolator;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/i;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/i;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->aq:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/i;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->q:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->w:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->x:Ljava/lang/ClassLoader;

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->y:Landroid/graphics/Rect;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->A:Landroid/os/Parcelable;

    const v0, -0x800001

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->B:F

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->C:F

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->L:I

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->Q:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ac:Z

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView$3;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ar:Ljava/lang/Runnable;

    const/4 p1, 0x0

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->as:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->i()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, -0x1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->q:I

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    invoke-direct {p2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->w:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->x:Ljava/lang/ClassLoader;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->y:Landroid/graphics/Rect;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->A:Landroid/os/Parcelable;

    const p2, -0x800001

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->B:F

    const p2, 0x7f7fffff    # Float.MAX_VALUE

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->C:F

    const/4 p2, 0x1

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->L:I

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->Q:I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ac:Z

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView$3;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ar:Ljava/lang/Runnable;

    const/4 p1, 0x0

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->as:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->i()V

    return-void
.end method

.method private a(IFII)I
    .registers 6

    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result p4

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->V:I

    if-le p4, v0, :cond_16

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p4

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->T:I

    if-le p4, v0, :cond_16

    if-lez p3, :cond_13

    goto :goto_24

    :cond_13
    add-int/lit8 p1, p1, 0x1

    goto :goto_24

    :cond_16
    iget p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    if-lt p1, p3, :cond_1e

    const p3, 0x3ecccccd    # 0.4f

    goto :goto_21

    :cond_1e
    const p3, 0x3f19999a    # 0.6f

    :goto_21
    add-float/2addr p2, p3

    float-to-int p2, p2

    add-int/2addr p1, p2

    :goto_24
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_4a

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    const/4 p4, 0x1

    invoke-static {p4, p3}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    iget p2, p2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    iget p3, p3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    :cond_4a
    return p1
.end method

.method private a(IIFILcom/huawei/openalliance/ad/ppskit/views/viewpager/a;F)I
    .registers 10

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    add-int/lit8 v0, v0, -0x1

    :goto_4
    if-ltz v0, :cond_54

    const/4 v1, 0x0

    cmpl-float v2, p3, p6

    if-ltz v2, :cond_35

    if-ge v0, p1, :cond_35

    if-nez p5, :cond_10

    goto :goto_54

    :cond_10
    iget v2, p5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    if-ne v0, v2, :cond_51

    iget-boolean v2, p5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->c:Z

    if-nez v2, :cond_51

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v2, p4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    iget-object p5, p5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->a:Ljava/lang/Object;

    invoke-virtual {v2, p0, v0, p5}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a(Landroid/view/ViewGroup;ILjava/lang/Object;)V

    add-int/lit8 p4, p4, -0x1

    add-int/lit8 p2, p2, -0x1

    if-ltz p4, :cond_33

    :goto_2a
    iget-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {p5, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p5

    move-object v1, p5

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    :cond_33
    move-object p5, v1

    goto :goto_51

    :cond_35
    if-eqz p5, :cond_43

    iget v2, p5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    if-ne v0, v2, :cond_43

    iget p5, p5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    add-float/2addr p3, p5

    add-int/lit8 p4, p4, -0x1

    if-ltz p4, :cond_33

    goto :goto_2a

    :cond_43
    add-int/lit8 p5, p4, 0x1

    invoke-virtual {p0, v0, p5}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(II)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    move-result-object p5

    iget p5, p5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    add-float/2addr p3, p5

    add-int/lit8 p2, p2, 0x1

    if-ltz p4, :cond_33

    goto :goto_2a

    :cond_51
    :goto_51
    add-int/lit8 v0, v0, -0x1

    goto :goto_4

    :cond_54
    :goto_54
    return p2
.end method

.method private a(Landroid/graphics/Rect;Landroid/view/View;)Landroid/graphics/Rect;
    .registers 5

    if-nez p1, :cond_7

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    :cond_7
    if-nez p2, :cond_e

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p2, p2, p2}, Landroid/graphics/Rect;->set(IIII)V

    return-object p1

    :cond_e
    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->top:I

    invoke-virtual {p2}, Landroid/view/View;->getBottom()I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p2}, Landroid/view/View;->getLeft()I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->left:I

    invoke-virtual {p2}, Landroid/view/View;->getRight()I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->right:I

    :goto_26
    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    instance-of v0, p2, Landroid/view/ViewGroup;

    if-eqz v0, :cond_57

    if-eq p2, p0, :cond_57

    check-cast p2, Landroid/view/ViewGroup;

    iget v0, p1, Landroid/graphics/Rect;->top:I

    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result v1

    add-int/2addr v1, v0

    iput v1, p1, Landroid/graphics/Rect;->top:I

    iget v0, p1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p2}, Landroid/view/View;->getBottom()I

    move-result v1

    add-int/2addr v1, v0

    iput v1, p1, Landroid/graphics/Rect;->bottom:I

    iget v0, p1, Landroid/graphics/Rect;->left:I

    invoke-virtual {p2}, Landroid/view/View;->getLeft()I

    move-result v1

    add-int/2addr v1, v0

    iput v1, p1, Landroid/graphics/Rect;->left:I

    iget v0, p1, Landroid/graphics/Rect;->right:I

    invoke-virtual {p2}, Landroid/view/View;->getRight()I

    move-result v1

    add-int/2addr v1, v0

    iput v1, p1, Landroid/graphics/Rect;->right:I

    goto :goto_26

    :cond_57
    return-object p1
.end method

.method private a(IIII)V
    .registers 6

    if-lez p2, :cond_4b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_22

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->getCurrentItem()I

    move-result p2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->getClientViewWidth()I

    move-result p3

    mul-int p2, p2, p3

    invoke-virtual {p1, p2}, Landroid/widget/Scroller;->setFinalX(I)V

    return-void

    :cond_22
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v0

    sub-int/2addr p1, v0

    add-int/2addr p1, p3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p3

    sub-int/2addr p2, p3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p3

    sub-int/2addr p2, p3

    add-int/2addr p2, p4

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result p3

    int-to-float p3, p3

    int-to-float p2, p2

    div-float/2addr p3, p2

    int-to-float p1, p1

    mul-float p3, p3, p1

    float-to-int p1, p3

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->scrollTo(II)V

    return-void

    :cond_4b
    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b(I)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    move-result-object p2

    if-eqz p2, :cond_5c

    iget p2, p2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->e:F

    iget p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->C:F

    invoke-static {p2, p3}, Ljava/lang/Math;->min(FF)F

    move-result p2

    goto :goto_5d

    :cond_5c
    const/4 p2, 0x0

    :goto_5d
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p3

    sub-int/2addr p1, p3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p3

    sub-int/2addr p1, p3

    int-to-float p1, p1

    mul-float p2, p2, p1

    float-to-int p1, p2

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result p2

    if-eq p1, p2, :cond_7c

    const/4 p2, 0x0

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Z)V

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->scrollTo(II)V

    :cond_7c
    return-void
.end method

.method private a(IIIII)V
    .registers 13

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->getClientViewWidth()I

    move-result v0

    div-int/lit8 v1, v0, 0x2

    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    mul-float v2, v2, v3

    int-to-float v0, v0

    div-float/2addr v2, v0

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    int-to-float v1, v1

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(F)F

    move-result v2

    mul-float v2, v2, v1

    add-float/2addr v2, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-lez p1, :cond_34

    int-to-float p1, p1

    div-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v0, 0x447a0000    # 1000.0f

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    mul-int/lit8 p1, p1, 0x4

    goto :goto_4e

    :cond_34
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a(I)F

    move-result p1

    mul-float p1, p1, v0

    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->E:I

    int-to-float v1, v1

    add-float/2addr p1, v1

    div-float/2addr v0, p1

    add-float/2addr v0, v3

    const/high16 p1, 0x42c80000    # 100.0f

    mul-float v0, v0, p1

    float-to-int p1, v0

    :goto_4e
    const/16 v0, 0x258

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result v6

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->r:Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v1 .. v6}, Landroid/widget/Scroller;->startScroll(IIIII)V

    invoke-virtual {p0}, Landroid/view/View;->postInvalidateOnAnimation()V

    return-void
.end method

.method private a(IIIIIII)V
    .registers 14

    sub-int/2addr p6, p2

    sub-int/2addr p6, p4

    const/4 p4, 0x0

    const/4 v0, 0x0

    :goto_4
    if-ge v0, p1, :cond_54

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-eq v2, v3, :cond_51

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;

    iget-boolean v3, v2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->b:Z

    if-nez v3, :cond_51

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Landroid/view/View;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    move-result-object v3

    if-eqz v3, :cond_51

    int-to-float v4, p6

    iget v3, v3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->e:F

    mul-float v3, v3, v4

    float-to-int v3, v3

    add-int/2addr v3, p2

    iget-boolean v5, v2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->e:Z

    if-eqz v5, :cond_44

    iput-boolean p4, v2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->e:Z

    iget v2, v2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->d:F

    mul-float v4, v4, v2

    float-to-int v2, v4

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v2, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    sub-int v5, p7, p3

    sub-int/2addr v5, p5

    invoke-static {v5, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    invoke-virtual {v1, v2, v4}, Landroid/view/View;->measure(II)V

    :cond_44
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    add-int/2addr v2, v3

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    add-int/2addr v4, p3

    invoke-virtual {v1, v3, p3, v2, v4}, Landroid/view/View;->layout(IIII)V

    :cond_51
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_54
    return-void
.end method

.method private a(IZIZ)V
    .registers 10

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b(I)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1e

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->getClientViewWidth()I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->B:F

    iget v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->e:F

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->C:F

    invoke-static {v0, v4}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float v0, v0, v2

    float-to-int v0, v0

    goto :goto_1f

    :cond_1e
    const/4 v0, 0x0

    :goto_1f
    if-eqz p2, :cond_2a

    invoke-virtual {p0, v0, v1, p3}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(III)V

    if-eqz p4, :cond_29

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->h(I)V

    :cond_29
    return-void

    :cond_2a
    if-eqz p4, :cond_2f

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->h(I)V

    :cond_2f
    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Z)V

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->scrollTo(II)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->f(I)Z

    return-void
.end method

.method private a(Landroid/view/MotionEvent;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->d(Landroid/view/MotionEvent;)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->Q:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->H:F

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;IIF)V
    .registers 13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget v1, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->e:F

    iget v2, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    add-int/lit8 v3, v2, -0x1

    if-nez v2, :cond_10

    move v4, v1

    goto :goto_13

    :cond_10
    const v4, -0x800001

    :goto_13
    iput v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->B:F

    add-int/lit8 p3, p3, -0x1

    const/high16 v4, 0x3f800000    # 1.0f

    if-ne v2, p3, :cond_20

    iget v2, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    add-float/2addr v2, v1

    sub-float/2addr v2, v4

    goto :goto_23

    :cond_20
    const v2, 0x7f7fffff    # Float.MAX_VALUE

    :goto_23
    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->C:F

    add-int/lit8 v2, p2, -0x1

    :goto_27
    if-ltz v2, :cond_50

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    :goto_31
    iget v6, v5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    if-le v3, v6, :cond_41

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    add-int/lit8 v7, v3, -0x1

    invoke-virtual {v6, v3}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a(I)F

    move-result v3

    add-float/2addr v3, p4

    sub-float/2addr v1, v3

    move v3, v7

    goto :goto_31

    :cond_41
    iget v7, v5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    add-float/2addr v7, p4

    sub-float/2addr v1, v7

    iput v1, v5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->e:F

    if-nez v6, :cond_4b

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->B:F

    :cond_4b
    add-int/lit8 v2, v2, -0x1

    add-int/lit8 v3, v3, -0x1

    goto :goto_27

    :cond_50
    iget v1, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->e:F

    iget v2, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    add-float/2addr v1, v2

    add-float/2addr v1, p4

    iget p1, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p2, p2, 0x1

    :goto_5c
    if-ge p2, v0, :cond_89

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    :goto_66
    iget v3, v2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    if-ge p1, v3, :cond_76

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    add-int/lit8 v5, p1, 0x1

    invoke-virtual {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a(I)F

    move-result p1

    add-float/2addr p1, p4

    add-float/2addr v1, p1

    move p1, v5

    goto :goto_66

    :cond_76
    if-ne v3, p3, :cond_7e

    iget v3, v2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    add-float/2addr v3, v1

    sub-float/2addr v3, v4

    iput v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->C:F

    :cond_7e
    iput v1, v2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->e:F

    iget v2, v2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    add-float/2addr v2, p4

    add-float/2addr v1, v2

    add-int/lit8 p2, p2, 0x1

    add-int/lit8 p1, p1, 0x1

    goto :goto_5c

    :cond_89
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;ILcom/huawei/openalliance/ad/ppskit/views/viewpager/a;)V
    .registers 10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a()I

    move-result v0

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->getClientViewWidth()I

    move-result v1

    if-lez v1, :cond_12

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->E:I

    int-to-float v2, v2

    int-to-float v1, v1

    div-float/2addr v2, v1

    goto :goto_13

    :cond_12
    const/4 v2, 0x0

    :goto_13
    if-eqz p3, :cond_9e

    iget v1, p3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    iget v3, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    if-ge v1, v3, :cond_61

    iget v3, p3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->e:F

    iget p3, p3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    add-float/2addr v3, p3

    add-float/2addr v3, v2

    add-int/lit8 v1, v1, 0x1

    const/4 p3, 0x0

    :goto_24
    iget v4, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    if-gt v1, v4, :cond_9e

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge p3, v4, :cond_9e

    :goto_30
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v4, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    iget v5, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    if-le v1, v5, :cond_49

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-ge p3, v5, :cond_49

    add-int/lit8 p3, p3, 0x1

    goto :goto_30

    :cond_49
    :goto_49
    iget v5, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    if-ge v1, v5, :cond_58

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    invoke-virtual {v5, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a(I)F

    move-result v5

    add-float/2addr v5, v2

    add-float/2addr v3, v5

    add-int/lit8 v1, v1, 0x1

    goto :goto_49

    :cond_58
    iput v3, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->e:F

    iget v4, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    add-float/2addr v4, v2

    add-float/2addr v3, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_24

    :cond_61
    if-le v1, v3, :cond_9e

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    iget p3, p3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->e:F

    add-int/lit8 v1, v1, -0x1

    :goto_6f
    iget v4, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    if-lt v1, v4, :cond_9e

    if-ltz v3, :cond_9e

    :goto_75
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    iget v5, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    if-ge v1, v5, :cond_86

    if-lez v3, :cond_86

    add-int/lit8 v3, v3, -0x1

    goto :goto_75

    :cond_86
    :goto_86
    iget v5, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    if-le v1, v5, :cond_95

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    invoke-virtual {v5, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a(I)F

    move-result v5

    add-float/2addr v5, v2

    sub-float/2addr p3, v5

    add-int/lit8 v1, v1, -0x1

    goto :goto_86

    :cond_95
    iget v5, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    add-float/2addr v5, v2

    sub-float/2addr p3, v5

    iput p3, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->e:F

    add-int/lit8 v1, v1, -0x1

    goto :goto_6f

    :cond_9e
    invoke-direct {p0, p1, p2, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;IIF)V

    return-void
.end method

.method private a(Z)V
    .registers 9

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->as:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    if-eqz v0, :cond_3c

    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->setScrollingCacheEnabledStatus(Z)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->isFinished()Z

    move-result v1

    if-nez v1, :cond_3c

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->abortAnimation()V

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    invoke-virtual {v5}, Landroid/widget/Scroller;->getCurrX()I

    move-result v5

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    invoke-virtual {v6}, Landroid/widget/Scroller;->getCurrY()I

    move-result v6

    if-ne v1, v5, :cond_34

    if-eq v4, v6, :cond_3c

    :cond_34
    invoke-virtual {p0, v5, v6}, Landroid/view/View;->scrollTo(II)V

    if-eq v5, v1, :cond_3c

    invoke-direct {p0, v5}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->f(I)Z

    :cond_3c
    iput-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->G:Z

    const/4 v1, 0x0

    :goto_3f
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v1, v4, :cond_59

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    iget-boolean v5, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->c:Z

    if-eqz v5, :cond_56

    iput-boolean v3, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->c:Z

    const/4 v0, 0x1

    :cond_56
    add-int/lit8 v1, v1, 0x1

    goto :goto_3f

    :cond_59
    if-eqz v0, :cond_68

    if-eqz p1, :cond_63

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ar:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    return-void

    :cond_63
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ar:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_68
    return-void
.end method

.method private a(FF)Z
    .registers 6

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->O:I

    int-to-float v0, v0

    const/4 v1, 0x0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_c

    cmpl-float v0, p2, v1

    if-gtz v0, :cond_1c

    :cond_c
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->O:I

    sub-int/2addr v0, v2

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_1e

    cmpg-float p1, p2, v1

    if-gez p1, :cond_1e

    :cond_1c
    const/4 p1, 0x1

    return p1

    :cond_1e
    const/4 p1, 0x0

    return p1
.end method

.method private a(Landroid/view/MotionEvent;Z)Z
    .registers 9

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->M:Z

    if-eqz v0, :cond_55

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->S:Landroid/view/VelocityTracker;

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->U:I

    int-to-float v0, v0

    const/16 v1, 0x3e8

    invoke-virtual {p2, v1, v0}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->Q:I

    invoke-virtual {p2, v0}, Landroid/view/VelocityTracker;->getXVelocity(I)F

    move-result p2

    float-to-int p2, p2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->G:Z

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->getClientViewWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->n()Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    move-result-object v3

    if-nez v3, :cond_2b

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->m()Z

    move-result p1

    return p1

    :cond_2b
    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->E:I

    int-to-float v4, v4

    int-to-float v1, v1

    div-float/2addr v4, v1

    iget v5, v3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    int-to-float v2, v2

    div-float/2addr v2, v1

    iget v1, v3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->e:F

    sub-float/2addr v2, v1

    iget v1, v3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    add-float/2addr v1, v4

    div-float/2addr v2, v1

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->Q:I

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->J:F

    sub-float/2addr p1, v1

    float-to-int p1, p1

    invoke-direct {p0, v5, v2, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(IFII)I

    move-result p1

    invoke-virtual {p0, p1, v0, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(IZZI)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->m()Z

    move-result p1

    return p1

    :cond_55
    return p2
.end method

.method private b(IFI)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ah:Ljava/util/List;

    if-eqz v0, :cond_1b

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_9
    if-ge v1, v0, :cond_1b

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ah:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/d;

    if-eqz v2, :cond_18

    invoke-interface {v2, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/d;->a(IFI)V

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_1b
    return-void
.end method

.method private b(Landroid/view/MotionEvent;)V
    .registers 4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->H:F

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->Q:I

    return-void
.end method

.method private b(Z)V
    .registers 8

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_19

    if-eqz p1, :cond_d

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->aj:I

    goto :goto_e

    :cond_d
    const/4 v3, 0x0

    :goto_e
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v3, v5}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_19
    return-void
.end method

.method private b(F)Z
    .registers 11

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->H:F

    sub-float/2addr v0, p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->H:F

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result p1

    int-to-float p1, p1

    add-float/2addr p1, v0

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->getClientViewWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->B:F

    mul-float v1, v1, v0

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->C:F

    mul-float v2, v2, v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    const/4 v6, 0x1

    invoke-static {v6, v5}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    iget v7, v3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    if-eqz v7, :cond_34

    iget v1, v3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->e:F

    mul-float v1, v1, v0

    const/4 v3, 0x0

    goto :goto_35

    :cond_34
    const/4 v3, 0x1

    :goto_35
    iget v7, v5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    iget-object v8, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a()I

    move-result v8

    sub-int/2addr v8, v6

    if-eq v7, v8, :cond_46

    iget v2, v5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->e:F

    mul-float v2, v2, v0

    const/4 v5, 0x0

    goto :goto_47

    :cond_46
    const/4 v5, 0x1

    :goto_47
    cmpg-float v7, p1, v1

    if-gez v7, :cond_5c

    if-eqz v3, :cond_5a

    sub-float p1, v1, p1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->am:Landroid/widget/EdgeEffect;

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    div-float/2addr p1, v0

    invoke-virtual {v2, p1}, Landroid/widget/EdgeEffect;->onPull(F)V

    const/4 v4, 0x1

    :cond_5a
    move p1, v1

    goto :goto_6f

    :cond_5c
    cmpl-float v1, p1, v2

    if-lez v1, :cond_6f

    if-eqz v5, :cond_6e

    sub-float/2addr p1, v2

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->an:Landroid/widget/EdgeEffect;

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    div-float/2addr p1, v0

    invoke-virtual {v1, p1}, Landroid/widget/EdgeEffect;->onPull(F)V

    const/4 v4, 0x1

    :cond_6e
    move p1, v2

    :cond_6f
    :goto_6f
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->H:F

    float-to-int v1, p1

    int-to-float v2, v1

    sub-float/2addr p1, v2

    add-float/2addr p1, v0

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->H:F

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result p1

    invoke-virtual {p0, v1, p1}, Landroid/view/View;->scrollTo(II)V

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->f(I)Z

    return v4
.end method

.method private b(Landroid/view/MotionEvent;Z)Z
    .registers 8

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->M:Z

    if-nez v0, :cond_5f

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->Q:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_12

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->m()Z

    move-result p1

    return p1

    :cond_12
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->H:F

    sub-float v2, v1, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->I:F

    sub-float v3, v0, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->P:I

    int-to-float v4, v4

    cmpl-float v4, v2, v4

    if-lez v4, :cond_5f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_5f

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->M:Z

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->d(Z)V

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->J:F

    sub-float/2addr v1, v3

    const/4 v4, 0x0

    cmpl-float v1, v1, v4

    if-lez v1, :cond_48

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->P:I

    int-to-float v1, v1

    add-float/2addr v3, v1

    goto :goto_4c

    :cond_48
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->P:I

    int-to-float v1, v1

    sub-float/2addr v3, v1

    :goto_4c
    iput v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->H:F

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->I:F

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->setScrollState(I)V

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->setScrollingCacheEnabledStatus(Z)V

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_5f

    invoke-interface {v0, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_5f
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->M:Z

    if-eqz v0, :cond_73

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->Q:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b(F)Z

    move-result p1

    or-int/2addr p1, p2

    return p1

    :cond_73
    return p2
.end method

.method private c(Landroid/view/MotionEvent;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->G:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->c()V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->J:F

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->H:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->K:F

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->I:F

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->Q:I

    return-void
.end method

.method private c(Z)Z
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->M:Z

    if-eqz v0, :cond_f

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(IZIZ)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->m()Z

    move-result p1

    :cond_f
    return p1
.end method

.method private d(I)V
    .registers 7

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_1c

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;

    iget-boolean v4, v3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->b:Z

    if-nez v4, :cond_19

    const/4 v4, 0x0

    iput v4, v3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->d:F

    :cond_19
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_1c
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(IZZ)V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method private d(Landroid/view/MotionEvent;)V
    .registers 5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->Q:I

    if-ne v1, v2, :cond_24

    if-nez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->H:F

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->Q:I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->S:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_24

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->clear()V

    :cond_24
    return-void
.end method

.method private d(Z)V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-interface {v0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_9
    return-void
.end method

.method private e(I)V
    .registers 9

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->F:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->c()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->F:Z

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v1, :cond_42

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    const/16 v5, 0x8

    if-eq v4, v5, :cond_3f

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;

    const/high16 v5, 0x40000000    # 2.0f

    if-nez v4, :cond_30

    invoke-static {v0, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    :goto_2a
    iget v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->o:I

    invoke-virtual {v3, v4, v5}, Landroid/view/View;->measure(II)V

    goto :goto_3f

    :cond_30
    iget-boolean v6, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->b:Z

    if-nez v6, :cond_3f

    int-to-float v6, p1

    iget v4, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->d:F

    mul-float v6, v6, v4

    float-to-int v4, v6

    invoke-static {v4, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    goto :goto_2a

    :cond_3f
    :goto_3f
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_42
    return-void
.end method

.method private f()V
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setWillNotDraw(Z)V

    const/high16 v0, 0x40000

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(Z)V

    return-void
.end method

.method private f(I)Z
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-string v1, "onPageScrolled did not call superclass implementation"

    const/4 v2, 0x0

    if-nez v0, :cond_21

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ac:Z

    if-eqz p1, :cond_10

    return v2

    :cond_10
    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ad:Z

    const/4 p1, 0x0

    invoke-virtual {p0, v2, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(IFI)V

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ad:Z

    if-eqz p1, :cond_1b

    return v2

    :cond_1b
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_21
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->n()Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    move-result-object v0

    if-nez v0, :cond_28

    return v2

    :cond_28
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->getClientViewWidth()I

    move-result v3

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->E:I

    add-int v5, v3, v4

    int-to-float v4, v4

    int-to-float v3, v3

    div-float/2addr v4, v3

    iget v6, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    int-to-float p1, p1

    div-float/2addr p1, v3

    iget v3, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->e:F

    sub-float/2addr p1, v3

    iget v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    add-float/2addr v0, v4

    div-float/2addr p1, v0

    int-to-float v0, v5

    mul-float v0, v0, p1

    float-to-int v0, v0

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ad:Z

    invoke-virtual {p0, v6, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(IFI)V

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ad:Z

    if-eqz p1, :cond_4d

    const/4 p1, 0x1

    return p1

    :cond_4d
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private g()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/c;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/c;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    return-void
.end method

.method private g(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ah:Ljava/util/List;

    if-eqz v0, :cond_1b

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_9
    if-ge v1, v0, :cond_1b

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ah:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/d;

    if-eqz v2, :cond_18

    invoke-interface {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/d;->b(I)V

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_1b
    return-void
.end method

.method private getClientViewWidth()I
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method private h()V
    .registers 5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/widget/Scroller;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->g:Landroid/view/animation/Interpolator;

    invoke-direct {v1, v0, v2}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledPagingTouchSlop()I

    move-result v3

    iput v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->P:I

    const/high16 v3, 0x43c80000    # 400.0f

    mul-float v3, v3, v2

    float-to-int v3, v3

    iput v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->T:I

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->U:I

    new-instance v1, Landroid/widget/EdgeEffect;

    invoke-direct {v1, v0}, Landroid/widget/EdgeEffect;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->am:Landroid/widget/EdgeEffect;

    new-instance v1, Landroid/widget/EdgeEffect;

    invoke-direct {v1, v0}, Landroid/widget/EdgeEffect;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->an:Landroid/widget/EdgeEffect;

    const/high16 v0, 0x41c80000    # 25.0f

    mul-float v0, v0, v2

    float-to-int v0, v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->V:I

    const/high16 v0, 0x40000000    # 2.0f

    mul-float v0, v0, v2

    float-to-int v0, v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ak:I

    const/high16 v0, 0x41800000    # 16.0f

    mul-float v2, v2, v0

    float-to-int v0, v2

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->af:I

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/b;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/b;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    invoke-virtual {p0}, Landroid/view/View;->getImportantForAccessibility()I

    move-result v0

    if-nez v0, :cond_63

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setImportantForAccessibility(I)V

    :cond_63
    return-void
.end method

.method private h(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ah:Ljava/util/List;

    if-eqz v0, :cond_1b

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_9
    if-ge v1, v0, :cond_1b

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ah:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/d;

    if-eqz v2, :cond_18

    invoke-interface {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/d;->a(I)V

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_1b
    return-void
.end method

.method private i()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->f()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->h()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->g()V

    return-void
.end method

.method private j()V
    .registers 3

    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1d

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;

    iget-boolean v1, v1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->b:Z

    if-nez v1, :cond_1a

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->removeViewAt(I)V

    add-int/lit8 v0, v0, -0x1

    :cond_1a
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1d
    return-void
.end method

.method private k()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->b(Landroid/view/ViewGroup;)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_b
    if-ge v2, v0, :cond_35

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;

    iput v2, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->g:I

    iget-boolean v5, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->b:Z

    if-nez v5, :cond_32

    iget v5, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->d:F

    const/4 v6, 0x0

    cmpl-float v5, v5, v6

    if-nez v5, :cond_32

    invoke-virtual {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Landroid/view/View;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    move-result-object v3

    if-eqz v3, :cond_32

    iget v5, v3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    iput v5, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->d:F

    iget v3, v3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    iput v3, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->f:I

    :cond_32
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_35
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->l()V

    invoke-virtual {p0}, Landroid/view/View;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_73

    invoke-virtual {p0}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_49

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b(Landroid/view/View;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    move-result-object v0

    goto :goto_4a

    :cond_49
    const/4 v0, 0x0

    :goto_4a
    if-eqz v0, :cond_52

    iget v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    if-eq v0, v2, :cond_73

    :cond_52
    :goto_52
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_73

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Landroid/view/View;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    move-result-object v2

    if-eqz v2, :cond_70

    iget v2, v2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    if-ne v2, v3, :cond_70

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroid/view/View;->requestFocus(I)Z

    move-result v0

    if-eqz v0, :cond_70

    goto :goto_73

    :cond_70
    add-int/lit8 v1, v1, 0x1

    goto :goto_52

    :cond_73
    :goto_73
    return-void
.end method

.method private l()V
    .registers 5

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ao:I

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ap:Ljava/util/ArrayList;

    if-nez v0, :cond_10

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ap:Ljava/util/ArrayList;

    goto :goto_13

    :cond_10
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :goto_13
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_18
    if-ge v1, v0, :cond_26

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ap:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    :cond_26
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ap:Ljava/util/ArrayList;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->aq:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/i;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_2d
    return-void
.end method

.method private m()Z
    .registers 2

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->Q:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->o()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->am:Landroid/widget/EdgeEffect;

    invoke-virtual {v0}, Landroid/widget/EdgeEffect;->onRelease()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->an:Landroid/widget/EdgeEffect;

    invoke-virtual {v0}, Landroid/widget/EdgeEffect;->onRelease()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->am:Landroid/widget/EdgeEffect;

    invoke-virtual {v0}, Landroid/widget/EdgeEffect;->isFinished()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->an:Landroid/widget/EdgeEffect;

    invoke-virtual {v0}, Landroid/widget/EdgeEffect;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_23

    :cond_21
    const/4 v0, 0x0

    return v0

    :cond_23
    :goto_23
    const/4 v0, 0x1

    return v0
.end method

.method private n()Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;
    .registers 13

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->getClientViewWidth()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_f

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v2

    int-to-float v2, v2

    int-to-float v3, v0

    div-float/2addr v2, v3

    goto :goto_10

    :cond_f
    const/4 v2, 0x0

    :goto_10
    if-lez v0, :cond_18

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->E:I

    int-to-float v3, v3

    int-to-float v0, v0

    div-float/2addr v3, v0

    goto :goto_19

    :cond_18
    const/4 v3, 0x0

    :goto_19
    const/4 v0, 0x0

    const/4 v4, -0x1

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v7, v6

    const/4 v4, 0x0

    const/4 v6, -0x1

    const/4 v8, 0x0

    const/4 v9, 0x1

    :goto_22
    iget-object v10, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-ge v8, v10, :cond_73

    iget-object v10, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v10, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    if-nez v9, :cond_4b

    iget v11, v10, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    add-int/2addr v6, v5

    if-eq v11, v6, :cond_4b

    iget-object v10, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->w:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    add-float/2addr v1, v4

    add-float/2addr v1, v3

    iput v1, v10, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->e:F

    iput v6, v10, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    invoke-virtual {v1, v6}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a(I)F

    move-result v1

    iput v1, v10, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    add-int/lit8 v8, v8, -0x1

    :cond_4b
    move-object v6, v10

    iget v1, v6, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->e:F

    iget v4, v6, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    add-float/2addr v4, v1

    add-float/2addr v4, v3

    if-nez v9, :cond_58

    cmpl-float v9, v2, v1

    if-ltz v9, :cond_73

    :cond_58
    cmpg-float v4, v2, v4

    if-ltz v4, :cond_72

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    sub-int/2addr v4, v5

    if-ne v8, v4, :cond_66

    goto :goto_72

    :cond_66
    iget v4, v6, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    iget v7, v6, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    add-int/lit8 v8, v8, 0x1

    move-object v9, v6

    move v6, v4

    move v4, v7

    move-object v7, v9

    const/4 v9, 0x0

    goto :goto_22

    :cond_72
    :goto_72
    return-object v6

    :cond_73
    return-object v7
.end method

.method private o()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->M:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ae:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->S:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->S:Landroid/view/VelocityTracker;

    :cond_f
    return-void
.end method

.method private setScrollingCacheEnabledStatus(Z)V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->N:Z

    if-eq v0, p1, :cond_6

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->N:Z

    :cond_6
    return-void
.end method


# virtual methods
.method public a(F)F
    .registers 4

    const/high16 v0, 0x3f000000    # 0.5f

    sub-float/2addr p1, v0

    const v0, 0x3ef1463b

    mul-float p1, p1, v0

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method

.method public a(II)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;-><init>()V

    iput p1, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    invoke-virtual {v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a(Landroid/view/ViewGroup;I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->a:Ljava/lang/Object;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a(I)F

    move-result p1

    iput p1, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    if-ltz p2, :cond_28

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lt p2, p1, :cond_22

    goto :goto_28

    :cond_22
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {p1, p2, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    return-object v0

    :cond_28
    :goto_28
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public a(Landroid/view/View;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;
    .registers 6

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    iget-object v3, v1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->a:Ljava/lang/Object;

    invoke-virtual {v2, p1, v3}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a(Landroid/view/View;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c

    return-object v1

    :cond_1c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1f
    const/4 p1, 0x0

    return-object p1
.end method

.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ah:Ljava/util/List;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Ljava/util/List;->clear()V

    :cond_7
    return-void
.end method

.method public a(I)V
    .registers 16

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    const/4 v1, 0x0

    if-eq v0, p1, :cond_c

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b(I)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    move-result-object v0

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    goto :goto_d

    :cond_c
    move-object v0, v1

    :goto_d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    if-nez p1, :cond_15

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->l()V

    return-void

    :cond_15
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->G:Z

    if-eqz p1, :cond_1d

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->l()V

    return-void

    :cond_1d
    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    if-nez p1, :cond_24

    return-void

    :cond_24
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a(Landroid/view/ViewGroup;)V

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->L:I

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    sub-int/2addr v2, p1

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v5

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a()I

    move-result v2

    add-int/lit8 v4, v2, -0x1

    iget v6, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    add-int/2addr v6, p1

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result p1

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->p:I

    if-ne v2, v4, :cond_131

    const/4 v6, 0x0

    :goto_47
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v6, v3, :cond_63

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    iget v4, v3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    iget v7, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    if-lt v4, v7, :cond_60

    if-ne v4, v7, :cond_63

    goto :goto_64

    :cond_60
    add-int/lit8 v6, v6, 0x1

    goto :goto_47

    :cond_63
    move-object v3, v1

    :goto_64
    if-nez v3, :cond_6e

    if-lez v2, :cond_6e

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    invoke-virtual {p0, v3, v6}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(II)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    move-result-object v3

    :cond_6e
    if-eqz v3, :cond_12c

    add-int/lit8 v8, v6, -0x1

    if-ltz v8, :cond_7e

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    move-object v9, v4

    goto :goto_7f

    :cond_7e
    move-object v9, v1

    :goto_7f
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->getClientViewWidth()I

    move-result v11

    const/4 v12, 0x0

    const/high16 v13, 0x40000000    # 2.0f

    if-gtz v11, :cond_8a

    const/4 v10, 0x0

    goto :goto_97

    :cond_8a
    iget v4, v3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    sub-float v4, v13, v4

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v7

    int-to-float v7, v7

    int-to-float v10, v11

    div-float/2addr v7, v10

    add-float/2addr v7, v4

    move v10, v7

    :goto_97
    const/4 v7, 0x0

    move-object v4, p0

    invoke-direct/range {v4 .. v10}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(IIFILcom/huawei/openalliance/ad/ppskit/views/viewpager/a;F)I

    move-result v5

    iget v6, v3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    add-int/lit8 v7, v5, 0x1

    cmpg-float v8, v6, v13

    if-gez v8, :cond_11f

    iget-object v8, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v7, v8, :cond_b6

    iget-object v8, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    goto :goto_b7

    :cond_b6
    move-object v8, v1

    :goto_b7
    if-gtz v11, :cond_ba

    goto :goto_c3

    :cond_ba
    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v9

    int-to-float v9, v9

    int-to-float v10, v11

    div-float/2addr v9, v10

    add-float v12, v9, v13

    :goto_c3
    iget v9, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    :cond_c5
    :goto_c5
    add-int/lit8 v9, v9, 0x1

    if-ge v9, v2, :cond_11f

    cmpl-float v10, v6, v12

    if-ltz v10, :cond_f9

    if-le v9, p1, :cond_f9

    if-nez v8, :cond_d2

    goto :goto_11f

    :cond_d2
    iget v10, v8, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    if-ne v9, v10, :cond_c5

    iget-boolean v10, v8, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->c:Z

    if-nez v10, :cond_c5

    iget-object v10, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v10, v7}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iget-object v10, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    iget-object v8, v8, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->a:Ljava/lang/Object;

    invoke-virtual {v10, p0, v9, v8}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a(Landroid/view/ViewGroup;ILjava/lang/Object;)V

    iget-object v8, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v7, v8, :cond_f7

    :goto_ee
    iget-object v8, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    goto :goto_c5

    :cond_f7
    move-object v8, v1

    goto :goto_c5

    :cond_f9
    if-eqz v8, :cond_10d

    iget v10, v8, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    if-ne v9, v10, :cond_10d

    iget v8, v8, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    add-float/2addr v6, v8

    add-int/lit8 v7, v7, 0x1

    iget-object v8, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v7, v8, :cond_f7

    goto :goto_ee

    :cond_10d
    invoke-virtual {p0, v9, v7}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(II)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    iget v8, v8, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    add-float/2addr v6, v8

    iget-object v8, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v7, v8, :cond_f7

    goto :goto_ee

    :cond_11f
    :goto_11f
    invoke-direct {p0, v3, v5, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;ILcom/huawei/openalliance/ad/ppskit/views/viewpager/a;)V

    iget-object p1, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    iget v0, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    iget-object v1, v3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->a:Ljava/lang/Object;

    invoke-virtual {p1, p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->b(Landroid/view/ViewGroup;ILjava/lang/Object;)V

    goto :goto_12d

    :cond_12c
    move-object v4, p0

    :goto_12d
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->k()V

    return-void

    :cond_131
    move-object v4, p0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "populate exception"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(IFI)V
    .registers 16

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ag:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lez v0, :cond_6c

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v5

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    const/4 v7, 0x0

    :goto_1b
    if-ge v7, v6, :cond_6c

    invoke-virtual {p0, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    check-cast v9, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;

    iget-boolean v10, v9, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->b:Z

    if-nez v10, :cond_2c

    goto :goto_69

    :cond_2c
    iget v9, v9, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->c:I

    and-int/lit8 v9, v9, 0x7

    if-eq v9, v2, :cond_50

    const/4 v10, 0x3

    if-eq v9, v10, :cond_4a

    const/4 v10, 0x5

    if-eq v9, v10, :cond_3a

    move v9, v3

    goto :goto_5d

    :cond_3a
    sub-int v9, v5, v4

    invoke-virtual {v8}, Landroid/view/View;->getMeasuredWidth()I

    move-result v10

    sub-int/2addr v9, v10

    invoke-virtual {v8}, Landroid/view/View;->getMeasuredWidth()I

    move-result v10

    add-int/2addr v4, v10

    :goto_46
    move v11, v9

    move v9, v3

    move v3, v11

    goto :goto_5d

    :cond_4a
    invoke-virtual {v8}, Landroid/view/View;->getWidth()I

    move-result v9

    add-int/2addr v9, v3

    goto :goto_5d

    :cond_50
    invoke-virtual {v8}, Landroid/view/View;->getMeasuredWidth()I

    move-result v9

    sub-int v9, v5, v9

    div-int/lit8 v9, v9, 0x2

    invoke-static {v9, v3}, Ljava/lang/Math;->max(II)I

    move-result v9

    goto :goto_46

    :goto_5d
    add-int/2addr v3, v0

    invoke-virtual {v8}, Landroid/view/View;->getLeft()I

    move-result v10

    sub-int/2addr v3, v10

    if-eqz v3, :cond_68

    invoke-virtual {v8, v3}, Landroid/view/View;->offsetLeftAndRight(I)V

    :cond_68
    move v3, v9

    :goto_69
    add-int/lit8 v7, v7, 0x1

    goto :goto_1b

    :cond_6c
    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b(IFI)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ai:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/g;

    if-eqz p1, :cond_a0

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p2

    :goto_7b
    if-ge v1, p2, :cond_a0

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;

    iget-boolean v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->b:Z

    if-eqz v0, :cond_8c

    goto :goto_9d

    :cond_8c
    invoke-virtual {p3}, Landroid/view/View;->getLeft()I

    move-result v0

    sub-int/2addr v0, p1

    int-to-float v0, v0

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->getClientViewWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v0, v3

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ai:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/g;

    invoke-interface {v3, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/g;->a(Landroid/view/View;F)V

    :goto_9d
    add-int/lit8 v1, v1, 0x1

    goto :goto_7b

    :cond_a0
    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ad:Z

    return-void
.end method

.method public a(III)V
    .registers 12

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_b

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->setScrollingCacheEnabledStatus(Z)V

    return-void

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    if-eqz v0, :cond_30

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_30

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->r:Z

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrX()I

    move-result v0

    goto :goto_26

    :cond_20
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getStartX()I

    move-result v0

    :goto_26
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    invoke-virtual {v2}, Landroid/widget/Scroller;->abortAnimation()V

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->setScrollingCacheEnabledStatus(Z)V

    :goto_2e
    move v4, v0

    goto :goto_35

    :cond_30
    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v0

    goto :goto_2e

    :goto_35
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v5

    sub-int v6, p1, v4

    sub-int v7, p2, v5

    if-nez v6, :cond_4b

    if-nez v7, :cond_4b

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Z)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->c()V

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->setScrollState(I)V

    return-void

    :cond_4b
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->setScrollingCacheEnabledStatus(Z)V

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->setScrollState(I)V

    move-object v2, p0

    move v3, p3

    invoke-direct/range {v2 .. v7}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(IIIII)V

    return-void
.end method

.method public a(IZ)V
    .registers 4

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->G:Z

    invoke-virtual {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(IZZ)V

    return-void
.end method

.method public a(IZZ)V
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(IZZI)V

    return-void
.end method

.method public a(IZZI)V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    const/4 v1, 0x0

    if-eqz v0, :cond_6e

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a()I

    move-result v0

    if-gtz v0, :cond_c

    goto :goto_6e

    :cond_c
    if-nez p3, :cond_1e

    iget p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    if-ne p3, p1, :cond_1e

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    if-eqz p3, :cond_1e

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->setScrollingCacheEnabledStatus(Z)V

    return-void

    :cond_1e
    const/4 p3, 0x1

    if-gez p1, :cond_23

    const/4 p1, 0x0

    goto :goto_32

    :cond_23
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a()I

    move-result v0

    if-lt p1, v0, :cond_32

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a()I

    move-result p1

    sub-int/2addr p1, p3

    :cond_32
    :goto_32
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->L:I

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    add-int v3, v2, v0

    if-gt p1, v3, :cond_3d

    sub-int/2addr v2, v0

    if-ge p1, v2, :cond_53

    :cond_3d
    const/4 v0, 0x0

    :goto_3e
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_53

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    iput-boolean p3, v2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->c:Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_3e

    :cond_53
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    if-eq v0, p1, :cond_58

    const/4 v1, 0x1

    :cond_58
    iget-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ac:Z

    if-eqz p3, :cond_67

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    if-eqz v1, :cond_63

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->h(I)V

    :cond_63
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void

    :cond_67
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(I)V

    invoke-direct {p0, p1, p2, p4, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(IZIZ)V

    return-void

    :cond_6e
    :goto_6e
    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->setScrollingCacheEnabledStatus(Z)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/d;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ah:Ljava/util/List;

    if-nez v0, :cond_b

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ah:Ljava/util/List;

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ah:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Landroid/view/KeyEvent;)Z
    .registers 5

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_4f

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x15

    const/4 v2, 0x2

    if-eq v0, v1, :cond_41

    const/16 v1, 0x16

    if-eq v0, v1, :cond_2f

    const/16 v1, 0x3d

    if-eq v0, v1, :cond_18

    goto :goto_4f

    :cond_18
    invoke-virtual {p1}, Landroid/view/KeyEvent;->hasNoModifiers()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->c(I)Z

    move-result p1

    return p1

    :cond_23
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/KeyEvent;->hasModifiers(I)Z

    move-result p1

    if-eqz p1, :cond_4f

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->c(I)Z

    move-result p1

    return p1

    :cond_2f
    invoke-virtual {p1, v2}, Landroid/view/KeyEvent;->hasModifiers(I)Z

    move-result p1

    if-eqz p1, :cond_3a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->d()Z

    move-result p1

    return p1

    :cond_3a
    const/16 p1, 0x42

    :goto_3c
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->c(I)Z

    move-result p1

    return p1

    :cond_41
    invoke-virtual {p1, v2}, Landroid/view/KeyEvent;->hasModifiers(I)Z

    move-result p1

    if-eqz p1, :cond_4c

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->e()Z

    move-result p1

    return p1

    :cond_4c
    const/16 p1, 0x11

    goto :goto_3c

    :cond_4f
    :goto_4f
    const/4 p1, 0x0

    return p1
.end method

.method public a(Landroid/view/View;ZIII)Z
    .registers 18

    instance-of v0, p1, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_5b

    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/View;->getScrollX()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getScrollY()I

    move-result v4

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    sub-int/2addr v5, v2

    :goto_16
    if-ltz v5, :cond_5b

    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    add-int v6, p4, v3

    invoke-virtual {v7}, Landroid/view/View;->getLeft()I

    move-result v8

    if-lt v6, v8, :cond_2c

    invoke-virtual {v7}, Landroid/view/View;->getRight()I

    move-result v8

    if-ge v6, v8, :cond_2c

    const/4 v8, 0x1

    goto :goto_2d

    :cond_2c
    const/4 v8, 0x0

    :goto_2d
    add-int v9, p5, v4

    invoke-virtual {v7}, Landroid/view/View;->getTop()I

    move-result v10

    if-lt v9, v10, :cond_3d

    invoke-virtual {v7}, Landroid/view/View;->getBottom()I

    move-result v10

    if-ge v9, v10, :cond_3d

    const/4 v10, 0x1

    goto :goto_3e

    :cond_3d
    const/4 v10, 0x0

    :goto_3e
    if-eqz v8, :cond_58

    if-eqz v10, :cond_58

    invoke-virtual {v7}, Landroid/view/View;->getLeft()I

    move-result v8

    sub-int v10, v6, v8

    invoke-virtual {v7}, Landroid/view/View;->getTop()I

    move-result v6

    sub-int v11, v9, v6

    const/4 v8, 0x1

    move-object v6, p0

    move v9, p3

    invoke-virtual/range {v6 .. v11}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Landroid/view/View;ZIII)Z

    move-result v7

    if-eqz v7, :cond_58

    return v2

    :cond_58
    add-int/lit8 v5, v5, -0x1

    goto :goto_16

    :cond_5b
    if-eqz p2, :cond_65

    neg-int p2, p3

    invoke-virtual {p1, p2}, Landroid/view/View;->canScrollHorizontally(I)Z

    move-result p1

    if-eqz p1, :cond_65

    return v2

    :cond_65
    return v1
.end method

.method public addFocusables(Ljava/util/ArrayList;II)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;II)V"
        }
    .end annotation

    if-nez p1, :cond_3

    goto :goto_53

    :cond_3
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getDescendantFocusability()I

    move-result v1

    const/high16 v2, 0x60000

    if-eq v1, v2, :cond_32

    const/4 v2, 0x0

    :goto_10
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_32

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_2f

    invoke-virtual {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Landroid/view/View;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    move-result-object v4

    if-eqz v4, :cond_2f

    iget v4, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    iget v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    if-ne v4, v5, :cond_2f

    invoke-virtual {v3, p1, p2, p3}, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;II)V

    :cond_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_32
    const/high16 p2, 0x40000

    if-ne v1, p2, :cond_3c

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-ne v0, p2, :cond_53

    :cond_3c
    invoke-virtual {p0}, Landroid/view/View;->isFocusable()Z

    move-result p2

    if-nez p2, :cond_43

    goto :goto_53

    :cond_43
    const/4 p2, 0x1

    and-int/2addr p3, p2

    if-ne p3, p2, :cond_54

    invoke-virtual {p0}, Landroid/view/View;->isInTouchMode()Z

    move-result p2

    if-eqz p2, :cond_54

    invoke-virtual {p0}, Landroid/view/View;->isFocusableInTouchMode()Z

    move-result p2

    if-nez p2, :cond_54

    :cond_53
    :goto_53
    return-void

    :cond_54
    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addTouchables(Ljava/util/ArrayList;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_23

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_20

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Landroid/view/View;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    move-result-object v2

    if-eqz v2, :cond_20

    iget v2, v2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    if-ne v2, v3, :cond_20

    invoke-virtual {v1, p1}, Landroid/view/View;->addTouchables(Ljava/util/ArrayList;)V

    :cond_20
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_23
    return-void
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .registers 6

    invoke-virtual {p0, p3}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p0, p3}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    :cond_a
    move-object v0, p3

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->F:Z

    if-eqz v1, :cond_27

    if-eqz v0, :cond_20

    iget-boolean v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->b:Z

    if-nez v1, :cond_18

    goto :goto_20

    :cond_18
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Cannot add pager decor view during layout"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_20
    :goto_20
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->e:Z

    invoke-virtual {p0, p1, p2, p3}, Landroid/view/ViewGroup;->addViewInLayout(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)Z

    return-void

    :cond_27
    invoke-super {p0, p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public b(I)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;
    .registers 5

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_19

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    iget v2, v1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    if-ne v2, p1, :cond_16

    return-object v1

    :cond_16
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_19
    const/4 p1, 0x0

    return-object p1
.end method

.method public b(Landroid/view/View;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;
    .registers 3

    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eq v0, p0, :cond_13

    if-eqz v0, :cond_11

    instance-of p1, v0, Landroid/view/View;

    if-nez p1, :cond_d

    goto :goto_11

    :cond_d
    move-object p1, v0

    check-cast p1, Landroid/view/View;

    goto :goto_0

    :cond_11
    :goto_11
    const/4 p1, 0x0

    return-object p1

    :cond_13
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Landroid/view/View;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    move-result-object p1

    return-object p1
.end method

.method public b()V
    .registers 11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->p:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->L:I

    mul-int/lit8 v2, v2, 0x2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    const/4 v4, 0x0

    if-ge v1, v2, :cond_21

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v1, v0, :cond_21

    const/4 v1, 0x1

    goto :goto_22

    :cond_21
    const/4 v1, 0x0

    :goto_22
    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_26
    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v5, v7, :cond_7e

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    iget-object v8, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    iget-object v9, v7, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->a:Ljava/lang/Object;

    invoke-virtual {v8, v9}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a(Ljava/lang/Object;)I

    move-result v8

    const/4 v9, -0x1

    if-ne v8, v9, :cond_42

    goto :goto_7c

    :cond_42
    const/4 v9, -0x2

    if-ne v8, v9, :cond_70

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v5, v5, -0x1

    if-nez v6, :cond_54

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    invoke-virtual {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a(Landroid/view/ViewGroup;)V

    const/4 v6, 0x1

    :cond_54
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    iget v8, v7, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    iget-object v9, v7, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->a:Ljava/lang/Object;

    invoke-virtual {v1, p0, v8, v9}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a(Landroid/view/ViewGroup;ILjava/lang/Object;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    iget v7, v7, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    if-ne v1, v7, :cond_6e

    add-int/lit8 v2, v0, -0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v2, v1

    :cond_6e
    :goto_6e
    const/4 v1, 0x1

    goto :goto_7c

    :cond_70
    iget v9, v7, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    if-eq v9, v8, :cond_7c

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    if-ne v9, v1, :cond_79

    move v2, v8

    :cond_79
    iput v8, v7, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    goto :goto_6e

    :cond_7c
    :goto_7c
    add-int/2addr v5, v3

    goto :goto_26

    :cond_7e
    if-eqz v6, :cond_85

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->b(Landroid/view/ViewGroup;)V

    :cond_85
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->f:Ljava/util/Comparator;

    invoke-static {v0, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    if-eqz v1, :cond_91

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->d(I)V

    :cond_91
    return-void
.end method

.method public c()V
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(I)V

    return-void
.end method

.method public c(I)Z
    .registers 6

    invoke-virtual {p0}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-ne v0, p0, :cond_9

    :cond_7
    move-object v0, v1

    goto :goto_28

    :cond_9
    if-eqz v0, :cond_28

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    :goto_f
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_1b

    if-ne v2, p0, :cond_16

    goto :goto_28

    :cond_16
    invoke-interface {v2}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    goto :goto_f

    :cond_1b
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    :goto_1f
    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_7

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_1f

    :cond_28
    :goto_28
    invoke-static {}, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;

    move-result-object v1

    invoke-virtual {v1, p0, v0, p1}, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x42

    const/16 v3, 0x11

    if-eqz v1, :cond_6b

    if-eq v1, v0, :cond_6b

    if-ne p1, v3, :cond_54

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->y:Landroid/graphics/Rect;

    invoke-direct {p0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Landroid/graphics/Rect;Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->left:I

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->y:Landroid/graphics/Rect;

    invoke-direct {p0, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Landroid/graphics/Rect;Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->left:I

    if-eqz v0, :cond_4f

    if-lt v2, v3, :cond_4f

    goto :goto_7e

    :cond_4f
    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    move-result v0

    goto :goto_82

    :cond_54
    if-ne p1, v2, :cond_77

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->y:Landroid/graphics/Rect;

    invoke-direct {p0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Landroid/graphics/Rect;Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->left:I

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->y:Landroid/graphics/Rect;

    invoke-direct {p0, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Landroid/graphics/Rect;Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->left:I

    if-eqz v0, :cond_4f

    if-gt v2, v3, :cond_4f

    goto :goto_79

    :cond_6b
    if-eq p1, v3, :cond_7e

    const/4 v0, 0x1

    if-ne p1, v0, :cond_71

    goto :goto_7e

    :cond_71
    if-eq p1, v2, :cond_79

    const/4 v0, 0x2

    if-ne p1, v0, :cond_77

    goto :goto_79

    :cond_77
    const/4 v0, 0x0

    goto :goto_82

    :cond_79
    :goto_79
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->d()Z

    move-result v0

    goto :goto_82

    :cond_7e
    :goto_7e
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->e()Z

    move-result v0

    :goto_82
    if-eqz v0, :cond_8b

    invoke-static {p1}, Landroid/view/SoundEffectConstants;->getContantForFocusDirection(I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->playSoundEffect(I)V

    :cond_8b
    return v0
.end method

.method public canScrollHorizontally(I)Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->getClientViewWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v2

    const/4 v3, 0x1

    if-gez p1, :cond_1b

    int-to-float p1, v0

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->B:F

    mul-float p1, p1, v0

    float-to-int p1, p1

    if-le v2, p1, :cond_1a

    return v3

    :cond_1a
    return v1

    :cond_1b
    if-lez p1, :cond_26

    int-to-float p1, v0

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->C:F

    mul-float p1, p1, v0

    float-to-int p1, p1

    if-ge v2, p1, :cond_26

    return v3

    :cond_26
    return v1
.end method

.method public checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .registers 3

    instance-of v0, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;

    if-eqz v0, :cond_c

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 p1, 0x1

    return p1

    :cond_c
    const/4 p1, 0x0

    return p1
.end method

.method public computeScroll()V
    .registers 5

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->r:Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->isFinished()Z

    move-result v1

    if-nez v1, :cond_41

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v1

    if-eqz v1, :cond_41

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    invoke-virtual {v2}, Landroid/widget/Scroller;->getCurrX()I

    move-result v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    invoke-virtual {v3}, Landroid/widget/Scroller;->getCurrY()I

    move-result v3

    if-ne v0, v2, :cond_2b

    if-eq v1, v3, :cond_3d

    :cond_2b
    invoke-virtual {p0, v2, v3}, Landroid/view/View;->scrollTo(II)V

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->f(I)Z

    move-result v0

    if-nez v0, :cond_3d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v3}, Landroid/view/View;->scrollTo(II)V

    :cond_3d
    invoke-virtual {p0}, Landroid/view/View;->postInvalidateOnAnimation()V

    return-void

    :cond_41
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Z)V

    return-void
.end method

.method public d()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    if-eqz v0, :cond_15

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    if-ge v1, v0, :cond_15

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    add-int/2addr v0, v2

    invoke-virtual {p0, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(IZ)V

    return v2

    :cond_15
    const/4 v0, 0x0

    return v0
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 3

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_f

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_d

    goto :goto_f

    :cond_d
    const/4 p1, 0x0

    return p1

    :cond_f
    :goto_f
    const/4 p1, 0x1

    return p1
.end method

.method public dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z
    .registers 8

    const/16 v0, 0x1000

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v1

    if-ne v0, v1, :cond_d

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result p1

    return p1

    :cond_d
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_13
    if-ge v2, v0, :cond_36

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_33

    invoke-virtual {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Landroid/view/View;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    move-result-object v4

    if-eqz v4, :cond_33

    iget v4, v4, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    iget v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    if-ne v4, v5, :cond_33

    invoke-virtual {v3, p1}, Landroid/view/View;->dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result v3

    if-eqz v3, :cond_33

    const/4 p1, 0x1

    return p1

    :cond_33
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    :cond_36
    return v1
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 9

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Landroid/view/View;->getOverScrollMode()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_24

    const/4 v2, 0x1

    if-ne v0, v2, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a()I

    move-result v0

    if-le v0, v2, :cond_18

    goto :goto_24

    :cond_18
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->am:Landroid/widget/EdgeEffect;

    invoke-virtual {p1}, Landroid/widget/EdgeEffect;->finish()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->an:Landroid/widget/EdgeEffect;

    invoke-virtual {p1}, Landroid/widget/EdgeEffect;->finish()V

    goto/16 :goto_a8

    :cond_24
    :goto_24
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->am:Landroid/widget/EdgeEffect;

    invoke-virtual {v0}, Landroid/widget/EdgeEffect;->isFinished()Z

    move-result v0

    if-nez v0, :cond_64

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    const/high16 v3, 0x43870000    # 270.0f

    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->rotate(F)V

    neg-int v3, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    add-int/2addr v4, v3

    int-to-float v3, v4

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->B:F

    int-to-float v5, v2

    mul-float v4, v4, v5

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->am:Landroid/widget/EdgeEffect;

    invoke-virtual {v3, v1, v2}, Landroid/widget/EdgeEffect;->setSize(II)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->am:Landroid/widget/EdgeEffect;

    invoke-virtual {v1, p1}, Landroid/widget/EdgeEffect;->draw(Landroid/graphics/Canvas;)Z

    move-result v1

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_64
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->an:Landroid/widget/EdgeEffect;

    invoke-virtual {v0}, Landroid/widget/EdgeEffect;->isFinished()Z

    move-result v0

    if-nez v0, :cond_a8

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    sub-int/2addr v3, v4

    const/high16 v4, 0x42b40000    # 90.0f

    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->rotate(F)V

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    neg-int v4, v4

    int-to-float v4, v4

    iget v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->C:F

    const/high16 v6, 0x3f800000    # 1.0f

    add-float/2addr v5, v6

    neg-float v5, v5

    int-to-float v6, v2

    mul-float v5, v5, v6

    invoke-virtual {p1, v4, v5}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->an:Landroid/widget/EdgeEffect;

    invoke-virtual {v4, v3, v2}, Landroid/widget/EdgeEffect;->setSize(II)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->an:Landroid/widget/EdgeEffect;

    invoke-virtual {v2, p1}, Landroid/widget/EdgeEffect;->draw(Landroid/graphics/Canvas;)Z

    move-result v2

    or-int/2addr v1, v2

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_a8
    :goto_a8
    if-eqz v1, :cond_ad

    invoke-virtual {p0}, Landroid/view/View;->postInvalidateOnAnimation()V

    :cond_ad
    return-void
.end method

.method public drawableStateChanged()V
    .registers 3

    invoke-super {p0}, Landroid/view/ViewGroup;->drawableStateChanged()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->z:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-virtual {p0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :cond_14
    return-void
.end method

.method public e()Z
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    if-lez v0, :cond_a

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(IZ)V

    return v1

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;-><init>()V

    return-object v0
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0
.end method

.method public generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public getAdapter()Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    return-object v0
.end method

.method public getChildDrawingOrder(II)I
    .registers 5

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ao:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    add-int/lit8 p1, p1, -0x1

    sub-int p2, p1, p2

    :cond_9
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ap:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;

    iget p1, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->g:I

    return p1
.end method

.method public getCurrentItem()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    return v0
.end method

.method public onAttachedToWindow()V
    .registers 2

    invoke-super {p0}, Landroid/view/ViewGroup;->onAttachedToWindow()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ac:Z

    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ar:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    :cond_14
    invoke-super {p0}, Landroid/view/ViewGroup;->onDetachedFromWindow()V

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .registers 19

    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroid/view/ViewGroup;->onDraw(Landroid/graphics/Canvas;)V

    iget v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->E:I

    if-lez v1, :cond_ab

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->z:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_ab

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_ab

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    if-eqz v1, :cond_ab

    invoke-virtual {v0}, Landroid/view/View;->getScrollX()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    iget v3, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->E:I

    int-to-float v3, v3

    int-to-float v4, v2

    div-float/2addr v3, v4

    iget-object v5, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    iget v7, v5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->e:F

    iget-object v8, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    iget v9, v5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    iget-object v10, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    add-int/lit8 v11, v8, -0x1

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    iget v10, v10, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    :goto_45
    if-ge v9, v10, :cond_ab

    :goto_47
    iget v11, v5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    if-le v9, v11, :cond_58

    if-ge v6, v8, :cond_58

    iget-object v5, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    goto :goto_47

    :cond_58
    if-ne v9, v11, :cond_65

    iget v7, v5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->e:F

    iget v11, v5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->d:F

    add-float v12, v7, v11

    mul-float v12, v12, v4

    add-float/2addr v7, v11

    add-float/2addr v7, v3

    goto :goto_72

    :cond_65
    iget-object v11, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    invoke-virtual {v11, v9}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a(I)F

    move-result v11

    add-float v12, v7, v11

    mul-float v12, v12, v4

    add-float/2addr v11, v3

    add-float/2addr v11, v7

    move v7, v11

    :goto_72
    iget v11, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->E:I

    int-to-float v11, v11

    add-float/2addr v11, v12

    int-to-float v13, v1

    cmpl-float v11, v11, v13

    if-lez v11, :cond_9a

    iget-object v11, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->z:Landroid/graphics/drawable/Drawable;

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v13

    iget v14, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->s:I

    iget v15, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->E:I

    int-to-float v15, v15

    add-float/2addr v15, v12

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    move/from16 v16, v1

    iget v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->t:I

    invoke-virtual {v11, v13, v14, v15, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->z:Landroid/graphics/drawable/Drawable;

    move-object/from16 v11, p1

    invoke-virtual {v1, v11}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_9e

    :cond_9a
    move-object/from16 v11, p1

    move/from16 v16, v1

    :goto_9e
    add-int v1, v16, v2

    int-to-float v1, v1

    cmpl-float v1, v12, v1

    if-lez v1, :cond_a6

    goto :goto_ab

    :cond_a6
    add-int/lit8 v9, v9, 0x1

    move/from16 v1, v16

    goto :goto_45

    :cond_ab
    :goto_ab
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 15

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x3

    const/4 v6, 0x0

    if-eq v1, v2, :cond_10d

    const/4 v7, 0x1

    if-ne v1, v7, :cond_f

    goto/16 :goto_10d

    :cond_f
    if-eqz v1, :cond_1b

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->M:Z

    if-eqz v2, :cond_16

    return v7

    :cond_16
    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ae:Z

    if-eqz v2, :cond_1b

    return v6

    :cond_1b
    const/4 v2, 0x2

    if-eqz v1, :cond_ab

    if-eq v1, v2, :cond_2a

    const/4 v2, 0x6

    if-eq v1, v2, :cond_25

    goto/16 :goto_fb

    :cond_25
    invoke-direct/range {p0 .. p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->d(Landroid/view/MotionEvent;)V

    goto/16 :goto_fb

    :cond_2a
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->Q:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_31

    goto/16 :goto_fb

    :cond_31
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v8

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->H:F

    sub-float v2, v8, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v9

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v10

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->K:F

    sub-float v1, v10, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v11

    const/4 v1, 0x0

    cmpl-float v12, v2, v1

    if-eqz v12, :cond_6d

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->H:F

    invoke-direct {p0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(FF)Z

    move-result v1

    if-nez v1, :cond_6d

    float-to-int v3, v2

    float-to-int v4, v8

    float-to-int v5, v10

    const/4 v2, 0x0

    move-object v1, p0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Landroid/view/View;ZIII)Z

    move-result v1

    if-eqz v1, :cond_6d

    iput v8, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->H:F

    iput v10, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->I:F

    iput-boolean v7, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ae:Z

    return v6

    :cond_6d
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->P:I

    int-to-float v2, v1

    cmpl-float v2, v9, v2

    if-lez v2, :cond_96

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v9, v9, v2

    cmpl-float v2, v9, v11

    if-lez v2, :cond_96

    iput-boolean v7, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->M:Z

    invoke-direct {p0, v7}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->d(Z)V

    invoke-virtual {p0, v7}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->setScrollState(I)V

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->J:F

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->P:I

    int-to-float v2, v2

    if-lez v12, :cond_8d

    add-float/2addr v1, v2

    goto :goto_8e

    :cond_8d
    sub-float/2addr v1, v2

    :goto_8e
    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->H:F

    iput v10, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->I:F

    invoke-direct {p0, v7}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->setScrollingCacheEnabledStatus(Z)V

    goto :goto_9d

    :cond_96
    int-to-float v1, v1

    cmpl-float v1, v11, v1

    if-lez v1, :cond_9d

    iput-boolean v7, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ae:Z

    :cond_9d
    :goto_9d
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->M:Z

    if-eqz v1, :cond_fb

    invoke-direct {p0, v8}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b(F)Z

    move-result v1

    if-eqz v1, :cond_fb

    invoke-virtual {p0}, Landroid/view/View;->postInvalidateOnAnimation()V

    goto :goto_fb

    :cond_ab
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->J:F

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->H:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->K:F

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->I:F

    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->Q:I

    iput-boolean v6, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ae:Z

    iput-boolean v7, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->r:Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->computeScrollOffset()Z

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->as:I

    if-ne v1, v2, :cond_f6

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->getFinalX()I

    move-result v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    invoke-virtual {v2}, Landroid/widget/Scroller;->getCurrX()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ak:I

    if-le v1, v2, :cond_f6

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->u:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->abortAnimation()V

    iput-boolean v6, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->G:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->c()V

    iput-boolean v7, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->M:Z

    invoke-direct {p0, v7}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->d(Z)V

    invoke-virtual {p0, v7}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->setScrollState(I)V

    goto :goto_fb

    :cond_f6
    invoke-direct {p0, v6}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Z)V

    iput-boolean v6, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->M:Z

    :cond_fb
    :goto_fb
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->S:Landroid/view/VelocityTracker;

    if-nez v1, :cond_105

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->S:Landroid/view/VelocityTracker;

    :cond_105
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->S:Landroid/view/VelocityTracker;

    invoke-virtual {v1, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->M:Z

    return v1

    :cond_10d
    :goto_10d
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->m()Z

    return v6
.end method

.method public onLayout(ZIIII)V
    .registers 24

    move-object/from16 v0, p0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v5

    invoke-virtual {v0}, Landroid/view/View;->getScrollX()I

    move-result v8

    sub-int v6, p4, p2

    sub-int v7, p5, p3

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_20
    if-ge v10, v1, :cond_b5

    invoke-virtual {v0, v10}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v12}, Landroid/view/View;->getVisibility()I

    move-result v13

    const/16 v14, 0x8

    if-eq v13, v14, :cond_b1

    invoke-virtual {v12}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v13

    check-cast v13, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;

    iget-boolean v14, v13, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->b:Z

    if-eqz v14, :cond_b1

    iget v13, v13, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->c:I

    and-int/lit8 v14, v13, 0x7

    and-int/lit8 v13, v13, 0x70

    const/4 v15, 0x1

    if-ne v14, v15, :cond_4e

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v14

    sub-int v14, v6, v14

    div-int/lit8 v14, v14, 0x2

    invoke-static {v14, v2}, Ljava/lang/Math;->max(II)I

    move-result v14

    goto :goto_6d

    :cond_4e
    const/4 v15, 0x5

    if-ne v14, v15, :cond_5e

    sub-int v14, v6, v4

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v15

    sub-int/2addr v14, v15

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v15

    add-int/2addr v4, v15

    goto :goto_6d

    :cond_5e
    const/4 v15, 0x3

    if-ne v14, v15, :cond_6c

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v14

    add-int/2addr v14, v2

    move/from16 v17, v14

    move v14, v2

    move/from16 v2, v17

    goto :goto_6d

    :cond_6c
    move v14, v2

    :goto_6d
    const/16 v15, 0x50

    if-ne v13, v15, :cond_83

    sub-int v13, v7, v5

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v15

    sub-int/2addr v13, v15

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v15

    add-int/2addr v5, v15

    :goto_7d
    move/from16 v17, v13

    move v13, v3

    move/from16 v3, v17

    goto :goto_9f

    :cond_83
    const/16 v15, 0x30

    if-ne v13, v15, :cond_8d

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v13

    add-int/2addr v13, v3

    goto :goto_9f

    :cond_8d
    const/16 v15, 0x10

    if-ne v13, v15, :cond_9e

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v13

    sub-int v13, v7, v13

    div-int/lit8 v13, v13, 0x2

    invoke-static {v13, v3}, Ljava/lang/Math;->max(II)I

    move-result v13

    goto :goto_7d

    :cond_9e
    move v13, v3

    :goto_9f
    add-int/2addr v14, v8

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v15

    add-int/2addr v15, v14

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v16

    add-int v9, v16, v3

    invoke-virtual {v12, v14, v3, v15, v9}, Landroid/view/View;->layout(IIII)V

    add-int/lit8 v11, v11, 0x1

    move v3, v13

    :cond_b1
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_20

    :cond_b5
    invoke-direct/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(IIIIIII)V

    iput v3, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->s:I

    sub-int/2addr v7, v5

    iput v7, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->t:I

    iput v11, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ag:I

    iget-boolean v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ac:Z

    if-eqz v1, :cond_ca

    iget v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(IZIZ)V

    goto :goto_cb

    :cond_ca
    const/4 v2, 0x0

    :goto_cb
    iput-boolean v2, v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ac:Z

    return-void
.end method

.method public onMeasure(II)V
    .registers 16

    const/4 v0, 0x0

    invoke-static {v0, p1}, Landroid/view/View;->getDefaultSize(II)I

    move-result p1

    invoke-static {v0, p2}, Landroid/view/View;->getDefaultSize(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    div-int/lit8 p2, p1, 0xa

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->af:I

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->O:I

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p2

    sub-int/2addr p1, p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p2

    sub-int/2addr p1, p2

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    sub-int/2addr p2, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    sub-int/2addr p2, v1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_37
    const/high16 v3, 0x40000000    # 2.0f

    if-ge v2, v1, :cond_b1

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v5

    const/16 v6, 0x8

    if-eq v5, v6, :cond_ae

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;

    if-eqz v5, :cond_ae

    iget-boolean v6, v5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->b:Z

    if-eqz v6, :cond_ae

    iget v6, v5, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/h;->c:I

    and-int/lit8 v7, v6, 0x7

    and-int/lit8 v6, v6, 0x70

    const/16 v8, 0x30

    const/4 v9, 0x1

    if-eq v6, v8, :cond_65

    const/16 v8, 0x50

    if-ne v6, v8, :cond_63

    goto :goto_65

    :cond_63
    const/4 v6, 0x0

    goto :goto_66

    :cond_65
    :goto_65
    const/4 v6, 0x1

    :goto_66
    const/4 v8, 0x3

    if-eq v7, v8, :cond_6e

    const/4 v8, 0x5

    if-ne v7, v8, :cond_6d

    goto :goto_6e

    :cond_6d
    const/4 v9, 0x0

    :cond_6e
    :goto_6e
    const/high16 v7, -0x80000000

    if-eqz v6, :cond_77

    const/high16 v7, 0x40000000    # 2.0f

    :cond_74
    const/high16 v8, -0x80000000

    goto :goto_7b

    :cond_77
    if-eqz v9, :cond_74

    const/high16 v8, 0x40000000    # 2.0f

    :goto_7b
    iget v10, v5, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 v11, -0x1

    const/4 v12, -0x2

    if-eq v10, v12, :cond_88

    if-eq v10, v11, :cond_86

    :goto_83
    const/high16 v7, 0x40000000    # 2.0f

    goto :goto_89

    :cond_86
    move v10, p1

    goto :goto_83

    :cond_88
    move v10, p1

    :goto_89
    iget v5, v5, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v5, v12, :cond_92

    if-eq v5, v11, :cond_90

    goto :goto_94

    :cond_90
    move v5, p2

    goto :goto_94

    :cond_92
    move v5, p2

    move v3, v8

    :goto_94
    invoke-static {v10, v7}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v7

    invoke-static {v5, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    invoke-virtual {v4, v7, v3}, Landroid/view/View;->measure(II)V

    if-eqz v6, :cond_a7

    invoke-virtual {v4}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    sub-int/2addr p2, v3

    goto :goto_ae

    :cond_a7
    if-eqz v9, :cond_ae

    invoke-virtual {v4}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    sub-int/2addr p1, v3

    :cond_ae
    :goto_ae
    add-int/lit8 v2, v2, 0x1

    goto :goto_37

    :cond_b1
    invoke-static {p1, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->n:I

    invoke-static {p2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->o:I

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->e(I)V

    return-void
.end method

.method public onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z
    .registers 11

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    and-int/lit8 v1, p1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_e

    move v1, v0

    const/4 v0, 0x0

    const/4 v4, 0x1

    goto :goto_12

    :cond_e
    add-int/lit8 v0, v0, -0x1

    const/4 v1, -0x1

    const/4 v4, -0x1

    :goto_12
    if-eq v0, v1, :cond_33

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-nez v6, :cond_31

    invoke-virtual {p0, v5}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Landroid/view/View;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    move-result-object v6

    if-eqz v6, :cond_31

    iget v6, v6, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    iget v7, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    if-ne v6, v7, :cond_31

    invoke-virtual {v5, p1, p2}, Landroid/view/View;->requestFocus(ILandroid/graphics/Rect;)Z

    move-result v5

    if-eqz v5, :cond_31

    return v3

    :cond_31
    add-int/2addr v0, v4

    goto :goto_12

    :cond_33
    return v2
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .registers 5

    instance-of v0, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;

    if-nez v0, :cond_8

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void

    :cond_8
    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;->a()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/view/ViewGroup;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    if-eqz v0, :cond_24

    iget-object v1, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;->c:Landroid/os/Parcelable;

    iget-object v2, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;->d:Ljava/lang/ClassLoader;

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a(Landroid/os/Parcelable;Ljava/lang/ClassLoader;)V

    iget p1, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;->b:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(IZZ)V

    return-void

    :cond_24
    iget v0, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;->b:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->q:I

    iget-object v0, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;->c:Landroid/os/Parcelable;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->A:Landroid/os/Parcelable;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;->d:Ljava/lang/ClassLoader;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->x:Ljava/lang/ClassLoader;

    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
    .registers 3

    invoke-super {p0}, Landroid/view/ViewGroup;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;

    invoke-direct {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;-><init>(Landroid/os/Parcelable;)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    iput v0, v1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;->b:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->b()Landroid/os/Parcelable;

    move-result-object v0

    iput-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;->c:Landroid/os/Parcelable;

    :cond_17
    return-object v1
.end method

.method public onSizeChanged(IIII)V
    .registers 5

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/ViewGroup;->onSizeChanged(IIII)V

    if-eq p1, p3, :cond_a

    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->E:I

    invoke-direct {p0, p1, p3, p2, p2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(IIII)V

    :cond_a
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEdgeFlags()I

    move-result v0

    if-eqz v0, :cond_e

    return v1

    :cond_e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    if-eqz v0, :cond_60

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a()I

    move-result v0

    if-nez v0, :cond_19

    goto :goto_60

    :cond_19
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->S:Landroid/view/VelocityTracker;

    if-nez v0, :cond_23

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->S:Landroid/view/VelocityTracker;

    :cond_23
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->S:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/4 v2, 0x1

    if-eqz v0, :cond_57

    if-eq v0, v2, :cond_52

    const/4 v3, 0x2

    if-eq v0, v3, :cond_4d

    const/4 v3, 0x3

    if-eq v0, v3, :cond_48

    const/4 v3, 0x5

    if-eq v0, v3, :cond_44

    const/4 v3, 0x6

    if-eq v0, v3, :cond_40

    goto :goto_5a

    :cond_40
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Landroid/view/MotionEvent;)V

    goto :goto_5a

    :cond_44
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b(Landroid/view/MotionEvent;)V

    goto :goto_5a

    :cond_48
    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->c(Z)Z

    move-result v1

    goto :goto_5a

    :cond_4d
    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b(Landroid/view/MotionEvent;Z)Z

    move-result v1

    goto :goto_5a

    :cond_52
    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Landroid/view/MotionEvent;Z)Z

    move-result v1

    goto :goto_5a

    :cond_57
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->c(Landroid/view/MotionEvent;)V

    :goto_5a
    if-eqz v1, :cond_5f

    invoke-virtual {p0}, Landroid/view/View;->postInvalidateOnAnimation()V

    :cond_5f
    return v2

    :cond_60
    :goto_60
    return v1
.end method

.method public removeView(Landroid/view/View;)V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->F:Z

    if-eqz v0, :cond_8

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->removeViewInLayout(Landroid/view/View;)V

    return-void

    :cond_8
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public setAdapter(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;)V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_3d

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->c(Landroid/database/DataSetObserver;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a(Landroid/view/ViewGroup;)V

    const/4 v0, 0x0

    :goto_f
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_2b

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    iget v5, v3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    iget-object v3, v3, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->a:Ljava/lang/Object;

    invoke-virtual {v4, p0, v5, v3}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a(Landroid/view/ViewGroup;ILjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    :cond_2b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->b(Landroid/view/ViewGroup;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->v:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->j()V

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a:I

    invoke-virtual {p0, v2, v2}, Landroid/view/View;->scrollTo(II)V

    :cond_3d
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->p:I

    if-eqz p1, :cond_87

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->D:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/f;

    if-nez p1, :cond_4e

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/f;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/f;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->D:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/f;

    :cond_4e
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->D:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/f;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->c(Landroid/database/DataSetObserver;)V

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->G:Z

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ac:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ac:Z

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a()I

    move-result v3

    iput v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->p:I

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->q:I

    if-ltz v3, :cond_7e

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->A:Landroid/os/Parcelable;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->x:Ljava/lang/ClassLoader;

    invoke-virtual {p1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;->a(Landroid/os/Parcelable;Ljava/lang/ClassLoader;)V

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->q:I

    invoke-virtual {p0, p1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(IZZ)V

    const/4 p1, -0x1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->q:I

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->A:Landroid/os/Parcelable;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->x:Ljava/lang/ClassLoader;

    return-void

    :cond_7e
    if-nez p1, :cond_84

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->c()V

    return-void

    :cond_84
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_87
    return-void
.end method

.method public setCurrentItem(I)V
    .registers 4

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->G:Z

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ac:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(IZZ)V

    return-void
.end method

.method public setScrollState(I)V
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->as:I

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->as:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->ai:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/g;

    if-eqz v0, :cond_13

    if-eqz p1, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->b(Z)V

    :cond_13
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->g(I)V

    return-void
.end method

.method public verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .registers 3

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->z:Landroid/graphics/drawable/Drawable;

    if-ne p1, v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 p1, 0x0

    return p1

    :cond_d
    :goto_d
    const/4 p1, 0x1

    return p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.viewpager.PPSGalleryView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.viewpager.PPSGalleryView$1)
.class final Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;)I
    .registers 3

    iget p1, p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    iget p2, p2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;->b:I

    sub-int/2addr p1, p2

    return p1
.end method

.method public synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView$1;->a(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;Lcom/huawei/openalliance/ad/ppskit/views/viewpager/a;)I

    move-result p1

    return p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.viewpager.PPSGalleryView.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.viewpager.PPSGalleryView$2)
.class final Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/animation/Interpolator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getInterpolation(F)F
    .registers 4

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p1, v0

    mul-float v1, p1, p1

    mul-float v1, v1, p1

    mul-float v1, v1, p1

    mul-float v1, v1, p1

    add-float/2addr v1, v0

    return v1
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.viewpager.PPSGalleryView.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.views.viewpager.PPSGalleryView$3)
.class Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->setScrollState(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->c()V

    return-void
.end method
