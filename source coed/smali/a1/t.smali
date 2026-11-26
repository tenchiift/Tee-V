###### Class a1.t (a1.t)
.class public final La1/t;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/p;


# static fields
.field public static final a:La1/t;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, La1/t;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/m;-><init>(I)V

    sput-object v0, La1/t;->a:La1/t;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    check-cast p1, La1/r$a;

    check-cast p2, Ljava/lang/Throwable;

    instance-of v0, p1, La1/r$a$b;

    if-eqz v0, :cond_18

    check-cast p1, La1/r$a$b;

    iget-object p1, p1, La1/r$a$b;->b:Lzc/p;

    if-nez p2, :cond_15

    new-instance p2, Ljava/util/concurrent/CancellationException;

    const-string v0, "DataStore scope was cancelled before updateData could complete"

    invoke-direct {p2, v0}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    :cond_15
    invoke-virtual {p1, p2}, Lzc/p;->h(Ljava/lang/Throwable;)Z

    :cond_18
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
