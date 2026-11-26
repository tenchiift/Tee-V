###### Class coil.memory.e (coil.memory.e)
.class public final Lcoil/memory/e;
.super Ljava/lang/Object;

# interfaces
.implements Lcoil/memory/g;


# instance fields
.field public final a:Lcoil/memory/h;

.field public final b:Lcoil/memory/e$b;


# direct methods
.method public constructor <init>(ILcoil/memory/h;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcoil/memory/e;->a:Lcoil/memory/h;

    new-instance p2, Lcoil/memory/e$b;

    invoke-direct {p2, p1, p0}, Lcoil/memory/e$b;-><init>(ILcoil/memory/e;)V

    iput-object p2, p0, Lcoil/memory/e;->b:Lcoil/memory/e$b;

    return-void
.end method


# virtual methods
.method public final a(I)V
    .registers 4

    const/16 v0, 0x28

    if-lt p1, v0, :cond_8

    invoke-virtual {p0}, Lcoil/memory/e;->c()V

    return-void

    :cond_8
    const/16 v0, 0xa

    if-gt v0, p1, :cond_21

    const/16 v0, 0x14

    if-ge p1, v0, :cond_21

    iget-object p1, p0, Lcoil/memory/e;->b:Lcoil/memory/e$b;

    iget-object v0, p1, Lv/f;->c:Landroidx/lifecycle/s;

    monitor-enter v0

    :try_start_15
    iget v1, p1, Lv/f;->d:I
    :try_end_17
    .catchall {:try_start_15 .. :try_end_17} :catchall_1e

    monitor-exit v0

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {p1, v1}, Lv/f;->g(I)V

    return-void

    :catchall_1e
    move-exception p1

    monitor-exit v0

    throw p1

    :cond_21
    return-void
.end method

.method public final b(Lcoil/memory/MemoryCache$Key;)Lcoil/memory/MemoryCache$b;
    .registers 4

    iget-object v0, p0, Lcoil/memory/e;->b:Lcoil/memory/e$b;

    invoke-virtual {v0, p1}, Lv/f;->b(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcoil/memory/e$a;

    if-eqz p1, :cond_14

    new-instance v0, Lcoil/memory/MemoryCache$b;

    iget-object v1, p1, Lcoil/memory/e$a;->a:Landroid/graphics/Bitmap;

    iget-object p1, p1, Lcoil/memory/e$a;->b:Ljava/util/Map;

    invoke-direct {v0, v1, p1}, Lcoil/memory/MemoryCache$b;-><init>(Landroid/graphics/Bitmap;Ljava/util/Map;)V

    return-object v0

    :cond_14
    const/4 p1, 0x0

    return-object p1
.end method

.method public final c()V
    .registers 3

    iget-object v0, p0, Lcoil/memory/e;->b:Lcoil/memory/e$b;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lv/f;->g(I)V

    return-void
.end method

.method public final d(Lcoil/memory/MemoryCache$Key;Landroid/graphics/Bitmap;Ljava/util/Map;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcoil/memory/MemoryCache$Key;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-static {p2}, Lm3/a;->a(Landroid/graphics/Bitmap;)I

    move-result v0

    iget-object v1, p0, Lcoil/memory/e;->b:Lcoil/memory/e$b;

    iget-object v2, v1, Lv/f;->c:Landroidx/lifecycle/s;

    monitor-enter v2

    :try_start_9
    iget v1, v1, Lv/f;->a:I
    :try_end_b
    .catchall {:try_start_9 .. :try_end_b} :catchall_24

    monitor-exit v2

    if-gt v0, v1, :cond_19

    iget-object v1, p0, Lcoil/memory/e;->b:Lcoil/memory/e$b;

    new-instance v2, Lcoil/memory/e$a;

    invoke-direct {v2, p2, p3, v0}, Lcoil/memory/e$a;-><init>(Landroid/graphics/Bitmap;Ljava/util/Map;I)V

    invoke-virtual {v1, p1, v2}, Lv/f;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_19
    iget-object v1, p0, Lcoil/memory/e;->b:Lcoil/memory/e$b;

    invoke-virtual {v1, p1}, Lv/f;->d(Lcoil/memory/MemoryCache$Key;)V

    iget-object v1, p0, Lcoil/memory/e;->a:Lcoil/memory/h;

    invoke-interface {v1, p1, p2, p3, v0}, Lcoil/memory/h;->d(Lcoil/memory/MemoryCache$Key;Landroid/graphics/Bitmap;Ljava/util/Map;I)V

    return-void

    :catchall_24
    move-exception p1

    monitor-exit v2

    throw p1
.end method

###### Class coil.memory.e.a (coil.memory.e$a)
.class public final Lcoil/memory/e$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/graphics/Bitmap;

.field public final b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final c:I


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;Ljava/util/Map;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;I)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcoil/memory/e$a;->a:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lcoil/memory/e$a;->b:Ljava/util/Map;

    iput p3, p0, Lcoil/memory/e$a;->c:I

    return-void
.end method

###### Class coil.memory.e.b (coil.memory.e$b)
.class public final Lcoil/memory/e$b;
.super Lv/f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lv/f<",
        "Lcoil/memory/MemoryCache$Key;",
        "Lcoil/memory/e$a;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic g:Lcoil/memory/e;


# direct methods
.method public constructor <init>(ILcoil/memory/e;)V
    .registers 3

    iput-object p2, p0, Lcoil/memory/e$b;->g:Lcoil/memory/e;

    invoke-direct {p0, p1}, Lv/f;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6

    check-cast p1, Lcoil/memory/MemoryCache$Key;

    check-cast p2, Lcoil/memory/e$a;

    check-cast p3, Lcoil/memory/e$a;

    iget-object p3, p0, Lcoil/memory/e$b;->g:Lcoil/memory/e;

    iget-object p3, p3, Lcoil/memory/e;->a:Lcoil/memory/h;

    iget-object v0, p2, Lcoil/memory/e$a;->a:Landroid/graphics/Bitmap;

    iget-object v1, p2, Lcoil/memory/e$a;->b:Ljava/util/Map;

    iget p2, p2, Lcoil/memory/e$a;->c:I

    invoke-interface {p3, p1, v0, v1, p2}, Lcoil/memory/h;->d(Lcoil/memory/MemoryCache$Key;Landroid/graphics/Bitmap;Ljava/util/Map;I)V

    return-void
.end method

.method public final f(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lcoil/memory/MemoryCache$Key;

    check-cast p2, Lcoil/memory/e$a;

    iget p1, p2, Lcoil/memory/e$a;->c:I

    return p1
.end method
