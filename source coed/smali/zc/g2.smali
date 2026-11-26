###### Class zc.g2 (zc.g2)
.class public final Lzc/g2;
.super Ljava/lang/Object;


# direct methods
.method public static final a(Lzc/f2;Lpc/p;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            "T::TU;>(",
            "Lzc/f2<",
            "TU;-TT;>;",
            "Lpc/p<",
            "-",
            "Lzc/c0;",
            "-",
            "Lgc/d<",
            "-TT;>;+",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    iget-object v0, p0, Led/w;->d:Lgc/d;

    invoke-interface {v0}, Lgc/d;->getContext()Lgc/f;

    move-result-object v0

    invoke-static {v0}, Lzc/m0;->b(Lgc/f;)Lzc/l0;

    move-result-object v0

    iget-wide v1, p0, Lzc/f2;->e:J

    iget-object v3, p0, Lzc/a;->c:Lgc/f;

    invoke-interface {v0, v1, v2, p0, v3}, Lzc/l0;->F(JLzc/f2;Lgc/f;)Lzc/s0;

    move-result-object v0

    new-instance v1, Lzc/u0;

    invoke-direct {v1, v0}, Lzc/u0;-><init>(Lzc/s0;)V

    const/4 v0, 0x3

    const/4 v2, 0x0

    invoke-static {p0, v2, v1, v0}, La1/h;->n(Lzc/j1;ZLzc/o1;I)Lzc/s0;

    :try_start_1c
    instance-of v0, p1, Lic/a;

    if-nez v0, :cond_27

    invoke-static {p1, p0, p0}, Landroidx/appcompat/widget/i;->v(Lpc/p;Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_36

    :catchall_25
    move-exception p1

    goto :goto_30

    :cond_27
    const/4 v0, 0x2

    invoke-static {v0, p1}, Lkotlin/jvm/internal/d0;->b(ILjava/lang/Object;)V

    invoke-interface {p1, p0, p0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_2f
    .catchall {:try_start_1c .. :try_end_2f} :catchall_25

    goto :goto_36

    :goto_30
    new-instance v0, Lzc/s;

    invoke-direct {v0, p1, v2}, Lzc/s;-><init>(Ljava/lang/Throwable;Z)V

    move-object p1, v0

    :goto_36
    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_3b

    goto :goto_67

    :cond_3b
    invoke-virtual {p0, p1}, Lzc/p1;->Z(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lzc/j;->c:Led/z;

    if-ne v1, v2, :cond_44

    goto :goto_67

    :cond_44
    instance-of v0, v1, Lzc/s;

    if-eqz v0, :cond_62

    check-cast v1, Lzc/s;

    iget-object v0, v1, Lzc/s;->a:Ljava/lang/Throwable;

    instance-of v1, v0, Lzc/e2;

    if-eqz v1, :cond_61

    move-object v1, v0

    check-cast v1, Lzc/e2;

    iget-object v1, v1, Lzc/e2;->a:Lzc/j1;

    if-ne v1, p0, :cond_61

    instance-of p0, p1, Lzc/s;

    if-nez p0, :cond_5c

    goto :goto_66

    :cond_5c
    check-cast p1, Lzc/s;

    iget-object p0, p1, Lzc/s;->a:Ljava/lang/Throwable;

    throw p0

    :cond_61
    throw v0

    :cond_62
    invoke-static {v1}, Lzc/j;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_66
    move-object v0, p1

    :goto_67
    return-object v0
.end method

.method public static final b(JLpc/p;Lic/c;)Ljava/lang/Object;
    .registers 7

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-lez v2, :cond_10

    new-instance v0, Lzc/f2;

    invoke-direct {v0, p0, p1, p3}, Lzc/f2;-><init>(JLic/c;)V

    invoke-static {v0, p2}, Lzc/g2;->a(Lzc/f2;Lpc/p;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_10
    new-instance p0, Lzc/e2;

    const-string p1, "Timed out immediately"

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lzc/e2;-><init>(Ljava/lang/String;Lzc/j1;)V

    throw p0
.end method

.method public static final c(JLpc/p;Lgc/d;)Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(J",
            "Lpc/p<",
            "-",
            "Lzc/c0;",
            "-",
            "Lgc/d<",
            "-TT;>;+",
            "Ljava/lang/Object;",
            ">;",
            "Lgc/d<",
            "-TT;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Lzc/g2$a;

    if-eqz v0, :cond_13

    move-object v0, p3

    check-cast v0, Lzc/g2$a;

    iget v1, v0, Lzc/g2$a;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lzc/g2$a;->c:I

    goto :goto_18

    :cond_13
    new-instance v0, Lzc/g2$a;

    invoke-direct {v0, p3}, Lic/c;-><init>(Lgc/d;)V

    :goto_18
    iget-object p3, v0, Lzc/g2$a;->b:Ljava/lang/Object;

    iget v1, v0, Lzc/g2$a;->c:I

    const/4 v2, 0x1

    if-eqz v1, :cond_31

    if-ne v1, v2, :cond_29

    iget-object p0, v0, Lzc/g2$a;->a:Lkotlin/jvm/internal/a0;

    :try_start_23
    invoke-static {p3}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_26
    .catch Lzc/e2; {:try_start_23 .. :try_end_26} :catch_27

    return-object p3

    :catch_27
    move-exception p1

    goto :goto_57

    :cond_29
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_31
    invoke-static {p3}, Lcc/l;->a(Ljava/lang/Object;)V

    const-wide/16 v3, 0x0

    cmp-long p3, p0, v3

    if-gtz p3, :cond_3b

    goto :goto_5d

    :cond_3b
    new-instance p3, Lkotlin/jvm/internal/a0;

    invoke-direct {p3}, Lkotlin/jvm/internal/a0;-><init>()V

    :try_start_40
    iput-object p3, v0, Lzc/g2$a;->a:Lkotlin/jvm/internal/a0;

    iput v2, v0, Lzc/g2$a;->c:I

    new-instance v1, Lzc/f2;

    invoke-direct {v1, p0, p1, v0}, Lzc/f2;-><init>(JLic/c;)V

    iput-object v1, p3, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    invoke-static {v1, p2}, Lzc/g2;->a(Lzc/f2;Lpc/p;)Ljava/lang/Object;

    move-result-object p0
    :try_end_4f
    .catch Lzc/e2; {:try_start_40 .. :try_end_4f} :catch_55

    sget-object p1, Lhc/a;->a:Lhc/a;

    if-ne p0, p1, :cond_54

    return-object p1

    :cond_54
    return-object p0

    :catch_55
    move-exception p1

    move-object p0, p3

    :goto_57
    iget-object p2, p1, Lzc/e2;->a:Lzc/j1;

    iget-object p0, p0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-ne p2, p0, :cond_5f

    :goto_5d
    const/4 p0, 0x0

    return-object p0

    :cond_5f
    throw p1
.end method

###### Class zc.g2.a (zc.g2$a)
.class public final Lzc/g2$a;
.super Lic/c;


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
        "Lic/c;"
    }
.end annotation

.annotation runtime Lic/e;
    c = "kotlinx.coroutines.TimeoutKt"
    f = "Timeout.kt"
    l = {
        0x65
    }
    m = "withTimeoutOrNull"
.end annotation


# instance fields
.field public a:Lkotlin/jvm/internal/a0;

.field public synthetic b:Ljava/lang/Object;

.field public c:I


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lzc/g2$a;->b:Ljava/lang/Object;

    iget p1, p0, Lzc/g2$a;->c:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lzc/g2$a;->c:I

    const-wide/16 v0, 0x0

    const/4 p1, 0x0

    invoke-static {v0, v1, p1, p0}, Lzc/g2;->c(JLpc/p;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
