###### Class oh.x1 (oh.x1)
.class public final synthetic Loh/x1;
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

    iput p1, p0, Loh/x1;->a:I

    iput-object p2, p0, Loh/x1;->b:Ljava/lang/Object;

    iput-object p3, p0, Loh/x1;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 12

    iget p1, p0, Loh/x1;->a:I

    iget-object v0, p0, Loh/x1;->c:Ljava/lang/Object;

    iget-object v1, p0, Loh/x1;->b:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_6a

    check-cast v1, Lsh/r2;

    check-cast v0, Lsh/r2$c;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v2, 0x7f130470

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lsh/a3;

    new-instance v3, Lhh/p;

    const/4 v4, 0x6

    invoke-direct {v3, v4, v0, v1}, Lhh/p;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/4 v4, 0x0

    const/4 v5, 0x2

    invoke-direct {v2, p1, v4, v3, v5}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object p1, v1, Lsh/r2;->a:Landroid/app/Activity;

    new-instance v3, Lag/j;

    invoke-direct {v3, v5, v0, v1}, Lag/j;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x0

    invoke-virtual {v2, p1, v0, v3}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    return-void

    :pswitch_33
    move-object v4, v1

    check-cast v4, Lng/e;

    move-object v5, v0

    check-cast v5, Landroid/app/Activity;

    const/4 v8, 0x0

    const/16 v9, 0x1c

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Loh/c1;->b(Lng/e;Landroid/app/Activity;Lah/v;Lmg/s;Loh/n2;I)V

    return-void

    :pswitch_42
    check-cast v1, Ljh/j;

    check-cast v0, Loh/p1;

    iget-object p1, v0, Loh/p1;->Y:Ljh/j;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_69

    iget-object p1, v0, Loh/p1;->Z:Ljh/j;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_57

    goto :goto_69

    :cond_57
    new-instance p1, Lsh/x;

    invoke-virtual {v0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {p1, v2}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v2, Ljh/w;

    const/4 v3, 0x4

    invoke-direct {v2, v1, v0, p1, v3}, Ljh/w;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v2}, Lag/g0;->d(Lpc/a;)V

    :cond_69
    :goto_69
    return-void

    :pswitch_data_6a
    .packed-switch 0x0
        :pswitch_42
        :pswitch_33
    .end packed-switch
.end method
