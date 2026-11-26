###### Class jg.c (jg.c)
.class public final Ljg/c;
.super Llh/b;


# instance fields
.field public V:Lth/m;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Llh/b;-><init>()V

    return-void
.end method


# virtual methods
.method public final P()Ljava/lang/String;
    .registers 2

    const-string v0, "browse"

    return-object v0
.end method

.method public final R()I
    .registers 2

    sget-boolean v0, Lvh/m1;->a:Z

    invoke-virtual {p0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lvh/m1;->y(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_10

    const v0, 0x7f0d006a

    return v0

    :cond_10
    const v0, 0x7f0d0069

    return v0
.end method

.method public final S()Z
    .registers 2

    iget-object v0, p0, Ljg/c;->V:Lth/m;

    if-nez v0, :cond_5

    const/4 v0, 0x0

    :cond_5
    iget-object v0, v0, Lth/m;->b:Lth/o;

    invoke-virtual {v0}, Lth/o;->d()V

    const/4 v0, 0x1

    return v0
.end method

.method public final x(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 8

    invoke-super {p0, p1, p2, p3}, Llh/b;->x(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    move-object p2, p1

    check-cast p2, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    new-instance v0, Lth/c;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    new-instance v2, Leg/a;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Leg/a;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v0, v1, v2}, Lth/c;-><init>(Landroid/app/Activity;Lpc/a;)V

    new-instance v1, Lch/m;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lch/m;-><init>(Ljava/lang/Object;I)V

    iput-object v1, v0, Lth/o;->c:Lpc/l;

    new-instance v1, Lth/m;

    const/4 v2, 0x0

    invoke-direct {v1, p2, p3, v0, v2}, Lth/m;-><init>(Landroid/view/ViewGroup;Landroid/app/Activity;Lth/o;Z)V

    iput-object v1, p0, Ljg/c;->V:Lth/m;

    return-object p1
.end method
