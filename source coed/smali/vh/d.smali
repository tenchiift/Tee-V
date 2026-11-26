###### Class vh.d (vh.d)
.class public final Lvh/d;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "studio.scillarium.ottnavigator.utils.AnimUtils$swapImagesOnLoaded$1"
    f = "AnimUtils.kt"
    l = {}
    m = "invokeSuspend"
.end annotation


# instance fields
.field public final synthetic a:Landroid/widget/ImageView;

.field public final synthetic b:Landroid/net/Uri;

.field public final synthetic c:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Landroid/net/Uri;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic d:Landroid/widget/ImageView;

.field public final synthetic e:I

.field public final synthetic f:Lag/a0;

.field public final synthetic g:Landroid/widget/ImageView;

.field public final synthetic h:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Landroid/net/Uri;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/widget/ImageView;Landroid/net/Uri;Lpc/l;Landroid/widget/ImageView;ILag/a0;Landroid/widget/ImageView;Lpc/l;Lgc/d;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/ImageView;",
            "Landroid/net/Uri;",
            "Lpc/l<",
            "-",
            "Landroid/net/Uri;",
            "Lcc/r;",
            ">;",
            "Landroid/widget/ImageView;",
            "I",
            "Lag/a0;",
            "Landroid/widget/ImageView;",
            "Lpc/l<",
            "-",
            "Landroid/net/Uri;",
            "Lcc/r;",
            ">;",
            "Lgc/d<",
            "-",
            "Lvh/d;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lvh/d;->a:Landroid/widget/ImageView;

    iput-object p2, p0, Lvh/d;->b:Landroid/net/Uri;

    iput-object p3, p0, Lvh/d;->c:Lpc/l;

    iput-object p4, p0, Lvh/d;->d:Landroid/widget/ImageView;

    iput p5, p0, Lvh/d;->e:I

    iput-object p6, p0, Lvh/d;->f:Lag/a0;

    iput-object p7, p0, Lvh/d;->g:Landroid/widget/ImageView;

    iput-object p8, p0, Lvh/d;->h:Lpc/l;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p9}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "*>;)",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    new-instance v0, Lvh/d;

    iget-object v7, p0, Lvh/d;->g:Landroid/widget/ImageView;

    iget-object v8, p0, Lvh/d;->h:Lpc/l;

    iget-object v1, p0, Lvh/d;->a:Landroid/widget/ImageView;

    iget-object v2, p0, Lvh/d;->b:Landroid/net/Uri;

    iget-object v3, p0, Lvh/d;->c:Lpc/l;

    iget-object v4, p0, Lvh/d;->d:Landroid/widget/ImageView;

    iget v5, p0, Lvh/d;->e:I

    iget-object v6, p0, Lvh/d;->f:Lag/a0;

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lvh/d;-><init>(Landroid/widget/ImageView;Landroid/net/Uri;Lpc/l;Landroid/widget/ImageView;ILag/a0;Landroid/widget/ImageView;Lpc/l;Lgc/d;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Lvh/d;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Lvh/d;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Lvh/d;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object v7, p0, Lvh/d;->a:Landroid/widget/ImageView;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object p1

    new-instance v10, Lh3/g$a;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v10, v0}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lvh/d;->b:Landroid/net/Uri;

    iput-object v2, v10, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v10, v7}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    const/4 v0, 0x0

    invoke-virtual {v10, v0}, Lh3/g$a;->b(Z)V

    new-instance v0, Lvh/d$a;

    iget-object v1, p0, Lvh/d;->c:Lpc/l;

    iget-object v3, p0, Lvh/d;->d:Landroid/widget/ImageView;

    iget v4, p0, Lvh/d;->e:I

    iget-object v5, p0, Lvh/d;->f:Lag/a0;

    iget-object v6, p0, Lvh/d;->g:Landroid/widget/ImageView;

    iget-object v8, p0, Lvh/d;->h:Lpc/l;

    move-object v9, v2

    invoke-direct/range {v0 .. v9}, Lvh/d$a;-><init>(Lpc/l;Landroid/net/Uri;Landroid/widget/ImageView;ILag/a0;Landroid/widget/ImageView;Landroid/widget/ImageView;Lpc/l;Landroid/net/Uri;)V

    iput-object v0, v10, Lh3/g$a;->e:Lh3/g$b;

    invoke-virtual {v10}, Lh3/g$a;->a()Lh3/g;

    move-result-object v0

    invoke-interface {p1, v0}, Ly2/d;->a(Lh3/g;)Lh3/d;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class vh.d.a (vh.d$a)
.class public final Lvh/d$a;
.super Ljava/lang/Object;

# interfaces
.implements Lh3/g$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic b:Lpc/l;

.field public final synthetic c:Landroid/net/Uri;

.field public final synthetic d:Landroid/widget/ImageView;

.field public final synthetic e:I

.field public final synthetic f:Lag/a0;

.field public final synthetic g:Landroid/widget/ImageView;

.field public final synthetic h:Landroid/widget/ImageView;

.field public final synthetic i:Lpc/l;

.field public final synthetic j:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Lpc/l;Landroid/net/Uri;Landroid/widget/ImageView;ILag/a0;Landroid/widget/ImageView;Landroid/widget/ImageView;Lpc/l;Landroid/net/Uri;)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/d$a;->b:Lpc/l;

    iput-object p2, p0, Lvh/d$a;->c:Landroid/net/Uri;

    iput-object p3, p0, Lvh/d$a;->d:Landroid/widget/ImageView;

    iput p4, p0, Lvh/d$a;->e:I

    iput-object p5, p0, Lvh/d$a;->f:Lag/a0;

    iput-object p6, p0, Lvh/d$a;->g:Landroid/widget/ImageView;

    iput-object p7, p0, Lvh/d$a;->h:Landroid/widget/ImageView;

    iput-object p8, p0, Lvh/d$a;->i:Lpc/l;

    iput-object p9, p0, Lvh/d$a;->j:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Lvh/d$a;->b:Lpc/l;

    if-eqz v0, :cond_9

    iget-object v1, p0, Lvh/d$a;->c:Landroid/net/Uri;

    invoke-interface {v0, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    return-void
.end method

.method public final onSuccess()V
    .registers 7

    iget-object v0, p0, Lvh/d$a;->d:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lvh/d$a;->e:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_54

    :cond_13
    const/high16 v0, 0x3f800000    # 1.0f

    iget-object v1, p0, Lvh/d$a;->h:Landroid/widget/ImageView;

    const/4 v2, 0x0

    iget-object v3, p0, Lvh/d$a;->g:Landroid/widget/ImageView;

    iget-object v4, p0, Lvh/d$a;->f:Lag/a0;

    if-nez v4, :cond_25

    invoke-virtual {v3, v2}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setAlpha(F)V

    goto :goto_4b

    :cond_25
    iget-wide v4, v4, Lag/a0;->a:J

    invoke-virtual {v3, v0}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :goto_4b
    iget-object v0, p0, Lvh/d$a;->i:Lpc/l;

    if-eqz v0, :cond_54

    iget-object v1, p0, Lvh/d$a;->j:Landroid/net/Uri;

    invoke-interface {v0, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_54
    :goto_54
    return-void
.end method
