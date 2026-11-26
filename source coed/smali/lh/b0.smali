###### Class lh.b0 (lh.b0)
.class public final Llh/b0;
.super Ljava/lang/Object;


# static fields
.field public static final a:Luc/f;

.field public static final b:Lkg/y1;

.field public static final c:Z


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Luc/f;

    const/4 v1, 0x0

    const/16 v2, 0xbc

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Luc/d;-><init>(III)V

    sput-object v0, Llh/b0;->a:Luc/f;

    new-instance v0, Lkg/y1;

    const/16 v1, 0x1c

    invoke-direct {v0, v1}, Lkg/y1;-><init>(I)V

    sput-object v0, Llh/b0;->b:Lkg/y1;

    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->f:Z

    xor-int/2addr v0, v3

    sput-boolean v0, Llh/b0;->c:Z

    return-void
.end method

.method public static a(I)Ljava/lang/String;
    .registers 5

    const/16 v0, -0x63

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    if-eq p0, v0, :cond_26

    const/4 v0, -0x1

    if-eq p0, v0, :cond_10

    add-int/lit8 p0, p0, 0x1

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_10
    sget-object p0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p0

    const v0, 0x7f13039e

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-wide v2, 0x664100000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object p0

    :cond_26
    sget-object p0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p0

    const v0, 0x7f130454

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-wide v2, 0x663100000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object p0
.end method

.method public static b()Landroid/net/Uri;
    .registers 2

    sget-object v0, Llh/b0;->a:Luc/f;

    sget-object v1, Lsc/d;->a:Lsc/d$a;

    invoke-static {v1, v0}, Luc/j;->t(Lsc/d;Luc/f;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sget-object v1, Llh/b0;->b:Lkg/y1;

    invoke-virtual {v1, v0}, Lkg/y1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    return-object v0
.end method

.method public static c(I)Landroid/net/Uri;
    .registers 3

    sget-boolean v0, Llh/b0;->c:Z

    if-nez v0, :cond_5

    goto :goto_26

    :cond_5
    const/16 v0, -0x63

    sget-object v1, Llh/b0;->a:Luc/f;

    if-ne p0, v0, :cond_11

    sget-object p0, Lsc/d;->a:Lsc/d$a;

    invoke-static {p0, v1}, Luc/j;->t(Lsc/d;Luc/f;)I

    move-result p0

    :cond_11
    iget v0, v1, Luc/d;->a:I

    iget v1, v1, Luc/d;->b:I

    if-gt p0, v1, :cond_26

    if-gt v0, p0, :cond_26

    sget-object v0, Llh/b0;->b:Lkg/y1;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkg/y1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/Uri;

    return-object p0

    :cond_26
    :goto_26
    const/4 p0, 0x0

    return-object p0
.end method

###### Class lh.b0.a (lh.b0$a)
.class public final Llh/b0$a;
.super Lsh/d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Llh/b0$a$a;
    }
.end annotation


# instance fields
.field public e:Landroidx/recyclerview/widget/RecyclerView;


# virtual methods
.method public final h()I
    .registers 2

    const v0, 0x7f0d01de

    return v0
.end method

