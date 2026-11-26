###### Class androidx.mediarouter.app.l (androidx.mediarouter.app.l)
.class public final Landroidx/mediarouter/app/l;
.super Landroidx/appcompat/app/w;


# instance fields
.field public final f:Landroidx/mediarouter/media/w;

.field public final g:Landroidx/mediarouter/app/l$c;

.field public final h:Landroid/content/Context;

.field public i:Landroidx/mediarouter/media/v;

.field public j:Ljava/util/ArrayList;

.field public k:Landroidx/mediarouter/app/l$d;

.field public l:Landroidx/recyclerview/widget/RecyclerView;

.field public m:Z

.field public n:Landroidx/mediarouter/media/w$g;

.field public final o:J

.field public p:J

.field public final q:Landroidx/mediarouter/app/l$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroidx/mediarouter/app/q;->a(Landroid/content/Context;Z)Landroid/view/ContextThemeWrapper;

    move-result-object p1

    const v0, 0x7f040442

    invoke-static {v0, p1}, Landroidx/mediarouter/app/q;->g(ILandroid/content/Context;)I

    move-result v0

    if-nez v0, :cond_12

    invoke-static {p1}, Landroidx/mediarouter/app/q;->e(Landroid/content/Context;)I

    move-result v0

    :cond_12
    invoke-direct {p0, p1, v0}, Landroidx/appcompat/app/w;-><init>(Landroid/content/Context;I)V

    sget-object p1, Landroidx/mediarouter/media/v;->c:Landroidx/mediarouter/media/v;

    iput-object p1, p0, Landroidx/mediarouter/app/l;->i:Landroidx/mediarouter/media/v;

    new-instance p1, Landroidx/mediarouter/app/l$a;

    invoke-direct {p1, p0}, Landroidx/mediarouter/app/l$a;-><init>(Landroidx/mediarouter/app/l;)V

    iput-object p1, p0, Landroidx/mediarouter/app/l;->q:Landroidx/mediarouter/app/l$a;

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroidx/mediarouter/media/w;->c(Landroid/content/Context;)Landroidx/mediarouter/media/w;

    move-result-object v0

    iput-object v0, p0, Landroidx/mediarouter/app/l;->f:Landroidx/mediarouter/media/w;

    new-instance v0, Landroidx/mediarouter/app/l$c;

    invoke-direct {v0, p0}, Landroidx/mediarouter/app/l$c;-><init>(Landroidx/mediarouter/app/l;)V

    iput-object v0, p0, Landroidx/mediarouter/app/l;->g:Landroidx/mediarouter/app/l$c;

    iput-object p1, p0, Landroidx/mediarouter/app/l;->h:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0b003a

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    int-to-long v0, p1

    iput-wide v0, p0, Landroidx/mediarouter/app/l;->o:J

    return-void
.end method


# virtual methods
.method public final e()V
    .registers 8

    iget-object v0, p0, Landroidx/mediarouter/app/l;->n:Landroidx/mediarouter/media/w$g;

    if-eqz v0, :cond_6

    goto/16 :goto_79

    :cond_6
    iget-boolean v0, p0, Landroidx/mediarouter/app/l;->m:Z

    if-eqz v0, :cond_79

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Landroidx/mediarouter/app/l;->f:Landroidx/mediarouter/media/w;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object v1, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object v1, v1, Landroidx/mediarouter/media/w$d;->e:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_1f
    add-int/lit8 v2, v1, -0x1

    if-lez v1, :cond_41

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/mediarouter/media/w$g;

    invoke-virtual {v1}, Landroidx/mediarouter/media/w$g;->c()Z

    move-result v3

    if-nez v3, :cond_3c

    iget-boolean v3, v1, Landroidx/mediarouter/media/w$g;->g:Z

    if-eqz v3, :cond_3c

    iget-object v3, p0, Landroidx/mediarouter/app/l;->i:Landroidx/mediarouter/media/v;

    invoke-virtual {v1, v3}, Landroidx/mediarouter/media/w$g;->g(Landroidx/mediarouter/media/v;)Z

    move-result v1

    if-eqz v1, :cond_3c

    goto :goto_3f

    :cond_3c
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :goto_3f
    move v1, v2

    goto :goto_1f

    :cond_41
    sget-object v1, Landroidx/mediarouter/app/l$e;->a:Landroidx/mediarouter/app/l$e;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Landroidx/mediarouter/app/l;->p:J

    sub-long/2addr v1, v3

    iget-wide v3, p0, Landroidx/mediarouter/app/l;->o:J

    cmp-long v5, v1, v3

    if-ltz v5, :cond_69

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Landroidx/mediarouter/app/l;->p:J

    iget-object v1, p0, Landroidx/mediarouter/app/l;->j:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p0, Landroidx/mediarouter/app/l;->j:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, Landroidx/mediarouter/app/l;->k:Landroidx/mediarouter/app/l$d;

    invoke-virtual {v0}, Landroidx/mediarouter/app/l$d;->a()V

    return-void

    :cond_69
    iget-object v1, p0, Landroidx/mediarouter/app/l;->q:Landroidx/mediarouter/app/l$a;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    iget-wide v5, p0, Landroidx/mediarouter/app/l;->p:J

    add-long/2addr v5, v3

    invoke-virtual {v1, v0, v5, v6}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    :cond_79
    :goto_79
    return-void
