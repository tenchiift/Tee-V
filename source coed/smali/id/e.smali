###### Class id.e (id.e)
.class public final Lid/e;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lid/d;

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lid/d;Ljava/lang/Object;)V
    .registers 3

    iput-object p1, p0, Lid/e;->a:Lid/d;

    iput-object p2, p0, Lid/e;->b:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Ljava/lang/Throwable;

    iget-object p1, p0, Lid/e;->a:Lid/d;

    iget-object v0, p0, Lid/e;->b:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lid/d;->b(Ljava/lang/Object;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
