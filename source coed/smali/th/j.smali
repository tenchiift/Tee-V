###### Class th.j (th.j)
.class public final Lth/j;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# instance fields
.field public final synthetic a:Lth/h$a;

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lth/h$a;Ljava/lang/Object;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lth/j;->a:Lth/h$a;

    iput-object p2, p0, Lth/j;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 10

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object p1, p0, Lth/j;->a:Lth/h$a;

    iget-object p2, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    iget-object p3, p0, Lth/j;->b:Ljava/lang/Object;

    invoke-static {p2, p3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1a

    iget-object p1, p1, Lth/h$a;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    check-cast p3, Lng/e;

    invoke-virtual {p1, p3}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c(Lng/e;)V

    :cond_1a
    return-void
.end method
