###### Class id.j (id.j)
.class public final Lid/j;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lid/i;


# direct methods
.method public constructor <init>(Lid/i;)V
    .registers 2

    iput-object p1, p0, Lid/j;->a:Lid/i;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/lang/Throwable;

    iget-object p1, p0, Lid/j;->a:Lid/i;

    invoke-virtual {p1}, Lid/i;->release()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
