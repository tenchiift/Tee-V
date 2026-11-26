###### Class androidx.mediarouter.app.a (androidx.mediarouter.app.a)
.class public final Landroidx/mediarouter/app/a;
.super Landroidx/appcompat/app/w;


# instance fields
.field public final f:Landroidx/mediarouter/media/w;

.field public final g:Landroidx/mediarouter/app/a$b;

.field public h:Landroid/widget/TextView;

.field public i:Landroidx/mediarouter/media/v;

.field public j:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/mediarouter/media/w$g;",
            ">;"
        }
    .end annotation
.end field

.field public k:Landroidx/mediarouter/app/a$c;

.field public l:Landroid/widget/ListView;

.field public m:Z

.field public n:J

.field public final o:Landroidx/mediarouter/app/a$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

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

    iput-object p1, p0, Landroidx/mediarouter/app/a;->i:Landroidx/mediarouter/media/v;

    new-instance p1, Landroidx/mediarouter/app/a$a;

    invoke-direct {p1, p0}, Landroidx/mediarouter/app/a$a;-><init>(Landroidx/mediarouter/app/a;)V

    iput-object p1, p0, Landroidx/mediarouter/app/a;->o:Landroidx/mediarouter/app/a$a;

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroidx/mediarouter/media/w;->c(Landroid/content/Context;)Landroidx/mediarouter/media/w;

    move-result-object p1

    iput-object p1, p0, Landroidx/mediarouter/app/a;->f:Landroidx/mediarouter/media/w;

    new-instance p1, Landroidx/mediarouter/app/a$b;

    invoke-direct {p1, p0}, Landroidx/mediarouter/app/a$b;-><init>(Landroidx/mediarouter/app/a;)V

    iput-object p1, p0, Landroidx/mediarouter/app/a;->g:Landroidx/mediarouter/app/a$b;

    return-void
.end method


# virtual methods
.method public final e()V
    .registers 8

    iget-boolean v0, p0, Landroidx/mediarouter/app/a;->m:Z

    if-eqz v0, :cond_73

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Landroidx/mediarouter/app/a;->f:Landroidx/mediarouter/media/w;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object v1, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object v1, v1, Landroidx/mediarouter/media/w$d;->e:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_19
    add-int/lit8 v2, v1, -0x1

    if-lez v1, :cond_3b

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/mediarouter/media/w$g;

    invoke-virtual {v1}, Landroidx/mediarouter/media/w$g;->c()Z

    move-result v3

    if-nez v3, :cond_36

    iget-boolean v3, v1, Landroidx/mediarouter/media/w$g;->g:Z

    if-eqz v3, :cond_36

    iget-object v3, p0, Landroidx/mediarouter/app/a;->i:Landroidx/mediarouter/media/v;

    invoke-virtual {v1, v3}, Landroidx/mediarouter/media/w$g;->g(Landroidx/mediarouter/media/v;)Z

    move-result v1

    if-eqz v1, :cond_36

    goto :goto_39

    :cond_36
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :goto_39
    move v1, v2

    goto :goto_19

    :cond_3b
    sget-object v1, Landroidx/mediarouter/app/a$d;->a:Landroidx/mediarouter/app/a$d;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Landroidx/mediarouter/app/a;->n:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x12c

    cmp-long v5, v1, v3

    if-ltz v5, :cond_63

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Landroidx/mediarouter/app/a;->n:J

    iget-object v1, p0, Landroidx/mediarouter/app/a;->j:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p0, Landroidx/mediarouter/app/a;->j:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, Landroidx/mediarouter/app/a;->k:Landroidx/mediarouter/app/a$c;

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void

    :cond_63
    iget-object v1, p0, Landroidx/mediarouter/app/a;->o:Landroidx/mediarouter/app/a$a;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    iget-wide v5, p0, Landroidx/mediarouter/app/a;->n:J

    add-long/2addr v5, v3

    invoke-virtual {v1, v0, v5, v6}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    :cond_73
    return-void
.end method

