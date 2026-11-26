###### Class l9.b (l9.b)
.class public final Ll9/b;
.super Ljava/lang/Object;

# interfaces
.implements Ll9/d;


# instance fields
.field public final a:Ll9/d;

.field public final b:F


# direct methods
.method public constructor <init>(FLl9/d;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    :goto_3
    instance-of v0, p2, Ll9/b;

    if-eqz v0, :cond_12

    check-cast p2, Ll9/b;

    iget-object p2, p2, Ll9/b;->a:Ll9/d;

    move-object v0, p2

    check-cast v0, Ll9/b;

    iget v0, v0, Ll9/b;->b:F

    add-float/2addr p1, v0

    goto :goto_3

    :cond_12
    iput-object p2, p0, Ll9/b;->a:Ll9/d;

    iput p1, p0, Ll9/b;->b:F

    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/RectF;)F
    .registers 3

    iget-object v0, p0, Ll9/b;->a:Ll9/d;

    invoke-interface {v0, p1}, Ll9/d;->a(Landroid/graphics/RectF;)F

    move-result p1

    iget v0, p0, Ll9/b;->b:F

    add-float/2addr p1, v0

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Ll9/b;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Ll9/b;

    iget-object v1, p0, Ll9/b;->a:Ll9/d;

    iget-object v3, p1, Ll9/b;->a:Ll9/d;

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    iget v1, p0, Ll9/b;->b:F

    iget p1, p1, Ll9/b;->b:F

    cmpl-float p1, v1, p1

    if-nez p1, :cond_1f

    return v0

    :cond_1f
    return v2
.end method

.method public final hashCode()I
    .registers 5

    iget v0, p0, Ll9/b;->b:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object v3, p0, Ll9/b;->a:Ll9/d;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object v0, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
