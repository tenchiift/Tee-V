###### Class cd.t (cd.t)
.class public final Lcd/t;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/e;


# instance fields
.field public final synthetic a:Lkotlin/jvm/internal/a0;


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/a0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcd/t;->a:Lkotlin/jvm/internal/a0;

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    iget-object p2, p0, Lcd/t;->a:Lkotlin/jvm/internal/a0;

    iput-object p1, p2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    new-instance p1, Ldd/a;

    invoke-direct {p1, p0}, Ldd/a;-><init>(Ljava/lang/Object;)V

    throw p1
.end method
