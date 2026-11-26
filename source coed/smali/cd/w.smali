###### Class cd.w (cd.w)
.class public final Lcd/w;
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
.field public a:Lic/i;

.field public b:Lkotlin/jvm/internal/a0;

.field public c:Lcd/u;

.field public synthetic d:Ljava/lang/Object;

.field public e:I


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/w;->d:Ljava/lang/Object;

    iget p1, p0, Lcd/w;->e:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/w;->e:I

    const/4 p1, 0x0

    invoke-static {p1, p1, p0}, Lcd/f;->l(Lcd/d;Lpc/p;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
