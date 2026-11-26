###### Class h3.l (h3.l)
.class public final Lh3/l;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroid/graphics/Bitmap$Config;

.field public final c:Landroid/graphics/ColorSpace;

.field public final d:Li3/g;

.field public final e:Li3/f;

.field public final f:Z

.field public final g:Z

.field public final h:Z

.field public final i:Ljava/lang/String;

.field public final j:Lokhttp3/Headers;

.field public final k:Lh3/q;

.field public final l:Lh3/m;

.field public final m:I

.field public final n:I

.field public final o:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/graphics/Bitmap$Config;Landroid/graphics/ColorSpace;Li3/g;Li3/f;ZZZLjava/lang/String;Lokhttp3/Headers;Lh3/q;Lh3/m;III)V
    .registers 16

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh3/l;->a:Landroid/content/Context;

    iput-object p2, p0, Lh3/l;->b:Landroid/graphics/Bitmap$Config;

    iput-object p3, p0, Lh3/l;->c:Landroid/graphics/ColorSpace;

    iput-object p4, p0, Lh3/l;->d:Li3/g;

    iput-object p5, p0, Lh3/l;->e:Li3/f;

    iput-boolean p6, p0, Lh3/l;->f:Z

    iput-boolean p7, p0, Lh3/l;->g:Z

    iput-boolean p8, p0, Lh3/l;->h:Z

    iput-object p9, p0, Lh3/l;->i:Ljava/lang/String;

    iput-object p10, p0, Lh3/l;->j:Lokhttp3/Headers;

    iput-object p11, p0, Lh3/l;->k:Lh3/q;

    iput-object p12, p0, Lh3/l;->l:Lh3/m;

    iput p13, p0, Lh3/l;->m:I

    iput p14, p0, Lh3/l;->n:I

    iput p15, p0, Lh3/l;->o:I

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_4

    goto/16 :goto_86

    :cond_4
    instance-of v0, p1, Lh3/l;

    if-eqz v0, :cond_88

    check-cast p1, Lh3/l;

    iget-object v0, p1, Lh3/l;->a:Landroid/content/Context;

    iget-object v1, p0, Lh3/l;->a:Landroid/content/Context;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    iget-object v0, p0, Lh3/l;->b:Landroid/graphics/Bitmap$Config;

    iget-object v1, p1, Lh3/l;->b:Landroid/graphics/Bitmap$Config;

    if-ne v0, v1, :cond_88

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_2a

    iget-object v0, p0, Lh3/l;->c:Landroid/graphics/ColorSpace;

    iget-object v1, p1, Lh3/l;->c:Landroid/graphics/ColorSpace;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    :cond_2a
    iget-object v0, p0, Lh3/l;->d:Li3/g;

    iget-object v1, p1, Lh3/l;->d:Li3/g;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    iget-object v0, p0, Lh3/l;->e:Li3/f;

    iget-object v1, p1, Lh3/l;->e:Li3/f;

    if-ne v0, v1, :cond_88

    iget-boolean v0, p0, Lh3/l;->f:Z

    iget-boolean v1, p1, Lh3/l;->f:Z

    if-ne v0, v1, :cond_88

    iget-boolean v0, p0, Lh3/l;->g:Z

    iget-boolean v1, p1, Lh3/l;->g:Z

    if-ne v0, v1, :cond_88

    iget-boolean v0, p0, Lh3/l;->h:Z

    iget-boolean v1, p1, Lh3/l;->h:Z

    if-ne v0, v1, :cond_88

    iget-object v0, p0, Lh3/l;->i:Ljava/lang/String;

    iget-object v1, p1, Lh3/l;->i:Ljava/lang/String;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    iget-object v0, p0, Lh3/l;->j:Lokhttp3/Headers;

    iget-object v1, p1, Lh3/l;->j:Lokhttp3/Headers;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    iget-object v0, p0, Lh3/l;->k:Lh3/q;

    iget-object v1, p1, Lh3/l;->k:Lh3/q;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    iget-object v0, p0, Lh3/l;->l:Lh3/m;

    iget-object v1, p1, Lh3/l;->l:Lh3/m;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    iget v0, p0, Lh3/l;->m:I

    iget v1, p1, Lh3/l;->m:I

    if-ne v0, v1, :cond_88

    iget v0, p0, Lh3/l;->n:I

    iget v1, p1, Lh3/l;->n:I

    if-ne v0, v1, :cond_88

    iget v0, p0, Lh3/l;->o:I

    iget p1, p1, Lh3/l;->o:I

    if-ne v0, p1, :cond_88

    :goto_86
    const/4 p1, 0x1

    return p1

    :cond_88
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 6

    iget-object v0, p0, Lh3/l;->a:Landroid/content/Context;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lh3/l;->b:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lh3/l;->c:Landroid/graphics/ColorSpace;

    const/4 v2, 0x0

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_1c

    :cond_1b
    const/4 v0, 0x0

    :goto_1c
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lh3/l;->d:Li3/g;

    invoke-virtual {v0}, Li3/g;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lh3/l;->e:Li3/f;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v0, p0, Lh3/l;->f:Z

    const/16 v3, 0x4d5

    const/16 v4, 0x4cf

    if-eqz v0, :cond_3c

    const/16 v0, 0x4cf

    goto :goto_3e

    :cond_3c
    const/16 v0, 0x4d5

    :goto_3e
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v0, p0, Lh3/l;->g:Z

    if-eqz v0, :cond_48

    const/16 v0, 0x4cf

    goto :goto_4a

    :cond_48
    const/16 v0, 0x4d5

    :goto_4a
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v0, p0, Lh3/l;->h:Z

    if-eqz v0, :cond_53

    const/16 v3, 0x4cf

    :cond_53
    add-int/2addr v1, v3

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lh3/l;->i:Ljava/lang/String;

    if-eqz v0, :cond_5e

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :cond_5e
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lh3/l;->j:Lokhttp3/Headers;

    invoke-virtual {v0}, Lokhttp3/Headers;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lh3/l;->k:Lh3/q;

    iget-object v1, v1, Lh3/q;->a:Ljava/util/Map;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lh3/l;->l:Lh3/m;

    iget-object v0, v0, Lh3/m;->a:Ljava/util/Map;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lh3/l;->m:I

    invoke-static {v1}, Lt1/d;->a(I)I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget v0, p0, Lh3/l;->n:I

    invoke-static {v0}, Lt1/d;->a(I)I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lh3/l;->o:I

    invoke-static {v1}, Lt1/d;->a(I)I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method
