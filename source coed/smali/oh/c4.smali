###### Class oh.c4 (oh.c4)
.class public final synthetic Loh/c4;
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

    iput p1, p0, Loh/c4;->a:I

    iput-object p2, p0, Loh/c4;->b:Ljava/lang/Object;

    iput-object p3, p0, Loh/c4;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/fragment/app/FragmentActivity;Ljh/j;)V
    .registers 4

    const/4 v0, 0x2

    iput v0, p0, Loh/c4;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/c4;->c:Ljava/lang/Object;

    iput-object p2, p0, Loh/c4;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 10

    iget p1, p0, Loh/c4;->a:I

    const/4 v0, 0x0

    const/16 v1, 0x1c

    packed-switch p1, :pswitch_data_e4

    iget-object p1, p0, Loh/c4;->b:Ljava/lang/Object;

    check-cast p1, Lth/c;

    iget-object v0, p0, Loh/c4;->c:Ljava/lang/Object;

    check-cast v0, Lng/h;

    invoke-virtual {p1, v0}, Lth/c;->h(Ljava/lang/Object;)V

    return-void

    :pswitch_14
    iget-object p1, p0, Loh/c4;->c:Ljava/lang/Object;

    check-cast p1, Landroidx/fragment/app/FragmentActivity;

    iget-object v0, p0, Loh/c4;->b:Ljava/lang/Object;

    check-cast v0, Ljh/j;

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->h:Lah/d5;

    invoke-static {v2, p1, v0, v1}, Lah/d5;->A(Lah/d5;Landroid/app/Activity;Ljh/j;I)V

    return-void

    :pswitch_27
    iget-object p1, p0, Loh/c4;->b:Ljava/lang/Object;

    check-cast p1, Landroid/app/Activity;

    iget-object v1, p0, Loh/c4;->c:Ljava/lang/Object;

    check-cast v1, Lsh/a3;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v2

    if-nez v2, :cond_44

    sget-boolean v1, Lvh/m1;->a:Z

    const v1, 0x7f1301de

    invoke-static {v1, p1, v0}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    goto :goto_4f

    :cond_44
    new-instance v0, Lsh/q4;

    new-instance v2, Lah/q;

    const/4 v3, 0x4

    invoke-direct {v2, v3, v1, p1}, Lah/q;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v0, p1, v2}, Lsh/q4;-><init>(Landroid/app/Activity;Lpc/l;)V

    :goto_4f
    return-void

    :pswitch_50
    iget-object p1, p0, Loh/c4;->b:Ljava/lang/Object;

    check-cast p1, Ljh/j;

    iget-object v2, p0, Loh/c4;->c:Ljava/lang/Object;

    check-cast v2, Loh/d4;

    iget-object v3, p1, Ljh/j;->b:Lng/j;

    iget-object v4, p1, Ljh/j;->d:Lag/y;

    sget-object v5, Lng/j;->g:Lng/j;

    const/4 v6, 0x1

    if-ne v3, v5, :cond_86

    sget-object v0, Lkg/g3;->A4:Lkg/g3;

    invoke-virtual {v0, v6}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_77

    new-instance v0, Lsh/i4;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lsh/i4;-><init>(Ljh/j;Z)V

    invoke-virtual {v2}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {v0, p1}, Lsh/i4;->m(Landroid/app/Activity;)V

    goto :goto_e3

    :cond_77
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->h:Lah/d5;

    invoke-virtual {v2}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v0, v2, p1, v1}, Lah/d5;->A(Lah/d5;Landroid/app/Activity;Ljh/j;I)V

    goto :goto_e3

    :cond_86
    sget-object v1, Lng/j;->f:Lng/j;

    if-ne v3, v1, :cond_df

    invoke-virtual {v4}, Lag/y;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_df

    iget-object v1, p1, Ljh/j;->c:Lfg/c;

    iget v1, v1, Lfg/c;->j:I

    if-nez v1, :cond_df

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v4}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_9f
    move-object v5, v3

    check-cast v5, Lag/y$a;

    invoke-virtual {v5}, Lag/y$a;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_ca

    invoke-virtual {v5}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljh/j;

    iget-object v7, v5, Ljh/j;->c:Lfg/c;

    iget v7, v7, Lfg/c;->j:I

    if-eqz v7, :cond_ca

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_ca

    iget-object v5, v5, Ljh/j;->c:Lfg/c;

    iget v5, v5, Lfg/c;->j:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_9f

    :cond_ca
    invoke-virtual {v1}, Ljava/util/HashSet;->size()I

    move-result v1

    iget v3, v4, Lag/y;->b:I

    if-ne v1, v3, :cond_df

    new-instance v0, Lsh/i4;

    invoke-direct {v0, p1, v6}, Lsh/i4;-><init>(Ljh/j;Z)V

    invoke-virtual {v2}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {v0, p1}, Lsh/i4;->m(Landroid/app/Activity;)V

    goto :goto_e3

    :cond_df
    const/4 v1, 0x6

    invoke-static {v2, p1, v0, v1}, Loh/d4;->V(Loh/d4;Ljh/j;Ljh/j;I)V

    :goto_e3
    return-void

    :pswitch_data_e4
    .packed-switch 0x0
        :pswitch_50
        :pswitch_27
        :pswitch_14
    .end packed-switch
.end method
