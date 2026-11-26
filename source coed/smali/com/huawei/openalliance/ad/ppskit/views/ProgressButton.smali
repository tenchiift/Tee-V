###### Class com.huawei.openalliance.ad.ppskit.views.ProgressButton (com.huawei.openalliance.ad.ppskit.views.ProgressButton)
.class public Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;
.super Landroid/view/View;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/huawei/openalliance/ad/ppskit/yj;


# static fields
.field private static final d:Ljava/lang/String; = "ProgressButton"

.field private static final e:I = 0x9

.field private static final f:Ljava/lang/String; = "..."

.field private static final g:I = 0x2710

.field private static final h:I = 0x1

.field private static final i:I = 0x2

.field private static final j:I = 0x3


# instance fields
.field private A:J

.field private final B:[B

.field private C:Landroid/graphics/Paint;

.field private D:Z

.field private E:Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$a;

.field private F:I

.field private G:I

.field private H:I

.field private I:I

.field private J:Z

.field a:Ljava/lang/String;

.field b:I

.field c:I

.field private k:Landroid/graphics/Rect;

.field private l:Landroid/graphics/Paint;

.field private m:I

.field private n:Ljava/lang/CharSequence;

.field private o:Z

.field private p:Z

.field private q:I

.field private r:I

.field private s:I

.field private t:I

.field private u:F

.field private v:Ljava/lang/Float;

.field private w:I

.field private x:I

.field private y:Landroid/graphics/drawable/Drawable;

.field private z:Landroid/graphics/drawable/Drawable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->c()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const v0, 0x1010077

    invoke-direct {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->c()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->c()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 6

    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->k:Landroid/graphics/Rect;

    const/4 p3, 0x0

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->o:Z

    const/4 p4, 0x1

    iput-boolean p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->p:Z

    const/4 p4, -0x1

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->t:I

    const/high16 v0, 0x41400000    # 12.0f

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->u:F

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->v:Ljava/lang/Float;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a:Ljava/lang/String;

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->b:I

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->c:I

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->w:I

    const/16 p4, 0x64

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->x:I

    new-array p4, p3, [B

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->J:Z

    invoke-virtual {p0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->c()V

    return-void
.end method

.method private a(Ljava/lang/CharSequence;F)F
    .registers 9

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "ProgressButton"

    const-string v4, "startSize:%s"

    invoke-static {v0, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->getPaddingSize()I

    move-result v2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->getButtonSize()I

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;F)I

    move-result p2

    :goto_21
    const/16 v5, 0x9

    if-le p2, v5, :cond_2e

    invoke-direct {p0, p1, p2, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(Ljava/lang/CharSequence;III)Z

    move-result v5

    if-nez v5, :cond_2e

    add-int/lit8 p2, p2, -0x1

    goto :goto_21

    :cond_2e
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    int-to-float p2, p2

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p2, v1, v3

    const-string p2, "resultSize:%s"

    invoke-static {v0, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return p1
.end method

.method private a(III)I
    .registers 4

    if-gtz p1, :cond_3

    move p1, p2

    :cond_3
    iget-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->J:Z

    if-eqz p2, :cond_c

    if-lez p3, :cond_c

    if-ge p1, p3, :cond_c

    return p3

    :cond_c
    return p1
.end method

.method private a(Ljava/lang/CharSequence;II)Ljava/lang/CharSequence;
    .registers 9

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    sub-int/2addr p2, p3

    int-to-double p2, p2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->getPromptRect()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-double v1, v1

    div-double/2addr p2, v1

    int-to-double v1, v0

    mul-double p2, p2, v1

    invoke-static {p2, p3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p2

    double-to-int p2, p2

    iget p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->m:I

    mul-int p3, p3, v0

    int-to-double v1, p3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->getPromptRect()Landroid/graphics/Rect;

    move-result-object p3

    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result p3

    int-to-double v3, p3

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int p3, v1

    sub-int v1, v0, p2

    sub-int v2, v1, p3

    const/4 v3, 0x0

    if-lez v2, :cond_53

    add-int/2addr p2, p3

    sub-int/2addr v0, p2

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "..."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_53
    if-lez v1, :cond_5d

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_5d
    return-object p1
.end method

.method private a(II)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->y:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_e

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, p1, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_e

    :catchall_c
    move-exception p1

    goto :goto_10

    :cond_e
    :goto_e
    monitor-exit v0

    return-void

    :goto_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_c

    throw p1
.end method

.method private a(ILandroid/view/ViewGroup$LayoutParams;)V
    .registers 7

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->q:I

    if-le p1, v0, :cond_23

    if-lez v0, :cond_23

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->n:Ljava/lang/CharSequence;

    invoke-direct {p0, v1, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(Ljava/lang/CharSequence;II)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->n:Ljava/lang/CharSequence;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->l:Landroid/graphics/Paint;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->n:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->k:Landroid/graphics/Rect;

    const/4 v3, 0x0

    invoke-virtual {v0, p1, v3, v1, v2}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->q:I

    goto :goto_28

    :cond_23
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->r:I

    if-ge p1, v0, :cond_28

    move p1, v0

    :cond_28
    :goto_28
    iput p1, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    return-void
.end method

.method private a(IZZ)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->x:I

    if-lez v1, :cond_b

    int-to-float p1, p1

    int-to-float v1, v1

    div-float/2addr p1, v1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->z:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_1c

    const v2, 0x461c4000    # 10000.0f

    mul-float v2, v2, p1

    float-to-int v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    goto :goto_1f

    :catchall_1a
    move-exception p1

    goto :goto_26

    :cond_1c
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :goto_1f
    if-eqz p3, :cond_24

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(FZ)V

    :cond_24
    monitor-exit v0

    return-void

    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_1a

    throw p1
.end method

.method private a(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    if-eqz p2, :cond_c7

    :try_start_5
    sget-object v1, Lga/d;->i:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v1
    :try_end_b
    .catchall {:try_start_5 .. :try_end_b} :catchall_33

    const v2, 0x10100f5

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    :try_start_11
    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, p2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v5

    const/4 p1, -0x2

    invoke-virtual {v5, v4, p1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->s:I

    const-string p2, "ProgressButton"

    const-string v2, "layoutHeight: %s"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v6, v3, [Ljava/lang/Object;

    aput-object p1, v6, v4

    invoke-static {p2, v2, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2f
    .catchall {:try_start_11 .. :try_end_2f} :catchall_36

    :goto_2f
    :try_start_2f
    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_33

    goto :goto_4d

    :catchall_33
    move-exception p1

    goto/16 :goto_c9

    :catchall_36
    move-exception p1

    :try_start_37
    const-string p2, "ProgressButton"

    const-string v2, "get layout height ex: %s"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v6, v3, [Ljava/lang/Object;

    aput-object p1, v6, v4

    invoke-static {p2, v2, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_4a
    .catchall {:try_start_37 .. :try_end_4a} :catchall_c0

    if-eqz v5, :cond_4d

    goto :goto_2f

    :cond_4d
    :goto_4d
    :try_start_4d
    invoke-virtual {v1, v4, v4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->o:Z

    const/4 p1, 0x4

    invoke-virtual {v1, p1, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->p:Z

    const/4 p1, 0x2

    invoke-virtual {v1, p1, v4}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->q:I

    const/4 p1, 0x3

    invoke-virtual {v1, p1, v4}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->r:I

    const/4 p1, 0x7

    const/4 p2, 0x0

    invoke-virtual {v1, p1, p2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->u:F

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->setOriginTextSize(Ljava/lang/Float;)V

    const/4 p1, 0x6

    const/4 p2, -0x1

    invoke-virtual {v1, p1, p2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->t:I

    invoke-virtual {v1, v3}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a:Ljava/lang/String;

    const/4 p1, 0x5

    invoke-virtual {v1, p1, p2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->c:I

    const/16 p1, 0x8

    invoke-virtual {v1, p1, p2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->b:I
    :try_end_94
    .catch Ljava/lang/RuntimeException; {:try_start_4d .. :try_end_94} :catch_a0
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_94} :catch_97
    .catchall {:try_start_4d .. :try_end_94} :catchall_95

    goto :goto_9c

    :catchall_95
    move-exception p1

    goto :goto_bc

    :catch_97
    :try_start_97
    const-string p1, "ProgressButton"

    const-string p2, "initButtonAttr error"
    :try_end_9b
    .catchall {:try_start_97 .. :try_end_9b} :catchall_95

    goto :goto_a4

    :goto_9c
    :try_start_9c
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V
    :try_end_9f
    .catchall {:try_start_9c .. :try_end_9f} :catchall_33

    goto :goto_a8

    :catch_a0
    :try_start_a0
    const-string p1, "ProgressButton"

    const-string p2, "initButtonAttr RuntimeException"

    :goto_a4
    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a7
    .catchall {:try_start_a0 .. :try_end_a7} :catchall_95

    goto :goto_9c

    :goto_a8
    :try_start_a8
    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->s:I

    if-gtz p1, :cond_c7

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->u:F

    float-to-int p1, p1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result p2

    add-int/2addr p1, p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result p2

    add-int/2addr p1, p2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->s:I

    goto :goto_c7

    :goto_bc
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    throw p1

    :catchall_c0
    move-exception p1

    if-eqz v5, :cond_c6

    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    :cond_c6
    throw p1

    :cond_c7
    :goto_c7
    monitor-exit v0

    return-void

    :goto_c9
    monitor-exit v0
    :try_end_ca
    .catchall {:try_start_a8 .. :try_end_ca} :catchall_33

    throw p1
.end method

.method private a(Landroid/graphics/Canvas;)V
    .registers 11

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->n:Ljava/lang/CharSequence;

    if-eqz v0, :cond_4e

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_4e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->n:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->k:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerX()I

    move-result v2

    sub-int/2addr v0, v2

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->J:Z

    if-eqz v2, :cond_34

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->G:I

    if-ge v0, v2, :cond_34

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->getTextStart()I

    move-result v0

    goto :goto_34

    :catchall_31
    move-exception v0

    move-object p1, v0

    goto :goto_50

    :cond_34
    :goto_34
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->k:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->centerY()I

    move-result v4

    sub-int/2addr v2, v4

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    int-to-float v6, v0

    int-to-float v7, v2

    iget-object v8, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->l:Landroid/graphics/Paint;

    const/4 v4, 0x0

    move-object v2, p1

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    :cond_4e
    monitor-exit v1

    return-void

    :goto_50
    monitor-exit v1
    :try_end_51
    .catchall {:try_start_3 .. :try_end_51} :catchall_31

    throw p1
.end method

.method private a(Landroid/graphics/Typeface;I)V
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-lez p2, :cond_32

    if-nez p1, :cond_b

    invoke-static {p2}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object p1

    goto :goto_f

    :cond_b
    invoke-static {p1, p2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    :goto_f
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->setPaintTypeface(Landroid/graphics/Typeface;)V

    if-eqz p1, :cond_19

    invoke-virtual {p1}, Landroid/graphics/Typeface;->getStyle()I

    move-result p1

    goto :goto_1a

    :cond_19
    const/4 p1, 0x0

    :goto_1a
    not-int p1, p1

    and-int/2addr p1, p2

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->l:Landroid/graphics/Paint;

    and-int/lit8 v2, p1, 0x1

    if-eqz v2, :cond_23

    const/4 v1, 0x1

    :cond_23
    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->l:Landroid/graphics/Paint;

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_2e

    const/high16 v0, -0x41800000    # -0.25f

    :cond_2e
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setTextSkewX(F)V

    return-void

    :cond_32
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->l:Landroid/graphics/Paint;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->l:Landroid/graphics/Paint;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setTextSkewX(F)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->setPaintTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method

.method private a(Ljava/lang/String;II)V
    .registers 6

    const-string v0, "setTypefaceFromAttrs"

    const-string v1, "ProgressButton"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_1d

    invoke-static {p1, p3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    if-eqz p1, :cond_1e

    const-string p2, "setTypeface"

    invoke-static {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->setPaintTypeface(Landroid/graphics/Typeface;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->l:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-void

    :cond_1d
    const/4 p1, 0x0

    :cond_1e
    const/4 v0, 0x1

    if-eq p2, v0, :cond_2e

    const/4 v0, 0x2

    if-eq p2, v0, :cond_2b

    const/4 v0, 0x3

    if-eq p2, v0, :cond_28

    goto :goto_30

    :cond_28
    sget-object p1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    goto :goto_30

    :cond_2b
    sget-object p1, Landroid/graphics/Typeface;->SERIF:Landroid/graphics/Typeface;

    goto :goto_30

    :cond_2e
    sget-object p1, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    :goto_30
    invoke-direct {p0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(Landroid/graphics/Typeface;I)V

    return-void
.end method

.method private a(Landroid/graphics/drawable/Drawable;)Z
    .registers 4

    const/4 v0, 0x0

    if-eqz p1, :cond_20

    instance-of v1, p1, Landroid/graphics/drawable/LayerDrawable;

    if-nez v1, :cond_8

    goto :goto_20

    :cond_8
    check-cast p1, Landroid/graphics/drawable/LayerDrawable;

    const v1, 0x102000d

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_14

    return v0

    :cond_14
    instance-of v1, p1, Lcom/huawei/openalliance/ad/ppskit/views/f;

    if-nez v1, :cond_1d

    instance-of p1, p1, Lcom/huawei/openalliance/ad/ppskit/views/g;

    if-nez p1, :cond_1d

    return v0

    :cond_1d
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->D:Z

    return p1

    :cond_20
    :goto_20
    return v0
.end method

.method private a(Ljava/lang/CharSequence;III)Z
    .registers 10

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    int-to-float p2, p2

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d(Landroid/content/Context;F)I

    move-result p2

    int-to-float p2, p2

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "ProgressButton"

    const-string v4, "currentSize:%s"

    invoke-static {v0, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v4, v1, [Ljava/lang/Object;

    aput-object v2, v4, v3

    const-string v2, "buttonSize:%s"

    invoke-static {v0, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-gez p4, :cond_2b

    return v1

    :cond_2b
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->C:Landroid/graphics/Paint;

    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->C:Landroid/graphics/Paint;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->k:Landroid/graphics/Rect;

    invoke-virtual {p2, v2, v3, p1, v4}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->k:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    add-int/2addr p1, p3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p2, v2, v3

    aput-object p3, v2, v1

    const-string p2, "textWidth:%s, btnWidth:%s"

    invoke-static {v0, p2, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-gt p1, p4, :cond_5d

    return v1

    :cond_5d
    return v3
.end method

.method private b(ILandroid/view/ViewGroup$LayoutParams;)V
    .registers 6

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-gtz v0, :cond_c

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->p:Z

    if-eqz v1, :cond_c

    iget v0, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    :cond_c
    if-le p1, v0, :cond_2b

    if-lez v0, :cond_2b

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->n:Ljava/lang/CharSequence;

    invoke-direct {p0, p2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(Ljava/lang/CharSequence;II)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->n:Ljava/lang/CharSequence;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->l:Landroid/graphics/Paint;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->n:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->k:Landroid/graphics/Rect;

    const/4 v2, 0x0

    invoke-virtual {p2, p1, v2, v0, v1}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    return-void

    :cond_2b
    if-gtz v0, :cond_33

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->p:Z

    if-eqz v0, :cond_33

    iput p1, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    :cond_33
    return-void
.end method

.method private b(IZ)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_4
    invoke-direct {p0, p1, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(IZZ)V

    monitor-exit v0

    return-void

    :catchall_9
    move-exception p1

    monitor-exit v0
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_9

    throw p1
.end method

.method private c()V
    .registers 6

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->l:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->l:Landroid/graphics/Paint;

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->u:F

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->l:Landroid/graphics/Paint;

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->t:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->C:Landroid/graphics/Paint;

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->u:F

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->c:I

    const/4 v2, -0x1

    if-eq v0, v2, :cond_2d

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a:Ljava/lang/String;

    :cond_2d
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a:Ljava/lang/String;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->b:I

    invoke-direct {p0, v2, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(Ljava/lang/String;II)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setClickable(Z)V

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->u:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x3

    const-string v4, "..."

    invoke-virtual {v0, v4, v2, v3, v1}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->m:I

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->l()Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->D:Z

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->F:I

    return-void
.end method

.method private d()V
    .registers 8

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->J:Z

    if-nez v0, :cond_5

    goto :goto_10

    :cond_5
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->s:I

    if-lez v0, :cond_a

    goto :goto_e

    :cond_a
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    :goto_e
    if-gtz v0, :cond_11

    :goto_10
    return-void

    :cond_11
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->F:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ge v0, v1, :cond_19

    const/4 v1, 0x1

    goto :goto_1a

    :cond_19
    const/4 v1, 0x0

    :goto_1a
    if-eqz v1, :cond_1f

    const/16 v4, 0x18

    goto :goto_21

    :cond_1f
    const/16 v4, 0x24

    :goto_21
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    int-to-float v4, v4

    invoke-static {v5, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v4

    iput v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->G:I

    const/16 v4, 0x8

    if-eqz v1, :cond_33

    const/16 v5, 0x8

    goto :goto_35

    :cond_33
    const/16 v5, 0x10

    :goto_35
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    int-to-float v5, v5

    invoke-static {v6, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v5

    iput v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->H:I

    if-eqz v1, :cond_43

    const/4 v4, 0x4

    :cond_43
    const/4 v1, 0x2

    div-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const/16 v6, 0xc

    int-to-float v6, v6

    invoke-static {v5, v6}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v5

    div-int/2addr v5, v1

    add-int/2addr v5, v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    int-to-float v4, v4

    invoke-static {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v0

    add-int/2addr v0, v5

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->I:I

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->H:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->I:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v2

    aput-object v4, v1, v3

    const-string v0, "ProgressButton"

    const-string v2, "update text safe padding, start: %s, end: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private e()V
    .registers 6

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->u:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x3

    const-string v4, "..."

    invoke-virtual {v0, v4, v2, v3, v1}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->m:I

    return-void
.end method

.method private f()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->y:Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_19

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v2

    if-eqz v2, :cond_19

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->y:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    goto :goto_19

    :catchall_17
    move-exception v1

    goto :goto_1b

    :cond_19
    :goto_19
    monitor-exit v0

    return-void

    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_17

    throw v1
.end method

.method private getButtonSize()I
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->o:Z

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-gtz v1, :cond_11

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    return v0

    :cond_11
    return v1

    :cond_12
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->q:I

    return v0
.end method

.method private getPaddingSize()I
    .registers 5

    invoke-virtual {p0}, Landroid/view/View;->getPaddingStart()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->H:I

    invoke-direct {p0, v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(III)I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingEnd()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->I:I

    invoke-direct {p0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(III)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method private getTextStart()I
    .registers 5

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->l()Z

    move-result v0

    if-eqz v0, :cond_9

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->I:I

    return v0

    :cond_9
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->k:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->G:I

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->H:I

    if-ge v0, v1, :cond_1e

    move v0, v1

    :cond_1e
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "ProgressButton"

    const-string v3, "safeTextStart: %s"

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method

.method private setOriginTextSize(Ljava/lang/Float;)V
    .registers 4

    if-eqz p1, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->v:Ljava/lang/Float;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_11

    :cond_f
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->v:Ljava/lang/Float;

    :cond_11
    return-void
.end method


# virtual methods
.method public a(FZ)V
    .registers 3

    return-void
.end method

.method public final a(I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->w:I

    add-int/2addr v1, p1

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->setProgress(I)V

    monitor-exit v0

    return-void

    :catchall_b
    move-exception p1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p1
.end method

.method public a(IZ)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->x:I

    if-le p1, v1, :cond_8

    move p1, v1

    :cond_8
    if-gez p1, :cond_b

    const/4 p1, 0x0

    :cond_b
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->w:I

    if-eq p1, v1, :cond_17

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->w:I

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->b(IZ)V

    goto :goto_17

    :catchall_15
    move-exception p1

    goto :goto_19

    :cond_17
    :goto_17
    monitor-exit v0

    return-void

    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_15

    throw p1
.end method

.method public a(Landroid/graphics/drawable/Drawable;I)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->y:Landroid/graphics/drawable/Drawable;

    const/4 v2, 0x0

    if-eqz v1, :cond_12

    if-eq p1, v1, :cond_12

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    const/4 v1, 0x1

    goto :goto_13

    :catchall_10
    move-exception p1

    goto :goto_3c

    :cond_12
    const/4 v1, 0x0

    :goto_13
    if-eqz p1, :cond_18

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    :cond_18
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->y:Landroid/graphics/drawable/Drawable;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->z:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_37

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(II)V

    if-gez p2, :cond_2c

    const/4 p2, 0x0

    :cond_2c
    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->x:I

    if-le p2, p1, :cond_31

    move p2, p1

    :cond_31
    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->w:I

    invoke-direct {p0, p2, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(IZZ)V

    goto :goto_3a

    :cond_37
    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->setProgress(I)V

    :goto_3a
    monitor-exit v0

    return-void

    :goto_3c
    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_3 .. :try_end_3d} :catchall_10

    throw p1
.end method

.method public a(Ljava/lang/CharSequence;Z)V
    .registers 3

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->J:Z

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public a()Z
    .registers 6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->A:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1f4

    cmp-long v4, v0, v2

    if-gez v4, :cond_f

    const/4 v0, 0x1

    return v0

    :cond_f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->A:J

    const/4 v0, 0x0

    return v0
.end method

.method public b()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->n:Ljava/lang/CharSequence;

    if-eqz v1, :cond_4c

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_e

    goto :goto_4c

    :cond_e
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->l:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->n:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->n:Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->k:Landroid/graphics/Rect;

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    invoke-virtual {p0}, Landroid/view/View;->getPaddingStart()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->H:I

    invoke-direct {p0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(III)I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingEnd()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->I:I

    invoke-direct {p0, v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(III)I

    move-result v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->k:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    add-int/2addr v3, v1

    add-int/2addr v3, v2

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-nez v1, :cond_50

    :cond_4c
    :goto_4c
    monitor-exit v0

    return-void

    :catchall_4e
    move-exception v1

    goto :goto_88

    :cond_50
    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->s:I

    if-lez v2, :cond_56

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_56
    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-gtz v2, :cond_69

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->u:F

    float-to-int v2, v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    add-int/2addr v2, v4

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    add-int/2addr v2, v4

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_69
    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->o:Z

    if-eqz v2, :cond_74

    invoke-direct {p0, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->b(ILandroid/view/ViewGroup$LayoutParams;)V

    :goto_70
    invoke-virtual {p0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_7c

    :cond_74
    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v3, v2, :cond_7c

    invoke-direct {p0, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_70

    :cond_7c
    :goto_7c
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->E:Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$a;

    if-eqz v2, :cond_4c

    iget v3, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-interface {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$a;->a(II)V

    goto :goto_4c

    :goto_88
    monitor-exit v0
    :try_end_89
    .catchall {:try_start_3 .. :try_end_89} :catchall_4e

    throw v1
.end method

.method public drawableStateChanged()V
    .registers 3

    const-string v0, "ProgressButton"

    const-string v1, "drawableStateChanged"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0}, Landroid/view/View;->drawableStateChanged()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->f()V

    return-void
.end method

.method public getProgress()I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->w:I

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public getProgressDrawable()Landroid/graphics/drawable/Drawable;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->y:Landroid/graphics/drawable/Drawable;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public getPromptRect()Landroid/graphics/Rect;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->k:Landroid/graphics/Rect;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public getStatus()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getText()Ljava/lang/CharSequence;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->n:Ljava/lang/CharSequence;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public jumpDrawablesToCurrentState()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    :try_start_3
    invoke-super {p0}, Landroid/view/View;->jumpDrawablesToCurrentState()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->y:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_10

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    goto :goto_10

    :catchall_e
    move-exception v1

    goto :goto_12

    :cond_10
    :goto_10
    monitor-exit v0

    return-void

    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_e

    throw v1
.end method

.method public onClick(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    :try_start_3
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->z:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_10

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_10

    :catchall_e
    move-exception p1

    goto :goto_30

    :cond_10
    :goto_10
    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(Landroid/graphics/drawable/Drawable;)Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    const/high16 v2, -0x40800000    # -1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {p1, v2, v4, v1, v3}, Landroid/graphics/Canvas;->scale(FFFF)V

    :cond_2b
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(Landroid/graphics/Canvas;)V

    monitor-exit v0

    return-void

    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_3 .. :try_end_31} :catchall_e

    throw p1
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .registers 3

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;

    invoke-virtual {p1}, Landroid/view/AbsSavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    iget p1, p1, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;->a:I

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->setProgress(I)V

    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    :try_start_3
    invoke-super {p0}, Landroid/view/View;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;->a(Landroid/os/Parcelable;)Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;

    move-result-object v1

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->w:I

    iput v2, v1, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;->a:I

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public onSizeChanged(IIII)V
    .registers 5

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(II)V

    return-void
.end method

.method public setFixedWidth(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->o:Z

    return-void
.end method

.method public setFontFamily(Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a:Ljava/lang/String;

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->b:I

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->c:I

    invoke-direct {p0, p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(Ljava/lang/String;II)V

    return-void
.end method

.method public setMax(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    const/4 v1, 0x0

    if-gez p1, :cond_7

    const/4 p1, 0x0

    :cond_7
    :try_start_7
    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->x:I

    if-eq p1, v2, :cond_1e

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->x:I

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->w:I

    if-le v2, p1, :cond_19

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->w:I

    goto :goto_19

    :catchall_17
    move-exception p1

    goto :goto_20

    :cond_19
    :goto_19
    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->w:I

    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->b(IZ)V

    :cond_1e
    monitor-exit v0

    return-void

    :goto_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_7 .. :try_end_21} :catchall_17

    throw p1
.end method

.method public setMaxWidth(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    :try_start_3
    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->q:I

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method public setMinWidth(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    :try_start_3
    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->r:I

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method public setPaintTypeface(Landroid/graphics/Typeface;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->l:Landroid/graphics/Paint;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    monitor-exit v0

    return-void

    :catchall_a
    move-exception p1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p1
.end method

.method public setProgress(I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_4
    invoke-virtual {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(IZ)V

    monitor-exit v0

    return-void

    :catchall_9
    move-exception p1

    monitor-exit v0
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_9

    throw p1
.end method

.method public setProgressDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(Landroid/graphics/drawable/Drawable;I)V

    return-void
.end method

.method public setResetListener(Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->E:Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$a;

    return-void
.end method

.method public setResetWidth(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->p:Z

    return-void
.end method

.method public setText(Ljava/lang/CharSequence;)V
    .registers 7

    const-string v0, "ProgressButton"

    const-string v1, "setText:%s, need safepadding: %s"

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->J:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const/4 v4, 0x1

    aput-object v2, v3, v4

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    :try_start_19
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->d()V

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->n:Ljava/lang/CharSequence;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->v:Ljava/lang/Float;

    if-eqz v1, :cond_35

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    goto :goto_37

    :catchall_33
    move-exception p1

    goto :goto_70

    :cond_35
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->u:F

    :goto_37
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->n:Ljava/lang/CharSequence;

    invoke-direct {p0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->a(Ljava/lang/CharSequence;F)F

    move-result v1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_54

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->u:F

    sub-float p1, v1, p1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v2, 0x3f000000    # 0.5f

    cmpl-float p1, p1, v2

    if-ltz p1, :cond_54

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->setTextSize(F)V

    :cond_54
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p1

    if-gtz p1, :cond_68

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->p:Z

    if-eqz p1, :cond_5f

    goto :goto_68

    :cond_5f
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_6b

    :cond_68
    :goto_68
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->b()V

    :goto_6b
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    monitor-exit v0

    return-void

    :goto_70
    monitor-exit v0
    :try_end_71
    .catchall {:try_start_19 .. :try_end_71} :catchall_33

    throw p1
.end method

.method public setTextColor(I)V
    .registers 3

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->t:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->l:Landroid/graphics/Paint;

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    :cond_9
    return-void
.end method

.method public setTextSize(F)V
    .registers 3

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->u:F

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->setOriginTextSize(Ljava/lang/Float;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->l:Landroid/graphics/Paint;

    if-eqz p1, :cond_18

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->l:Landroid/graphics/Paint;

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->u:F

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    :cond_18
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->e()V

    return-void
.end method

.method public verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->B:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->y:Landroid/graphics/drawable/Drawable;

    if-eq p1, v1, :cond_12

    invoke-super {p0, p1}, Landroid/view/View;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result p1

    if-eqz p1, :cond_e

    goto :goto_12

    :cond_e
    const/4 p1, 0x0

    goto :goto_13

    :catchall_10
    move-exception p1

    goto :goto_15

    :cond_12
    :goto_12
    const/4 p1, 0x1

    :goto_13
    monitor-exit v0

    return p1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_10

    throw p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.ProgressButton.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.ProgressButton$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "ProgressButton"

    const-string v1, "view post, resetButtonSize"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->b()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.ProgressButton.SavedState (com.huawei.openalliance.ad.ppskit.views.ProgressButton$SavedState)
.class public final Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;
.super Landroid/view/View$BaseSavedState;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SavedState"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;",
            ">;"
        }
    .end annotation
.end field

.field private static b:Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;


# instance fields
.field a:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState$1;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState$1;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcel;)V

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;->a:I

    return-void
.end method

.method public synthetic constructor <init>(Landroid/os/Parcel;Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcelable;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcelable;)V

    return-void
.end method

.method public static a(Landroid/os/Parcelable;)Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;->b:Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;

    if-nez v0, :cond_b

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;-><init>(Landroid/os/Parcelable;)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;->b:Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;

    :cond_b
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;->b:Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;

    return-object p0
.end method


# virtual methods
.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/view/View$BaseSavedState;->writeToParcel(Landroid/os/Parcel;I)V

    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;->a:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.ProgressButton.SavedState.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.ProgressButton$SavedState$1)
.class final Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;",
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
.method public a(Landroid/os/Parcel;)Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;-><init>(Landroid/os/Parcel;Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$1;)V

    return-object v0
.end method

.method public a(I)[Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;
    .registers 2

    new-array p1, p1, [Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;

    return-object p1
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState$1;->a(Landroid/os/Parcel;)Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;

    move-result-object p1

    return-object p1
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState$1;->a(I)[Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$SavedState;

    move-result-object p1

    return-object p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.ProgressButton.a (com.huawei.openalliance.ad.ppskit.views.ProgressButton$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(II)V
.end method
