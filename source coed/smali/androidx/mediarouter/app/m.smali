###### Class androidx.mediarouter.app.m (androidx.mediarouter.app.m)
.class public final Landroidx/mediarouter/app/m;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/w$g;

.field public final synthetic b:Landroidx/mediarouter/app/l$d$c;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/l$d$c;Landroidx/mediarouter/media/w$g;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/m;->b:Landroidx/mediarouter/app/l$d$c;

    iput-object p2, p0, Landroidx/mediarouter/app/m;->a:Landroidx/mediarouter/media/w$g;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget-object p1, p0, Landroidx/mediarouter/app/m;->b:Landroidx/mediarouter/app/l$d$c;

    iget-object v0, p1, Landroidx/mediarouter/app/l$d$c;->f:Landroidx/mediarouter/app/l$d;

    iget-object v0, v0, Landroidx/mediarouter/app/l$d;->o:Landroidx/mediarouter/app/l;

    iget-object v1, p0, Landroidx/mediarouter/app/m;->a:Landroidx/mediarouter/media/w$g;

    iput-object v1, v0, Landroidx/mediarouter/app/l;->n:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Landroidx/mediarouter/media/w$d;->h(Landroidx/mediarouter/media/w$g;I)V

    iget-object v0, p1, Landroidx/mediarouter/app/l$d$c;->c:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object p1, p1, Landroidx/mediarouter/app/l$d$c;->d:Landroid/widget/ProgressBar;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
