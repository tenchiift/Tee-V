###### Class oh.c2 (oh.c2)
.class public final Loh/c2;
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

    iput-object p1, p0, Loh/c2;->a:Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Loh/c2;->b:Loh/p1;

    iput-boolean p3, p0, Loh/c2;->c:Z

    iput-boolean p4, p0, Loh/c2;->d:Z

    iput-boolean p5, p0, Loh/c2;->e:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Loh/c2;->a:Landroidx/recyclerview/widget/RecyclerView;

    const/high16 v1, 0x3f800000    # 1.0f

    :try_start_4
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0x32

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Loh/g2;

    iget-object v3, p0, Loh/c2;->b:Loh/p1;

    iget-boolean v4, p0, Loh/c2;->c:Z

    iget-boolean v5, p0, Loh/c2;->d:Z

    iget-boolean v6, p0, Loh/c2;->e:Z

    invoke-direct {v2, v3, v4, v5, v6}, Loh/g2;-><init>(Loh/p1;ZZZ)V

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-gtz v5, :cond_37

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catch_35
    move-exception v0

    goto :goto_43

    :cond_37
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_42} :catch_35

    return-void

    :goto_43
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
