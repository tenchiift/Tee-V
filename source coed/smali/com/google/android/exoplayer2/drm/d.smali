###### Class com.google.android.exoplayer2.drm.d (com.google.android.exoplayer2.drm.d)
.class public interface abstract Lcom/google/android/exoplayer2/drm/d;
.super Ljava/lang/Object;


# virtual methods
.method public abstract B(ILg6/q$a;I)V
.end method

.method public abstract G(ILg6/q$a;Ljava/lang/Exception;)V
.end method

.method public abstract O(ILg6/q$a;)V
.end method

.method public abstract l(ILg6/q$a;)V
.end method

.method public abstract s(ILg6/q$a;)V
.end method

###### Class com.google.android.exoplayer2.drm.d.a (com.google.android.exoplayer2.drm.d$a)
.class public final Lcom/google/android/exoplayer2/drm/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/exoplayer2/drm/d$a$a;
    }
.end annotation


# instance fields
.field public final a:I

.field public final b:Lg6/q$a;

.field public final c:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/google/android/exoplayer2/drm/d$a$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 4

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/google/android/exoplayer2/drm/d$a;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILg6/q$a;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILg6/q$a;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/google/android/exoplayer2/drm/d$a$a;",
            ">;I",
            "Lg6/q$a;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/d$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    iput p2, p0, Lcom/google/android/exoplayer2/drm/d$a;->a:I

    iput-object p3, p0, Lcom/google/android/exoplayer2/drm/d$a;->b:Lg6/q$a;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 6

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/d$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/exoplayer2/drm/d$a$a;

    iget-object v2, v1, Lcom/google/android/exoplayer2/drm/d$a$a;->b:Lcom/google/android/exoplayer2/drm/d;

    iget-object v1, v1, Lcom/google/android/exoplayer2/drm/d$a$a;->a:Landroid/os/Handler;

    new-instance v3, Lcom/applovin/impl/adview/q;

    const/4 v4, 0x4

    invoke-direct {v3, v4, p0, v2}, Lcom/applovin/impl/adview/q;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1, v3}, Ld7/j0;->I(Landroid/os/Handler;Ljava/lang/Runnable;)V

    goto :goto_6

    :cond_20
    return-void
.end method

.method public final b()V
    .registers 6

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/d$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/exoplayer2/drm/d$a$a;

    iget-object v2, v1, Lcom/google/android/exoplayer2/drm/d$a$a;->b:Lcom/google/android/exoplayer2/drm/d;

    iget-object v1, v1, Lcom/google/android/exoplayer2/drm/d$a$a;->a:Landroid/os/Handler;

    new-instance v3, Lcom/applovin/impl/p9;

    const/4 v4, 0x7

    invoke-direct {v3, v4, p0, v2}, Lcom/applovin/impl/p9;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1, v3}, Ld7/j0;->I(Landroid/os/Handler;Ljava/lang/Runnable;)V

    goto :goto_6

    :cond_20
    return-void
.end method

.method public final c(I)V
    .registers 6

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/d$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/exoplayer2/drm/d$a$a;

    iget-object v2, v1, Lcom/google/android/exoplayer2/drm/d$a$a;->b:Lcom/google/android/exoplayer2/drm/d;

    iget-object v1, v1, Lcom/google/android/exoplayer2/drm/d$a$a;->a:Landroid/os/Handler;

    new-instance v3, Lh5/d;

    invoke-direct {v3, p0, v2, p1}, Lh5/d;-><init>(Lcom/google/android/exoplayer2/drm/d$a;Lcom/google/android/exoplayer2/drm/d;I)V

    invoke-static {v1, v3}, Ld7/j0;->I(Landroid/os/Handler;Ljava/lang/Runnable;)V

    goto :goto_6

    :cond_1f
    return-void
.end method

.method public final d(Ljava/lang/Exception;)V
    .registers 7

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/d$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/exoplayer2/drm/d$a$a;

    iget-object v2, v1, Lcom/google/android/exoplayer2/drm/d$a$a;->b:Lcom/google/android/exoplayer2/drm/d;

    iget-object v1, v1, Lcom/google/android/exoplayer2/drm/d$a$a;->a:Landroid/os/Handler;

    new-instance v3, Lcom/applovin/impl/sdk/d0;

    const/4 v4, 0x1

    invoke-direct {v3, p0, v2, p1, v4}, Lcom/applovin/impl/sdk/d0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v1, v3}, Ld7/j0;->I(Landroid/os/Handler;Ljava/lang/Runnable;)V

    goto :goto_6

    :cond_20
    return-void
.end method

.method public final e()V
    .registers 6

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/d$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/exoplayer2/drm/d$a$a;

    iget-object v2, v1, Lcom/google/android/exoplayer2/drm/d$a$a;->b:Lcom/google/android/exoplayer2/drm/d;

    iget-object v1, v1, Lcom/google/android/exoplayer2/drm/d$a$a;->a:Landroid/os/Handler;

    new-instance v3, Lcom/applovin/impl/ka;

    const/4 v4, 0x5

    invoke-direct {v3, v4, p0, v2}, Lcom/applovin/impl/ka;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1, v3}, Ld7/j0;->I(Landroid/os/Handler;Ljava/lang/Runnable;)V

    goto :goto_6

    :cond_20
    return-void
.end method

###### Class com.google.android.exoplayer2.drm.d.a.C0084a (com.google.android.exoplayer2.drm.d$a$a)
.class public final Lcom/google/android/exoplayer2/drm/d$a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Landroid/os/Handler;

.field public b:Lcom/google/android/exoplayer2/drm/d;

###### Class h5.d (h5.d)
.class public final synthetic Lh5/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/google/android/exoplayer2/drm/d$a;

.field public final synthetic b:Lcom/google/android/exoplayer2/drm/d;

.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/exoplayer2/drm/d$a;Lcom/google/android/exoplayer2/drm/d;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh5/d;->a:Lcom/google/android/exoplayer2/drm/d$a;

    iput-object p2, p0, Lh5/d;->b:Lcom/google/android/exoplayer2/drm/d;

    iput p3, p0, Lh5/d;->c:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lh5/d;->a:Lcom/google/android/exoplayer2/drm/d$a;

    iget v1, v0, Lcom/google/android/exoplayer2/drm/d$a;->a:I

    iget-object v0, v0, Lcom/google/android/exoplayer2/drm/d$a;->b:Lg6/q$a;

    iget-object v2, p0, Lh5/d;->b:Lcom/google/android/exoplayer2/drm/d;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v3, p0, Lh5/d;->c:I

    invoke-interface {v2, v1, v0, v3}, Lcom/google/android/exoplayer2/drm/d;->B(ILg6/q$a;I)V

    return-void
.end method
