###### Class cd.y (cd.y)
.class public final Lcd/y;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/e;


# instance fields
.field public final synthetic a:Lkotlin/jvm/internal/a0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/a0<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/a0;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/a0<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcd/y;->a:Lkotlin/jvm/internal/a0;

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    iget-object p2, p0, Lcd/y;->a:Lkotlin/jvm/internal/a0;

    iget-object v0, p2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    sget-object v1, Ldd/m;->a:Led/z;

    if-ne v0, v1, :cond_d

    iput-object p1, p2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Flow has more than one element"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
