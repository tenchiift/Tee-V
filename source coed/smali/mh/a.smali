###### Class mh.a (mh.a)
.class public abstract Lmh/a;
.super Ljava/lang/Object;

# interfaces
.implements Lmh/b;


# instance fields
.field public final a:I

.field public final b:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Landroid/view/View;",
            "TVH;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(ILpc/l;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lpc/l<",
            "-",
            "Landroid/view/View;",
            "+TVH;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lmh/a;->a:I

    iput-object p2, p0, Lmh/a;->b:Lpc/l;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVH;TT;)V"
        }
    .end annotation

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    invoke-virtual {p0, p1, p2}, Lmh/a;->e(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V

    return-void
.end method

.method public final b()I
    .registers 2

    iget v0, p0, Lmh/a;->a:I

    return v0
.end method

.method public final c(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")TVH;"
        }
    .end annotation

    iget-object v0, p0, Lmh/a;->b:Lpc/l;

    invoke-interface {v0, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$d0;

    return-object p1
.end method

.method public final d(Landroidx/recyclerview/widget/RecyclerView$d0;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVH;)V"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lmh/a;->f(Landroidx/recyclerview/widget/RecyclerView$d0;)V

    return-void
.end method

.method public abstract e(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVH;TT;)V"
        }
    .end annotation
.end method

.method public f(Landroidx/recyclerview/widget/RecyclerView$d0;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVH;)V"
        }
    .end annotation

    return-void
.end method
