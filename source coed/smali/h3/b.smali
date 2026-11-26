###### Class h3.b (h3.b)
.class public final Lh3/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lzc/y;

.field public final b:Lzc/y;

.field public final c:Lzc/y;

.field public final d:Lzc/y;

.field public final e:Ll3/c$a;

.field public final f:Li3/c;

.field public final g:Landroid/graphics/Bitmap$Config;

.field public final h:Z

.field public final i:I

.field public final j:I

.field public final k:I


# direct methods
.method public constructor <init>(Lzc/y;Lzc/y;Lzc/y;Lzc/y;Ll3/c$a;Li3/c;Landroid/graphics/Bitmap$Config;ZIII)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh3/b;->a:Lzc/y;

    iput-object p2, p0, Lh3/b;->b:Lzc/y;

    iput-object p3, p0, Lh3/b;->c:Lzc/y;

    iput-object p4, p0, Lh3/b;->d:Lzc/y;

    iput-object p5, p0, Lh3/b;->e:Ll3/c$a;

    iput-object p6, p0, Lh3/b;->f:Li3/c;

    iput-object p7, p0, Lh3/b;->g:Landroid/graphics/Bitmap$Config;

    iput-boolean p8, p0, Lh3/b;->h:Z

    iput p9, p0, Lh3/b;->i:I

    iput p10, p0, Lh3/b;->j:I

    iput p11, p0, Lh3/b;->k:I

    return-void
.end method

.method public static a(Lh3/b;Lzc/y;Lzc/y;Llh/y;I)Lh3/b;
    .registers 17

    iget-object v1, p0, Lh3/b;->a:Lzc/y;

    and-int/lit8 v0, p4, 0x2

    if-eqz v0, :cond_8

    iget-object p1, p0, Lh3/b;->b:Lzc/y;

    :cond_8
    move-object v2, p1

    and-int/lit8 p1, p4, 0x4

    if-eqz p1, :cond_f

    iget-object p2, p0, Lh3/b;->c:Lzc/y;

    :cond_f
    move-object v3, p2

    iget-object v4, p0, Lh3/b;->d:Lzc/y;

    and-int/lit8 p1, p4, 0x10

    if-eqz p1, :cond_18

    iget-object p3, p0, Lh3/b;->e:Ll3/c$a;

    :cond_18
    move-object v5, p3

    iget-object v6, p0, Lh3/b;->f:Li3/c;

    iget-object v7, p0, Lh3/b;->g:Landroid/graphics/Bitmap$Config;

    iget-boolean v8, p0, Lh3/b;->h:Z

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v9, p0, Lh3/b;->i:I

    iget v10, p0, Lh3/b;->j:I

    iget v11, p0, Lh3/b;->k:I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lh3/b;

    invoke-direct/range {v0 .. v11}, Lh3/b;-><init>(Lzc/y;Lzc/y;Lzc/y;Lzc/y;Ll3/c$a;Li3/c;Landroid/graphics/Bitmap$Config;ZIII)V

    return-object v0
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_3

    goto :goto_5f

    :cond_3
    instance-of v0, p1, Lh3/b;

    if-eqz v0, :cond_61

    check-cast p1, Lh3/b;

    iget-object v0, p1, Lh3/b;->a:Lzc/y;

    iget-object v1, p0, Lh3/b;->a:Lzc/y;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_61

    iget-object v0, p0, Lh3/b;->b:Lzc/y;

    iget-object v1, p1, Lh3/b;->b:Lzc/y;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_61

    iget-object v0, p0, Lh3/b;->c:Lzc/y;

    iget-object v1, p1, Lh3/b;->c:Lzc/y;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_61

    iget-object v0, p0, Lh3/b;->d:Lzc/y;

    iget-object v1, p1, Lh3/b;->d:Lzc/y;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_61

    iget-object v0, p0, Lh3/b;->e:Ll3/c$a;

    iget-object v1, p1, Lh3/b;->e:Ll3/c$a;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_61

    iget-object v0, p0, Lh3/b;->f:Li3/c;

    iget-object v1, p1, Lh3/b;->f:Li3/c;

    if-ne v0, v1, :cond_61

    iget-object v0, p0, Lh3/b;->g:Landroid/graphics/Bitmap$Config;

    iget-object v1, p1, Lh3/b;->g:Landroid/graphics/Bitmap$Config;

    if-ne v0, v1, :cond_61

    iget-boolean v0, p0, Lh3/b;->h:Z

    iget-boolean v1, p1, Lh3/b;->h:Z

    if-ne v0, v1, :cond_61

    iget v0, p0, Lh3/b;->i:I

    iget v1, p1, Lh3/b;->i:I

    if-ne v0, v1, :cond_61

    iget v0, p0, Lh3/b;->j:I

    iget v1, p1, Lh3/b;->j:I

    if-ne v0, v1, :cond_61

    iget v0, p0, Lh3/b;->k:I

    iget p1, p1, Lh3/b;->k:I

    if-ne v0, p1, :cond_61

    :goto_5f
    const/4 p1, 0x1

    return p1

    :cond_61
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 4

    iget-object v0, p0, Lh3/b;->a:Lzc/y;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lh3/b;->b:Lzc/y;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lh3/b;->c:Lzc/y;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lh3/b;->d:Lzc/y;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lh3/b;->e:Ll3/c$a;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lh3/b;->f:Li3/c;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lh3/b;->g:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lh3/b;->h:Z

    const/16 v2, 0x4d5

    if-eqz v1, :cond_47

    const/16 v1, 0x4cf

    goto :goto_49

    :cond_47
    const/16 v1, 0x4d5

    :goto_49
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    add-int/2addr v0, v2

    const v1, 0xe1781

    mul-int v0, v0, v1

    iget v1, p0, Lh3/b;->i:I

    invoke-static {v1}, Lt1/d;->a(I)I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget v0, p0, Lh3/b;->j:I

    invoke-static {v0}, Lt1/d;->a(I)I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lh3/b;->k:I

    invoke-static {v1}, Lt1/d;->a(I)I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method
