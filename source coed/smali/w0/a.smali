###### Class w0.a (w0.a)
.class public abstract Lw0/a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# static fields
.field public static final q:I


# instance fields
.field public final a:Lw0/a$a;

.field public final b:Landroid/view/animation/AccelerateInterpolator;

.field public final c:Landroid/view/View;

.field public d:Lw0/a$b;

.field public final e:[F

.field public final f:[F

.field public final g:I

.field public final h:I

.field public final i:[F

.field public final j:[F

.field public final k:[F

.field public l:Z

.field public m:Z

.field public n:Z

.field public o:Z

.field public p:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    invoke-static {}, Landroid/view/ViewConfiguration;->getTapTimeout()I

    move-result v0

    sput v0, Lw0/a;->q:I

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lw0/a$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-wide/high16 v1, -0x8000000000000000L

    iput-wide v1, v0, Lw0/a$a;->e:J

    const-wide/16 v1, -0x1

    iput-wide v1, v0, Lw0/a$a;->g:J

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lw0/a$a;->f:J

    iput-object v0, p0, Lw0/a;->a:Lw0/a$a;

    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    iput-object v1, p0, Lw0/a;->b:Landroid/view/animation/AccelerateInterpolator;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_90

    iput-object v2, p0, Lw0/a;->e:[F

    new-array v3, v1, [F

    fill-array-data v3, :array_98

    iput-object v3, p0, Lw0/a;->f:[F

    new-array v4, v1, [F

    fill-array-data v4, :array_a0

    iput-object v4, p0, Lw0/a;->i:[F

    new-array v5, v1, [F

    fill-array-data v5, :array_a8

    iput-object v5, p0, Lw0/a;->j:[F

    new-array v1, v1, [F

    fill-array-data v1, :array_b0

    iput-object v1, p0, Lw0/a;->k:[F

    iput-object p1, p0, Lw0/a;->c:Landroid/view/View;

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const v6, 0x44c4e000    # 1575.0f

    mul-float v6, v6, p1

    const/high16 v7, 0x3f000000    # 0.5f

    add-float/2addr v6, v7

    float-to-int v6, v6

    const v8, 0x439d8000    # 315.0f

    mul-float p1, p1, v8

    add-float/2addr p1, v7

    float-to-int p1, p1

    int-to-float v6, v6

    const/high16 v7, 0x447a0000    # 1000.0f

    div-float/2addr v6, v7

    const/4 v8, 0x0

    aput v6, v1, v8

    const/4 v9, 0x1

    aput v6, v1, v9

    int-to-float p1, p1

    div-float/2addr p1, v7

    aput p1, v5, v8

    aput p1, v5, v9

    iput v9, p0, Lw0/a;->g:I

    const p1, 0x7f7fffff    # Float.MAX_VALUE

    aput p1, v3, v8

    aput p1, v3, v9

    const p1, 0x3e4ccccd    # 0.2f

    aput p1, v2, v8

    aput p1, v2, v9

    const p1, 0x3a83126f    # 0.001f

    aput p1, v4, v8

    aput p1, v4, v9

    sget p1, Lw0/a;->q:I

    iput p1, p0, Lw0/a;->h:I

    const/16 p1, 0x1f4

    iput p1, v0, Lw0/a$a;->a:I

    iput p1, v0, Lw0/a$a;->b:I

    return-void

    nop

    :array_90
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_98
    .array-data 4
        0x7f7fffff    # Float.MAX_VALUE
        0x7f7fffff    # Float.MAX_VALUE
    .end array-data

    :array_a0
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_a8
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_b0
    .array-data 4
        0x7f7fffff    # Float.MAX_VALUE
        0x7f7fffff    # Float.MAX_VALUE
    .end array-data
.end method

.method public static b(FFF)F
    .registers 4

    cmpl-float v0, p0, p2

    if-lez v0, :cond_5

    return p2

    :cond_5
    cmpg-float p2, p0, p1

    if-gez p2, :cond_a

    return p1

    :cond_a
    return p0
.end method


# virtual methods
.method public final a(FFFI)F
    .registers 8

    iget-object v0, p0, Lw0/a;->e:[F

    aget v0, v0, p4

    iget-object v1, p0, Lw0/a;->f:[F

    aget v1, v1, p4

    mul-float v0, v0, p2

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lw0/a;->b(FFF)F

    move-result v0

    invoke-virtual {p0, p1, v0}, Lw0/a;->c(FF)F

    move-result v1

    sub-float/2addr p2, p1

    invoke-virtual {p0, p2, v0}, Lw0/a;->c(FF)F

    move-result p1

    sub-float/2addr p1, v1

    iget-object p2, p0, Lw0/a;->b:Landroid/view/animation/AccelerateInterpolator;

    cmpg-float v0, p1, v2

    if-gez v0, :cond_26

    neg-float p1, p1

    invoke-virtual {p2, p1}, Landroid/view/animation/AccelerateInterpolator;->getInterpolation(F)F

    move-result p1

    neg-float p1, p1

    goto :goto_2e

    :cond_26
    cmpl-float v0, p1, v2

    if-lez v0, :cond_37

    invoke-virtual {p2, p1}, Landroid/view/animation/AccelerateInterpolator;->getInterpolation(F)F

    move-result p1

    :goto_2e
    const/high16 p2, -0x40800000    # -1.0f

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, p2, v0}, Lw0/a;->b(FFF)F

    move-result p1

    goto :goto_38

    :cond_37
    const/4 p1, 0x0

    :goto_38
    cmpl-float p2, p1, v2

    if-nez p2, :cond_3d

    return v2

    :cond_3d
    iget-object v0, p0, Lw0/a;->i:[F

    aget v0, v0, p4

    iget-object v1, p0, Lw0/a;->j:[F

    aget v1, v1, p4

    iget-object v2, p0, Lw0/a;->k:[F

    aget p4, v2, p4

    mul-float v0, v0, p3

    if-lez p2, :cond_54

    mul-float p1, p1, v0

    invoke-static {p1, v1, p4}, Lw0/a;->b(FFF)F

    move-result p1

    return p1

    :cond_54
    neg-float p1, p1

    mul-float p1, p1, v0

    invoke-static {p1, v1, p4}, Lw0/a;->b(FFF)F

    move-result p1

    neg-float p1, p1

    return p1
.end method

.method public final c(FF)F
    .registers 8

    const/4 v0, 0x0

    cmpl-float v1, p2, v0

    if-nez v1, :cond_6

    goto :goto_2c

    :cond_6
    const/4 v1, 0x1

    iget v2, p0, Lw0/a;->g:I

    if-eqz v2, :cond_18

    if-eq v2, v1, :cond_18

    const/4 v1, 0x2

    if-eq v2, v1, :cond_11

    goto :goto_2c

    :cond_11
    cmpg-float v1, p1, v0

    if-gez v1, :cond_2c

    neg-float p2, p2

    div-float/2addr p1, p2

    return p1

    :cond_18
    cmpg-float v3, p1, p2

    if-gez v3, :cond_2c

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v4, p1, v0

    if-ltz v4, :cond_25

    div-float/2addr p1, p2

    sub-float/2addr v3, p1

    return v3

    :cond_25
    iget-boolean p1, p0, Lw0/a;->o:Z

    if-eqz p1, :cond_2c

    if-ne v2, v1, :cond_2c

    return v3

    :cond_2c
    :goto_2c
    return v0
.end method

.method public final d()V
    .registers 7

    iget-boolean v0, p0, Lw0/a;->m:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    iput-boolean v1, p0, Lw0/a;->o:Z

    return-void

    :cond_8
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v2

    iget-object v0, p0, Lw0/a;->a:Lw0/a$a;

    iget-wide v4, v0, Lw0/a$a;->e:J

    sub-long v4, v2, v4

    long-to-int v5, v4

    iget v4, v0, Lw0/a$a;->b:I

    if-le v5, v4, :cond_19

    move v1, v4

    goto :goto_1d

    :cond_19
    if-gez v5, :cond_1c

    goto :goto_1d

    :cond_1c
    move v1, v5

    :goto_1d
    iput v1, v0, Lw0/a$a;->i:I

    invoke-virtual {v0, v2, v3}, Lw0/a$a;->a(J)F

    move-result v1

    iput v1, v0, Lw0/a$a;->h:F

    iput-wide v2, v0, Lw0/a$a;->g:J

    return-void
.end method

.method public final e()Z
    .registers 9

    iget-object v0, p0, Lw0/a;->a:Lw0/a$a;

    iget v1, v0, Lw0/a$a;->d:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    div-float/2addr v1, v2

    float-to-int v1, v1

    iget v0, v0, Lw0/a$a;->c:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    const/4 v0, 0x0

    if-eqz v1, :cond_4d

    move-object v2, p0

    check-cast v2, Lw0/d;

    iget-object v2, v2, Lw0/d;->r:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/AdapterView;->getCount()I

    move-result v3

    if-nez v3, :cond_1e

    goto :goto_4d

    :cond_1e
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    invoke-virtual {v2}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    move-result v5

    add-int v6, v5, v4

    const/4 v7, 0x1

    if-lez v1, :cond_3d

    if-lt v6, v3, :cond_4c

    sub-int/2addr v4, v7

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v1

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    if-gt v1, v2, :cond_4c

    goto :goto_4d

    :cond_3d
    if-gez v1, :cond_4d

    if-gtz v5, :cond_4c

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    if-ltz v1, :cond_4c

    goto :goto_4d

    :cond_4c
    return v7

    :cond_4d
    :goto_4d
    return v0
.end method

.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 10

    iget-boolean v0, p0, Lw0/a;->p:Z

    const/4 v1, 0x0

    if-nez v0, :cond_7

    goto/16 :goto_7c

    :cond_7
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1b

    if-eq v0, v2, :cond_17

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1f

    const/4 p1, 0x3

    if-eq v0, p1, :cond_17

    goto :goto_7c

    :cond_17
    invoke-virtual {p0}, Lw0/a;->d()V

    return v1

    :cond_1b
    iput-boolean v2, p0, Lw0/a;->n:Z

    iput-boolean v1, p0, Lw0/a;->l:Z

    :cond_1f
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lw0/a;->c:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {p0, v0, v3, v5, v1}, Lw0/a;->a(FFFI)F

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p0, p2, p1, v3, v2}, Lw0/a;->a(FFFI)F

    move-result p1

    iget-object p2, p0, Lw0/a;->a:Lw0/a$a;

    iput v0, p2, Lw0/a$a;->c:F

    iput p1, p2, Lw0/a$a;->d:F

    iget-boolean p1, p0, Lw0/a;->o:Z

    if-nez p1, :cond_7c

    invoke-virtual {p0}, Lw0/a;->e()Z

    move-result p1

    if-eqz p1, :cond_7c

    iget-object p1, p0, Lw0/a;->d:Lw0/a$b;

    if-nez p1, :cond_60

    new-instance p1, Lw0/a$b;

    invoke-direct {p1, p0}, Lw0/a$b;-><init>(Lw0/a;)V

    iput-object p1, p0, Lw0/a;->d:Lw0/a$b;

    :cond_60
    iput-boolean v2, p0, Lw0/a;->o:Z

    iput-boolean v2, p0, Lw0/a;->m:Z

    iget-boolean p1, p0, Lw0/a;->l:Z

    if-nez p1, :cond_75

    iget p1, p0, Lw0/a;->h:I

    if-lez p1, :cond_75

    iget-object p2, p0, Lw0/a;->d:Lw0/a$b;

    int-to-long v5, p1

    sget-object p1, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v4, p2, v5, v6}, Landroid/view/View;->postOnAnimationDelayed(Ljava/lang/Runnable;J)V

    goto :goto_7a

    :cond_75
    iget-object p1, p0, Lw0/a;->d:Lw0/a$b;

    invoke-virtual {p1}, Lw0/a$b;->run()V

    :goto_7a
    iput-boolean v2, p0, Lw0/a;->l:Z

    :cond_7c
    :goto_7c
    return v1
.end method

###### Class w0.a.C0380a (w0.a$a)
.class public final Lw0/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:I

.field public b:I

.field public c:F

.field public d:F

.field public e:J

.field public f:J

.field public g:J

.field public h:F

.field public i:I


# virtual methods
.method public final a(J)F
    .registers 12

    iget-wide v0, p0, Lw0/a$a;->e:J

    const/4 v2, 0x0

    cmp-long v3, p1, v0

    if-gez v3, :cond_8

    return v2

    :cond_8
    iget-wide v3, p0, Lw0/a$a;->g:J

    const-wide/16 v5, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    cmp-long v8, v3, v5

    if-ltz v8, :cond_29

    cmp-long v5, p1, v3

    if-gez v5, :cond_17

    goto :goto_29

    :cond_17
    sub-long/2addr p1, v3

    iget v0, p0, Lw0/a$a;->h:F

    sub-float v1, v7, v0

    long-to-float p1, p1

    iget p2, p0, Lw0/a$a;->i:I

    int-to-float p2, p2

    div-float/2addr p1, p2

    invoke-static {p1, v2, v7}, Lw0/a;->b(FFF)F

    move-result p1

    mul-float p1, p1, v0

    add-float/2addr p1, v1

    return p1

    :cond_29
    :goto_29
    sub-long/2addr p1, v0

    long-to-float p1, p1

    iget p2, p0, Lw0/a$a;->a:I

    int-to-float p2, p2

    div-float/2addr p1, p2

    invoke-static {p1, v2, v7}, Lw0/a;->b(FFF)F

    move-result p1

    const/high16 p2, 0x3f000000    # 0.5f

    mul-float p1, p1, p2

    return p1
.end method

###### Class w0.a.b (w0.a$b)
.class public final Lw0/a$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public final synthetic a:Lw0/a;


# direct methods
.method public constructor <init>(Lw0/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lw0/a$b;->a:Lw0/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 19

    move-object/from16 v0, p0

    iget-object v1, v0, Lw0/a$b;->a:Lw0/a;

    iget-object v2, v1, Lw0/a;->c:Landroid/view/View;

    iget-object v3, v1, Lw0/a;->a:Lw0/a$a;

    iget-boolean v4, v1, Lw0/a;->o:Z

    if-nez v4, :cond_d

    return-void

    :cond_d
    iget-boolean v4, v1, Lw0/a;->m:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_24

    iput-boolean v5, v1, Lw0/a;->m:Z

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v6

    iput-wide v6, v3, Lw0/a$a;->e:J

    const-wide/16 v8, -0x1

    iput-wide v8, v3, Lw0/a$a;->g:J

    iput-wide v6, v3, Lw0/a$a;->f:J

    const/high16 v4, 0x3f000000    # 0.5f

    iput v4, v3, Lw0/a$a;->h:F

    :cond_24
    iget-wide v6, v3, Lw0/a$a;->g:J

    const-wide/16 v8, 0x0

    cmp-long v4, v6, v8

    if-lez v4, :cond_3b

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v6

    iget-wide v10, v3, Lw0/a$a;->g:J

    iget v4, v3, Lw0/a$a;->i:I

    int-to-long v12, v4

    add-long/2addr v10, v12

    cmp-long v4, v6, v10

    if-lez v4, :cond_3b

    goto :goto_41

    :cond_3b
    invoke-virtual {v1}, Lw0/a;->e()Z

    move-result v4

    if-nez v4, :cond_44

    :goto_41
    iput-boolean v5, v1, Lw0/a;->o:Z

    return-void

    :cond_44
    iget-boolean v4, v1, Lw0/a;->n:Z

    if-eqz v4, :cond_5f

    iput-boolean v5, v1, Lw0/a;->n:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/4 v14, 0x3

    const/4 v15, 0x0

    move-wide v12, v10

    invoke-static/range {v10 .. v17}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {v4}, Landroid/view/MotionEvent;->recycle()V

    :cond_5f
    iget-wide v4, v3, Lw0/a$a;->f:J

    cmp-long v6, v4, v8

    if-eqz v6, :cond_93

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lw0/a$a;->a(J)F

    move-result v6

    const/high16 v7, -0x3f800000    # -4.0f

    mul-float v7, v7, v6

    mul-float v7, v7, v6

    const/high16 v8, 0x40800000    # 4.0f

    mul-float v6, v6, v8

    add-float/2addr v6, v7

    iget-wide v7, v3, Lw0/a$a;->f:J

    sub-long v7, v4, v7

    iput-wide v4, v3, Lw0/a$a;->f:J

    long-to-float v4, v7

    mul-float v4, v4, v6

    iget v3, v3, Lw0/a$a;->d:F

    mul-float v4, v4, v3

    float-to-int v3, v4

    check-cast v1, Lw0/d;

    iget-object v1, v1, Lw0/d;->r:Landroid/widget/ListView;

    invoke-virtual {v1, v3}, Landroid/widget/AbsListView;->scrollListBy(I)V

    sget-object v1, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v0}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    return-void

    :cond_93
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Cannot compute scroll delta before calling start()"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
