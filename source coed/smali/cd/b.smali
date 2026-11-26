###### Class cd.b (cd.b)
.class public final Lcd/b;
.super Lcd/c;


# instance fields
.field public final e:Lpc/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/p<",
            "Lbd/u<",
            "-TT;>;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lpc/p;Lgc/f;ILbd/a;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/p<",
            "-",
            "Lbd/u<",
            "-TT;>;-",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;+",
            "Ljava/lang/Object;",
            ">;",
            "Lgc/f;",
            "I",
            "Lbd/a;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2, p3, p4}, Lcd/c;-><init>(Lpc/p;Lgc/f;ILbd/a;)V

    iput-object p1, p0, Lcd/b;->e:Lpc/p;

    return-void
.end method


# virtual methods
.method public final a(Lbd/u;Lgc/d;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lbd/u<",
            "-TT;>;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcd/b$a;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lcd/b$a;

    iget v1, v0, Lcd/b$a;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/b$a;->d:I

    goto :goto_1a

    :cond_13
    new-instance v0, Lcd/b$a;

    check-cast p2, Lic/c;

    invoke-direct {v0, p0, p2}, Lcd/b$a;-><init>(Lcd/b;Lic/c;)V

    :goto_1a
    iget-object p2, v0, Lcd/b$a;->b:Ljava/lang/Object;

    iget v1, v0, Lcd/b$a;->d:I

    const/4 v2, 0x1

    if-eqz v1, :cond_31

    if-ne v1, v2, :cond_29

    iget-object p1, v0, Lcd/b$a;->a:Lbd/u;

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_41

    :cond_29
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_31
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    iput-object p1, v0, Lcd/b$a;->a:Lbd/u;

    iput v2, v0, Lcd/b$a;->d:I

    invoke-super {p0, p1, v0}, Lcd/c;->a(Lbd/u;Lgc/d;)Ljava/lang/Object;

    move-result-object p2

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p2, v0, :cond_41

    return-object v0

    :cond_41
    :goto_41
    invoke-interface {p1}, Lbd/x;->n()Z

    move-result p1

    if-eqz p1, :cond_4a

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_4a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\'awaitClose { yourCallbackOrListener.cancel() }\' should be used in the end of callbackFlow block.\nOtherwise, a callback/listener may leak in case of external cancellation.\nSee callbackFlow API documentation for the details."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class cd.b.a (cd.b$a)
.class public final Lcd/b$a;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.CallbackFlowBuilder"
    f = "Builders.kt"
    l = {
        0x14a
    }
    m = "collectTo"
.end annotation


# instance fields
.field public a:Lbd/u;

.field public synthetic b:Ljava/lang/Object;

.field public final synthetic c:Lcd/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/b<",
            "TT;>;"
        }
    .end annotation
.end field

.field public d:I


# direct methods
.method public constructor <init>(Lcd/b;Lic/c;)V
    .registers 3

    iput-object p1, p0, Lcd/b$a;->c:Lcd/b;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/b$a;->b:Ljava/lang/Object;

    iget p1, p0, Lcd/b$a;->d:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/b$a;->d:I

    iget-object p1, p0, Lcd/b$a;->c:Lcd/b;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcd/b;->a(Lbd/u;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
