###### Class sh.s2 (sh.s2)
.class public final synthetic Lsh/s2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lsh/s2;->a:I

    iput-object p1, p0, Lsh/s2;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget p1, p0, Lsh/s2;->a:I

    packed-switch p1, :pswitch_data_1a

    iget-object p1, p0, Lsh/s2;->b:Ljava/lang/Object;

    check-cast p1, Lth/m;

    iget-object p1, p1, Lth/m;->b:Lth/o;

    invoke-virtual {p1}, Lth/o;->d()V

    return-void

    :pswitch_f
    iget-object p1, p0, Lsh/s2;->b:Ljava/lang/Object;

    check-cast p1, Lsh/r2;

    const-string v0, "live"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lsh/r2;->c(Ljava/lang/String;Z)V

    return-void

    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_f
    .end packed-switch
.end method