.method public final f(Landroidx/mediarouter/media/v;)V
    .registers 5

    if-eqz p1, :cond_1f

    iget-object v0, p0, Landroidx/mediarouter/app/a;->i:Landroidx/mediarouter/media/v;

    invoke-virtual {v0, p1}, Landroidx/mediarouter/media/v;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    iput-object p1, p0, Landroidx/mediarouter/app/a;->i:Landroidx/mediarouter/media/v;

    iget-boolean v0, p0, Landroidx/mediarouter/app/a;->m:Z

    if-eqz v0, :cond_1b

    iget-object v0, p0, Landroidx/mediarouter/app/a;->f:Landroidx/mediarouter/media/w;

    iget-object v1, p0, Landroidx/mediarouter/app/a;->g:Landroidx/mediarouter/app/a$b;

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/w;->g(Landroidx/mediarouter/media/w$a;)V

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v1, v2}, Landroidx/mediarouter/media/w;->a(Landroidx/mediarouter/media/v;Landroidx/mediarouter/media/w$a;I)V

    :cond_1b
    invoke-virtual {p0}, Landroidx/mediarouter/app/a;->e()V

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

    iput-boolean v0, p0, Landroidx/mediarouter/app/a;->m:Z

    iget-object v1, p0, Landroidx/mediarouter/app/a;->i:Landroidx/mediarouter/media/v;

    iget-object v2, p0, Landroidx/mediarouter/app/a;->g:Landroidx/mediarouter/app/a$b;

    iget-object v3, p0, Landroidx/mediarouter/app/a;->f:Landroidx/mediarouter/media/w;

    invoke-virtual {v3, v1, v2, v0}, Landroidx/mediarouter/media/w;->a(Landroidx/mediarouter/media/v;Landroidx/mediarouter/media/w$a;I)V

    invoke-virtual {p0}, Landroidx/mediarouter/app/a;->e()V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1}, Landroidx/appcompat/app/w;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d013d

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/w;->setContentView(I)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/a;->j:Ljava/util/ArrayList;

    new-instance p1, Landroidx/mediarouter/app/a$c;

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Landroidx/mediarouter/app/a;->j:Ljava/util/ArrayList;

    invoke-direct {p1, v0, v1}, Landroidx/mediarouter/app/a$c;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    iput-object p1, p0, Landroidx/mediarouter/app/a;->k:Landroidx/mediarouter/app/a$c;

    const p1, 0x7f0a0cac

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Landroidx/mediarouter/app/a;->l:Landroid/widget/ListView;

    iget-object v0, p0, Landroidx/mediarouter/app/a;->k:Landroidx/mediarouter/app/a$c;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object p1, p0, Landroidx/mediarouter/app/a;->l:Landroid/widget/ListView;

    iget-object v0, p0, Landroidx/mediarouter/app/a;->k:Landroidx/mediarouter/app/a$c;

    invoke-virtual {p1, v0}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object p1, p0, Landroidx/mediarouter/app/a;->l:Landroid/widget/ListView;

    const v0, 0x1020004

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/AdapterView;->setEmptyView(Landroid/view/View;)V

    const p1, 0x7f0a0cb1

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Landroidx/mediarouter/app/a;->h:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroidx/mediarouter/app/k;->a(Landroid/content/Context;)I

    move-result v0

    const/4 v1, -0x2

    invoke-virtual {p1, v0, v1}, Landroid/view/Window;->setLayout(II)V

    return-void
.end method

.method public final onDetachedFromWindow()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/mediarouter/app/a;->m:Z

    iget-object v0, p0, Landroidx/mediarouter/app/a;->f:Landroidx/mediarouter/media/w;

    iget-object v1, p0, Landroidx/mediarouter/app/a;->g:Landroidx/mediarouter/app/a$b;

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/w;->g(Landroidx/mediarouter/media/w$a;)V

    iget-object v0, p0, Landroidx/mediarouter/app/a;->o:Landroidx/mediarouter/app/a$a;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    invoke-super {p0}, Landroid/app/Dialog;->onDetachedFromWindow()V

    return-void
.end method

