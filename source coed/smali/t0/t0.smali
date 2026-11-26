###### Class t0.t0 (t0.t0)
.class public final Lt0/t0;
.super Ljava/lang/Object;


# instance fields
.field public a:Lt0/t0$e;


# direct methods
.method public constructor <init>(ILandroid/view/animation/Interpolator;J)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_15

    new-instance v0, Lt0/t0$d;

    invoke-static {p1, p2, p3, p4}, Lt0/u0;->a(ILandroid/view/animation/Interpolator;J)Landroid/view/WindowInsetsAnimation;

    move-result-object p1

    invoke-direct {v0, p1}, Lt0/t0$d;-><init>(Landroid/view/WindowInsetsAnimation;)V

    iput-object v0, p0, Lt0/t0;->a:Lt0/t0$e;

    return-void

    :cond_15
    new-instance v0, Lt0/t0$c;

    invoke-direct {v0, p1, p2, p3, p4}, Lt0/t0$e;-><init>(ILandroid/view/animation/Interpolator;J)V

    iput-object v0, p0, Lt0/t0;->a:Lt0/t0$e;

    return-void
.end method

###### Class t0.t0.a (t0.t0$a)
.class public final Lt0/t0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ll0/b;

.field public final b:Ll0/b;


# direct methods
.method public constructor <init>(Landroid/view/WindowInsetsAnimation$Bounds;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lt0/t0$d;->g(Landroid/view/WindowInsetsAnimation$Bounds;)Ll0/b;

    move-result-object v0

    iput-object v0, p0, Lt0/t0$a;->a:Ll0/b;

    invoke-static {p1}, Lt0/t0$d;->f(Landroid/view/WindowInsetsAnimation$Bounds;)Ll0/b;

    move-result-object p1

    iput-object p1, p0, Lt0/t0$a;->b:Ll0/b;

    return-void
.end method

.method public constructor <init>(Ll0/b;Ll0/b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt0/t0$a;->a:Ll0/b;

    iput-object p2, p0, Lt0/t0$a;->b:Ll0/b;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Bounds{lower="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lt0/t0$a;->a:Ll0/b;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " upper="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lt0/t0$a;->b:Ll0/b;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class t0.t0.b (t0.t0$b)
.class public abstract Lt0/t0$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "b"
.end annotation


# instance fields
.field public a:Lt0/x0;


# virtual methods
.method public abstract a(Lt0/t0;)V
.end method

.method public abstract b(Lt0/t0;)V
.end method

.method public abstract c(Lt0/x0;Ljava/util/List;)Lt0/x0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lt0/x0;",
            "Ljava/util/List<",
            "Lt0/t0;",
            ">;)",
            "Lt0/x0;"
        }
    .end annotation
.end method

.method public abstract d(Lt0/t0;Lt0/t0$a;)Lt0/t0$a;
.end method

###### Class t0.t0.c (t0.t0$c)
.class public final Lt0/t0$c;
.super Lt0/t0$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lt0/t0$c$a;
    }
.end annotation


# static fields
.field public static final e:Landroid/view/animation/PathInterpolator;

.field public static final f:Ll1/a;

.field public static final g:Landroid/view/animation/DecelerateInterpolator;

.field public static final h:Landroid/view/animation/AccelerateInterpolator;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3f8ccccd    # 1.1f

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v3, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lt0/t0$c;->e:Landroid/view/animation/PathInterpolator;

    new-instance v0, Ll1/a;

    invoke-direct {v0}, Ll1/a;-><init>()V

    sput-object v0, Lt0/t0$c;->f:Ll1/a;

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    sput-object v0, Lt0/t0$c;->g:Landroid/view/animation/DecelerateInterpolator;

    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0, v1}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    sput-object v0, Lt0/t0$c;->h:Landroid/view/animation/AccelerateInterpolator;

    return-void
.end method

