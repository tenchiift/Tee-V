###### Class cd.v (cd.v)
.class public final Lcd/v;
.super Lic/c;


# annotations
.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.FlowKt__ReduceKt"
    f = "Reduce.kt"
    l = {
        0xb3
    }
    m = "first"
.end annotation


# instance fields
.field public a:Lkotlin/jvm/internal/a0;

.field public b:Lcd/t;

.field public synthetic c:Ljava/lang/Object;

.field public d:I


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/v;->c:Ljava/lang/Object;

    iget p1, p0, Lcd/v;->d:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/v;->d:I

    const/4 p1, 0x0

    invoke-static {p1, p0}, Lcd/f;->k(Lcd/d;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
