###### Class d3.h (d3.h)
.class public final Ld3/h;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "coil.intercept.EngineInterceptor$transform$3"
    f = "EngineInterceptor.kt"
    l = {
        0xf6
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:Ljava/util/List;

.field public b:Lh3/l;

.field public c:I

.field public d:I

.field public e:I

.field public synthetic f:Ljava/lang/Object;

.field public final synthetic g:Ld3/a;

.field public final synthetic h:Ld3/a$a;

.field public final synthetic i:Lh3/l;

.field public final synthetic j:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lk3/b;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic k:Ly2/c;

.field public final synthetic l:Lh3/g;


# direct methods
.method public constructor <init>(Ld3/a;Ld3/a$a;Lh3/l;Ljava/util/List;Ly2/c;Lh3/g;Lgc/d;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ld3/a;",
            "Ld3/a$a;",
            "Lh3/l;",
            "Ljava/util/List<",
            "+",
            "Lk3/b;",
            ">;",
            "Ly2/c;",
            "Lh3/g;",
            "Lgc/d<",
            "-",
            "Ld3/h;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Ld3/h;->g:Ld3/a;

    iput-object p2, p0, Ld3/h;->h:Ld3/a$a;

    iput-object p3, p0, Ld3/h;->i:Lh3/l;

    iput-object p4, p0, Ld3/h;->j:Ljava/util/List;

    iput-object p5, p0, Ld3/h;->k:Ly2/c;

    iput-object p6, p0, Ld3/h;->l:Lh3/g;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "*>;)",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    new-instance v0, Ld3/h;

    iget-object v5, p0, Ld3/h;->k:Ly2/c;

    iget-object v6, p0, Ld3/h;->l:Lh3/g;

    iget-object v1, p0, Ld3/h;->g:Ld3/a;

    iget-object v2, p0, Ld3/h;->h:Ld3/a$a;

    iget-object v3, p0, Ld3/h;->i:Lh3/l;

    iget-object v4, p0, Ld3/h;->j:Ljava/util/List;

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Ld3/h;-><init>(Ld3/a;Ld3/a$a;Lh3/l;Ljava/util/List;Ly2/c;Lh3/g;Lgc/d;)V

    iput-object p1, v0, Ld3/h;->f:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Ld3/h;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Ld3/h;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Ld3/h;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    iget v0, p0, Ld3/h;->e:I

    iget-object v1, p0, Ld3/h;->k:Ly2/c;

    iget-object v2, p0, Ld3/h;->h:Ld3/a$a;

    const/4 v3, 0x1

    if-eqz v0, :cond_26

    if-ne v0, v3, :cond_1e

    iget v0, p0, Ld3/h;->d:I

    iget v4, p0, Ld3/h;->c:I

    iget-object v5, p0, Ld3/h;->b:Lh3/l;

    iget-object v6, p0, Ld3/h;->a:Ljava/util/List;

    check-cast v6, Ljava/util/List;

    iget-object v7, p0, Ld3/h;->f:Ljava/lang/Object;

    check-cast v7, Lzc/c0;

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto/16 :goto_8e

    :cond_1e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_26
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, Ld3/h;->f:Ljava/lang/Object;

    check-cast p1, Lzc/c0;

    iget-object v0, v2, Ld3/a$a;->a:Landroid/graphics/drawable/Drawable;

    instance-of v4, v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v5, p0, Ld3/h;->i:Lh3/l;

    if-eqz v4, :cond_4d

    move-object v4, v0

    check-cast v4, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v4}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v6

    if-nez v6, :cond_44

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    :cond_44
    sget-object v7, Lm3/j;->a:[Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v6}, Ldc/k;->u([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4d

    goto :goto_59

    :cond_4d
    iget-object v4, v5, Lh3/l;->b:Landroid/graphics/Bitmap$Config;

    iget-object v6, v5, Lh3/l;->d:Li3/g;

    iget-object v7, v5, Lh3/l;->e:Li3/f;

    iget-boolean v8, v5, Lh3/l;->f:Z

    invoke-static {v0, v4, v6, v7, v8}, Lm3/l;->a(Landroid/graphics/drawable/Drawable;Landroid/graphics/Bitmap$Config;Li3/g;Li3/f;Z)Landroid/graphics/Bitmap;

    move-result-object v4

    :goto_59
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Ld3/h;->j:Ljava/util/List;

    move-object v6, v0

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->size()I

    move-result v6

    const/4 v7, 0x0

    move v7, v6

    move-object v6, v0

    move v0, v7

    move-object v7, p1

    move-object p1, v4

    const/4 v4, 0x0

    :goto_6c
    if-ge v4, v0, :cond_99

    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lk3/b;

    iget-object v9, v5, Lh3/l;->d:Li3/g;

    iput-object v7, p0, Ld3/h;->f:Ljava/lang/Object;

    move-object v9, v6

    check-cast v9, Ljava/util/List;

    iput-object v9, p0, Ld3/h;->a:Ljava/util/List;

    iput-object v5, p0, Ld3/h;->b:Lh3/l;

    iput v4, p0, Ld3/h;->c:I

    iput v0, p0, Ld3/h;->d:I

    iput v3, p0, Ld3/h;->e:I

    invoke-interface {v8, p1}, Lk3/b;->b(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    sget-object v8, Lhc/a;->a:Lhc/a;

    if-ne p1, v8, :cond_8e

    return-object v8

    :cond_8e
    :goto_8e
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-interface {v7}, Lzc/c0;->getCoroutineContext()Lgc/f;

    move-result-object v8

    invoke-static {v8}, La1/h;->i(Lgc/f;)V

    add-int/2addr v4, v3

    goto :goto_6c

    :cond_99
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Ld3/h;->l:Lh3/g;

    iget-object v0, v0, Lh3/g;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v1, v0, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iget-boolean p1, v2, Ld3/a$a;->b:Z

    iget-object v0, v2, Ld3/a$a;->c:Lz2/d;

    iget-object v2, v2, Ld3/a$a;->d:Ljava/lang/String;

    new-instance v3, Ld3/a$a;

    invoke-direct {v3, v1, p1, v0, v2}, Ld3/a$a;-><init>(Landroid/graphics/drawable/Drawable;ZLz2/d;Ljava/lang/String;)V

    return-object v3
.end method
