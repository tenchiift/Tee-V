###### Class cd.x0 (cd.x0)
.class public final Lcd/x0;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/j0;


# instance fields
.field public final a:Lcd/j0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/j0<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final b:Lic/i;


# direct methods
.method public constructor <init>(Lcd/j0;Lpc/p;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/j0<",
            "+TT;>;",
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

    iput-object p1, p0, Lcd/x0;->a:Lcd/j0;

    check-cast p2, Lic/i;

    iput-object p2, p0, Lcd/x0;->b:Lic/i;

    return-void
.end method


# virtual methods
.method public final collect(Lcd/e;Lgc/d;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/e<",
            "-TT;>;",
            "Lgc/d<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcd/x0$a;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lcd/x0$a;

    iget v1, v0, Lcd/x0$a;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/x0$a;->c:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/x0$a;

    invoke-direct {v0, p0, p2}, Lcd/x0$a;-><init>(Lcd/x0;Lgc/d;)V

    :goto_18
    iget-object p2, v0, Lcd/x0$a;->a:Ljava/lang/Object;

    iget v1, v0, Lcd/x0$a;->c:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2d

    if-eq v1, v2, :cond_29

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_29
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_44

    :cond_2d
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    new-instance p2, Lcd/w0;

    iget-object v1, p0, Lcd/x0;->b:Lic/i;

    invoke-direct {p2, p1, v1}, Lcd/w0;-><init>(Lcd/e;Lpc/p;)V

    iput v2, v0, Lcd/x0$a;->c:I

    iget-object p1, p0, Lcd/x0;->a:Lcd/j0;

    invoke-interface {p1, p2, v0}, Lcd/d;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lhc/a;->a:Lhc/a;

    if-ne p1, p2, :cond_44

    return-object p2

    :cond_44
    :goto_44
    new-instance p1, Lcc/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
.end method

###### Class cd.x0.a (cd.x0$a)
.class public final Lcd/x0$a;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.SubscribedSharedFlow"
    f = "Share.kt"
    l = {
        0x195
    }
    m = "collect"
.end annotation


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public final synthetic b:Lcd/x0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/x0<",
            "TT;>;"
        }
    .end annotation
.end field

.field public c:I


# direct methods
.method public constructor <init>(Lcd/x0;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/x0<",
            "TT;>;",
            "Lgc/d<",
            "-",
            "Lcd/x0$a;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcd/x0$a;->b:Lcd/x0;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/x0$a;->a:Ljava/lang/Object;

    iget p1, p0, Lcd/x0$a;->c:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/x0$a;->c:I

    iget-object p1, p0, Lcd/x0$a;->b:Lcd/x0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcd/x0;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    sget-object p1, Lhc/a;->a:Lhc/a;

    return-object p1
.end method