.end method

.method public final f(Landroidx/mediarouter/media/v;)V
    .registers 5

    if-eqz p1, :cond_1f

    iget-object v0, p0, Landroidx/mediarouter/app/l;->i:Landroidx/mediarouter/media/v;

    invoke-virtual {v0, p1}, Landroidx/mediarouter/media/v;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    iput-object p1, p0, Landroidx/mediarouter/app/l;->i:Landroidx/mediarouter/media/v;

    iget-boolean v0, p0, Landroidx/mediarouter/app/l;->m:Z

    if-eqz v0, :cond_1b

    iget-object v0, p0, Landroidx/mediarouter/app/l;->f:Landroidx/mediarouter/media/w;

    iget-object v1, p0, Landroidx/mediarouter/app/l;->g:Landroidx/mediarouter/app/l$c;

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/w;->g(Landroidx/mediarouter/media/w$a;)V

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v1, v2}, Landroidx/mediarouter/media/w;->a(Landroidx/mediarouter/media/v;Landroidx/mediarouter/media/w$a;I)V

    :cond_1b
    invoke-virtual {p0}, Landroidx/mediarouter/app/l;->e()V

    :cond_1e
    return-void

    :cond_1f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "selector must not be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final onAttachedToWindow()V
    .registers 5

    invoke-super {p0}, Landroid/app/Dialog;->onAttachedToWindow()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/mediarouter/app/l;->m:Z

    iget-object v1, p0, Landroidx/mediarouter/app/l;->i:Landroidx/mediarouter/media/v;

    iget-object v2, p0, Landroidx/mediarouter/app/l;->g:Landroidx/mediarouter/app/l$c;

    iget-object v3, p0, Landroidx/mediarouter/app/l;->f:Landroidx/mediarouter/media/w;

    invoke-virtual {v3, v1, v2, v0}, Landroidx/mediarouter/media/w;->a(Landroidx/mediarouter/media/v;Landroidx/mediarouter/media/w$a;I)V

    invoke-virtual {p0}, Landroidx/mediarouter/app/l;->e()V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .registers 5

    invoke-super {p0, p1}, Landroidx/appcompat/app/w;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d0141

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/w;->setContentView(I)V

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Landroidx/mediarouter/app/l;->h:Landroid/content/Context;

    invoke-static {v0}, Landroidx/mediarouter/app/q;->h(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1d

    const v1, 0x7f060444

    goto :goto_20

    :cond_1d
    const v1, 0x7f060443

    :goto_20
    invoke-static {v1, v0}, Lj0/a;->b(ILandroid/content/Context;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/l;->j:Ljava/util/ArrayList;

    const p1, 0x7f0a0cc0

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageButton;

    new-instance v1, Landroidx/mediarouter/app/l$b;

    invoke-direct {v1, p0}, Landroidx/mediarouter/app/l$b;-><init>(Landroidx/mediarouter/app/l;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Landroidx/mediarouter/app/l$d;

    invoke-direct {p1, p0}, Landroidx/mediarouter/app/l$d;-><init>(Landroidx/mediarouter/app/l;)V

    iput-object p1, p0, Landroidx/mediarouter/app/l;->k:Landroidx/mediarouter/app/l$d;

    const p1, 0x7f0a0cc2

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p1, p0, Landroidx/mediarouter/app/l;->l:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Landroidx/mediarouter/app/l;->k:Landroidx/mediarouter/app/l$d;

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$f;)V

    iget-object p1, p0, Landroidx/mediarouter/app/l;->l:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(I)V

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$o;)V

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f050006

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    const/4 v2, -0x1

    if-nez p1, :cond_71

    const/4 p1, -0x1

    goto :goto_75

    :cond_71
    invoke-static {v0}, Landroidx/mediarouter/app/k;->a(Landroid/content/Context;)I

    move-result p1

    :goto_75
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_80

    goto :goto_81

    :cond_80
    const/4 v2, -0x2

    :goto_81
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p1, v2}, Landroid/view/Window;->setLayout(II)V

    return-void
