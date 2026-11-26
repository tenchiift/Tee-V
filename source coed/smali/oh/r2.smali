###### Class oh.r2 (oh.r2)
.class public final synthetic Loh/r2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Loh/r2;->a:I

    iput-object p1, p0, Loh/r2;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget v0, p0, Loh/r2;->a:I

    packed-switch v0, :pswitch_data_64

    iget-object p1, p0, Loh/r2;->b:Ljava/lang/Object;

    check-cast p1, Lsh/p3;

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-static {p1, v0, v1}, Lsh/p3;->g(Lsh/p3;ZI)Z

    return-void

    :pswitch_f
    iget-object p1, p0, Loh/r2;->b:Ljava/lang/Object;

    check-cast p1, Lsh/r2;

    iget-object p1, p1, Lsh/r2;->g:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void

    :pswitch_19
    iget-object p1, p0, Loh/r2;->b:Ljava/lang/Object;

    check-cast p1, Lsh/n2;

    iget v0, p1, Lsh/n2;->h:I

    iget-object v1, p1, Lsh/n2;->e:Ljava/util/ArrayList;

    iget-object v2, p1, Lsh/n2;->f:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    if-eq v0, v1, :cond_34

    iget-object v0, p1, Lsh/n2;->g:Lsh/o3;

    iget v1, p1, Lsh/n2;->h:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lsh/o3;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_34
    invoke-virtual {p1}, Lsh/d;->d()V

    return-void

    :pswitch_38
    iget-object p1, p0, Loh/r2;->b:Ljava/lang/Object;

    check-cast p1, Lsh/i0;

    iget-object p1, p1, Lsh/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->u:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    if-eqz p1, :cond_45

    goto :goto_46

    :cond_45
    const/4 p1, 0x0

    :goto_46
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lrh/c;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lrh/c;-><init>(Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;Z)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    return-void

    :pswitch_53
    iget-object p1, p0, Loh/r2;->b:Ljava/lang/Object;

    check-cast p1, Lsh/o;

    invoke-virtual {p1}, Lsh/d;->d()V

    return-void

    :pswitch_5b
    iget-object v0, p0, Loh/r2;->b:Ljava/lang/Object;

    check-cast v0, Lah/u2;

    invoke-virtual {v0, p1}, Lah/u2;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_64
    .packed-switch 0x0
        :pswitch_5b
        :pswitch_53
        :pswitch_38
        :pswitch_19
        :pswitch_f
    .end packed-switch
.end method