.method public final setTitle(I)V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/app/a;->h:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method public final setTitle(Ljava/lang/CharSequence;)V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/app/a;->h:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

###### Class androidx.mediarouter.app.a.HandlerC0027a (androidx.mediarouter.app.a$a)
.class public final Landroidx/mediarouter/app/a$a;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/a;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/a;)V
    .registers 2

    iput-object p1, p0, Landroidx/mediarouter/app/a$a;->a:Landroidx/mediarouter/app/a;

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

    iget-object v2, p0, Landroidx/mediarouter/app/a$a;->a:Landroidx/mediarouter/app/a;

    iput-wide v0, v2, Landroidx/mediarouter/app/a;->n:J

    iget-object v0, v2, Landroidx/mediarouter/app/a;->j:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, v2, Landroidx/mediarouter/app/a;->j:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object p1, v2, Landroidx/mediarouter/app/a;->k:Landroidx/mediarouter/app/a$c;

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void
.end method

###### Class androidx.mediarouter.app.a.b (androidx.mediarouter.app.a$b)
.class public final Landroidx/mediarouter/app/a$b;
.super Landroidx/mediarouter/media/w$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/a;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/a;)V
    .registers 2

    iput-object p1, p0, Landroidx/mediarouter/app/a$b;->a:Landroidx/mediarouter/app/a;

    invoke-direct {p0}, Landroidx/mediarouter/media/w$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 3

    iget-object p1, p0, Landroidx/mediarouter/app/a$b;->a:Landroidx/mediarouter/app/a;

    invoke-virtual {p1}, Landroidx/mediarouter/app/a;->e()V

    return-void
.end method

