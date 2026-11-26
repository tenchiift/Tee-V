###### Class androidx.mediarouter.media.p0 (androidx.mediarouter.media.p0)
.class public final Landroidx/mediarouter/media/p0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/q0$a;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/q0$a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/p0;->a:Landroidx/mediarouter/media/q0$a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Landroidx/mediarouter/media/p0;->a:Landroidx/mediarouter/media/q0$a;

    iget-object v0, v0, Landroidx/mediarouter/media/q0$a;->h:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_18

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/w$c;

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4}, Landroidx/mediarouter/media/w$c;->a(Landroid/os/Bundle;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_18
    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    return-void
.end method
