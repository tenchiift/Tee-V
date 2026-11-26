###### Class k7.z0 (k7.z0)
.class public final Lk7/z0;
.super Landroid/util/LruCache;


# instance fields
.field public final synthetic a:Lk7/b;


# direct methods
.method public constructor <init>(Lk7/b;)V
    .registers 2

    iput-object p1, p0, Lk7/z0;->a:Lk7/b;

    const/16 p1, 0x14

    invoke-direct {p0, p1}, Landroid/util/LruCache;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic entryRemoved(ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6

    iget-object v0, p0, Lk7/z0;->a:Lk7/b;

    iget-object v0, v0, Lk7/b;->g:Ljava/util/ArrayList;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Lcom/google/android/gms/cast/MediaQueueItem;

    check-cast p4, Lcom/google/android/gms/cast/MediaQueueItem;

    if-nez p1, :cond_d

    return-void

    :cond_d
    invoke-static {v0}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method
