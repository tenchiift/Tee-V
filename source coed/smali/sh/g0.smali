###### Class sh.g0 (sh.g0)
.class public final synthetic Lsh/g0;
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

    iput p1, p0, Lsh/g0;->a:I

    iput-object p2, p0, Lsh/g0;->b:Ljava/lang/Object;

    iput-object p3, p0, Lsh/g0;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 10

    iget p1, p0, Lsh/g0;->a:I

    const/4 v0, 0x0

    iget-object v1, p0, Lsh/g0;->c:Ljava/lang/Object;

    iget-object v2, p0, Lsh/g0;->b:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_66

    check-cast v2, Luh/b;

    check-cast v1, Luh/g;

    iget-object p1, v2, Luh/b;->f:Lng/e;

    if-eqz p1, :cond_19

    iget-object v0, v1, Luh/g;->f:Luh/d;

    iget-object v0, v0, Luh/d;->b:Ljava/util/List;

    invoke-virtual {v1, v0, p1}, Luh/g;->g(Ljava/util/List;Lng/e;)V

    :cond_19
    return-void

    :pswitch_1a
    check-cast v2, Lsh/p3;

    move-object v3, v1

    check-cast v3, Lng/c;

    const/4 v6, 0x0

    const/16 v7, 0x1e

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lsh/p3;->h(Lsh/p3;Lng/c;Lng/e;Ljava/lang/Object;Lsh/n3;I)V

    return-void

    :pswitch_28
    check-cast v2, Lsh/r2;

    iget-object p1, v2, Lsh/r2;->a:Landroid/app/Activity;

    check-cast v1, Lsh/r2$c;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v3

    if-nez v3, :cond_43

    sget-boolean v1, Lvh/m1;->a:Z

    const v1, 0x7f1301de

    invoke-static {v1, p1, v0}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    goto :goto_4e

    :cond_43
    new-instance v0, Lsh/q4;

    new-instance v3, Lah/m3;

    const/4 v4, 0x6

    invoke-direct {v3, v4, v2, v1}, Lah/m3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v0, p1, v3}, Lsh/q4;-><init>(Landroid/app/Activity;Lpc/l;)V

    :goto_4e
    return-void

    :pswitch_4f
    check-cast v2, Landroid/app/Dialog;

    check-cast v1, Lsh/i0;

    invoke-virtual {v2}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, v1, Lsh/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->H:Lnh/l;

    if-eqz p1, :cond_5f

    goto :goto_60

    :cond_5f
    move-object p1, v0

    :goto_60
    sget-object v1, Lkg/e3;->M:Lkg/e3;

    invoke-virtual {p1, v1, v0}, Lnh/l;->e(Lkg/e3;Ljava/lang/Integer;)Z

    return-void

    :pswitch_data_66
    .packed-switch 0x0
        :pswitch_4f
        :pswitch_28
        :pswitch_1a
    .end packed-switch
.end method
