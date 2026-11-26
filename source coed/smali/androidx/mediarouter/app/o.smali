###### Class androidx.mediarouter.app.o (androidx.mediarouter.app.o)
.class public final Landroidx/mediarouter/app/o;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/n$h$c;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/n$h$c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/o;->a:Landroidx/mediarouter/app/n$h$c;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget-object p1, p0, Landroidx/mediarouter/app/o;->a:Landroidx/mediarouter/app/n$h$c;

    iget-object v0, p1, Landroidx/mediarouter/app/n$h$c;->h:Landroidx/mediarouter/app/n$h;

    iget-object v0, v0, Landroidx/mediarouter/app/n$h;->r:Landroidx/mediarouter/app/n;

    iget-object v0, v0, Landroidx/mediarouter/app/n;->f:Landroidx/mediarouter/media/w;

    iget-object v1, p1, Landroidx/mediarouter/app/n$h$c;->g:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object v2, v0, Landroidx/mediarouter/media/w$d;->r:Landroidx/mediarouter/media/p$e;

    instance-of v2, v2, Landroidx/mediarouter/media/p$b;

    if-eqz v2, :cond_4a

    iget-object v2, v0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v2, v1}, Landroidx/mediarouter/media/w$g;->a(Landroidx/mediarouter/media/w$g;)Landroidx/mediarouter/media/w$g$a;

    move-result-object v2

    if-eqz v2, :cond_36

    iget-object v2, v2, Landroidx/mediarouter/media/w$g$a;->a:Landroidx/mediarouter/media/p$b$b;

    if-eqz v2, :cond_36

    iget-boolean v2, v2, Landroidx/mediarouter/media/p$b$b;->e:Z

    if-eqz v2, :cond_36

    iget-object v0, v0, Landroidx/mediarouter/media/w$d;->r:Landroidx/mediarouter/media/p$e;

    check-cast v0, Landroidx/mediarouter/media/p$b;

    iget-object v1, v1, Landroidx/mediarouter/media/w$g;->b:Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/p$b;->p(Ljava/util/List;)V

    goto :goto_3d

    :cond_36
    const-string v0, "MediaRouter"

    const-string v1, "Ignoring attempt to transfer to a non-transferable route."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3d
    iget-object v0, p1, Landroidx/mediarouter/app/n$h$c;->c:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object p1, p1, Landroidx/mediarouter/app/n$h$c;->d:Landroid/widget/ProgressBar;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_4a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "There is no currently selected dynamic group route."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
