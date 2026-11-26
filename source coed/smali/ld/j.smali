###### Class ld.j (ld.j)
.class public final Lld/j;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lld/m;


# direct methods
.method public constructor <init>(Lld/m;)V
    .registers 2

    iput-object p1, p0, Lld/j;->a:Lld/m;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkd/f;

    iget-object v0, p0, Lld/j;->a:Lld/m;

    invoke-virtual {v0, p1}, Lld/m;->c(Lkd/f;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
