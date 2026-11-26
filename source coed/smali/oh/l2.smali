###### Class oh.l2 (oh.l2)
.class public final synthetic Loh/l2;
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

    iput p1, p0, Loh/l2;->a:I

    iput-object p2, p0, Loh/l2;->b:Ljava/lang/Object;

    iput-object p3, p0, Loh/l2;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 10

    iget p1, p0, Loh/l2;->a:I

    const/4 v0, 0x6

    const/4 v1, 0x0

    iget-object v2, p0, Loh/l2;->c:Ljava/lang/Object;

    iget-object v3, p0, Loh/l2;->b:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_54

    check-cast v3, Loh/d4;

    check-cast v2, Ljh/j;

    invoke-static {v3, v2, v1, v0}, Loh/d4;->V(Loh/d4;Ljh/j;Ljh/j;I)V

    return-void

    :pswitch_13
    check-cast v3, Loh/s2$a;

    check-cast v2, Loh/s2;

    new-instance p1, Lsh/a3;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f13044a

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x7b1500000000L

    sget-object v7, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v5, v6, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v5, 0x0

    invoke-direct {p1, v4, v5, v1, v0}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v0, v3, Loh/s2$a;->b:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    const/4 v4, 0x2

    invoke-static {p1, v0, v4}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    invoke-virtual {v2}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-wide v4, 0x7b2400000000L

    invoke-static {v4, v5, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v4, Lhh/d;

    const/4 v5, 0x3

    invoke-direct {v4, v5, v3, v2}, Lhh/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1, v0, v1, v4}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    return-void

    :pswitch_data_54
    .packed-switch 0x0
        :pswitch_13
    .end packed-switch
.end method
