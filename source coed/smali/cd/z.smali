###### Class cd.z (cd.z)
.class public final Lcd/z;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.FlowKt__ShareKt$launchSharing$1"
    f = "Share.kt"
    l = {
        0xd2,
        0xd6,
        0xd7,
        0xdd
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:I

.field public final synthetic b:Lcd/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/d<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic c:Lcd/k0;


# direct methods
.method public constructor <init>(Lcd/d;Lcd/k0;Lgc/d;)V
    .registers 4

    iput-object p1, p0, Lcd/z;->b:Lcd/d;

    iput-object p2, p0, Lcd/z;->c:Lcd/k0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lic/i;-><init>(ILgc/d;)V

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

    new-instance p1, Lcd/z;

    iget-object v0, p0, Lcd/z;->b:Lcd/d;

    iget-object v1, p0, Lcd/z;->c:Lcd/k0;

    invoke-direct {p1, v0, v1, p2}, Lcd/z;-><init>(Lcd/d;Lcd/k0;Lgc/d;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Lcd/z;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Lcd/z;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Lcd/z;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lcd/z;->a:I

    const/4 v1, 0x1

    iget-object v2, p0, Lcd/z;->b:Lcd/d;

    iget-object v3, p0, Lcd/z;->c:Lcd/k0;

    sget-object v4, Lhc/a;->a:Lhc/a;

    if-eqz v0, :cond_2e

    if-eq v0, v1, :cond_16

    const/4 v1, 0x3

    const/4 v5, 0x2

    if-eq v0, v5, :cond_22

    if-eq v0, v1, :cond_16

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1a

    :cond_16
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_3a

    :cond_1a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_22
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iput v1, p0, Lcd/z;->a:I

    invoke-interface {v2, v3, p0}, Lcd/d;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v4, :cond_3a

    goto :goto_39

    :cond_2e
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iput v1, p0, Lcd/z;->a:I

    invoke-interface {v2, v3, p0}, Lcd/d;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v4, :cond_3a

    :goto_39
    return-object v4

    :cond_3a
    :goto_3a
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
