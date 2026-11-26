###### Class androidx.transition.r (androidx.transition.r)
.class public final Landroidx/transition/r;
.super Ljava/lang/Object;


# static fields
.field public static final a:Landroidx/transition/t;

.field public static final b:Landroidx/transition/r$a;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_e

    new-instance v0, Landroidx/transition/w;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/transition/r;->a:Landroidx/transition/t;

    goto :goto_2d

    :cond_e
    const/16 v1, 0x17

    if-lt v0, v1, :cond_1a

    new-instance v0, Landroidx/transition/v;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/transition/r;->a:Landroidx/transition/t;

    goto :goto_2d

    :cond_1a
    const/16 v1, 0x16

    if-lt v0, v1, :cond_26

    new-instance v0, Landroidx/transition/u;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/transition/r;->a:Landroidx/transition/t;

    goto :goto_2d

    :cond_26
    new-instance v0, Landroidx/transition/t;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/transition/r;->a:Landroidx/transition/t;

    :goto_2d
    new-instance v0, Landroidx/transition/r$a;

    const-class v1, Ljava/lang/Float;

    const-string v2, "translationAlpha"

    invoke-direct {v0, v1, v2}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Landroidx/transition/r;->b:Landroidx/transition/r$a;

    new-instance v0, Landroidx/transition/r$b;

    const-class v1, Landroid/graphics/Rect;

    const-string v2, "clipBounds"

    invoke-direct {v0, v1, v2}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/view/View;IIII)V
    .registers 11

    sget-object v0, Landroidx/transition/r;->a:Landroidx/transition/t;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Landroidx/transition/s;->b(Landroid/view/View;IIII)V

    return-void
.end method

.method public static b(Landroid/view/View;I)V
    .registers 3

    sget-object v0, Landroidx/transition/r;->a:Landroidx/transition/t;

    invoke-virtual {v0, p0, p1}, Landroidx/transition/s;->d(Landroid/view/View;I)V

    return-void
.end method

###### Class androidx.transition.r.a (androidx.transition.r$a)
.class public final Landroidx/transition/r$a;
.super Landroid/util/Property;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/Property<",
        "Landroid/view/View;",
        "Ljava/lang/Float;",
        ">;"
    }
.end annotation


# virtual methods
.method public final get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Landroid/view/View;

    sget-object v0, Landroidx/transition/r;->a:Landroidx/transition/t;

    invoke-virtual {v0, p1}, Landroidx/transition/s;->a(Landroid/view/View;)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    return-object p1
.end method

.method public final set(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    check-cast p1, Landroid/view/View;

    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    sget-object v0, Landroidx/transition/r;->a:Landroidx/transition/t;

    invoke-virtual {v0, p1, p2}, Landroidx/transition/s;->c(Landroid/view/View;F)V

    return-void
.end method

###### Class androidx.transition.r.b (androidx.transition.r$b)
.class public final Landroidx/transition/r$b;
.super Landroid/util/Property;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/Property<",
        "Landroid/view/View;",
        "Landroid/graphics/Rect;",
        ">;"
    }
.end annotation


# virtual methods
.method public final get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getClipBounds()Landroid/graphics/Rect;

    move-result-object p1

    return-object p1
.end method

.method public final set(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    check-cast p1, Landroid/view/View;

    check-cast p2, Landroid/graphics/Rect;

    invoke-virtual {p1, p2}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    return-void
.end method
