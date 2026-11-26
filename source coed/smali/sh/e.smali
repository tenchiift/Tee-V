###### Class sh.e (sh.e)
.class public final synthetic Lsh/e;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lsh/e;->a:I

    iput-object p1, p0, Lsh/e;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget p1, p0, Lsh/e;->a:I

    packed-switch p1, :pswitch_data_22

    iget-object p1, p0, Lsh/e;->b:Ljava/lang/Object;

    check-cast p1, Lsh/i0;

    iget-object p1, p1, Lsh/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->H:Lnh/l;

    const/4 v0, 0x0

    if-eqz p1, :cond_13

    goto :goto_14

    :cond_13
    move-object p1, v0

    :goto_14
    sget-object v1, Lkg/e3;->D:Lkg/e3;

    invoke-virtual {p1, v1, v0}, Lnh/l;->e(Lkg/e3;Ljava/lang/Integer;)Z

    return-void

    :pswitch_1a
    iget-object p1, p0, Lsh/e;->b:Ljava/lang/Object;

    check-cast p1, Lsh/h;

    invoke-virtual {p1}, Lsh/h;->c()V

    return-void

    :pswitch_data_22
    .packed-switch 0x0
        :pswitch_1a
    .end packed-switch
.end method
