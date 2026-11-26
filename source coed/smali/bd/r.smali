###### Class bd.r (bd.r)
.class public final Lbd/r;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lzc/i;


# direct methods
.method public constructor <init>(Lzc/i;)V
    .registers 2

    iput-object p1, p0, Lbd/r;->a:Lzc/i;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Ljava/lang/Throwable;

    sget-object p1, Lcc/r;->a:Lcc/r;

    iget-object v0, p0, Lbd/r;->a:Lzc/i;

    invoke-virtual {v0, p1}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    return-object p1
.end method
