###### Class cd.a0 (cd.a0)
.class public final Lcd/a0;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/d;
.implements Lcom/google/android/gms/common/api/internal/l;
.implements Lr6/d;


# instance fields
.field public final a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lcd/a0;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(J)I
    .registers 3

    const/4 p1, -0x1

    return p1
.end method

.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6

    iget-object v0, p0, Lcd/a0;->a:Ljava/lang/Object;

    check-cast v0, Li7/c0;

    check-cast p1, Lo7/h0;

    check-cast p2, Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-virtual {p1}, Lt7/a;->v()Landroid/os/IInterface;

    move-result-object v1

    check-cast v1, Lo7/e;

    iget-object v0, v0, Li7/c0;->j:Li7/b0;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cast/a;->U0()Landroid/os/Parcel;

    move-result-object v2

    invoke-static {v2, v0}, Lcom/google/android/gms/internal/cast/c0;->c(Landroid/os/Parcel;Landroid/os/IInterface;)V

    const/16 v0, 0x12

    invoke-virtual {v1, v2, v0}, Lcom/google/android/gms/internal/cast/a;->u1(Landroid/os/Parcel;I)V

    invoke-virtual {p1}, Lt7/a;->v()Landroid/os/IInterface;

    move-result-object p1

    check-cast p1, Lo7/e;

    const/16 v0, 0x11

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/a;->U0()Landroid/os/Parcel;

    move-result-object v1

    invoke-virtual {p1, v1, v0}, Lcom/google/android/gms/internal/cast/a;->u1(Landroid/os/Parcel;I)V

    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setResult(Ljava/lang/Object;)V

    return-void
.end method

.method public b(J)Ljava/util/List;
    .registers 3

    iget-object p1, p0, Lcd/a0;->a:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public collect(Lcd/e;Lgc/d;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lcd/a0;->a:Ljava/lang/Object;

    check-cast v0, Lcd/d;

    new-instance v1, Lcd/a0$a;

    invoke-direct {v1, p1}, Lcd/a0$a;-><init>(Lcd/e;)V

    invoke-interface {v0, v1, p2}, Lcd/d;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lhc/a;->a:Lhc/a;

    if-ne p1, p2, :cond_12

    return-object p1

    :cond_12
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

.method public d(I)J
    .registers 4

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public e()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class cd.a0.a (cd.a0$a)
.class public final Lcd/a0$a;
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


# direct methods
.method public constructor <init>(Lcd/e;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcd/a0$a;->a:Lcd/e;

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

    instance-of v0, p2, Lcd/a0$a$a;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lcd/a0$a$a;

    iget v1, v0, Lcd/a0$a$a;->b:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/a0$a$a;->b:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/a0$a$a;

    invoke-direct {v0, p0, p2}, Lcd/a0$a$a;-><init>(Lcd/a0$a;Lgc/d;)V

    :goto_18
    iget-object p2, v0, Lcd/a0$a$a;->a:Ljava/lang/Object;

    iget v1, v0, Lcd/a0$a$a;->b:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2d

    if-ne v1, v2, :cond_25

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_3f

    :cond_25
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2d
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    if-eqz p1, :cond_3f

    iput v2, v0, Lcd/a0$a$a;->b:I

    iget-object p2, p0, Lcd/a0$a;->a:Lcd/e;

    invoke-interface {p2, p1, v0}, Lcd/e;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lhc/a;->a:Lhc/a;

    if-ne p1, p2, :cond_3f

    return-object p2

    :cond_3f
    :goto_3f
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class cd.a0.a.C0056a (cd.a0$a$a)
.class public final Lcd/a0$a$a;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.FlowKt__TransformKt$filterNotNull$$inlined$unsafeTransform$1$2"
    f = "Transform.kt"
    l = {
        0xdb
    }
    m = "emit"
.end annotation


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public b:I

.field public final synthetic c:Lcd/a0$a;


# direct methods
.method public constructor <init>(Lcd/a0$a;Lgc/d;)V
    .registers 3

    iput-object p1, p0, Lcd/a0$a$a;->c:Lcd/a0$a;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/a0$a$a;->a:Ljava/lang/Object;

    iget p1, p0, Lcd/a0$a$a;->b:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/a0$a$a;->b:I

    iget-object p1, p0, Lcd/a0$a$a;->c:Lcd/a0$a;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcd/a0$a;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