.method public static f(Landroid/view/View;Lt0/t0;)V
    .registers 4

    invoke-static {p0}, Lt0/t0$c;->k(Landroid/view/View;)Lt0/t0$b;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-virtual {v0, p1}, Lt0/t0$b;->a(Lt0/t0;)V

    return-void

    :cond_a
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_21

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :goto_11
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_21

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lt0/t0$c;->f(Landroid/view/View;Lt0/t0;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    :cond_21
    return-void
.end method

.method public static g(Landroid/view/View;Lt0/t0;Lt0/x0;Z)V
    .registers 6

    invoke-static {p0}, Lt0/t0$c;->k(Landroid/view/View;)Lt0/t0$b;

    move-result-object v0

    if-eqz v0, :cond_e

    iput-object p2, v0, Lt0/t0$b;->a:Lt0/x0;

    if-nez p3, :cond_e

    invoke-virtual {v0, p1}, Lt0/t0$b;->b(Lt0/t0;)V

    const/4 p3, 0x1

    :cond_e
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_25

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :goto_15
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_25

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1, p2, p3}, Lt0/t0$c;->g(Landroid/view/View;Lt0/t0;Lt0/x0;Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    :cond_25
    return-void
.end method

.method public static h(Landroid/view/View;Lt0/x0;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lt0/x0;",
            "Ljava/util/List<",
            "Lt0/t0;",
            ">;)V"
        }
    .end annotation

    invoke-static {p0}, Lt0/t0$c;->k(Landroid/view/View;)Lt0/t0$b;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-virtual {v0, p1, p2}, Lt0/t0$b;->c(Lt0/x0;Ljava/util/List;)Lt0/x0;

    return-void

    :cond_a
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_21

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :goto_11
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_21

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1, p2}, Lt0/t0$c;->h(Landroid/view/View;Lt0/x0;Ljava/util/List;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    :cond_21
    return-void
.end method

.method public static i(Landroid/view/View;Lt0/t0;Lt0/t0$a;)V
    .registers 5

    invoke-static {p0}, Lt0/t0$c;->k(Landroid/view/View;)Lt0/t0$b;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-virtual {v0, p1, p2}, Lt0/t0$b;->d(Lt0/t0;Lt0/t0$a;)Lt0/t0$a;

    return-void

    :cond_a
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_21

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :goto_11
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_21

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1, p2}, Lt0/t0$c;->i(Landroid/view/View;Lt0/t0;Lt0/t0$a;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    :cond_21
    return-void
.end method

.method public static j(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 3

    const v0, 0x7f0a11a5

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_a

    return-object p1

    :cond_a
    invoke-virtual {p0, p1}, Landroid/view/View;->onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method

.method public static k(Landroid/view/View;)Lt0/t0$b;
    .registers 2

    const v0, 0x7f0a11b2

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Lt0/t0$c$a;

    if-eqz v0, :cond_10

    check-cast p0, Lt0/t0$c$a;

    iget-object p0, p0, Lt0/t0$c$a;->a:Lt0/t0$b;

    return-object p0

    :cond_10
    const/4 p0, 0x0

    return-object p0
.end method

###### Class t0.t0.c.a (t0.t0$c$a)
.class public final Lt0/t0$c$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Lt0/t0$b;

.field public b:Lt0/x0;


# direct methods
.method public constructor <init>(Landroid/view/View;Lt0/t0$b;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lt0/t0$c$a;->a:Lt0/t0$b;

    invoke-static {p1}, Lt0/i0;->i(Landroid/view/View;)Lt0/x0;

    move-result-object p1

    if-eqz p1, :cond_3f

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x22

    if-lt p2, v0, :cond_17

    new-instance p2, Lt0/x0$f;

    invoke-direct {p2, p1}, Lt0/x0$f;-><init>(Lt0/x0;)V

    goto :goto_3a

    :cond_17
    const/16 v0, 0x1f

    if-lt p2, v0, :cond_21

    new-instance p2, Lt0/x0$e;

    invoke-direct {p2, p1}, Lt0/x0$e;-><init>(Lt0/x0;)V

    goto :goto_3a

    :cond_21
    const/16 v0, 0x1e

    if-lt p2, v0, :cond_2b

    new-instance p2, Lt0/x0$d;

    invoke-direct {p2, p1}, Lt0/x0$d;-><init>(Lt0/x0;)V

    goto :goto_3a

    :cond_2b
    const/16 v0, 0x1d

    if-lt p2, v0, :cond_35

    new-instance p2, Lt0/x0$c;

    invoke-direct {p2, p1}, Lt0/x0$c;-><init>(Lt0/x0;)V

    goto :goto_3a

    :cond_35
    new-instance p2, Lt0/x0$b;

    invoke-direct {p2, p1}, Lt0/x0$b;-><init>(Lt0/x0;)V

    :goto_3a
    invoke-virtual {p2}, Lt0/x0$g;->b()Lt0/x0;

    move-result-object p1

    goto :goto_40

    :cond_3f
    const/4 p1, 0x0

    :goto_40
    iput-object p1, p0, Lt0/t0$c$a;->b:Lt0/x0;

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    invoke-virtual {v6}, Landroid/view/View;->isLaidOut()Z

    move-result v1

    if-nez v1, :cond_15

    invoke-static/range {p1 .. p2}, Lt0/x0;->g(Landroid/view/View;Landroid/view/WindowInsets;)Lt0/x0;

    move-result-object v1

    iput-object v1, v0, Lt0/t0$c$a;->b:Lt0/x0;

    invoke-static/range {p1 .. p2}, Lt0/t0$c;->j(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object v1

    return-object v1

    :cond_15
    invoke-static/range {p1 .. p2}, Lt0/x0;->g(Landroid/view/View;Landroid/view/WindowInsets;)Lt0/x0;

    move-result-object v3

    iget-object v1, v3, Lt0/x0;->a:Lt0/x0$o;

    iget-object v2, v0, Lt0/t0$c$a;->b:Lt0/x0;

    if-nez v2, :cond_25

    invoke-static {v6}, Lt0/i0;->i(Landroid/view/View;)Lt0/x0;

    move-result-object v2

    iput-object v2, v0, Lt0/t0$c$a;->b:Lt0/x0;

    :cond_25
    iget-object v2, v0, Lt0/t0$c$a;->b:Lt0/x0;

    if-nez v2, :cond_30

    iput-object v3, v0, Lt0/t0$c$a;->b:Lt0/x0;

    invoke-static/range {p1 .. p2}, Lt0/t0$c;->j(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object v1

    return-object v1

    :cond_30
    invoke-static {v6}, Lt0/t0$c;->k(Landroid/view/View;)Lt0/t0$b;

    move-result-object v2

    if-eqz v2, :cond_43

    iget-object v2, v2, Lt0/t0$b;->a:Lt0/x0;

    invoke-static {v2, v3}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_43

    invoke-static/range {p1 .. p2}, Lt0/t0$c;->j(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object v1

    return-object v1

    :cond_43
    const/4 v2, 0x1

    new-array v4, v2, [I

    new-array v5, v2, [I

    iget-object v7, v0, Lt0/t0$c$a;->b:Lt0/x0;

    const/4 v8, 0x1

    :goto_4b
    const/16 v9, 0x200

    if-gt v8, v9, :cond_9c

    invoke-virtual {v1, v8}, Lt0/x0$o;->f(I)Ll0/b;

    move-result-object v9

    iget-object v11, v7, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {v11, v8}, Lt0/x0$o;->f(I)Ll0/b;

    move-result-object v11

    iget v12, v9, Ll0/b;->a:I

    iget v13, v9, Ll0/b;->d:I

    iget v14, v9, Ll0/b;->c:I

    iget v9, v9, Ll0/b;->b:I

    iget v15, v11, Ll0/b;->a:I

    iget v2, v11, Ll0/b;->d:I

    const/16 v17, 0x0

    iget v10, v11, Ll0/b;->c:I

    iget v11, v11, Ll0/b;->b:I

    if-gt v12, v15, :cond_78

    if-gt v9, v11, :cond_78

    if-gt v14, v10, :cond_78

    if-le v13, v2, :cond_74

    goto :goto_78

    :cond_74
    move-object/from16 v18, v4

    const/4 v4, 0x0

    goto :goto_7b

    :cond_78
    :goto_78
    move-object/from16 v18, v4

    const/4 v4, 0x1

    :goto_7b
    if-lt v12, v15, :cond_86

    if-lt v9, v11, :cond_86

    if-lt v14, v10, :cond_86

    if-ge v13, v2, :cond_84

    goto :goto_86

    :cond_84
    const/4 v2, 0x0

    goto :goto_87

    :cond_86
    :goto_86
    const/4 v2, 0x1

    :goto_87
    if-eq v4, v2, :cond_96

    if-eqz v4, :cond_91

    aget v2, v18, v17

    or-int/2addr v2, v8

    aput v2, v18, v17

    goto :goto_96

    :cond_91
    aget v2, v5, v17

    or-int/2addr v2, v8

    aput v2, v5, v17

    :cond_96
    :goto_96
    shl-int/lit8 v8, v8, 0x1

    move-object/from16 v4, v18

    const/4 v2, 0x1

    goto :goto_4b

    :cond_9c
    move-object/from16 v18, v4

    const/16 v17, 0x0

    aget v2, v18, v17

    aget v4, v5, v17

    or-int v5, v2, v4

    if-nez v5, :cond_af

    iput-object v3, v0, Lt0/t0$c$a;->b:Lt0/x0;

    invoke-static/range {p1 .. p2}, Lt0/t0$c;->j(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object v1

    return-object v1

    :cond_af
    iget-object v7, v0, Lt0/t0$c$a;->b:Lt0/x0;

    and-int/lit8 v8, v2, 0x8

    if-eqz v8, :cond_b8

    sget-object v2, Lt0/t0$c;->e:Landroid/view/animation/PathInterpolator;

    goto :goto_ce

    :cond_b8
    and-int/lit8 v8, v4, 0x8

    if-eqz v8, :cond_bf

    sget-object v2, Lt0/t0$c;->f:Ll1/a;

    goto :goto_ce

    :cond_bf
    and-int/lit16 v2, v2, 0x207

    if-eqz v2, :cond_c6

    sget-object v2, Lt0/t0$c;->g:Landroid/view/animation/DecelerateInterpolator;

    goto :goto_ce

    :cond_c6
    and-int/lit16 v2, v4, 0x207

    if-eqz v2, :cond_cd

    sget-object v2, Lt0/t0$c;->h:Landroid/view/animation/AccelerateInterpolator;

    goto :goto_ce

    :cond_cd
    const/4 v2, 0x0

    :goto_ce
    new-instance v4, Lt0/t0;

    and-int/lit8 v8, v5, 0x8

    if-eqz v8, :cond_d7

    const-wide/16 v8, 0xa0

    goto :goto_d9

    :cond_d7
    const-wide/16 v8, 0xfa

    :goto_d9
    invoke-direct {v4, v5, v2, v8, v9}, Lt0/t0;-><init>(ILandroid/view/animation/Interpolator;J)V

    iget-object v2, v4, Lt0/t0;->a:Lt0/t0$e;

    const/4 v8, 0x0

    invoke-virtual {v2, v8}, Lt0/t0$e;->e(F)V

    const/4 v2, 0x2

    new-array v2, v2, [F

    fill-array-data v2, :array_170

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    iget-object v8, v4, Lt0/t0;->a:Lt0/t0$e;

    invoke-virtual {v8}, Lt0/t0$e;->b()J

    move-result-wide v8

    invoke-virtual {v2, v8, v9}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object v8

    invoke-virtual {v1, v5}, Lt0/x0$o;->f(I)Ll0/b;

    move-result-object v1

    iget-object v2, v7, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {v2, v5}, Lt0/x0$o;->f(I)Ll0/b;

    move-result-object v2

    iget v9, v1, Ll0/b;->a:I

    iget v10, v2, Ll0/b;->a:I

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    iget v10, v1, Ll0/b;->b:I

    iget v11, v2, Ll0/b;->b:I

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v12

    iget v13, v1, Ll0/b;->c:I

    iget v14, v2, Ll0/b;->c:I

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v15

    move/from16 v16, v5

    iget v5, v1, Ll0/b;->d:I

    move-object/from16 v18, v7

    iget v7, v2, Ll0/b;->d:I

    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v9, v12, v15, v0}, Ll0/b;->c(IIII)Ll0/b;

    move-result-object v0

    iget v1, v1, Ll0/b;->a:I

    iget v2, v2, Ll0/b;->a:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v10, v11}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v1, v2, v9, v5}, Ll0/b;->c(IIII)Ll0/b;

    move-result-object v1

    new-instance v7, Lt0/t0$a;

    invoke-direct {v7, v0, v1}, Lt0/t0$a;-><init>(Ll0/b;Ll0/b;)V

    const/4 v0, 0x0

    invoke-static {v6, v4, v3, v0}, Lt0/t0$c;->g(Landroid/view/View;Lt0/t0;Lt0/x0;Z)V

    new-instance v1, Lt0/t0$c$a$a;

    move-object v2, v4

    move/from16 v5, v16

    move-object/from16 v4, v18

    invoke-direct/range {v1 .. v6}, Lt0/t0$c$a$a;-><init>(Lt0/t0;Lt0/x0;Lt0/x0;ILandroid/view/View;)V

    invoke-virtual {v8, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v0, Lt0/t0$c$a$b;

    invoke-direct {v0, v6, v2}, Lt0/t0$c$a$b;-><init>(Landroid/view/View;Lt0/t0;)V

    invoke-virtual {v8, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v0, Lt0/t0$c$a$c;

    invoke-direct {v0, v6, v2, v7, v8}, Lt0/t0$c$a$c;-><init>(Landroid/view/View;Lt0/t0;Lt0/t0$a;Landroid/animation/ValueAnimator;)V

    invoke-static {v6, v0}, Lt0/w;->a(Landroid/view/View;Ljava/lang/Runnable;)V

    move-object/from16 v0, p0

    iput-object v3, v0, Lt0/t0$c$a;->b:Lt0/x0;

    invoke-static/range {p1 .. p2}, Lt0/t0$c;->j(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object v1

    return-object v1

    nop

    :array_170
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

###### Class t0.t0.c.a.C0357a (t0.t0$c$a$a)
.class public final Lt0/t0$c$a$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lt0/t0;

.field public final synthetic b:Lt0/x0;

.field public final synthetic c:Lt0/x0;

.field public final synthetic d:I

.field public final synthetic e:Landroid/view/View;


# direct methods
.method public constructor <init>(Lt0/t0;Lt0/x0;Lt0/x0;ILandroid/view/View;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt0/t0$c$a$a;->a:Lt0/t0;

    iput-object p2, p0, Lt0/t0$c$a$a;->b:Lt0/x0;

    iput-object p3, p0, Lt0/t0$c$a$a;->c:Lt0/x0;

    iput p4, p0, Lt0/t0$c$a$a;->d:I

    iput-object p5, p0, Lt0/t0$c$a$a;->e:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 16

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    iget-object v0, p0, Lt0/t0$c$a$a;->a:Lt0/t0;

    iget-object v1, v0, Lt0/t0;->a:Lt0/t0$e;

    invoke-virtual {v1, p1}, Lt0/t0$e;->e(F)V

    iget-object p1, p0, Lt0/t0$c$a$a;->b:Lt0/x0;

    iget-object v2, p1, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {v1}, Lt0/t0$e;->c()F

    move-result v1

    sget-object v3, Lt0/t0$c;->e:Landroid/view/animation/PathInterpolator;

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x22

    if-lt v3, v4, :cond_21

    new-instance v3, Lt0/x0$f;

    invoke-direct {v3, p1}, Lt0/x0$f;-><init>(Lt0/x0;)V

    goto :goto_44

    :cond_21
    const/16 v4, 0x1f

    if-lt v3, v4, :cond_2b

    new-instance v3, Lt0/x0$e;

    invoke-direct {v3, p1}, Lt0/x0$e;-><init>(Lt0/x0;)V

    goto :goto_44

    :cond_2b
    const/16 v4, 0x1e

    if-lt v3, v4, :cond_35

    new-instance v3, Lt0/x0$d;

    invoke-direct {v3, p1}, Lt0/x0$d;-><init>(Lt0/x0;)V

    goto :goto_44

    :cond_35
    const/16 v4, 0x1d

    if-lt v3, v4, :cond_3f

    new-instance v3, Lt0/x0$c;

    invoke-direct {v3, p1}, Lt0/x0$c;-><init>(Lt0/x0;)V

    goto :goto_44

    :cond_3f
    new-instance v3, Lt0/x0$b;

    invoke-direct {v3, p1}, Lt0/x0$b;-><init>(Lt0/x0;)V

    :goto_44
    const/4 p1, 0x1

    :goto_45
    const/16 v4, 0x200

    if-gt p1, v4, :cond_9d

    iget v4, p0, Lt0/t0$c$a$a;->d:I

    and-int/2addr v4, p1

    if-nez v4, :cond_56

    invoke-virtual {v2, p1}, Lt0/x0$o;->f(I)Ll0/b;

    move-result-object v4

    invoke-virtual {v3, p1, v4}, Lt0/x0$g;->c(ILl0/b;)V

    goto :goto_9a

    :cond_56
    invoke-virtual {v2, p1}, Lt0/x0$o;->f(I)Ll0/b;

    move-result-object v4

    iget-object v5, p0, Lt0/t0$c$a$a;->c:Lt0/x0;

    iget-object v5, v5, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {v5, p1}, Lt0/x0$o;->f(I)Ll0/b;

    move-result-object v5

    iget v6, v4, Ll0/b;->a:I

    iget v7, v5, Ll0/b;->a:I

    sub-int/2addr v6, v7

    int-to-float v6, v6

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float/2addr v7, v1

    mul-float v6, v6, v7

    float-to-double v8, v6

    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    add-double/2addr v8, v10

    double-to-int v6, v8

    iget v8, v4, Ll0/b;->b:I

    iget v9, v5, Ll0/b;->b:I

    sub-int/2addr v8, v9

    int-to-float v8, v8

    mul-float v8, v8, v7

    float-to-double v8, v8

    add-double/2addr v8, v10

    double-to-int v8, v8

    iget v9, v4, Ll0/b;->c:I

    iget v12, v5, Ll0/b;->c:I

    sub-int/2addr v9, v12

    int-to-float v9, v9

    mul-float v9, v9, v7

    float-to-double v12, v9

    add-double/2addr v12, v10

    double-to-int v9, v12

    iget v12, v4, Ll0/b;->d:I

    iget v5, v5, Ll0/b;->d:I

    sub-int/2addr v12, v5

    int-to-float v5, v12

    mul-float v5, v5, v7

    float-to-double v12, v5

    add-double/2addr v12, v10

    double-to-int v5, v12

    invoke-static {v4, v6, v8, v9, v5}, Lt0/x0;->e(Ll0/b;IIII)Ll0/b;

    move-result-object v4

    invoke-virtual {v3, p1, v4}, Lt0/x0$g;->c(ILl0/b;)V

    :goto_9a
    shl-int/lit8 p1, p1, 0x1

    goto :goto_45

    :cond_9d
    invoke-virtual {v3}, Lt0/x0$g;->b()Lt0/x0;

    move-result-object p1

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lt0/t0$c$a$a;->e:Landroid/view/View;

    invoke-static {v1, p1, v0}, Lt0/t0$c;->h(Landroid/view/View;Lt0/x0;Ljava/util/List;)V

    return-void
.end method

###### Class t0.t0.c.a.b (t0.t0$c$a$b)
.class public final Lt0/t0$c$a$b;
.super Landroid/animation/AnimatorListenerAdapter;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lt0/t0;

.field public final synthetic b:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;Lt0/t0;)V
    .registers 3

    iput-object p2, p0, Lt0/t0$c$a$b;->a:Lt0/t0;

    iput-object p1, p0, Lt0/t0$c$a$b;->b:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .registers 4

    const/high16 p1, 0x3f800000    # 1.0f

    iget-object v0, p0, Lt0/t0$c$a$b;->a:Lt0/t0;

    iget-object v1, v0, Lt0/t0;->a:Lt0/t0$e;

    invoke-virtual {v1, p1}, Lt0/t0$e;->e(F)V

    iget-object p1, p0, Lt0/t0$c$a$b;->b:Landroid/view/View;

    invoke-static {p1, v0}, Lt0/t0$c;->f(Landroid/view/View;Lt0/t0;)V

    return-void
.end method

###### Class t0.t0.c.a.RunnableC0358c (t0.t0$c$a$c)
.class public final Lt0/t0$c$a$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/view/View;

.field public final synthetic b:Lt0/t0;

.field public final synthetic c:Lt0/t0$a;

.field public final synthetic d:Landroid/animation/ValueAnimator;


# direct methods
.method public constructor <init>(Landroid/view/View;Lt0/t0;Lt0/t0$a;Landroid/animation/ValueAnimator;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt0/t0$c$a$c;->a:Landroid/view/View;

    iput-object p2, p0, Lt0/t0$c$a$c;->b:Lt0/t0;

    iput-object p3, p0, Lt0/t0$c$a$c;->c:Lt0/t0$a;

    iput-object p4, p0, Lt0/t0$c$a$c;->d:Landroid/animation/ValueAnimator;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lt0/t0$c$a$c;->b:Lt0/t0;

    iget-object v1, p0, Lt0/t0$c$a$c;->c:Lt0/t0$a;

    iget-object v2, p0, Lt0/t0$c$a$c;->a:Landroid/view/View;

    invoke-static {v2, v0, v1}, Lt0/t0$c;->i(Landroid/view/View;Lt0/t0;Lt0/t0$a;)V

    iget-object v0, p0, Lt0/t0$c$a$c;->d:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

###### Class t0.t0.d (t0.t0$d)
.class public final Lt0/t0$d;
.super Lt0/t0$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lt0/t0$d$a;
    }
.end annotation


# instance fields
.field public final e:Landroid/view/WindowInsetsAnimation;


# direct methods
.method public constructor <init>(Landroid/view/WindowInsetsAnimation;)V
    .registers 6

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    invoke-direct {p0, v3, v0, v1, v2}, Lt0/t0$e;-><init>(ILandroid/view/animation/Interpolator;J)V

    iput-object p1, p0, Lt0/t0$d;->e:Landroid/view/WindowInsetsAnimation;

    return-void
.end method

.method public static f(Landroid/view/WindowInsetsAnimation$Bounds;)Ll0/b;
    .registers 1

    invoke-virtual {p0}, Landroid/view/WindowInsetsAnimation$Bounds;->getUpperBound()Landroid/graphics/Insets;

    move-result-object p0

    invoke-static {p0}, Ll0/b;->d(Landroid/graphics/Insets;)Ll0/b;

    move-result-object p0

    return-object p0
.end method

.method public static g(Landroid/view/WindowInsetsAnimation$Bounds;)Ll0/b;
    .registers 1

    invoke-virtual {p0}, Landroid/view/WindowInsetsAnimation$Bounds;->getLowerBound()Landroid/graphics/Insets;

    move-result-object p0

    invoke-static {p0}, Ll0/b;->d(Landroid/graphics/Insets;)Ll0/b;

    move-result-object p0

    return-object p0
.end method

.method public static h(Landroid/view/View;Lt0/t0$b;)V
    .registers 3

    new-instance v0, Lt0/t0$d$a;

    invoke-direct {v0, p1}, Lt0/t0$d$a;-><init>(Lt0/t0$b;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setWindowInsetsAnimationCallback(Landroid/view/WindowInsetsAnimation$Callback;)V

    return-void
.end method


# virtual methods
.method public final a()F
    .registers 2

    iget-object v0, p0, Lt0/t0$d;->e:Landroid/view/WindowInsetsAnimation;

    invoke-virtual {v0}, Landroid/view/WindowInsetsAnimation;->getAlpha()F

    move-result v0

    return v0
.end method

.method public final b()J
    .registers 3

    iget-object v0, p0, Lt0/t0$d;->e:Landroid/view/WindowInsetsAnimation;

    invoke-virtual {v0}, Landroid/view/WindowInsetsAnimation;->getDurationMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public final c()F
    .registers 2

    iget-object v0, p0, Lt0/t0$d;->e:Landroid/view/WindowInsetsAnimation;

    invoke-virtual {v0}, Landroid/view/WindowInsetsAnimation;->getInterpolatedFraction()F

    move-result v0

    return v0
.end method

.method public final d()I
    .registers 2

    iget-object v0, p0, Lt0/t0$d;->e:Landroid/view/WindowInsetsAnimation;

    invoke-virtual {v0}, Landroid/view/WindowInsetsAnimation;->getTypeMask()I

    move-result v0

    return v0
.end method

.method public final e(F)V
    .registers 3

    iget-object v0, p0, Lt0/t0$d;->e:Landroid/view/WindowInsetsAnimation;

    invoke-virtual {v0, p1}, Landroid/view/WindowInsetsAnimation;->setFraction(F)V

    return-void
.end method

###### Class t0.t0.d.a (t0.t0$d$a)
.class public final Lt0/t0$d$a;
.super Landroid/view/WindowInsetsAnimation$Callback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Lt0/t0$b;

.field public b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lt0/t0;",
            ">;"
        }
    .end annotation
.end field

.field public c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lt0/t0;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/view/WindowInsetsAnimation;",
            "Lt0/t0;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lt0/t0$b;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/view/WindowInsetsAnimation$Callback;-><init>(I)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lt0/t0$d$a;->d:Ljava/util/HashMap;

    iput-object p1, p0, Lt0/t0$d$a;->a:Lt0/t0$b;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/WindowInsetsAnimation;)Lt0/t0;
    .registers 7

    iget-object v0, p0, Lt0/t0$d$a;->d:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lt0/t0;

    if-nez v0, :cond_25

    new-instance v0, Lt0/t0;

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    invoke-direct {v0, v4, v1, v2, v3}, Lt0/t0;-><init>(ILandroid/view/animation/Interpolator;J)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_20

    new-instance v1, Lt0/t0$d;

    invoke-direct {v1, p1}, Lt0/t0$d;-><init>(Landroid/view/WindowInsetsAnimation;)V

    iput-object v1, v0, Lt0/t0;->a:Lt0/t0$e;

    :cond_20
    iget-object v1, p0, Lt0/t0$d$a;->d:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_25
    return-object v0
.end method

.method public final onEnd(Landroid/view/WindowInsetsAnimation;)V
    .registers 4

    iget-object v0, p0, Lt0/t0$d$a;->a:Lt0/t0$b;

    invoke-virtual {p0, p1}, Lt0/t0$d$a;->a(Landroid/view/WindowInsetsAnimation;)Lt0/t0;

    move-result-object v1

    invoke-virtual {v0, v1}, Lt0/t0$b;->a(Lt0/t0;)V

    iget-object v0, p0, Lt0/t0$d$a;->d:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final onPrepare(Landroid/view/WindowInsetsAnimation;)V
    .registers 3

    iget-object v0, p0, Lt0/t0$d$a;->a:Lt0/t0$b;

    invoke-virtual {p0, p1}, Lt0/t0$d$a;->a(Landroid/view/WindowInsetsAnimation;)Lt0/t0;

    move-result-object p1

    invoke-virtual {v0, p1}, Lt0/t0$b;->b(Lt0/t0;)V

    return-void
.end method

.method public final onProgress(Landroid/view/WindowInsets;Ljava/util/List;)Landroid/view/WindowInsets;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/WindowInsets;",
            "Ljava/util/List<",
            "Landroid/view/WindowInsetsAnimation;",
            ">;)",
            "Landroid/view/WindowInsets;"
        }
    .end annotation

    iget-object v0, p0, Lt0/t0$d$a;->c:Ljava/util/ArrayList;

    if-nez v0, :cond_16

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lt0/t0$d$a;->c:Ljava/util/ArrayList;

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lt0/t0$d$a;->b:Ljava/util/List;

    goto :goto_19

    :cond_16
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :goto_19
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_1f
    if-ltz v0, :cond_3c

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowInsetsAnimation;

    invoke-virtual {p0, v1}, Lt0/t0$d$a;->a(Landroid/view/WindowInsetsAnimation;)Lt0/t0;

    move-result-object v2

    invoke-virtual {v1}, Landroid/view/WindowInsetsAnimation;->getFraction()F

    move-result v1

    iget-object v3, v2, Lt0/t0;->a:Lt0/t0$e;

    invoke-virtual {v3, v1}, Lt0/t0$e;->e(F)V

    iget-object v1, p0, Lt0/t0$d$a;->c:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, -0x1

    goto :goto_1f

    :cond_3c
    iget-object p2, p0, Lt0/t0$d$a;->a:Lt0/t0$b;

    const/4 v0, 0x0

    invoke-static {v0, p1}, Lt0/x0;->g(Landroid/view/View;Landroid/view/WindowInsets;)Lt0/x0;

    move-result-object p1

    iget-object v0, p0, Lt0/t0$d$a;->b:Ljava/util/List;

    invoke-virtual {p2, p1, v0}, Lt0/t0$b;->c(Lt0/x0;Ljava/util/List;)Lt0/x0;

    move-result-object p1

    invoke-virtual {p1}, Lt0/x0;->f()Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method

.method public final onStart(Landroid/view/WindowInsetsAnimation;Landroid/view/WindowInsetsAnimation$Bounds;)Landroid/view/WindowInsetsAnimation$Bounds;
    .registers 5

    iget-object v0, p0, Lt0/t0$d$a;->a:Lt0/t0$b;

    invoke-virtual {p0, p1}, Lt0/t0$d$a;->a(Landroid/view/WindowInsetsAnimation;)Lt0/t0;

    move-result-object p1

    new-instance v1, Lt0/t0$a;

    invoke-direct {v1, p2}, Lt0/t0$a;-><init>(Landroid/view/WindowInsetsAnimation$Bounds;)V

    invoke-virtual {v0, p1, v1}, Lt0/t0$b;->d(Lt0/t0;Lt0/t0$a;)Lt0/t0$a;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lt0/w0;->a()V

    iget-object p2, p1, Lt0/t0$a;->a:Ll0/b;

    invoke-virtual {p2}, Ll0/b;->e()Landroid/graphics/Insets;

    move-result-object p2

    iget-object p1, p1, Lt0/t0$a;->b:Ll0/b;

    invoke-virtual {p1}, Ll0/b;->e()Landroid/graphics/Insets;

    move-result-object p1

    invoke-static {p2, p1}, Lt0/v0;->a(Landroid/graphics/Insets;Landroid/graphics/Insets;)Landroid/view/WindowInsetsAnimation$Bounds;

    move-result-object p1

    return-object p1
.end method

###### Class t0.t0.e (t0.t0$e)
.class public Lt0/t0$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# instance fields
.field public final a:I

.field public b:F

.field public final c:Landroid/view/animation/Interpolator;

.field public final d:J


# direct methods
.method public constructor <init>(ILandroid/view/animation/Interpolator;J)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lt0/t0$e;->a:I

    iput-object p2, p0, Lt0/t0$e;->c:Landroid/view/animation/Interpolator;

    iput-wide p3, p0, Lt0/t0$e;->d:J

    return-void
.end method


# virtual methods
.method public a()F
    .registers 2

    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method public b()J
    .registers 3

    iget-wide v0, p0, Lt0/t0$e;->d:J

    return-wide v0
.end method

.method public c()F
    .registers 3

    iget-object v0, p0, Lt0/t0$e;->c:Landroid/view/animation/Interpolator;

    if-eqz v0, :cond_b

    iget v1, p0, Lt0/t0$e;->b:F

    invoke-interface {v0, v1}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result v0

    return v0

    :cond_b
    iget v0, p0, Lt0/t0$e;->b:F

    return v0
.end method

.method public d()I
    .registers 2

    iget v0, p0, Lt0/t0$e;->a:I

    return v0
.end method

.method public e(F)V
    .registers 2

    iput p1, p0, Lt0/t0$e;->b:F

    return-void
.end method
