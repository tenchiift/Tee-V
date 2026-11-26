###### Class cd.i (cd.i)
.class public final Lcd/i;
.super Lic/c;


# annotations
.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.FlowKt__EmittersKt"
    f = "Emitters.kt"
    l = {
        0xd4
    }
    m = "invokeSafely$FlowKt__EmittersKt"
.end annotation


# instance fields
.field public a:Ljava/lang/Throwable;

.field public synthetic b:Ljava/lang/Object;

.field public c:I


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/i;->b:Ljava/lang/Object;

    iget p1, p0, Lcd/i;->c:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/i;->c:I

    const/4 p1, 0x0

    invoke-static {p1, p1, p1, p0}, Lah/a;->b(Lcd/y0;Lpc/q;Ljava/lang/Throwable;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
