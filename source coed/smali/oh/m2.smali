###### Class oh.m2 (oh.m2)
.class public final synthetic Loh/m2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Loh/m2;->a:I

    iput-object p1, p0, Loh/m2;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget v0, p0, Loh/m2;->a:I

    packed-switch v0, :pswitch_data_1e

    iget-object p1, p0, Loh/m2;->b:Ljava/lang/Object;

    check-cast p1, Lsh/h;

    invoke-virtual {p1}, Lsh/h;->c()V

    return-void

    :pswitch_d
    iget-object p1, p0, Loh/m2;->b:Ljava/lang/Object;

    check-cast p1, Landroid/app/Activity;

    invoke-static {p1}, Lvh/m1;->A(Landroid/app/Activity;)V

    return-void

    :pswitch_15
    iget-object v0, p0, Loh/m2;->b:Ljava/lang/Object;

    check-cast v0, Lag/e;

    invoke-virtual {v0, p1}, Lag/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_15
        :pswitch_d
    .end packed-switch
.end method
