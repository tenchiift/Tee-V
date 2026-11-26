###### Class androidx.mediarouter.media.z (androidx.mediarouter.media.z)
.class public final Landroidx/mediarouter/media/z;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroidx/mediarouter/media/a0;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/a0;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/z;->b:Landroidx/mediarouter/media/a0;

    iput p2, p0, Landroidx/mediarouter/media/z;->a:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/media/z;->b:Landroidx/mediarouter/media/a0;

    iget-object v0, v0, Landroidx/mediarouter/media/a0;->f:Landroidx/mediarouter/media/w$d$d;

    iget-object v0, v0, Landroidx/mediarouter/media/w$d$d;->c:Landroidx/mediarouter/media/w$d;

    iget-object v0, v0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    if-eqz v0, :cond_f

    iget v1, p0, Landroidx/mediarouter/media/z;->a:I

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/w$g;->j(I)V

    :cond_f
    return-void
.end method
