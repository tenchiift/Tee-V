###### Class bd.q (bd.q)
.class public final Lbd/q;
.super Lic/c;


# instance fields
.field public a:Lbd/u;

.field public b:Lkotlin/jvm/internal/m;

.field public synthetic c:Ljava/lang/Object;

.field public d:I


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lbd/q;->c:Ljava/lang/Object;

    iget p1, p0, Lbd/q;->d:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lbd/q;->d:I

    const/4 p1, 0x0

    invoke-static {p1, p1, p0}, Lbd/s;->a(Lbd/u;Lpc/a;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
