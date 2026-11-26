###### Class h3.p (h3.p)
.class public final Lh3/p;
.super Lh3/h;


# instance fields
.field public final a:Landroid/graphics/drawable/Drawable;

.field public final b:Lh3/g;

.field public final c:Lz2/d;

.field public final d:Lcoil/memory/MemoryCache$Key;

.field public final e:Ljava/lang/String;

.field public final f:Z

.field public final g:Z


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable;Lh3/g;Lz2/d;Lcoil/memory/MemoryCache$Key;Ljava/lang/String;ZZ)V
    .registers 8

    invoke-direct {p0}, Lh3/h;-><init>()V

    iput-object p1, p0, Lh3/p;->a:Landroid/graphics/drawable/Drawable;

    iput-object p2, p0, Lh3/p;->b:Lh3/g;

    iput-object p3, p0, Lh3/p;->c:Lz2/d;

    iput-object p4, p0, Lh3/p;->d:Lcoil/memory/MemoryCache$Key;

    iput-object p5, p0, Lh3/p;->e:Ljava/lang/String;

    iput-boolean p6, p0, Lh3/p;->f:Z

    iput-boolean p7, p0, Lh3/p;->g:Z

    return-void
.end method


# virtual methods
.method public final a()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lh3/p;->a:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public final b()Lh3/g;
    .registers 2

    iget-object v0, p0, Lh3/p;->b:Lh3/g;

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lh3/p;

    if-eqz v1, :cond_45

    check-cast p1, Lh3/p;

    iget-object v1, p1, Lh3/p;->a:Landroid/graphics/drawable/Drawable;

    iget-object v2, p0, Lh3/p;->a:Landroid/graphics/drawable/Drawable;

    invoke-static {v2, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    iget-object v1, p0, Lh3/p;->b:Lh3/g;

    iget-object v2, p1, Lh3/p;->b:Lh3/g;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    iget-object v1, p0, Lh3/p;->c:Lz2/d;

    iget-object v2, p1, Lh3/p;->c:Lz2/d;

    if-ne v1, v2, :cond_45

    iget-object v1, p0, Lh3/p;->d:Lcoil/memory/MemoryCache$Key;

    iget-object v2, p1, Lh3/p;->d:Lcoil/memory/MemoryCache$Key;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    iget-object v1, p0, Lh3/p;->e:Ljava/lang/String;

    iget-object v2, p1, Lh3/p;->e:Ljava/lang/String;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    iget-boolean v1, p0, Lh3/p;->f:Z

    iget-boolean v2, p1, Lh3/p;->f:Z

    if-ne v1, v2, :cond_45

    iget-boolean v1, p0, Lh3/p;->g:Z

    iget-boolean p1, p1, Lh3/p;->g:Z

    if-ne v1, p1, :cond_45

    return v0

    :cond_45
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 5

    iget-object v0, p0, Lh3/p;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lh3/p;->b:Lh3/g;

    invoke-virtual {v1}, Lh3/g;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lh3/p;->c:Lz2/d;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    const/4 v1, 0x0

    iget-object v2, p0, Lh3/p;->d:Lcoil/memory/MemoryCache$Key;

    if-eqz v2, :cond_24

    invoke-virtual {v2}, Lcoil/memory/MemoryCache$Key;->hashCode()I

    move-result v2

    goto :goto_25

    :cond_24
    const/4 v2, 0x0

    :goto_25
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lh3/p;->e:Ljava/lang/String;

    if-eqz v2, :cond_30

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :cond_30
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lh3/p;->f:Z

    const/16 v2, 0x4d5

    const/16 v3, 0x4cf

    if-eqz v1, :cond_3e

    const/16 v1, 0x4cf

    goto :goto_40

    :cond_3e
    const/16 v1, 0x4d5

    :goto_40
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lh3/p;->g:Z

    if-eqz v1, :cond_49

    const/16 v2, 0x4cf

    :cond_49
    add-int/2addr v0, v2

    return v0
.end method
