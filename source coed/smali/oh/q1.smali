###### Class oh.q1 (oh.q1)
.class public final synthetic Loh/q1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Loh/q1;->a:I

    iput-object p2, p0, Loh/q1;->b:Ljava/lang/Object;

    iput-object p3, p0, Loh/q1;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 8

    iget p1, p0, Loh/q1;->a:I

    packed-switch p1, :pswitch_data_60

    iget-object p1, p0, Loh/q1;->b:Ljava/lang/Object;

    check-cast p1, Lsh/p3;

    iget-object v0, p0, Loh/q1;->c:Ljava/lang/Object;

    check-cast v0, Lcc/j;

    iget-object v1, p1, Lsh/p3;->q:Lsh/k3;

    iget-boolean v1, v1, Lsh/k3;->j:Z

    if-nez v1, :cond_16

    invoke-virtual {p1, v0}, Lsh/p3;->j(Lcc/j;)V

    :cond_16
    return-void

    :pswitch_17
    iget-object p1, p0, Loh/q1;->b:Ljava/lang/Object;

    check-cast p1, Loh/p1;

    iget-object v0, p0, Loh/q1;->c:Ljava/lang/Object;

    check-cast v0, Loh/p1$c;

    iget-object v1, p1, Loh/p1;->b0:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_30
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_49

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljh/j;

    iget-object v4, v3, Ljh/j;->c:Lfg/c;

    iget-object v4, v4, Lfg/c;->a:Ljava/lang/String;

    new-instance v5, Lcc/j;

    invoke-direct {v5, v4, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_30

    :cond_49
    new-instance v1, Lcg/a;

    const/4 v3, 0x1

    invoke-direct {v1, v3, p1, v0}, Lcg/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lsh/v;

    const/4 v3, 0x0

    const/16 v4, 0xe

    invoke-direct {v0, v2, v3, v1, v4}, Lsh/v;-><init>(Ljava/util/List;Ljava/lang/String;Lpc/l;I)V

    invoke-virtual {p1}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {v0, p1}, Lsh/v;->b(Landroidx/fragment/app/FragmentActivity;)V

    return-void

    nop

    :pswitch_data_60
    .packed-switch 0x0
        :pswitch_17
    .end packed-switch
.end method
