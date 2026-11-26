###### Class d3.g (d3.g)
.class public final Ld3/g;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "coil.intercept.EngineInterceptor$intercept$2"
    f = "EngineInterceptor.kt"
    l = {
        0x4d
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:I

.field public final synthetic b:Ld3/a;

.field public final synthetic c:Lh3/g;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Lh3/l;

.field public final synthetic f:Ly2/c;

.field public final synthetic g:Lcoil/memory/MemoryCache$Key;

.field public final synthetic h:Ld3/i$a;


# direct methods
.method public constructor <init>(Ld3/a;Lh3/g;Ljava/lang/Object;Lh3/l;Ly2/c;Lcoil/memory/MemoryCache$Key;Ld3/i$a;Lgc/d;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ld3/a;",
            "Lh3/g;",
            "Ljava/lang/Object;",
            "Lh3/l;",
            "Ly2/c;",
            "Lcoil/memory/MemoryCache$Key;",
            "Ld3/i$a;",
            "Lgc/d<",
            "-",
            "Ld3/g;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Ld3/g;->b:Ld3/a;

    iput-object p2, p0, Ld3/g;->c:Lh3/g;

    iput-object p3, p0, Ld3/g;->d:Ljava/lang/Object;

    iput-object p4, p0, Ld3/g;->e:Lh3/l;

    iput-object p5, p0, Ld3/g;->f:Ly2/c;

    iput-object p6, p0, Ld3/g;->g:Lcoil/memory/MemoryCache$Key;

    iput-object p7, p0, Ld3/g;->h:Ld3/i$a;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 12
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

    new-instance v0, Ld3/g;

    iget-object v6, p0, Ld3/g;->g:Lcoil/memory/MemoryCache$Key;

    iget-object v7, p0, Ld3/g;->h:Ld3/i$a;

    iget-object v1, p0, Ld3/g;->b:Ld3/a;

    iget-object v2, p0, Ld3/g;->c:Lh3/g;

    iget-object v3, p0, Ld3/g;->d:Ljava/lang/Object;

    iget-object v4, p0, Ld3/g;->e:Lh3/l;

    iget-object v5, p0, Ld3/g;->f:Ly2/c;

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Ld3/g;-><init>(Ld3/a;Lh3/g;Ljava/lang/Object;Lh3/l;Ly2/c;Lcoil/memory/MemoryCache$Key;Ld3/i$a;Lgc/d;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Ld3/g;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Ld3/g;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Ld3/g;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 18

    move-object/from16 v5, p0

    sget-object v6, Lhc/a;->a:Lhc/a;

    iget v0, v5, Ld3/g;->a:I

    const/4 v7, 0x1

    if-eqz v0, :cond_19

    if-ne v0, v7, :cond_11

    invoke-static/range {p1 .. p1}, Lcc/l;->a(Ljava/lang/Object;)V

    move-object/from16 v0, p1

    goto :goto_2f

    :cond_11
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_19
    invoke-static/range {p1 .. p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object v0, v5, Ld3/g;->b:Ld3/a;

    iget-object v1, v5, Ld3/g;->c:Lh3/g;

    iget-object v2, v5, Ld3/g;->d:Ljava/lang/Object;

    iget-object v3, v5, Ld3/g;->e:Lh3/l;

    iget-object v4, v5, Ld3/g;->f:Ly2/c;

    iput v7, v5, Ld3/g;->a:I

    invoke-static/range {v0 .. v5}, Ld3/a;->c(Ld3/a;Lh3/g;Ljava/lang/Object;Lh3/l;Ly2/c;Lic/c;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v6, :cond_2f

    return-object v6

    :cond_2f
    :goto_2f
    check-cast v0, Ld3/a$a;

    iget-object v1, v5, Ld3/g;->b:Ld3/a;

    iget-object v1, v1, Ld3/a;->b:Lm3/r;

    monitor-enter v1

    :try_start_36
    iget-object v2, v1, Lm3/r;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ly2/f;

    if-eqz v2, :cond_4f

    iget-object v3, v1, Lm3/r;->b:Landroid/content/Context;

    if-nez v3, :cond_52

    iget-object v2, v2, Ly2/f;->a:Landroid/content/Context;

    iput-object v2, v1, Lm3/r;->b:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    goto :goto_52

    :catchall_4c
    move-exception v0

    goto/16 :goto_cf

    :cond_4f
    invoke-virtual {v1}, Lm3/r;->b()V
    :try_end_52
    .catchall {:try_start_36 .. :try_end_52} :catchall_4c

    :cond_52
    :goto_52
    monitor-exit v1

    iget-object v1, v5, Ld3/g;->b:Ld3/a;

    iget-object v1, v1, Ld3/a;->d:Lcoil/memory/c;

    iget-object v2, v5, Ld3/g;->g:Lcoil/memory/MemoryCache$Key;

    iget-object v3, v5, Ld3/g;->c:Lh3/g;

    iget v3, v3, Lh3/g;->A:I

    invoke-static {v3}, Landroidx/appcompat/view/menu/r;->c(I)Z

    move-result v3

    const/4 v4, 0x0

    const/4 v6, 0x0

    if-nez v3, :cond_67

    :cond_65
    :goto_65
    const/4 v1, 0x0

    goto :goto_a7

    :cond_67
    iget-object v1, v1, Lcoil/memory/c;->a:Ly2/f;

    invoke-virtual {v1}, Ly2/f;->d()Lcoil/memory/MemoryCache;

    move-result-object v1

    if-eqz v1, :cond_65

    if-nez v2, :cond_72

    goto :goto_65

    :cond_72
    iget-object v3, v0, Ld3/a$a;->a:Landroid/graphics/drawable/Drawable;

    instance-of v8, v3, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v8, :cond_7b

    check-cast v3, Landroid/graphics/drawable/BitmapDrawable;

    goto :goto_7c

    :cond_7b
    move-object v3, v6

    :goto_7c
    if-eqz v3, :cond_65

    invoke-virtual {v3}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    if-nez v3, :cond_85

    goto :goto_65

    :cond_85
    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v9, "coil#is_sampled"

    iget-boolean v10, v0, Ld3/a$a;->b:Z

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    invoke-interface {v8, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v9, v0, Ld3/a$a;->d:Ljava/lang/String;

    if-eqz v9, :cond_9e

    const-string v10, "coil#disk_cache_key"

    invoke-interface {v8, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9e
    new-instance v9, Lcoil/memory/MemoryCache$b;

    invoke-direct {v9, v3, v8}, Lcoil/memory/MemoryCache$b;-><init>(Landroid/graphics/Bitmap;Ljava/util/Map;)V

    invoke-interface {v1, v2, v9}, Lcoil/memory/MemoryCache;->c(Lcoil/memory/MemoryCache$Key;Lcoil/memory/MemoryCache$b;)V

    const/4 v1, 0x1

    :goto_a7
    iget-object v9, v0, Ld3/a$a;->a:Landroid/graphics/drawable/Drawable;

    iget-object v10, v5, Ld3/g;->c:Lh3/g;

    iget-object v11, v0, Ld3/a$a;->c:Lz2/d;

    iget-object v2, v5, Ld3/g;->g:Lcoil/memory/MemoryCache$Key;

    if-eqz v1, :cond_b3

    move-object v12, v2

    goto :goto_b4

    :cond_b3
    move-object v12, v6

    :goto_b4
    iget-object v13, v0, Ld3/a$a;->d:Ljava/lang/String;

    iget-boolean v14, v0, Ld3/a$a;->b:Z

    iget-object v0, v5, Ld3/g;->h:Ld3/i$a;

    sget-object v1, Lm3/j;->a:[Landroid/graphics/Bitmap$Config;

    instance-of v1, v0, Ld3/k;

    if-eqz v1, :cond_c8

    check-cast v0, Ld3/k;

    iget-boolean v0, v0, Ld3/k;->g:Z

    if-eqz v0, :cond_c8

    const/4 v15, 0x1

    goto :goto_c9

    :cond_c8
    const/4 v15, 0x0

    :goto_c9
    new-instance v8, Lh3/p;

    invoke-direct/range {v8 .. v15}, Lh3/p;-><init>(Landroid/graphics/drawable/Drawable;Lh3/g;Lz2/d;Lcoil/memory/MemoryCache$Key;Ljava/lang/String;ZZ)V

    return-object v8

    :goto_cf
    :try_start_cf
    monitor-exit v1
    :try_end_d0
    .catchall {:try_start_cf .. :try_end_d0} :catchall_4c

    throw v0
.end method