.end method

.method public final onDetachedFromWindow()V
    .registers 3

    invoke-super {p0}, Landroid/app/Dialog;->onDetachedFromWindow()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/mediarouter/app/l;->m:Z

    iget-object v0, p0, Landroidx/mediarouter/app/l;->f:Landroidx/mediarouter/media/w;

    iget-object v1, p0, Landroidx/mediarouter/app/l;->g:Landroidx/mediarouter/app/l$c;

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/w;->g(Landroidx/mediarouter/media/w$a;)V

    iget-object v0, p0, Landroidx/mediarouter/app/l;->q:Landroidx/mediarouter/app/l$a;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

###### Class androidx.mediarouter.app.l.a (androidx.mediarouter.app.l$a)
.class public final Landroidx/mediarouter/app/l$a;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/l;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/l;)V
    .registers 2

    iput-object p1, p0, Landroidx/mediarouter/app/l$a;->a:Landroidx/mediarouter/app/l;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .registers 5

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6

    return-void

    :cond_6
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Landroidx/mediarouter/app/l$a;->a:Landroidx/mediarouter/app/l;

    iput-wide v0, v2, Landroidx/mediarouter/app/l;->p:J

    iget-object v0, v2, Landroidx/mediarouter/app/l;->j:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, v2, Landroidx/mediarouter/app/l;->j:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object p1, v2, Landroidx/mediarouter/app/l;->k:Landroidx/mediarouter/app/l$d;

    invoke-virtual {p1}, Landroidx/mediarouter/app/l$d;->a()V

    return-void
.end method

###### Class androidx.mediarouter.app.l.b (androidx.mediarouter.app.l$b)
.class public final Landroidx/mediarouter/app/l$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/l;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/l;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/l$b;->a:Landroidx/mediarouter/app/l;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Landroidx/mediarouter/app/l$b;->a:Landroidx/mediarouter/app/l;

    invoke-virtual {p1}, Landroidx/appcompat/app/w;->dismiss()V

    return-void
.end method

###### Class androidx.mediarouter.app.l.c (androidx.mediarouter.app.l$c)
.class public final Landroidx/mediarouter/app/l$c;
.super Landroidx/mediarouter/media/w$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/l;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/l;)V
    .registers 2

    iput-object p1, p0, Landroidx/mediarouter/app/l$c;->a:Landroidx/mediarouter/app/l;

    invoke-direct {p0}, Landroidx/mediarouter/media/w$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 3

    iget-object p1, p0, Landroidx/mediarouter/app/l$c;->a:Landroidx/mediarouter/app/l;

    invoke-virtual {p1}, Landroidx/mediarouter/app/l;->e()V

    return-void
.end method