.method public final m(Landroid/app/Activity;)V
    .registers 19

    move-object/from16 v0, p0

    const-wide v1, 0x679a00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-super/range {p0 .. p1}, Lsh/d;->m(Landroid/app/Activity;)V

    iget-object v1, v0, Lsh/d;->b:Lsh/w4;

    const/4 v2, 0x0

    if-eqz v1, :cond_15

    goto :goto_16

    :cond_15
    move-object v1, v2

    :goto_16
    const v4, 0x7f0a1376

    invoke-virtual {v1, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const-wide v4, 0x67a300000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v7, v1

    check-cast v7, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v7, v0, Llh/b0$a;->e:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v6, Lmh/p;

    new-instance v8, Llh/b0$a$c;

    move-object/from16 v1, p1

    invoke-direct {v8, v1, v0}, Llh/b0$a$c;-><init>(Landroid/app/Activity;Llh/b0$a;)V

    new-instance v13, Lkg/j2;

    const/16 v1, 0x17

    invoke-direct {v13, v1}, Lkg/j2;-><init>(I)V

    const/4 v15, 0x0

    const/16 v16, 0x6fc

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v6 .. v16}, Lmh/p;-><init>(Landroidx/recyclerview/widget/RecyclerView;Lmh/b;Lmh/s;Landroid/view/View$OnKeyListener;Lpc/l;Lpc/p;Lpc/l;III)V

    iget-object v1, v0, Llh/b0$a;->e:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v1, :cond_52

    const-wide v4, 0x67ba00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v1, v2

    :cond_52
    invoke-virtual {v1}, Landroid/view/View;->isInTouchMode()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    const/4 v3, 0x2

    invoke-virtual {v6, v3, v1}, Lmh/p;->j(IZ)V

    sget-object v1, Llh/b0;->a:Luc/f;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sget-object v3, Llh/b0;->a:Luc/f;

    invoke-virtual {v3}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_69
    move-object v4, v3

    check-cast v4, Luc/e;

    iget-boolean v4, v4, Luc/e;->c:Z

    if-eqz v4, :cond_7f

    move-object v4, v3

    check-cast v4, Luc/e;

    invoke-virtual {v4}, Luc/e;->nextInt()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_69

    :cond_7f
    invoke-virtual {v6, v1}, Lmh/p;->i(Ljava/util/List;)V

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/16 v1, 0x32

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    new-instance v1, Llh/b0$a$b;

    invoke-direct {v1, v6}, Llh/b0$a$b;-><init>(Lmh/p;)V

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-gtz v7, :cond_a5

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_b0

    :cond_a5
    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Handler;

    invoke-virtual {v5, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_b0
    iget-object v1, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v1, :cond_b5

    move-object v2, v1

    :cond_b5
    invoke-virtual {v2}, Lsh/w4;->show()V

    return-void
.end method

###### Class lh.b0.a.C0273a (lh.b0$a$a)
.class public final Llh/b0$a$a;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final b:Landroid/widget/TextView;

.field public final c:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 7

    const-wide v0, 0x691b00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a1377

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-wide v3, 0x692000000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Llh/b0$a$a;->b:Landroid/widget/TextView;

    const v0, 0x7f0a016d

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-wide v0, 0x693200000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Llh/b0$a$a;->c:Landroid/widget/ImageView;

    return-void
.end method

###### Class lh.b0.a.b (lh.b0$a$b)
.class public final Llh/b0$a$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lmh/p;


# direct methods
.method public constructor <init>(Lmh/p;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llh/b0$a$b;->a:Lmh/p;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Llh/b0$a$b;->a:Lmh/p;

    sget-object v2, Lkg/f3;->C:Lcg/z;

    invoke-virtual {v2}, Lcg/z;->d()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_10} :catch_11

    return-void

    :catch_11
    move-exception v1

    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class lh.b0.a.c (lh.b0$a$c)
.class public final Llh/b0$a$c;
.super Ljava/lang/Object;

# interfaces
.implements Lmh/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lmh/b<",
        "Llh/b0$a$a;",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Llh/b0$a;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Llh/b0$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llh/b0$a$c;->a:Landroid/app/Activity;

    iput-object p2, p0, Llh/b0$a$c;->b:Llh/b0$a;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 8

    check-cast p1, Llh/b0$a$a;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    const-wide v0, 0x699000000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p2}, Llh/b0;->c(I)Landroid/net/Uri;

    move-result-object v0

    iget-object v1, p1, Llh/b0$a$a;->b:Landroid/widget/TextView;

    invoke-static {p2}, Llh/b0;->a(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p1, Llh/b0$a$a;->c:Landroid/widget/ImageView;

    invoke-static {v1}, Lm3/j;->c(Landroid/view/View;)Lh3/t;

    move-result-object v2

    invoke-virtual {v2}, Lh3/t;->a()V

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v2

    new-instance v3, Lh3/g$a;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v0, v3, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v3, v1}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Lh3/g$a;->b(Z)V

    const/16 v1, 0x12c

    const/16 v4, 0xc8

    invoke-virtual {v3, v1, v4}, Lh3/g$a;->c(II)V

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v1, v3, Lh3/g$a;->l:Ljava/lang/Boolean;

    iput v0, v3, Lh3/g$a;->v:I

    iput v0, v3, Lh3/g$a;->w:I

    const/high16 v0, 0x1060000

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v3, Lh3/g$a;->o:Ljava/lang/Integer;

    const v0, 0x108004b

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v3, Lh3/g$a;->p:Ljava/lang/Integer;

    invoke-virtual {v3}, Lh3/g$a;->a()Lh3/g;

    move-result-object v0

    invoke-interface {v2, v0}, Ly2/d;->a(Lh3/g;)Lh3/d;

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v0, Llh/c0;

    iget-object v1, p0, Llh/b0$a$c;->a:Landroid/app/Activity;

    iget-object v2, p0, Llh/b0$a$c;->b:Llh/b0$a;

    invoke-direct {v0, p2, v1, v2}, Llh/c0;-><init>(ILandroid/app/Activity;Llh/b0$a;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public final b()I
    .registers 2

    const v0, 0x7f0d0061

    return v0
.end method

.method public final c(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;
    .registers 5

    const-wide v0, 0x698b00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Llh/b0$a$a;

    invoke-direct {v0, p1}, Llh/b0$a$a;-><init>(Landroid/view/View;)V

    return-object v0
.end method

.method public final d(Landroidx/recyclerview/widget/RecyclerView$d0;)V
    .registers 5

    check-cast p1, Llh/b0$a$a;

    const-wide v0, 0x699700000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p1, Llh/b0$a$a;->c:Landroid/widget/ImageView;

    invoke-static {p1}, Lm3/j;->c(Landroid/view/View;)Lh3/t;

    move-result-object p1

    invoke-virtual {p1}, Lh3/t;->a()V

    return-void
.end method

###### Class lh.c0 (lh.c0)
.class public final synthetic Llh/c0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Llh/b0$a;


# direct methods
.method public synthetic constructor <init>(ILandroid/app/Activity;Llh/b0$a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Llh/c0;->a:I

    iput-object p2, p0, Llh/c0;->b:Landroid/app/Activity;

    iput-object p3, p0, Llh/c0;->c:Llh/b0$a;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    sget-object p1, Lkg/f3;->C:Lcg/z;

    iget v0, p0, Llh/c0;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcg/z;->e(Ljava/lang/Object;)V

    sget-object p1, Lkg/f3;->D:Lcg/z;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcg/z;->e(Ljava/lang/Object;)V

    iget-object p1, p0, Llh/c0;->b:Landroid/app/Activity;

    instance-of v1, p1, Lstudio/scillarium/ottnavigator/MainActivity;

    if-eqz v1, :cond_1a

    move-object v0, p1

    check-cast v0, Lstudio/scillarium/ottnavigator/MainActivity;

    :cond_1a
    if-eqz v0, :cond_25

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/MainActivity;->p()Lstudio/scillarium/ottnavigator/c;

    move-result-object p1

    if-eqz p1, :cond_25

    invoke-static {p1}, Lstudio/scillarium/ottnavigator/c;->V(Lstudio/scillarium/ottnavigator/c;)V

    :cond_25
    iget-object p1, p0, Llh/c0;->c:Llh/b0$a;

    invoke-virtual {p1}, Lsh/d;->d()V

    return-void
.end method
