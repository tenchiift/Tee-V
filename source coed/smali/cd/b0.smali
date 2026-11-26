###### Class cd.b0 (cd.b0)
.class public final Lcd/b0;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/d;


# instance fields
.field public final synthetic a:Ljava/lang/Object;

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcd/d;Lpc/p;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcd/b0;->a:Ljava/lang/Object;

    iput-object p2, p0, Lcd/b0;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/common/api/internal/a1;Landroid/app/AlertDialog;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcd/b0;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcd/b0;->a:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public collect(Lcd/e;Lgc/d;)Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Lcd/b0;->a:Ljava/lang/Object;

    check-cast v0, Lcd/d;

    new-instance v1, Lcd/b0$a;

    iget-object v2, p0, Lcd/b0;->b:Ljava/lang/Object;

    invoke-direct {v1, p1, v2}, Lcd/b0$a;-><init>(Lcd/e;Lpc/p;)V

    invoke-interface {v0, v1, p2}, Lcd/d;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lhc/a;->a:Lhc/a;

    if-ne p1, p2, :cond_14

    return-object p1

    :cond_14
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class cd.b0.a (cd.b0$a)
.class public final Lcd/b0$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcd/e;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lcd/e;

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcd/e;Lpc/p;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcd/b0$a;->a:Lcd/e;

    iput-object p2, p0, Lcd/b0$a;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;
    .registers 8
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

    instance-of v0, p2, Lcd/b0$a$a;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lcd/b0$a$a;

    iget v1, v0, Lcd/b0$a$a;->b:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/b0$a$a;->b:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/b0$a$a;

    invoke-direct {v0, p0, p2}, Lcd/b0$a$a;-><init>(Lcd/b0$a;Lgc/d;)V

    :goto_18
    iget-object p2, v0, Lcd/b0$a$a;->a:Ljava/lang/Object;

    iget v1, v0, Lcd/b0$a$a;->b:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    sget-object v4, Lhc/a;->a:Lhc/a;

    if-eqz v1, :cond_3a

    if-eq v1, v3, :cond_32

    if-ne v1, v2, :cond_2a

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_5e

    :cond_2a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_32
    iget-object p1, v0, Lcd/b0$a$a;->e:Lcd/e;

    iget-object v1, v0, Lcd/b0$a$a;->d:Ljava/lang/Object;

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_50

    :cond_3a
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    iput-object p1, v0, Lcd/b0$a$a;->d:Ljava/lang/Object;

    iget-object p2, p0, Lcd/b0$a;->a:Lcd/e;

    iput-object p2, v0, Lcd/b0$a$a;->e:Lcd/e;

    iput v3, v0, Lcd/b0$a$a;->b:I

    iget-object v1, p0, Lcd/b0$a;->b:Ljava/lang/Object;

    invoke-interface {v1, p1, v0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v4, :cond_4e

    goto :goto_5d

    :cond_4e
    move-object v1, p1

    move-object p1, p2

    :goto_50
    const/4 p2, 0x0

    iput-object p2, v0, Lcd/b0$a$a;->d:Ljava/lang/Object;

    iput-object p2, v0, Lcd/b0$a$a;->e:Lcd/e;

    iput v2, v0, Lcd/b0$a$a;->b:I

    invoke-interface {p1, v1, v0}, Lcd/e;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v4, :cond_5e

    :goto_5d
    return-object v4

    :cond_5e
    :goto_5e
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class cd.b0.a.C0057a (cd.b0$a$a)
.class public final Lcd/b0$a$a;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.FlowKt__TransformKt$onEach$$inlined$unsafeTransform$1$2"
    f = "Transform.kt"
    l = {
        0xdb,
        0xdc
    }
    m = "emit"
.end annotation


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public b:I

.field public final synthetic c:Lcd/b0$a;

.field public d:Ljava/lang/Object;

.field public e:Lcd/e;


# direct methods
.method public constructor <init>(Lcd/b0$a;Lgc/d;)V
    .registers 3

    iput-object p1, p0, Lcd/b0$a$a;->c:Lcd/b0$a;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/b0$a$a;->a:Ljava/lang/Object;

    iget p1, p0, Lcd/b0$a$a;->b:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/b0$a$a;->b:I

    iget-object p1, p0, Lcd/b0$a$a;->c:Lcd/b0$a;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcd/b0$a;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
