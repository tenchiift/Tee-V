###### Class cd.w0 (cd.w0)
.class public final Lcd/w0;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/e;


# instance fields
.field public final a:Lcd/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/e<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final b:Lic/i;


# direct methods
.method public constructor <init>(Lcd/e;Lpc/p;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/e<",
            "-TT;>;",
            "Lpc/p<",
            "-",
            "Lcd/e<",
            "-TT;>;-",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;+",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcd/w0;->a:Lcd/e;

    check-cast p2, Lic/i;

    iput-object p2, p0, Lcd/w0;->b:Lic/i;

    return-void
.end method


# virtual methods
.method public final a(Lic/c;)Ljava/lang/Object;
    .registers 8

    instance-of v0, p1, Lcd/v0;

    if-eqz v0, :cond_13

    move-object v0, p1

    check-cast v0, Lcd/v0;

    iget v1, v0, Lcd/v0;->e:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/v0;->e:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/v0;

    invoke-direct {v0, p0, p1}, Lcd/v0;-><init>(Lcd/w0;Lic/c;)V

    :goto_18
    iget-object p1, v0, Lcd/v0;->c:Ljava/lang/Object;

    iget v1, v0, Lcd/v0;->e:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    sget-object v4, Lhc/a;->a:Lhc/a;

    if-eqz v1, :cond_3c

    if-eq v1, v3, :cond_32

    if-ne v1, v2, :cond_2a

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_73

    :cond_2a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_32
    iget-object v1, v0, Lcd/v0;->b:Ldd/n;

    iget-object v3, v0, Lcd/v0;->a:Lcd/w0;

    :try_start_36
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_3a

    goto :goto_5a

    :catchall_3a
    move-exception p1

    goto :goto_79

    :cond_3c
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    new-instance v1, Ldd/n;

    iget-object p1, p0, Lcd/w0;->a:Lcd/e;

    invoke-interface {v0}, Lgc/d;->getContext()Lgc/f;

    move-result-object v5

    invoke-direct {v1, p1, v5}, Ldd/n;-><init>(Lcd/e;Lgc/f;)V

    :try_start_4a
    iget-object p1, p0, Lcd/w0;->b:Lic/i;

    iput-object p0, v0, Lcd/v0;->a:Lcd/w0;

    iput-object v1, v0, Lcd/v0;->b:Ldd/n;

    iput v3, v0, Lcd/v0;->e:I

    invoke-interface {p1, v1, v0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_56
    .catchall {:try_start_4a .. :try_end_56} :catchall_3a

    if-ne p1, v4, :cond_59

    goto :goto_72

    :cond_59
    move-object v3, p0

    :goto_5a
    invoke-virtual {v1}, Lic/c;->releaseIntercepted()V

    iget-object p1, v3, Lcd/w0;->a:Lcd/e;

    instance-of v1, p1, Lcd/w0;

    if-eqz v1, :cond_76

    check-cast p1, Lcd/w0;

    const/4 v1, 0x0

    iput-object v1, v0, Lcd/v0;->a:Lcd/w0;

    iput-object v1, v0, Lcd/v0;->b:Ldd/n;

    iput v2, v0, Lcd/v0;->e:I

    invoke-virtual {p1, v0}, Lcd/w0;->a(Lic/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v4, :cond_73

    :goto_72
    return-object v4

    :cond_73
    :goto_73
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_76
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :goto_79
    invoke-virtual {v1}, Lic/c;->releaseIntercepted()V

    throw p1
.end method

.method public final emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;
    .registers 4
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

    iget-object v0, p0, Lcd/w0;->a:Lcd/e;

    invoke-interface {v0, p1, p2}, Lcd/e;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
