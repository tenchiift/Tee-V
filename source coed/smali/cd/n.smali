###### Class cd.n (cd.n)
.class public final Lcd/n;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/e;


# instance fields
.field public final synthetic a:Lcd/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/e<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final synthetic b:Lkotlin/jvm/internal/a0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/a0<",
            "Ljava/lang/Throwable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcd/e;Lkotlin/jvm/internal/a0;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/e<",
            "-TT;>;",
            "Lkotlin/jvm/internal/a0<",
            "Ljava/lang/Throwable;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcd/n;->a:Lcd/e;

    iput-object p2, p0, Lcd/n;->b:Lkotlin/jvm/internal/a0;

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcd/n$a;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lcd/n$a;

    iget v1, v0, Lcd/n$a;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/n$a;->d:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/n$a;

    invoke-direct {v0, p0, p2}, Lcd/n$a;-><init>(Lcd/n;Lgc/d;)V

    :goto_18
    iget-object p2, v0, Lcd/n$a;->b:Ljava/lang/Object;

    iget v1, v0, Lcd/n$a;->d:I

    const/4 v2, 0x1

    if-eqz v1, :cond_31

    if-ne v1, v2, :cond_29

    iget-object p1, v0, Lcd/n$a;->a:Lcd/n;

    :try_start_23
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_27

    goto :goto_43

    :catchall_27
    move-exception p2

    goto :goto_48

    :cond_29
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_31
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    :try_start_34
    iget-object p2, p0, Lcd/n;->a:Lcd/e;

    iput-object p0, v0, Lcd/n$a;->a:Lcd/n;

    iput v2, v0, Lcd/n$a;->d:I

    invoke-interface {p2, p1, v0}, Lcd/e;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1
    :try_end_3e
    .catchall {:try_start_34 .. :try_end_3e} :catchall_46

    sget-object p2, Lhc/a;->a:Lhc/a;

    if-ne p1, p2, :cond_43

    return-object p2

    :cond_43
    :goto_43
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_46
    move-exception p2

    move-object p1, p0

    :goto_48
    iget-object p1, p1, Lcd/n;->b:Lkotlin/jvm/internal/a0;

    iput-object p2, p1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    throw p2
.end method

###### Class cd.n.a (cd.n$a)
.class public final Lcd/n$a;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.FlowKt__ErrorsKt$catchImpl$2"
    f = "Errors.kt"
    l = {
        0x9a
    }
    m = "emit"
.end annotation


# instance fields
.field public a:Lcd/n;

.field public synthetic b:Ljava/lang/Object;

.field public final synthetic c:Lcd/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/n<",
            "TT;>;"
        }
    .end annotation
.end field

.field public d:I


# direct methods
.method public constructor <init>(Lcd/n;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/n<",
            "-TT;>;",
            "Lgc/d<",
            "-",
            "Lcd/n$a;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcd/n$a;->c:Lcd/n;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/n$a;->b:Ljava/lang/Object;

    iget p1, p0, Lcd/n$a;->d:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/n$a;->d:I

    iget-object p1, p0, Lcd/n$a;->c:Lcd/n;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcd/n;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