.method public final e(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 3

    iget-object p1, p0, Landroidx/mediarouter/app/l$c;->a:Landroidx/mediarouter/app/l;

    invoke-virtual {p1}, Landroidx/mediarouter/app/l;->e()V

    return-void
.end method

.method public final f(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 3

    iget-object p1, p0, Landroidx/mediarouter/app/l$c;->a:Landroidx/mediarouter/app/l;

    invoke-virtual {p1}, Landroidx/mediarouter/app/l;->e()V

    return-void
.end method

.method public final g(Landroidx/mediarouter/media/w$g;)V
    .registers 2

    iget-object p1, p0, Landroidx/mediarouter/app/l$c;->a:Landroidx/mediarouter/app/l;

    invoke-virtual {p1}, Landroidx/appcompat/app/w;->dismiss()V

    return-void
.end method

###### Class androidx.mediarouter.app.l.d (androidx.mediarouter.app.l$d)
.class public final Landroidx/mediarouter/app/l$d;
.super Landroidx/recyclerview/widget/RecyclerView$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/mediarouter/app/l$d$c;,
        Landroidx/mediarouter/app/l$d$a;,
        Landroidx/mediarouter/app/l$d$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$f<",
        "Landroidx/recyclerview/widget/RecyclerView$d0;",
        ">;"
    }
.end annotation


# instance fields
.field public final i:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/mediarouter/app/l$d$b;",
            ">;"
        }
    .end annotation
.end field

.field public final j:Landroid/view/LayoutInflater;

.field public final k:Landroid/graphics/drawable/Drawable;

.field public final l:Landroid/graphics/drawable/Drawable;

.field public final m:Landroid/graphics/drawable/Drawable;

.field public final n:Landroid/graphics/drawable/Drawable;

.field public final synthetic o:Landroidx/mediarouter/app/l;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/l;)V
    .registers 3

    iput-object p1, p0, Landroidx/mediarouter/app/l$d;->o:Landroidx/mediarouter/app/l;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$f;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/app/l$d;->i:Ljava/util/ArrayList;

    iget-object p1, p1, Landroidx/mediarouter/app/l;->h:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Landroidx/mediarouter/app/l$d;->j:Landroid/view/LayoutInflater;

    const v0, 0x7f04043a

    invoke-static {v0, p1}, Landroidx/mediarouter/app/q;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Landroidx/mediarouter/app/l$d;->k:Landroid/graphics/drawable/Drawable;

    const v0, 0x7f040443

    invoke-static {v0, p1}, Landroidx/mediarouter/app/q;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Landroidx/mediarouter/app/l$d;->l:Landroid/graphics/drawable/Drawable;

    const v0, 0x7f040440

    invoke-static {v0, p1}, Landroidx/mediarouter/app/q;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Landroidx/mediarouter/app/l$d;->m:Landroid/graphics/drawable/Drawable;

    const v0, 0x7f04043f

    invoke-static {v0, p1}, Landroidx/mediarouter/app/q;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Landroidx/mediarouter/app/l$d;->n:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroidx/mediarouter/app/l$d;->a()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 7

    iget-object v0, p0, Landroidx/mediarouter/app/l$d;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    new-instance v1, Landroidx/mediarouter/app/l$d$b;

    iget-object v2, p0, Landroidx/mediarouter/app/l$d;->o:Landroidx/mediarouter/app/l;

    iget-object v3, v2, Landroidx/mediarouter/app/l;->h:Landroid/content/Context;

    const v4, 0x7f130344

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Landroidx/mediarouter/app/l$d$b;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, v2, Landroidx/mediarouter/app/l;->j:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_1f
    if-ge v3, v2, :cond_32

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Landroidx/mediarouter/media/w$g;

    new-instance v5, Landroidx/mediarouter/app/l$d$b;

    invoke-direct {v5, v4}, Landroidx/mediarouter/app/l$d$b;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    :cond_32
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$f;->notifyDataSetChanged()V

    return-void
.end method

