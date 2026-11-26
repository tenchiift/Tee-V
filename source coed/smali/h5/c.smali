###### Class h5.c (h5.c)
.class public final Lh5/c;
.super Ljava/lang/Object;

# interfaces
.implements Lh5/e;


# instance fields
.field public final a:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lh5/c;->a:Ljava/lang/Object;

    return-void
.end method

.method public static b(Lc5/t0$d;)Lcom/google/android/exoplayer2/drm/b;
    .registers 2

    new-instance v0, Lc7/u$d;

    invoke-direct {v0}, Lc7/u$d;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public final a(Lc5/t0;)Lcom/google/android/exoplayer2/drm/e;
    .registers 3

    iget-object v0, p1, Lc5/t0;->b:Lc5/t0$f;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p1, Lc5/t0;->b:Lc5/t0$f;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lcom/google/android/exoplayer2/drm/e;->a:Lcom/google/android/exoplayer2/drm/e$a;

    return-object p1
.end method
