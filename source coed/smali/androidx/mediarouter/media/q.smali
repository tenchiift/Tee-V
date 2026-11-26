###### Class androidx.mediarouter.media.q (androidx.mediarouter.media.q)
.class public final Landroidx/mediarouter/media/q;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/p$b$c;

.field public final synthetic b:Landroidx/mediarouter/media/n;

.field public final synthetic c:Ljava/util/ArrayList;

.field public final synthetic d:Landroidx/mediarouter/media/p$b;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/p$b;Landroidx/mediarouter/media/p$b$c;Landroidx/mediarouter/media/n;Ljava/util/ArrayList;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/q;->d:Landroidx/mediarouter/media/p$b;

    iput-object p2, p0, Landroidx/mediarouter/media/q;->a:Landroidx/mediarouter/media/p$b$c;

    iput-object p3, p0, Landroidx/mediarouter/media/q;->b:Landroidx/mediarouter/media/n;

    iput-object p4, p0, Landroidx/mediarouter/media/q;->c:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Landroidx/mediarouter/media/q;->b:Landroidx/mediarouter/media/n;

    iget-object v1, p0, Landroidx/mediarouter/media/q;->c:Ljava/util/ArrayList;

    iget-object v2, p0, Landroidx/mediarouter/media/q;->a:Landroidx/mediarouter/media/p$b$c;

    iget-object v3, p0, Landroidx/mediarouter/media/q;->d:Landroidx/mediarouter/media/p$b;

    invoke-interface {v2, v3, v0, v1}, Landroidx/mediarouter/media/p$b$c;->a(Landroidx/mediarouter/media/p$b;Landroidx/mediarouter/media/n;Ljava/util/Collection;)V

    return-void
.end method
