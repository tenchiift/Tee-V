###### Class oh.d2 (oh.d2)
.class public final Loh/d2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroidx/recyclerview/widget/RecyclerView;

.field public final synthetic b:Loh/p1;

.field public final synthetic c:Z

.field public final synthetic d:Z

.field public final synthetic e:Z


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;Loh/p1;ZZZ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/d2;->a:Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Loh/d2;->b:Loh/p1;

    iput-boolean p3, p0, Loh/d2;->c:Z

    iput-boolean p4, p0, Loh/d2;->d:Z

    iput-boolean p5, p0, Loh/d2;->e:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget-object v0, p0, Loh/d2;->a:Landroidx/recyclerview/widget/RecyclerView;

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    :try_start_5
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v0
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_11} :catch_36

    iget-object v1, p0, Loh/d2;->b:Loh/p1;

    if-nez v0, :cond_38

    :try_start_15
    iget-object v0, v1, Loh/p1;->V:Loh/p1$c;

    if-nez v0, :cond_1a

    move-object v0, v2

    :cond_1a
    iget-object v0, v0, Loh/p1$c;->j:Lmh/p;

    iget-object v0, v0, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v3, 0x14

    if-lt v0, v3, :cond_38

    invoke-virtual {v1}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v3, Loh/e2;

    invoke-direct {v3, v1}, Loh/e2;-><init>(Loh/p1;)V

    sget-object v4, Loh/f2;->a:Loh/f2;

    const/4 v5, 0x2

    invoke-static {v0, v5, v3, v4}, Lcd/q0;->k(Landroidx/fragment/app/FragmentActivity;ILoh/e2;Lpc/a;)V

    goto :goto_38

    :catch_36
    move-exception v0

    goto :goto_6d

    :cond_38
    :goto_38
    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0x32

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    new-instance v0, Loh/h2;

    iget-boolean v5, p0, Loh/d2;->c:Z

    iget-boolean v6, p0, Loh/d2;->d:Z

    iget-boolean v7, p0, Loh/d2;->e:Z

    invoke-direct {v0, v1, v5, v6, v7}, Loh/h2;-><init>(Loh/p1;ZZZ)V

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-gtz v1, :cond_61

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_61
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_6c} :catch_36

    return-void

    :goto_6d
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
