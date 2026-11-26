###### Class cd.a (cd.a)
.class public abstract Lcd/a;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/d;


# virtual methods
.method public final collect(Lcd/e;Lgc/d;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/e<",
            "-TT;>;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcd/a$a;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lcd/a$a;

    iget v1, v0, Lcd/a$a;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/a$a;->d:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/a$a;

    invoke-direct {v0, p0, p2}, Lcd/a$a;-><init>(Lcd/a;Lgc/d;)V

    :goto_18
    iget-object p2, v0, Lcd/a$a;->b:Ljava/lang/Object;

    iget v1, v0, Lcd/a$a;->d:I

    const/4 v2, 0x1

    if-eqz v1, :cond_31

    if-ne v1, v2, :cond_29

    iget-object p1, v0, Lcd/a$a;->a:Ldd/n;

    :try_start_23
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_27

    goto :goto_55

    :catchall_27
    move-exception p2

    goto :goto_61

    :cond_29
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_31
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    new-instance p2, Ldd/n;

    invoke-interface {v0}, Lgc/d;->getContext()Lgc/f;

    move-result-object v1

    invoke-direct {p2, p1, v1}, Ldd/n;-><init>(Lcd/e;Lgc/f;)V

    :try_start_3d
    iput-object p2, v0, Lcd/a$a;->a:Ldd/n;

    iput v2, v0, Lcd/a$a;->d:I

    move-object p1, p0

    check-cast p1, Lcd/i0;

    iget-object p1, p1, Lcd/i0;->a:Lic/i;

    invoke-interface {p1, p2, v0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_4a
    .catchall {:try_start_3d .. :try_end_4a} :catchall_5f

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_4f

    goto :goto_51

    :cond_4f
    :try_start_4f
    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_51
    .catchall {:try_start_4f .. :try_end_51} :catchall_5f

    :goto_51
    if-ne p1, v0, :cond_54

    return-object v0

    :cond_54
    move-object p1, p2

    :goto_55
    invoke-virtual {p1}, Lic/c;->releaseIntercepted()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :goto_5b
    move-object v4, p2

    move-object p2, p1

    move-object p1, v4

    goto :goto_61

    :catchall_5f
    move-exception p1

    goto :goto_5b

    :goto_61
    invoke-virtual {p1}, Lic/c;->releaseIntercepted()V

    throw p2
.end method

###### Class cd.a.C0055a (cd.a$a)
.class public final Lcd/a$a;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.AbstractFlow"
    f = "Flow.kt"
    l = {
        0xe2
    }
    m = "collect"
.end annotation


# instance fields
.field public a:Ldd/n;

.field public synthetic b:Ljava/lang/Object;

.field public final synthetic c:Lcd/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/a<",
            "TT;>;"
        }
    .end annotation
.end field

.field public d:I


# direct methods
.method public constructor <init>(Lcd/a;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/a<",
            "TT;>;",
            "Lgc/d<",
            "-",
            "Lcd/a$a;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcd/a$a;->c:Lcd/a;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/a$a;->b:Ljava/lang/Object;

    iget p1, p0, Lcd/a$a;->d:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/a$a;->d:I

    iget-object p1, p0, Lcd/a$a;->c:Lcd/a;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcd/a;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
