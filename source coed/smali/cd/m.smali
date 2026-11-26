###### Class cd.m (cd.m)
.class public final Lcd/m;
.super Lic/c;


# annotations
.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.FlowKt__ErrorsKt"
    f = "Errors.kt"
    l = {
        0x98
    }
    m = "catchImpl"
.end annotation


# instance fields
.field public a:Lkotlin/jvm/internal/a0;

.field public synthetic b:Ljava/lang/Object;

.field public c:I


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/m;->b:Ljava/lang/Object;

    iget p1, p0, Lcd/m;->c:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/m;->c:I

    const/4 p1, 0x0

    invoke-static {p1, p1, p0}, Lcd/f;->e(Lcd/d;Lcd/e;Lic/c;)Ljava/io/Serializable;

    move-result-object p1

    return-object p1
.end method
