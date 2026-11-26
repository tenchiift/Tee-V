###### Class e.p (e.p)
.class public final Le/p;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Le/u;


# direct methods
.method public constructor <init>(Le/u;)V
    .registers 2

    iput-object p1, p0, Le/p;->a:Le/u;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    check-cast p1, Le/b;

    iget-object v0, p0, Le/p;->a:Le/u;

    iget-object v1, v0, Le/u;->c:Le/n;

    if-nez v1, :cond_27

    iget-object v0, v0, Le/u;->b:Ldc/i;

    invoke-virtual {v0}, Ldc/i;->v()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/AbstractList;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    :cond_12
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Le/n;

    iget-boolean v2, v2, Le/n;->a:Z

    if-eqz v2, :cond_12

    goto :goto_25

    :cond_24
    const/4 v1, 0x0

    :goto_25
    check-cast v1, Le/n;

    :cond_27
    if-eqz v1, :cond_2c

    invoke-virtual {v1, p1}, Le/n;->c(Le/b;)V

    :cond_2c
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
