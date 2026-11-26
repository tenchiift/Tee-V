###### Class th.h (th.h)
.class public final Lth/h;
.super Lth/o;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lth/o<",
        "Landroidx/recyclerview/widget/RecyclerView$d0;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field public final f:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;)V
    .registers 4

    new-instance v0, Lag/d0;

    const/16 v1, 0xe

    invoke-direct {v0, v1}, Lag/d0;-><init>(I)V

    invoke-direct {p0, p1, v0}, Lth/h;-><init>(Landroid/app/Activity;Lpc/a;)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lpc/a;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lpc/a<",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p2}, Lth/o;-><init>(Lpc/a;)V

    iput-object p1, p0, Lth/h;->f:Landroid/app/Activity;

    return-void
.end method

.method public static g(Ljava/lang/String;)V
    .registers 9

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_14

    :cond_7
    invoke-static {}, Lth/h;->h()Ljava/util/List;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1, p0}, Ldc/s;->U(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    :goto_14
    return-void

    :cond_15
    sget-object v1, Lkg/f3;->y:Lcg/z;

    check-cast v0, Ljava/util/Collection;

    invoke-static {v0, p0}, Ldc/s;->m0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v2

    const/4 v6, 0x0

    const/16 v7, 0x3e

    const-string v3, "|"

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcg/z;->e(Ljava/lang/Object;)V

    return-void
.end method

.method public static h()Ljava/util/List;
    .registers 4

    sget-object v0, Lkg/f3;->y:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_36

    const-string v1, "|"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x6

    invoke-static {v0, v1, v2, v3}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1f
    :goto_1f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_35

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1f

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    :cond_35
    return-object v1

    :cond_36
    sget-object v0, Ldc/u;->a:Ldc/u;

    return-object v0
.end method


# virtual methods
.method public final a()V
    .registers 5

    iget-object v0, p0, Lth/o;->b:Lpc/q;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1304de

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ldc/u;->a:Ldc/u;

    const/4 v3, 0x0

    invoke-interface {v0, v1, v2, v3}, Lpc/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lsh/x;

    iget-object v1, p0, Lth/h;->f:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v1, Log/h0;

    const/16 v2, 0xa

    invoke-direct {v1, v2, p0, v0}, Log/h0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method

.method public final d()V
    .registers 2

    iget-object v0, p0, Lth/o;->e:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    iget-object v0, p0, Lth/o;->a:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    return-void
.end method

.method public final e(Ljava/lang/Object;)V
    .registers 8

    move-object v0, p1

    check-cast v0, Lng/e;

    new-instance v4, Loh/n2;

    const/4 v1, 0x3

    invoke-direct {v4, v1, p1, p0}, Loh/n2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/16 v5, 0xc

    iget-object v1, p0, Lth/h;->f:Landroid/app/Activity;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Loh/c1;->b(Lng/e;Landroid/app/Activity;Lah/v;Lmg/s;Loh/n2;I)V

    return-void
.end method

.method public final f()Lmh/b;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lmh/b<",
            "Landroidx/recyclerview/widget/RecyclerView$d0;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    new-instance v0, Lsh/s1;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lsh/s1;-><init>(I)V

    new-instance v1, Lth/h$d;

    invoke-direct {v1, p0, v0}, Lth/h$d;-><init>(Lth/h;Lsh/s1;)V

    return-object v1
.end method

###### Class th.h.a (th.h$a)
.class public final Lth/h$a;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

.field public final c:Landroid/widget/TextView;

.field public final d:Landroid/widget/TextView;

.field public final e:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a0aea

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    iput-object v0, p0, Lth/h$a;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    const v0, 0x7f0a0afe

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lth/h$a;->c:Landroid/widget/TextView;

    const v0, 0x7f0a0477

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lth/h$a;->d:Landroid/widget/TextView;

    const v0, 0x7f0a1066

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    iput-object p1, p0, Lth/h$a;->e:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    return-void
.end method

###### Class th.h.b (th.h$b)
.class public final Lth/h$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lng/e;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lng/e;",
            "Lng/h;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic b:Ljava/util/LinkedHashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashSet<",
            "Lng/e;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/HashMap;Ljava/util/LinkedHashSet;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Lng/e;",
            "Lng/h;",
            ">;",
            "Ljava/util/LinkedHashSet<",
            "Lng/e;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lth/h$b;->a:Ljava/util/HashMap;

    iput-object p2, p0, Lth/h$b;->b:Ljava/util/LinkedHashSet;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 10

    check-cast p1, Lng/e;

    check-cast p2, Lng/e;

    iget-object v0, p0, Lth/h$b;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lng/h;

    if-nez v1, :cond_f

    goto :goto_4e

    :cond_f
    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/h;

    if-nez v0, :cond_18

    goto :goto_4e

    :cond_18
    iget v2, v1, Lng/h;->c:I

    int-to-long v2, v2

    iget v4, v0, Lng/h;->c:I

    int-to-long v4, v4

    cmp-long v6, v2, v4

    if-lez v6, :cond_23

    goto :goto_48

    :cond_23
    if-gez v6, :cond_26

    goto :goto_4c

    :cond_26
    invoke-virtual {v1}, Lng/h;->q()I

    move-result v2

    invoke-virtual {v0}, Lng/h;->q()I

    move-result v3

    if-le v2, v3, :cond_31

    goto :goto_48

    :cond_31
    invoke-virtual {v1}, Lng/h;->q()I

    move-result v1

    invoke-virtual {v0}, Lng/h;->q()I

    move-result v0

    if-ge v1, v0, :cond_3c

    goto :goto_4c

    :cond_3c
    iget-object v0, p0, Lth/h$b;->b:Ljava/util/LinkedHashSet;

    invoke-static {v0, p1}, Ldc/s;->f0(Ljava/lang/Iterable;Ljava/lang/Object;)I

    move-result p1

    invoke-static {v0, p2}, Ldc/s;->f0(Ljava/lang/Iterable;Ljava/lang/Object;)I

    move-result p2

    if-ge p1, p2, :cond_4a

    :goto_48
    const/4 p1, -0x1

    return p1

    :cond_4a
    if-ge p2, p1, :cond_4e

    :goto_4c
    const/4 p1, 0x1

    return p1

    :cond_4e
    :goto_4e
    const/4 p1, 0x0

    return p1
.end method

###### Class th.h.c (th.h$c)
.class public final Lth/h$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lth/h;

.field public final synthetic b:Ljava/util/List;


# direct methods
.method public constructor <init>(Lth/h;Ljava/util/List;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lth/h$c;->a:Lth/h;

    iput-object p2, p0, Lth/h$c;->b:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lth/h$c;->a:Lth/h;

    iget-object v0, v0, Lth/o;->b:Lpc/q;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1304de

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lth/h$c;->b:Ljava/util/List;

    invoke-static {v2}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v1, v2, v3}, Lpc/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1a} :catch_1b

    return-void

    :catch_1b
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class th.h.d (th.h$d)
.class public final Lth/h$d;
.super Lmh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmh/a<",
        "Lth/h$a;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic c:Lth/h;


