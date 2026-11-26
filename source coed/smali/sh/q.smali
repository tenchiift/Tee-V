###### Class sh.q (sh.q)
.class public final Lsh/q;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lpc/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/p<",
            "Lng/h;",
            "Lng/e;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic b:Lng/h;

.field public final synthetic c:Lng/e;


# direct methods
.method public constructor <init>(Lpc/p;Lng/h;Lng/e;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/p<",
            "-",
            "Lng/h;",
            "-",
            "Lng/e;",
            "Lcc/r;",
            ">;",
            "Lng/h;",
            "Lng/e;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/q;->a:Lpc/p;

    iput-object p2, p0, Lsh/q;->b:Lng/h;

    iput-object p3, p0, Lsh/q;->c:Lng/e;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lsh/q;->b:Lng/h;

    iget-object v1, p0, Lsh/q;->c:Lng/e;

    iget-object v2, p0, Lsh/q;->a:Lpc/p;

    invoke-interface {v2, v0, v1}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
