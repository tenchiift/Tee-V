###### Class sh.h0 (sh.h0)
.class public final synthetic Lsh/h0;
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

    iput p1, p0, Lsh/h0;->a:I

    iput-object p2, p0, Lsh/h0;->b:Ljava/lang/Object;

    iput-object p3, p0, Lsh/h0;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget p1, p0, Lsh/h0;->a:I

    packed-switch p1, :pswitch_data_3c

    iget-object p1, p0, Lsh/h0;->b:Ljava/lang/Object;

    check-cast p1, Luh/b;

    iget-object v0, p0, Lsh/h0;->c:Ljava/lang/Object;

    check-cast v0, Lng/h;

    iget-object p1, p1, Luh/b;->g:Lpc/l;

    invoke-interface {p1, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_13
    iget-object p1, p0, Lsh/h0;->b:Ljava/lang/Object;

    check-cast p1, Lth/c;

    iget-object v0, p0, Lsh/h0;->c:Ljava/lang/Object;

    check-cast v0, Lng/i;

    invoke-virtual {p1, v0}, Lth/c;->h(Ljava/lang/Object;)V

    return-void

    :pswitch_1f
    iget-object p1, p0, Lsh/h0;->b:Ljava/lang/Object;

    check-cast p1, Landroid/app/Dialog;

    iget-object v0, p0, Lsh/h0;->c:Ljava/lang/Object;

    check-cast v0, Lsh/i0;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, v0, Lsh/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->H:Lnh/l;

    const/4 v0, 0x0

    if-eqz p1, :cond_34

    goto :goto_35

    :cond_34
    move-object p1, v0

    :goto_35
    sget-object v1, Lkg/e3;->I:Lkg/e3;

    invoke-virtual {p1, v1, v0}, Lnh/l;->e(Lkg/e3;Ljava/lang/Integer;)Z

    return-void

    nop

    :pswitch_data_3c
    .packed-switch 0x0
        :pswitch_1f
        :pswitch_13
    .end packed-switch
.end method
