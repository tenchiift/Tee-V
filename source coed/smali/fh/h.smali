###### Class fh.h (fh.h)
.class public final Lfh/h;
.super Lic/h;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "studio.scillarium.ottnavigator.service.LineM3UParser$Companion$safeLineSequence$1"
    f = "LineM3UParser.kt"
    l = {
        0x212
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:I

.field public synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/io/BufferedReader;


# direct methods
.method public constructor <init>(Ljava/io/BufferedReader;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/BufferedReader;",
            "Lgc/d<",
            "-",
            "Lfh/h;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lfh/h;->c:Ljava/io/BufferedReader;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lic/h;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "*>;)",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    new-instance v0, Lfh/h;

    iget-object v1, p0, Lfh/h;->c:Ljava/io/BufferedReader;

    invoke-direct {v0, v1, p2}, Lfh/h;-><init>(Ljava/io/BufferedReader;Lgc/d;)V

    iput-object p1, v0, Lfh/h;->b:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lwc/j;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Lfh/h;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Lfh/h;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Lfh/h;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lfh/h;->b:Ljava/lang/Object;

    check-cast v0, Lwc/j;

    iget v1, p0, Lfh/h;->a:I

    const/4 v2, 0x1

    if-eqz v1, :cond_b

    if-ne v1, v2, :cond_f

    :cond_b
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_17

    :cond_f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_17
    sget-object p1, Lfh/g;->a:Lcc/n;

    iget-object p1, p0, Lfh/h;->c:Ljava/io/BufferedReader;

    invoke-static {p1}, Lfh/g$a;->c(Ljava/io/BufferedReader;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_24

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_24
    iput-object v0, p0, Lfh/h;->b:Ljava/lang/Object;

    iput v2, p0, Lfh/h;->a:I

    invoke-virtual {v0, p1, p0}, Lwc/j;->a(Ljava/lang/Object;Lic/a;)V

    sget-object p1, Lhc/a;->a:Lhc/a;

    return-object p1
.end method
