###### Class id.b (id.b)
.class public final Lid/b;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lid/d;


# direct methods
.method public constructor <init>(Lid/d;Lid/d$a;)V
    .registers 3

    iput-object p1, p0, Lid/b;->a:Lid/d;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Ljava/lang/Throwable;

    iget-object p1, p0, Lid/b;->a:Lid/d;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lid/d;->b(Ljava/lang/Object;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
