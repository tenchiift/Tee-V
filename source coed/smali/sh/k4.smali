###### Class sh.k4 (sh.k4)
.class public final synthetic Lsh/k4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Comparable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Comparable;I)V
    .registers 4

    iput p3, p0, Lsh/k4;->a:I

    iput-object p1, p0, Lsh/k4;->b:Ljava/lang/Object;

    iput-object p2, p0, Lsh/k4;->c:Ljava/lang/Comparable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 8

    iget p1, p0, Lsh/k4;->a:I

    packed-switch p1, :pswitch_data_26

    iget-object p1, p0, Lsh/k4;->b:Ljava/lang/Object;

    check-cast p1, Lth/c;

    iget-object v0, p0, Lsh/k4;->c:Ljava/lang/Comparable;

    check-cast v0, Lng/h;

    invoke-virtual {p1, v0}, Lth/c;->e(Ljava/lang/Object;)V

    :goto_10
    const/4 p1, 0x1

    return p1

    :pswitch_12
    iget-object p1, p0, Lsh/k4;->b:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Landroidx/fragment/app/FragmentActivity;

    iget-object p1, p0, Lsh/k4;->c:Ljava/lang/Comparable;

    move-object v1, p1

    check-cast v1, Ljh/j;

    const/4 v4, 0x0

    const/16 v5, 0x14

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static/range {v0 .. v5}, Loh/u3;->b(Landroid/app/Activity;Ljh/j;Ljh/j;ZLpc/a;I)V

    goto :goto_10

    nop

    :pswitch_data_26
    .packed-switch 0x0
        :pswitch_12
    .end packed-switch
.end method
