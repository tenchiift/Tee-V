###### Class h3.e (h3.e)
.class public final Lh3/e;
.super Lh3/h;


# instance fields
.field public final a:Landroid/graphics/drawable/Drawable;

.field public final b:Lh3/g;

.field public final c:Ljava/lang/Throwable;


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable;Lh3/g;Ljava/lang/Throwable;)V
    .registers 4

    invoke-direct {p0}, Lh3/h;-><init>()V

    iput-object p1, p0, Lh3/e;->a:Landroid/graphics/drawable/Drawable;

    iput-object p2, p0, Lh3/e;->b:Lh3/g;

    iput-object p3, p0, Lh3/e;->c:Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public final a()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lh3/e;->a:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public final b()Lh3/g;
    .registers 2

    iget-object v0, p0, Lh3/e;->b:Lh3/g;

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lh3/e;

    if-eqz v1, :cond_29

    check-cast p1, Lh3/e;

    iget-object v1, p1, Lh3/e;->a:Landroid/graphics/drawable/Drawable;

    iget-object v2, p0, Lh3/e;->a:Landroid/graphics/drawable/Drawable;

    invoke-static {v2, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_29

    iget-object v1, p0, Lh3/e;->b:Lh3/g;

    iget-object v2, p1, Lh3/e;->b:Lh3/g;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_29

    iget-object v1, p0, Lh3/e;->c:Ljava/lang/Throwable;

    iget-object p1, p1, Lh3/e;->c:Ljava/lang/Throwable;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_29

    return v0

    :cond_29
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Lh3/e;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lh3/e;->b:Lh3/g;

    invoke-virtual {v1}, Lh3/g;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lh3/e;->c:Ljava/lang/Throwable;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    return v0
.end method