# direct methods
.method public constructor <init>(Lth/h;Lsh/s1;)V
    .registers 3

    iput-object p1, p0, Lth/h$d;->c:Lth/h;

    const p1, 0x7f0d006c

    invoke-direct {p0, p1, p2}, Lmh/a;-><init>(ILpc/l;)V

    return-void
.end method


# virtual methods
.method public final e(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 9

    check-cast p1, Lth/h$a;

    move-object v1, p2

    check-cast v1, Lng/e;

    iget-object v0, p1, Lth/h$a;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v0}, Landroid/view/View;->isInTouchMode()Z

    move-result v2

    if-eqz v2, :cond_12

    iget-object v2, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    invoke-virtual {v2, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    :cond_12
    invoke-virtual {v0, v1}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c(Lng/e;)V

    invoke-virtual {v0}, Landroid/view/View;->isInTouchMode()Z

    move-result v2

    if-eqz v2, :cond_23

    new-instance v2, Lth/j;

    invoke-direct {v2, p1, p2}, Lth/j;-><init>(Lth/h$a;Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :cond_23
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    const-wide/16 v3, 0x0

    const/4 v5, 0x6

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v0

    iget-object v2, p1, Lth/h$a;->c:Landroid/widget/TextView;

    invoke-virtual {v0}, Lng/h;->r()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p1, Lth/h$a;->d:Landroid/widget/TextView;

    iget-object v3, v1, Lng/e;->f:Lng/c;

    if-eqz v3, :cond_44

    iget-object v3, v3, Lng/c;->b:Ljava/lang/String;

    goto :goto_45

    :cond_44
    const/4 v3, 0x0

    :goto_45
    invoke-virtual {v1}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p1, Lth/h$a;->e:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    sget v2, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;->e:I

    const-wide/16 v2, 0x0

    invoke-virtual {v1, v0, v2, v3}, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;->b(Lng/h;J)V

    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v1, Lsh/y3;

    const/4 v2, 0x2

    iget-object v3, p0, Lth/h$d;->c:Lth/h;

    invoke-direct {v1, v2, v3, p2}, Lsh/y3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v0, Lth/i;

    invoke-direct {v0, v3, p2}, Lth/i;-><init>(Lth/h;Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

###### Class th.i (th.i)
.class public final synthetic Lth/i;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic a:Lth/h;

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lth/h;Ljava/lang/Object;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lth/i;->a:Lth/h;

    iput-object p2, p0, Lth/i;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 3

    iget-object p1, p0, Lth/i;->a:Lth/h;

    iget-object v0, p0, Lth/i;->b:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lth/h;->e(Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method