.method public final e(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 3

    iget-object p1, p0, Landroidx/mediarouter/app/a$b;->a:Landroidx/mediarouter/app/a;

    invoke-virtual {p1}, Landroidx/mediarouter/app/a;->e()V

    return-void
.end method

.method public final f(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 3

    iget-object p1, p0, Landroidx/mediarouter/app/a$b;->a:Landroidx/mediarouter/app/a;

    invoke-virtual {p1}, Landroidx/mediarouter/app/a;->e()V

    return-void
.end method

.method public final g(Landroidx/mediarouter/media/w$g;)V
    .registers 2

    iget-object p1, p0, Landroidx/mediarouter/app/a$b;->a:Landroidx/mediarouter/app/a;

    invoke-virtual {p1}, Landroidx/appcompat/app/w;->dismiss()V

    return-void
.end method

###### Class androidx.mediarouter.app.a.c (androidx.mediarouter.app.a$c)
.class public final Landroidx/mediarouter/app/a$c;
.super Landroid/widget/ArrayAdapter;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Landroidx/mediarouter/media/w$g;",
        ">;",
        "Landroid/widget/AdapterView$OnItemClickListener;"
    }
.end annotation


# instance fields
.field public final a:Landroid/view/LayoutInflater;

.field public final b:Landroid/graphics/drawable/Drawable;

.field public final c:Landroid/graphics/drawable/Drawable;

.field public final d:Landroid/graphics/drawable/Drawable;

.field public final e:Landroid/graphics/drawable/Drawable;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;)V
    .registers 7

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Landroidx/mediarouter/app/a$c;->a:Landroid/view/LayoutInflater;

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f040440

    const v1, 0x7f04043f

    const v2, 0x7f04043a

    const v3, 0x7f040443

    filled-new-array {v2, v3, p2, v1}, [I

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Landroidx/mediarouter/app/a$c;->b:Landroid/graphics/drawable/Drawable;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Landroidx/mediarouter/app/a$c;->c:Landroid/graphics/drawable/Drawable;

    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Landroidx/mediarouter/app/a$c;->d:Landroid/graphics/drawable/Drawable;

    const/4 p2, 0x3

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Landroidx/mediarouter/app/a$c;->e:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method public final areAllItemsEnabled()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 10

    const/4 v0, 0x0

    if-nez p2, :cond_c

    iget-object p2, p0, Landroidx/mediarouter/app/a$c;->a:Landroid/view/LayoutInflater;

    const v1, 0x7f0d013e

    invoke-virtual {p2, v1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    :cond_c
    invoke-virtual {p0, p1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/w$g;

    const p3, 0x7f0a0caf

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    const v1, 0x7f0a0cad

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iget-object v2, p1, Landroidx/mediarouter/media/w$g;->d:Ljava/lang/String;

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p1, Landroidx/mediarouter/media/w$g;->e:Ljava/lang/String;

    iget v3, p1, Landroidx/mediarouter/media/w$g;->h:I

    const/4 v4, 0x1

    const/4 v5, 0x2

    if-eq v3, v5, :cond_33

    if-ne v3, v4, :cond_45

    :cond_33
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_45

    const/16 v3, 0x50

    invoke-virtual {p3, v3}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_54

    :cond_45
    const/16 v0, 0x10

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/16 p3, 0x8

    invoke-virtual {v1, p3}, Landroid/view/View;->setVisibility(I)V

    const-string p3, ""

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_54
    iget-boolean p3, p1, Landroidx/mediarouter/media/w$g;->g:Z

    invoke-virtual {p2, p3}, Landroid/view/View;->setEnabled(Z)V

    const p3, 0x7f0a0cae

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    if-eqz p3, :cond_ac

    iget-object v0, p1, Landroidx/mediarouter/media/w$g;->f:Landroid/net/Uri;

    if-eqz v0, :cond_90

    :try_start_68
    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/graphics/drawable/Drawable;->createFromStream(Ljava/io/InputStream;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_79
    .catch Ljava/io/IOException; {:try_start_68 .. :try_end_79} :catch_7c

    if-eqz v0, :cond_90

    goto :goto_a9

    :catch_7c
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to load "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MediaRouteChooserDialog"

    invoke-static {v2, v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_90
    iget v0, p1, Landroidx/mediarouter/media/w$g;->m:I

    if-eq v0, v4, :cond_a6

    if-eq v0, v5, :cond_a3

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$g;->d()Z

    move-result p1

    if-eqz p1, :cond_a0

    iget-object p1, p0, Landroidx/mediarouter/app/a$c;->e:Landroid/graphics/drawable/Drawable;

    :goto_9e
    move-object v0, p1

    goto :goto_a9

    :cond_a0
    iget-object p1, p0, Landroidx/mediarouter/app/a$c;->b:Landroid/graphics/drawable/Drawable;

    goto :goto_9e

    :cond_a3
    iget-object p1, p0, Landroidx/mediarouter/app/a$c;->d:Landroid/graphics/drawable/Drawable;

    goto :goto_9e

    :cond_a6
    iget-object p1, p0, Landroidx/mediarouter/app/a$c;->c:Landroid/graphics/drawable/Drawable;

    goto :goto_9e

    :goto_a9
    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_ac
    return-object p2
.end method

.method public final isEnabled(I)Z
    .registers 2

    invoke-virtual {p0, p1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/w$g;

    iget-boolean p1, p1, Landroidx/mediarouter/media/w$g;->g:Z

    return p1
.end method

.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    invoke-virtual {p0, p3}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/w$g;

    iget-boolean p3, p1, Landroidx/mediarouter/media/w$g;->g:Z

    if-eqz p3, :cond_2e

    const p3, 0x7f0a0cae

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    const p4, 0x7f0a0cb0

    invoke-virtual {p2, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ProgressBar;

    const/16 p4, 0x8

    invoke-virtual {p3, p4}, Landroid/widget/ImageView;->setVisibility(I)V

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object p2, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    const/4 p3, 0x3

    invoke-virtual {p2, p1, p3}, Landroidx/mediarouter/media/w$d;->h(Landroidx/mediarouter/media/w$g;I)V

    :cond_2e
    return-void
.end method

###### Class androidx.mediarouter.app.a.d (androidx.mediarouter.app.a$d)
.class public final Landroidx/mediarouter/app/a$d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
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
.field public static final a:Landroidx/mediarouter/app/a$d;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Landroidx/mediarouter/app/a$d;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/mediarouter/app/a$d;->a:Landroidx/mediarouter/app/a$d;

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
