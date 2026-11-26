###### Class e.o (e.o)
.class public final Le/o;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Le/u;


# direct methods
.method public constructor <init>(Le/u;)V
    .registers 2

    iput-object p1, p0, Le/o;->a:Le/u;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    check-cast p1, Le/b;

    iget-object p1, p0, Le/o;->a:Le/u;

    iget-object v0, p1, Le/u;->b:Ldc/i;

    invoke-virtual {v0}, Ldc/i;->v()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/AbstractList;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    :cond_e
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Le/n;

    iget-boolean v2, v2, Le/n;->a:Z

    if-eqz v2, :cond_e

    goto :goto_21

    :cond_20
    const/4 v1, 0x0

    :goto_21
    check-cast v1, Le/n;

    iget-object v0, p1, Le/u;->c:Le/n;

    if-eqz v0, :cond_2a

    invoke-virtual {p1}, Le/u;->b()V

    :cond_2a
    iput-object v1, p1, Le/u;->c:Le/n;

    if-eqz v1, :cond_31

    invoke-virtual {v1}, Le/n;->d()V

    :cond_31
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
