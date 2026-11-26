###### Class cd.l (cd.l)
.class public final Lcd/l;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/d;


# instance fields
.field public final synthetic a:Lcd/d;

.field public final synthetic b:Lic/i;


# direct methods
.method public constructor <init>(Lcd/d;Lpc/q;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcd/l;->a:Lcd/d;

    check-cast p2, Lic/i;

    iput-object p2, p0, Lcd/l;->b:Lic/i;

    return-void
.end method


# virtual methods
.method public final collect(Lcd/e;Lgc/d;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/e<",
            "Ljava/lang/Object;",
            ">;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcd/l$a;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lcd/l$a;

    iget v1, v0, Lcd/l$a;->b:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/l$a;->b:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/l$a;

    invoke-direct {v0, p0, p2}, Lcd/l$a;-><init>(Lcd/l;Lgc/d;)V

    :goto_18
    iget-object p2, v0, Lcd/l$a;->a:Ljava/lang/Object;

    iget v1, v0, Lcd/l$a;->b:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    sget-object v4, Lhc/a;->a:Lhc/a;

    if-eqz v1, :cond_3a

    if-eq v1, v3, :cond_32

    if-ne v1, v2, :cond_2a

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_61

    :cond_2a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_32
    iget-object p1, v0, Lcd/l$a;->e:Lcd/e;

    iget-object v1, v0, Lcd/l$a;->d:Lcd/l;

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_4d

    :cond_3a
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    iput-object p0, v0, Lcd/l$a;->d:Lcd/l;

    iput-object p1, v0, Lcd/l$a;->e:Lcd/e;

    iput v3, v0, Lcd/l$a;->b:I

    iget-object p2, p0, Lcd/l;->a:Lcd/d;

    invoke-static {p2, p1, v0}, Lcd/f;->e(Lcd/d;Lcd/e;Lic/c;)Ljava/io/Serializable;

    move-result-object p2

    if-ne p2, v4, :cond_4c

    goto :goto_60

    :cond_4c
    move-object v1, p0

    :goto_4d
    check-cast p2, Ljava/lang/Throwable;

    if-eqz p2, :cond_61

    iget-object v1, v1, Lcd/l;->b:Lic/i;

    const/4 v3, 0x0

    iput-object v3, v0, Lcd/l$a;->d:Lcd/l;

    iput-object v3, v0, Lcd/l$a;->e:Lcd/e;

    iput v2, v0, Lcd/l$a;->b:I

    invoke-interface {v1, p1, p2, v0}, Lpc/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v4, :cond_61

    :goto_60
    return-object v4

    :cond_61
    :goto_61
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class cd.l.a (cd.l$a)
.class public final Lcd/l$a;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.FlowKt__ErrorsKt$catch$$inlined$unsafeFlow$1"
    f = "Errors.kt"
    l = {
        0x70,
        0x71
    }
    m = "collect"
.end annotation


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public b:I

.field public final synthetic c:Lcd/l;

.field public d:Lcd/l;

.field public e:Lcd/e;


# direct methods
.method public constructor <init>(Lcd/l;Lgc/d;)V
    .registers 3

    iput-object p1, p0, Lcd/l$a;->c:Lcd/l;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/l$a;->a:Ljava/lang/Object;

    iget p1, p0, Lcd/l$a;->b:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/l$a;->b:I

    iget-object p1, p0, Lcd/l$a;->c:Lcd/l;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcd/l;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
