###### Class studio.scillarium.ottnavigator.i (studio.scillarium.ottnavigator.i)
.class public final Lstudio/scillarium/ottnavigator/i;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

.field public final b:Lstudio/scillarium/ottnavigator/f;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/VodPlayActivity;Lstudio/scillarium/ottnavigator/f;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/i;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/i;->b:Lstudio/scillarium/ottnavigator/f;

    return-void
.end method

###### Class studio.scillarium.ottnavigator.i.a (studio.scillarium.ottnavigator.i$a)
.class public final Lstudio/scillarium/ottnavigator/i$a;
.super Lstudio/scillarium/ottnavigator/i$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation

###### Class studio.scillarium.ottnavigator.i.b (studio.scillarium.ottnavigator.i$b)
.class public final Lstudio/scillarium/ottnavigator/i$b;
.super Lstudio/scillarium/ottnavigator/i$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation

###### Class studio.scillarium.ottnavigator.i.c (studio.scillarium.ottnavigator.i$c)
.class public final Lstudio/scillarium/ottnavigator/i$c;
.super Lstudio/scillarium/ottnavigator/i$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation

###### Class studio.scillarium.ottnavigator.i.d (studio.scillarium.ottnavigator.i$d)
.class public Lstudio/scillarium/ottnavigator/i$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public final a:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Lpc/a;Lpc/a;Lpc/a;Lpc/a;Lpc/a;I)V
    .registers 8

    and-int/lit8 v0, p6, 0x8

    if-eqz v0, :cond_a

    new-instance p3, Lah/r1;

    const/4 v0, 0x5

    invoke-direct {p3, v0}, Lah/r1;-><init>(I)V

    :cond_a
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_14

    new-instance p4, Lfh/e;

    const/4 p6, 0x3

    invoke-direct {p4, p6}, Lfh/e;-><init>(I)V

    :cond_14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/i$d;->a:Lpc/a;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/i$d;->b:Lpc/a;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/i$d;->c:Lpc/a;

    iput-object p4, p0, Lstudio/scillarium/ottnavigator/i$d;->d:Lpc/a;

    iput-object p5, p0, Lstudio/scillarium/ottnavigator/i$d;->e:Lpc/a;

    return-void
.end method

###### Class studio.scillarium.ottnavigator.i.e (studio.scillarium.ottnavigator.i$e)
.class public final Lstudio/scillarium/ottnavigator/i$e;
.super Lstudio/scillarium/ottnavigator/i$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "e"
.end annotation

###### Class studio.scillarium.ottnavigator.i.f (studio.scillarium.ottnavigator.i$f)
.class public final Lstudio/scillarium/ottnavigator/i$f;
.super Lstudio/scillarium/ottnavigator/i$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "f"
.end annotation

###### Class studio.scillarium.ottnavigator.i.g (studio.scillarium.ottnavigator.i$g)
.class public final Lstudio/scillarium/ottnavigator/i$g;
.super Ljava/lang/Object;

# interfaces
.implements Lmh/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "g"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lmh/b<",
        "Lsh/q1$b;",
        "Lstudio/scillarium/ottnavigator/i$d;",
        ">;"
    }
.end annotation


# instance fields
.field public final a:Landroid/view/View;

.field public b:Lmh/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmh/p<",
            "Lstudio/scillarium/ottnavigator/i$d;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/VodPlayActivity;Landroidx/recyclerview/widget/RecyclerView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/i$g;->a:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 5

    check-cast p1, Lsh/q1$b;

    check-cast p2, Lstudio/scillarium/ottnavigator/i$d;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v0

    if-nez v0, :cond_13

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_13
    iget-object v0, p1, Lsh/q1$b;->c:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v1

    and-int/lit8 v1, v1, -0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setPaintFlags(I)V

    iget-object v0, p1, Lsh/q1$b;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    iget-object v1, p2, Lstudio/scillarium/ottnavigator/i$d;->b:Lpc/a;

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->a(I)V

    iget-object v0, p1, Lsh/q1$b;->c:Landroid/widget/TextView;

    iget-object v1, p2, Lstudio/scillarium/ottnavigator/i$d;->a:Lpc/a;

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v0, Ljg/v1;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p2, p0}, Ljg/v1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public final b()I
    .registers 2

    const v0, 0x7f0d018e

    return v0
.end method

.method public final c(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;
    .registers 4

    sget-object v0, Lkg/g3;->d4:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_16

    const v0, 0x7f0a0c34

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f08033f

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_16
    new-instance v0, Lsh/q1$b;

    invoke-direct {v0, p1}, Lsh/q1$b;-><init>(Landroid/view/View;)V

    return-object v0
.end method

.method public final bridge synthetic d(Landroidx/recyclerview/widget/RecyclerView$d0;)V
    .registers 2

    check-cast p1, Lsh/q1$b;

    return-void
.end method

###### Class studio.scillarium.ottnavigator.i.h (studio.scillarium.ottnavigator.i$h)
.class public final Lstudio/scillarium/ottnavigator/i$h;
.super Lstudio/scillarium/ottnavigator/i$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "h"
.end annotation

###### Class studio.scillarium.ottnavigator.i.C0353i (studio.scillarium.ottnavigator.i$i)
.class public final Lstudio/scillarium/ottnavigator/i$i;
.super Lstudio/scillarium/ottnavigator/i$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "i"
.end annotation

###### Class studio.scillarium.ottnavigator.i.j (studio.scillarium.ottnavigator.i$j)
.class public final Lstudio/scillarium/ottnavigator/i$j;
.super Lstudio/scillarium/ottnavigator/i$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "j"
.end annotation
