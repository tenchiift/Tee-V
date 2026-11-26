###### Class m3.e (m3.e)
.class public final Lm3/e;
.super Lic/c;


# instance fields
.field public a:Landroidx/lifecycle/k;

.field public b:Lkotlin/jvm/internal/a0;

.field public synthetic c:Ljava/lang/Object;

.field public d:I


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lm3/e;->c:Ljava/lang/Object;

    iget p1, p0, Lm3/e;->d:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lm3/e;->d:I

    const/4 p1, 0x0

    invoke-static {p1, p0}, Lm3/g;->a(Landroidx/lifecycle/k;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
