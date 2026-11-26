###### Class dd.o (dd.o)
.class public final Ldd/o;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lpc/q;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/q<",
            "Lcd/e<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    sget-object v0, Ldd/o$a;->a:Ldd/o$a;

    const/4 v1, 0x3

    invoke-static {v1, v0}, Lkotlin/jvm/internal/d0;->b(ILjava/lang/Object;)V

    sput-object v0, Ldd/o;->a:Lpc/q;

    return-void
.end method

###### Class dd.o.a (dd.o$a)
.class public final synthetic Ldd/o$a;
.super Lkotlin/jvm/internal/k;

# interfaces
.implements Lpc/q;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lpc/q<",
        "Lcd/e<",
        "-",
        "Ljava/lang/Object;",
        ">;",
        "Ljava/lang/Object;",
        "Lgc/d<",
        "-",
        "Lcc/r;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# static fields
.field public static final a:Ldd/o$a;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Ldd/o$a;

    const-string v4, "emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;"

    const/4 v5, 0x0

    const/4 v1, 0x3

    const-class v2, Lcd/e;

    const-string v3, "emit"

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/k;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    sput-object v0, Ldd/o$a;->a:Ldd/o$a;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    check-cast p1, Lcd/e;

    check-cast p3, Lgc/d;

    invoke-interface {p1, p2, p3}, Lcd/e;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
