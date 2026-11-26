###### Class oh.s3 (oh.s3)
.class public final Loh/s3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Loh/p3$d;

.field public final synthetic c:Loh/p3$a;

.field public final synthetic d:Ljava/util/List;


# direct methods
.method public constructor <init>(ILoh/p3$d;Loh/p3$a;Ljava/util/List;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Loh/s3;->a:I

    iput-object p2, p0, Loh/s3;->b:Loh/p3$d;

    iput-object p3, p0, Loh/s3;->c:Loh/p3$a;

    iput-object p4, p0, Loh/s3;->d:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Loh/s3;->c:Loh/p3$a;

    :try_start_2
    iget v1, p0, Loh/s3;->a:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Loh/s3;->b:Loh/p3$d;

    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_25

    iget-object v1, v0, Loh/p3$a;->o:Ljava/util/ArrayList;

    iget-object v2, p0, Loh/s3;->d:Ljava/util/List;

    check-cast v2, Ljava/util/Collection;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$f;->notifyDataSetChanged()V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_22} :catch_23

    return-void

    :catch_23
    move-exception v0

    goto :goto_26

    :cond_25
    return-void

    :goto_26
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
