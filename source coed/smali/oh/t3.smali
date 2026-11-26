###### Class oh.t3 (oh.t3)
.class public final Loh/t3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lsh/x;

.field public final synthetic b:Loh/p3;

.field public final synthetic c:Lng/c;

.field public final synthetic d:Z

.field public final synthetic e:Ljava/util/List;


# direct methods
.method public constructor <init>(Lsh/x;Loh/p3;Lng/c;ZLjava/util/List;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/t3;->a:Lsh/x;

    iput-object p2, p0, Loh/t3;->b:Loh/p3;

    iput-object p3, p0, Loh/t3;->c:Lng/c;

    iput-boolean p4, p0, Loh/t3;->d:Z

    iput-object p5, p0, Loh/t3;->e:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Loh/t3;->c:Lng/c;

    iget-object v1, p0, Loh/t3;->b:Loh/p3;

    :try_start_4
    iget-object v2, p0, Loh/t3;->a:Lsh/x;

    invoke-virtual {v2}, Lsh/x;->b()V

    iput-object v0, v1, Loh/p3;->j:Lng/c;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_b} :catch_21

    iget-boolean v2, p0, Loh/t3;->d:Z

    if-nez v2, :cond_23

    :try_start_f
    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->d:Lah/p2;

    const-string v4, "117"

    iget-object v5, v0, Lng/c;->b:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4, v5}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_23

    :catch_21
    move-exception v0

    goto :goto_3c

    :cond_23
    :goto_23
    iget-object v3, v1, Loh/p3;->b:Landroid/widget/TextView;

    iget-object v0, v0, Lng/c;->b:Ljava/lang/String;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-nez v2, :cond_35

    iget-object v0, p0, Loh/t3;->e:Ljava/util/List;

    iget-object v3, v1, Loh/p3;->n:Loh/p3$c;

    iput-object v0, v3, Loh/p3$c;->i:Ljava/util/List;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$f;->notifyDataSetChanged()V

    :cond_35
    if-eqz v2, :cond_3b

    const/4 v0, 0x0

    invoke-virtual {v1, v0, v0}, Loh/p3;->a(IZ)V
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_3b} :catch_21

    :cond_3b
    return-void

    :goto_3c
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
