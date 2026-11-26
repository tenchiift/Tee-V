###### Class sh.w (sh.w)
.class public final Lsh/w;
.super Lsh/d;


# instance fields
.field public final e:Lth/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lth/o<",
            "Landroidx/recyclerview/widget/RecyclerView$d0;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Lpc/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/p<",
            "Lng/e;",
            "Lng/h;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final g:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lng/e;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lth/o;Lpc/p;Lpc/l;I)V
    .registers 7

    and-int/lit8 v0, p4, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p2, v1

    :cond_6
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_b

    move-object p3, v1

    :cond_b
    const/16 p4, 0x14

    invoke-direct {p0, p4}, Lsh/d;-><init>(I)V

    iput-object p1, p0, Lsh/w;->e:Lth/o;

    iput-object p2, p0, Lsh/w;->f:Lpc/p;

    iput-object p3, p0, Lsh/w;->g:Lpc/l;

    return-void
.end method


# virtual methods
.method public final h()I
    .registers 2

    const v0, 0x7f0d0069

    return v0
.end method

.method public final k()I
    .registers 2

    const v0, 0x7f0a0f8d

    return v0
.end method

.method public final m(Landroid/app/Activity;)V
    .registers 6

    invoke-super {p0, p1}, Lsh/d;->m(Landroid/app/Activity;)V

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    goto :goto_a

    :cond_9
    move-object v0, v1

    :goto_a
    const v2, 0x7f0a0f8d

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v2, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v2, :cond_18

    move-object v1, v2

    :cond_18
    invoke-virtual {v1}, Lsh/w4;->show()V

    new-instance v1, Ljh/e;

    const/4 v2, 0x4

    invoke-direct {v1, p0, v2}, Ljh/e;-><init>(Ljava/lang/Object;I)V

    iget-object v2, p0, Lsh/w;->e:Lth/o;

    iput-object v1, v2, Lth/o;->c:Lpc/l;

    new-instance v1, Lhh/e0;

    const/4 v3, 0x3

    invoke-direct {v1, p0, v3}, Lhh/e0;-><init>(Ljava/lang/Object;I)V

    iput-object v1, v2, Lth/o;->d:Lpc/l;

    new-instance v1, Lch/f;

    const/16 v3, 0xd

    invoke-direct {v1, p0, v3}, Lch/f;-><init>(Ljava/lang/Object;I)V

    iput-object v1, v2, Lth/o;->e:Lpc/a;

    sget-object v1, Lcc/r;->a:Lcc/r;

    new-instance v1, Lth/m;

    const/4 v3, 0x1

    invoke-direct {v1, v0, p1, v2, v3}, Lth/m;-><init>(Landroid/view/ViewGroup;Landroid/app/Activity;Lth/o;Z)V

    return-void
.end method
