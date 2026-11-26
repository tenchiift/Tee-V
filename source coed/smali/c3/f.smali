###### Class c3.f (c3.f)
.class public final Lc3/f;
.super Lc3/g;


# instance fields
.field public final a:Landroid/graphics/drawable/Drawable;

.field public final b:Z

.field public final c:Lz2/d;


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable;ZLz2/d;)V
    .registers 4

    invoke-direct {p0}, Lc3/g;-><init>()V

    iput-object p1, p0, Lc3/f;->a:Landroid/graphics/drawable/Drawable;

    iput-boolean p2, p0, Lc3/f;->b:Z

    iput-object p3, p0, Lc3/f;->c:Lz2/d;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lc3/f;

    if-eqz v1, :cond_21

    check-cast p1, Lc3/f;

    iget-object v1, p1, Lc3/f;->a:Landroid/graphics/drawable/Drawable;

    iget-object v2, p0, Lc3/f;->a:Landroid/graphics/drawable/Drawable;

    invoke-static {v2, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    iget-boolean v1, p0, Lc3/f;->b:Z

    iget-boolean v2, p1, Lc3/f;->b:Z

    if-ne v1, v2, :cond_21

    iget-object v1, p0, Lc3/f;->c:Lz2/d;

    iget-object p1, p1, Lc3/f;->c:Lz2/d;

    if-ne v1, p1, :cond_21

    return v0

    :cond_21
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Lc3/f;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lc3/f;->b:Z

    if-eqz v1, :cond_f

    const/16 v1, 0x4cf

    goto :goto_11

    :cond_f
    const/16 v1, 0x4d5

    :goto_11
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lc3/f;->c:Lz2/d;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method