.method public final getItemCount()I
    .registers 2

    iget-object v0, p0, Landroidx/mediarouter/app/l$d;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public final getItemViewType(I)I
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/app/l$d;->i:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/app/l$d$b;

    iget p1, p1, Landroidx/mediarouter/app/l$d$b;->b:I

    return p1
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$d0;I)V
    .registers 11

    invoke-virtual {p0, p2}, Landroidx/mediarouter/app/l$d;->getItemViewType(I)I

    move-result v0

    iget-object v1, p0, Landroidx/mediarouter/app/l$d;->i:Ljava/util/ArrayList;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroidx/mediarouter/app/l$d$b;

    const/4 v1, 0x1

    if-eq v0, v1, :cond_89

    const-string v2, "RecyclerAdapter"

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1a

    const-string p1, "Cannot bind item to ViewHolder because of wrong view type"

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1a
    check-cast p1, Landroidx/mediarouter/app/l$d$c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p2, p2, Landroidx/mediarouter/app/l$d$b;->a:Ljava/lang/Object;

    check-cast p2, Landroidx/mediarouter/media/w$g;

    iget-object v0, p1, Landroidx/mediarouter/app/l$d$c;->b:Landroid/view/View;

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object v4, p1, Landroidx/mediarouter/app/l$d$c;->d:Landroid/widget/ProgressBar;

    const/4 v5, 0x4

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    new-instance v4, Landroidx/mediarouter/app/m;

    invoke-direct {v4, p1, p2}, Landroidx/mediarouter/app/m;-><init>(Landroidx/mediarouter/app/l$d$c;Landroidx/mediarouter/media/w$g;)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p1, Landroidx/mediarouter/app/l$d$c;->e:Landroid/widget/TextView;

    iget-object v4, p2, Landroidx/mediarouter/media/w$g;->d:Ljava/lang/String;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Landroidx/mediarouter/app/l$d$c;->c:Landroid/widget/ImageView;

    iget-object p1, p1, Landroidx/mediarouter/app/l$d$c;->f:Landroidx/mediarouter/app/l$d;

    iget-object v4, p2, Landroidx/mediarouter/media/w$g;->f:Landroid/net/Uri;

    if-eqz v4, :cond_6c

    :try_start_46
    iget-object v5, p1, Landroidx/mediarouter/app/l$d;->o:Landroidx/mediarouter/app/l;

    iget-object v5, v5, Landroidx/mediarouter/app/l;->h:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v5, v6}, Landroid/graphics/drawable/Drawable;->createFromStream(Ljava/io/InputStream;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2
    :try_end_57
    .catch Ljava/io/IOException; {:try_start_46 .. :try_end_57} :catch_5a

    if-eqz v2, :cond_6c

    goto :goto_85

    :catch_5a
    move-exception v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Failed to load "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_6c
    iget v2, p2, Landroidx/mediarouter/media/w$g;->m:I

    if-eq v2, v1, :cond_82

    if-eq v2, v3, :cond_7f

    invoke-virtual {p2}, Landroidx/mediarouter/media/w$g;->d()Z

    move-result p2

    if-eqz p2, :cond_7c

    iget-object p1, p1, Landroidx/mediarouter/app/l$d;->n:Landroid/graphics/drawable/Drawable;

    :goto_7a
    move-object v2, p1

    goto :goto_85

    :cond_7c
    iget-object p1, p1, Landroidx/mediarouter/app/l$d;->k:Landroid/graphics/drawable/Drawable;

    goto :goto_7a

    :cond_7f
    iget-object p1, p1, Landroidx/mediarouter/app/l$d;->m:Landroid/graphics/drawable/Drawable;

    goto :goto_7a

    :cond_82
    iget-object p1, p1, Landroidx/mediarouter/app/l$d;->l:Landroid/graphics/drawable/Drawable;

    goto :goto_7a

    :goto_85
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_89
    check-cast p1, Landroidx/mediarouter/app/l$d$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p2, p2, Landroidx/mediarouter/app/l$d$b;->a:Ljava/lang/Object;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object p1, p1, Landroidx/mediarouter/app/l$d$a;->b:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$d0;
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object v2, p0, Landroidx/mediarouter/app/l$d;->j:Landroid/view/LayoutInflater;

    if-eq p2, v0, :cond_1f

    const/4 v0, 0x2

    if-eq p2, v0, :cond_12

    const-string p1, "RecyclerAdapter"

    const-string p2, "Cannot create ViewHolder because of wrong view type"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1

    :cond_12
    const p2, 0x7f0d0143

    invoke-virtual {v2, p2, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    new-instance p2, Landroidx/mediarouter/app/l$d$c;

    invoke-direct {p2, p0, p1}, Landroidx/mediarouter/app/l$d$c;-><init>(Landroidx/mediarouter/app/l$d;Landroid/view/View;)V

    return-object p2

    :cond_1f
    const p2, 0x7f0d0142

    invoke-virtual {v2, p2, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    new-instance p2, Landroidx/mediarouter/app/l$d$a;

    invoke-direct {p2, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a0cc1

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p2, Landroidx/mediarouter/app/l$d$a;->b:Landroid/widget/TextView;

    return-object p2
.end method

###### Class androidx.mediarouter.app.l.d.a (androidx.mediarouter.app.l$d$a)
.class public final Landroidx/mediarouter/app/l$d$a;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public b:Landroid/widget/TextView;

###### Class androidx.mediarouter.app.l.d.b (androidx.mediarouter.app.l$d$b)
.class public final Landroidx/mediarouter/app/l$d$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:I


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/l$d$b;->a:Ljava/lang/Object;

    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_d

    const/4 p1, 0x1

    iput p1, p0, Landroidx/mediarouter/app/l$d$b;->b:I

    return-void

    :cond_d
    instance-of p1, p1, Landroidx/mediarouter/media/w$g;

    if-eqz p1, :cond_15

    const/4 p1, 0x2

    iput p1, p0, Landroidx/mediarouter/app/l$d$b;->b:I

    return-void

    :cond_15
    const/4 p1, 0x0

    iput p1, p0, Landroidx/mediarouter/app/l$d$b;->b:I

    const-string p1, "RecyclerAdapter"

    const-string v0, "Wrong type of data passed to Item constructor"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

###### Class androidx.mediarouter.app.l.d.c (androidx.mediarouter.app.l$d$c)
.class public final Landroidx/mediarouter/app/l$d$c;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field public final b:Landroid/view/View;

.field public final c:Landroid/widget/ImageView;

.field public final d:Landroid/widget/ProgressBar;

.field public final e:Landroid/widget/TextView;

.field public final synthetic f:Landroidx/mediarouter/app/l$d;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/l$d;Landroid/view/View;)V
    .registers 5

    iput-object p1, p0, Landroidx/mediarouter/app/l$d$c;->f:Landroidx/mediarouter/app/l$d;

    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Landroidx/mediarouter/app/l$d$c;->b:Landroid/view/View;

    const v0, 0x7f0a0cc3

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Landroidx/mediarouter/app/l$d$c;->c:Landroid/widget/ImageView;

    const v0, 0x7f0a0cc5

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Landroidx/mediarouter/app/l$d$c;->d:Landroid/widget/ProgressBar;

    const v1, 0x7f0a0cc4

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Landroidx/mediarouter/app/l$d$c;->e:Landroid/widget/TextView;

    iget-object p1, p1, Landroidx/mediarouter/app/l$d;->o:Landroidx/mediarouter/app/l;

    iget-object p1, p1, Landroidx/mediarouter/app/l;->h:Landroid/content/Context;

    invoke-static {p1, v0}, Landroidx/mediarouter/app/q;->i(Landroid/content/Context;Landroid/widget/ProgressBar;)V

    return-void
.end method

###### Class androidx.mediarouter.app.l.e (androidx.mediarouter.app.l$e)
.class public final Landroidx/mediarouter/app/l$e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Landroidx/mediarouter/media/w$g;",
        ">;"
    }
.end annotation


# static fields
.field public static final a:Landroidx/mediarouter/app/l$e;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Landroidx/mediarouter/app/l$e;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/mediarouter/app/l$e;->a:Landroidx/mediarouter/app/l$e;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Landroidx/mediarouter/media/w$g;

    check-cast p2, Landroidx/mediarouter/media/w$g;

    iget-object p1, p1, Landroidx/mediarouter/media/w$g;->d:Ljava/lang/String;

    iget-object p2, p2, Landroidx/mediarouter/media/w$g;->d:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method
