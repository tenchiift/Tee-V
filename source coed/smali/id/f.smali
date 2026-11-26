###### Class id.f (id.f)
.class public final Lid/f;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/q;


# instance fields
.field public final synthetic a:Lid/d;


# direct methods
.method public constructor <init>(Lid/d;)V
    .registers 2

    iput-object p1, p0, Lid/f;->a:Lid/d;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    check-cast p1, Lhd/b;

    new-instance p1, Lid/e;

    iget-object p3, p0, Lid/f;->a:Lid/d;

    invoke-direct {p1, p3, p2}, Lid/e;-><init>(Lid/d;Ljava/lang/Object;)V

    return-object p1
.end method
