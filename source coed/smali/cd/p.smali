###### Class cd.p (cd.p)
.class public final Lcd/p;
.super Lic/c;


# annotations
.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.FlowKt__LimitKt"
    f = "Limit.kt"
    l = {
        0x46
    }
    m = "emitAbort$FlowKt__LimitKt"
.end annotation


# instance fields
.field public a:Ljava/lang/Object;

.field public synthetic b:Ljava/lang/Object;

.field public c:I


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/p;->b:Ljava/lang/Object;

    iget p1, p0, Lcd/p;->c:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/p;->c:I

    const/4 p1, 0x0

    invoke-static {p1, p1, p1, p0}, La4/b;->d(Lcd/e;Ljava/lang/Object;Ljava/lang/Object;Lic/c;)V

    sget-object p1, Lhc/a;->a:Lhc/a;

    return-object p1
.end method
