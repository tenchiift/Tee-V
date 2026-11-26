###### Class cd.x (cd.x)
.class public final Lcd/x;
.super Lic/c;


# annotations
.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.FlowKt__ReduceKt"
    f = "Reduce.kt"
    l = {
        0x35
    }
    m = "single"
.end annotation


# instance fields
.field public a:Lkotlin/jvm/internal/a0;

.field public synthetic b:Ljava/lang/Object;

.field public c:I


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/x;->b:Ljava/lang/Object;

    iget p1, p0, Lcd/x;->c:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/x;->c:I

    const/4 p1, 0x0

    invoke-static {p1, p0}, Lcd/f;->s(Lcd/d;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
