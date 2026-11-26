###### Class coil.memory.d (coil.memory.d)
.class public final Lcoil/memory/d;
.super Ljava/lang/Object;

# interfaces
.implements Lcoil/memory/MemoryCache;


# instance fields
.field public final a:Lcoil/memory/g;

.field public final b:Lcoil/memory/h;


# direct methods
.method public constructor <init>(Lcoil/memory/g;Lcoil/memory/h;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcoil/memory/d;->a:Lcoil/memory/g;

    iput-object p2, p0, Lcoil/memory/d;->b:Lcoil/memory/h;

    return-void
.end method


# virtual methods
.method public final a(I)V
    .registers 3

    iget-object v0, p0, Lcoil/memory/d;->a:Lcoil/memory/g;

    invoke-interface {v0, p1}, Lcoil/memory/g;->a(I)V

    iget-object v0, p0, Lcoil/memory/d;->b:Lcoil/memory/h;

    invoke-interface {v0, p1}, Lcoil/memory/h;->a(I)V

    return-void
.end method

.method public final b(Lcoil/memory/MemoryCache$Key;)Lcoil/memory/MemoryCache$b;
    .registers 3

    iget-object v0, p0, Lcoil/memory/d;->a:Lcoil/memory/g;

    invoke-interface {v0, p1}, Lcoil/memory/g;->b(Lcoil/memory/MemoryCache$Key;)Lcoil/memory/MemoryCache$b;

    move-result-object v0

    if-nez v0, :cond_f

    iget-object v0, p0, Lcoil/memory/d;->b:Lcoil/memory/h;

    invoke-interface {v0, p1}, Lcoil/memory/h;->b(Lcoil/memory/MemoryCache$Key;)Lcoil/memory/MemoryCache$b;

    move-result-object p1

    return-object p1

    :cond_f
    return-object v0
.end method

.method public final c(Lcoil/memory/MemoryCache$Key;Lcoil/memory/MemoryCache$b;)V
    .registers 5

    iget-object v0, p1, Lcoil/memory/MemoryCache$Key;->b:Ljava/util/Map;

    invoke-static {v0}, Lm3/b;->b(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iget-object p1, p1, Lcoil/memory/MemoryCache$Key;->a:Ljava/lang/String;

    new-instance v1, Lcoil/memory/MemoryCache$Key;

    invoke-direct {v1, p1, v0}, Lcoil/memory/MemoryCache$Key;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    iget-object p1, p2, Lcoil/memory/MemoryCache$b;->a:Landroid/graphics/Bitmap;

    iget-object p2, p2, Lcoil/memory/MemoryCache$b;->b:Ljava/util/Map;

    invoke-static {p2}, Lm3/b;->b(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p2

    iget-object v0, p0, Lcoil/memory/d;->a:Lcoil/memory/g;

    invoke-interface {v0, v1, p1, p2}, Lcoil/memory/g;->d(Lcoil/memory/MemoryCache$Key;Landroid/graphics/Bitmap;Ljava/util/Map;)V

    return-void
.end method

.method public final clear()V
    .registers 2

    iget-object v0, p0, Lcoil/memory/d;->a:Lcoil/memory/g;

    invoke-interface {v0}, Lcoil/memory/g;->c()V

    iget-object v0, p0, Lcoil/memory/d;->b:Lcoil/memory/h;

    invoke-interface {v0}, Lcoil/memory/h;->c()V

    return-void
.end method
