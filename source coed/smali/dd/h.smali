###### Class dd.h (dd.h)
.class public final Ldd/h;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.internal.CombineKt$combineInternal$2"
    f = "Combine.kt"
    l = {
        0x33,
        0x49,
        0x4c
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:Lbd/g;

.field public b:[B

.field public c:I

.field public d:I

.field public e:I

.field public synthetic f:Ljava/lang/Object;

.field public final synthetic g:[Lcd/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lcd/d<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic h:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic i:Lcd/d0;

.field public final synthetic j:Lcd/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/e<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>([Lcd/d;Lpc/a;Lcd/d0;Lcd/e;Lgc/d;)V
    .registers 6

    iput-object p1, p0, Ldd/h;->g:[Lcd/d;

    iput-object p2, p0, Ldd/h;->h:Lpc/a;

    iput-object p3, p0, Ldd/h;->i:Lcd/d0;

    iput-object p4, p0, Ldd/h;->j:Lcd/e;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "*>;)",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    new-instance v0, Ldd/h;

    iget-object v3, p0, Ldd/h;->i:Lcd/d0;

    iget-object v4, p0, Ldd/h;->j:Lcd/e;

    iget-object v1, p0, Ldd/h;->g:[Lcd/d;

    iget-object v2, p0, Ldd/h;->h:Lpc/a;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Ldd/h;-><init>([Lcd/d;Lpc/a;Lcd/d0;Lcd/e;Lgc/d;)V

    iput-object p1, v0, Ldd/h;->f:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Ldd/h;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Ldd/h;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Ldd/h;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 20

    move-object/from16 v0, p0

    iget v1, v0, Ldd/h;->e:I

    const/4 v2, 0x0

    sget-object v3, Ldd/m;->b:Led/z;

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    sget-object v8, Lhc/a;->a:Lhc/a;

    if-eqz v1, :cond_65

    if-eq v1, v7, :cond_4a

    if-eq v1, v5, :cond_34

    if-ne v1, v4, :cond_2c

    iget v1, v0, Ldd/h;->d:I

    iget v9, v0, Ldd/h;->c:I

    iget-object v10, v0, Ldd/h;->b:[B

    iget-object v11, v0, Ldd/h;->a:Lbd/g;

    iget-object v12, v0, Ldd/h;->f:Ljava/lang/Object;

    check-cast v12, [Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lcc/l;->a(Ljava/lang/Object;)V

    move-object v13, v10

    move v10, v1

    move-object v1, v13

    move v15, v9

    move-object v9, v12

    :cond_29
    move-object v13, v11

    goto/16 :goto_121

    :cond_2c
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_34
    iget v1, v0, Ldd/h;->d:I

    iget v9, v0, Ldd/h;->c:I

    iget-object v10, v0, Ldd/h;->b:[B

    iget-object v11, v0, Ldd/h;->a:Lbd/g;

    iget-object v12, v0, Ldd/h;->f:Ljava/lang/Object;

    check-cast v12, [Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lcc/l;->a(Ljava/lang/Object;)V

    move-object v13, v10

    move v10, v1

    move-object v1, v13

    move v15, v9

    move-object v9, v12

    goto/16 :goto_124

    :cond_4a
    iget v1, v0, Ldd/h;->d:I

    iget v9, v0, Ldd/h;->c:I

    iget-object v10, v0, Ldd/h;->b:[B

    iget-object v11, v0, Ldd/h;->a:Lbd/g;

    iget-object v12, v0, Ldd/h;->f:Ljava/lang/Object;

    check-cast v12, [Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lcc/l;->a(Ljava/lang/Object;)V

    move-object/from16 v13, p1

    check-cast v13, Lbd/k;

    iget-object v13, v13, Lbd/k;->a:Ljava/lang/Object;

    move-object v15, v10

    move v10, v1

    move-object v1, v15

    move v15, v9

    move-object v9, v12

    goto :goto_b7

    :cond_65
    invoke-static/range {p1 .. p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object v1, v0, Ldd/h;->f:Ljava/lang/Object;

    check-cast v1, Lzc/c0;

    iget-object v10, v0, Ldd/h;->g:[Lcd/d;

    array-length v15, v10

    if-nez v15, :cond_74

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :cond_74
    new-array v9, v15, [Ljava/lang/Object;

    invoke-static {v9, v2, v15, v3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    const/4 v11, 0x6

    invoke-static {v15, v11, v6}, Lbd/j;->a(IILbd/a;)Lbd/b;

    move-result-object v13

    new-instance v12, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v12, v15}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    const/4 v11, 0x0

    :goto_84
    if-ge v11, v15, :cond_97

    move-object v14, v9

    new-instance v9, Ldd/h$a;

    move-object/from16 v16, v14

    const/4 v14, 0x0

    invoke-direct/range {v9 .. v14}, Ldd/h$a;-><init>([Lcd/d;ILjava/util/concurrent/atomic/AtomicInteger;Lbd/b;Lgc/d;)V

    invoke-static {v1, v6, v9, v4}, Lzc/f;->b(Lzc/c0;Lgc/f;Lpc/p;I)Lzc/z1;

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v9, v16

    goto :goto_84

    :cond_97
    move-object/from16 v16, v9

    new-array v1, v15, [B

    const/4 v10, 0x0

    :goto_9c
    add-int/2addr v10, v7

    int-to-byte v10, v10

    iput-object v9, v0, Ldd/h;->f:Ljava/lang/Object;

    iput-object v13, v0, Ldd/h;->a:Lbd/g;

    iput-object v1, v0, Ldd/h;->b:[B

    iput v15, v0, Ldd/h;->c:I

    iput v10, v0, Ldd/h;->d:I

    iput v7, v0, Ldd/h;->e:I

    invoke-interface {v13, v0}, Lbd/w;->j(Ldd/h;)Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v8, :cond_b2

    goto/16 :goto_120

    :cond_b2
    move-object/from16 v17, v13

    move-object v13, v11

    move-object/from16 v11, v17

    :goto_b7
    instance-of v12, v13, Lbd/k$b;

    if-nez v12, :cond_bc

    goto :goto_bd

    :cond_bc
    move-object v13, v6

    :goto_bd
    check-cast v13, Ldc/x;

    if-nez v13, :cond_c4

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :cond_c4
    iget v12, v13, Ldc/x;->a:I

    aget-object v14, v9, v12

    iget-object v13, v13, Ldc/x;->b:Ljava/lang/Object;

    aput-object v13, v9, v12

    if-ne v14, v3, :cond_d0

    add-int/lit8 v15, v15, -0x1

    :cond_d0
    aget-byte v13, v1, v12

    if-eq v13, v10, :cond_e6

    int-to-byte v13, v10

    aput-byte v13, v1, v12

    invoke-interface {v11}, Lbd/w;->f()Ljava/lang/Object;

    move-result-object v12

    instance-of v13, v12, Lbd/k$b;

    if-nez v13, :cond_e0

    goto :goto_e1

    :cond_e0
    move-object v12, v6

    :goto_e1
    move-object v13, v12

    check-cast v13, Ldc/x;

    if-nez v13, :cond_c4

    :cond_e6
    if-nez v15, :cond_124

    iget-object v12, v0, Ldd/h;->h:Lpc/a;

    invoke-interface {v12}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [Ljava/lang/Object;

    iget-object v13, v0, Ldd/h;->j:Lcd/e;

    iget-object v14, v0, Ldd/h;->i:Lcd/d0;

    if-nez v12, :cond_109

    iput-object v9, v0, Ldd/h;->f:Ljava/lang/Object;

    iput-object v11, v0, Ldd/h;->a:Lbd/g;

    iput-object v1, v0, Ldd/h;->b:[B

    iput v15, v0, Ldd/h;->c:I

    iput v10, v0, Ldd/h;->d:I

    iput v5, v0, Ldd/h;->e:I

    invoke-virtual {v14, v13, v9, v0}, Lcd/d0;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v8, :cond_124

    goto :goto_120

    :cond_109
    const/16 v5, 0xe

    invoke-static {v2, v2, v5, v9, v12}, La8/d;->d(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    iput-object v9, v0, Ldd/h;->f:Ljava/lang/Object;

    iput-object v11, v0, Ldd/h;->a:Lbd/g;

    iput-object v1, v0, Ldd/h;->b:[B

    iput v15, v0, Ldd/h;->c:I

    iput v10, v0, Ldd/h;->d:I

    iput v4, v0, Ldd/h;->e:I

    invoke-virtual {v14, v13, v12, v0}, Lcd/d0;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v8, :cond_29

    :goto_120
    return-object v8

    :goto_121
    const/4 v5, 0x2

    goto/16 :goto_9c

    :cond_124
    :goto_124
    move-object v13, v11

    goto/16 :goto_9c
.end method

###### Class dd.h.a (dd.h$a)
.class public final Ldd/h$a;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lic/i;",
        "Lpc/p<",
        "Lzc/c0;",
        "Lgc/d<",
        "-",
        "Lcc/r;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.internal.CombineKt$combineInternal$2$1"
    f = "Combine.kt"
    l = {
        0x1c
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:I

.field public final synthetic b:[Lcd/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lcd/d<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic c:I

.field public final synthetic d:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final synthetic e:Lbd/b;


# direct methods
.method public constructor <init>([Lcd/d;ILjava/util/concurrent/atomic/AtomicInteger;Lbd/b;Lgc/d;)V
    .registers 6

    iput-object p1, p0, Ldd/h$a;->b:[Lcd/d;

    iput p2, p0, Ldd/h$a;->c:I

    iput-object p3, p0, Ldd/h$a;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p4, p0, Ldd/h$a;->e:Lbd/b;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "*>;)",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    new-instance v0, Ldd/h$a;

    iget-object v3, p0, Ldd/h$a;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v4, p0, Ldd/h$a;->e:Lbd/b;

    iget-object v1, p0, Ldd/h$a;->b:[Lcd/d;

    iget v2, p0, Ldd/h$a;->c:I

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Ldd/h$a;-><init>([Lcd/d;ILjava/util/concurrent/atomic/AtomicInteger;Lbd/b;Lgc/d;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Ldd/h$a;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Ldd/h$a;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Ldd/h$a;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget v0, p0, Ldd/h$a;->a:I

    const/4 v1, 0x0

    iget-object v2, p0, Ldd/h$a;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v3, p0, Ldd/h$a;->e:Lbd/b;

    const/4 v4, 0x1

    if-eqz v0, :cond_1a

    if-ne v0, v4, :cond_12

    :try_start_c
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_f
    .catchall {:try_start_c .. :try_end_f} :catchall_10

    goto :goto_33

    :catchall_10
    move-exception p1

    goto :goto_3f

    :cond_12
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1a
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    :try_start_1d
    iget-object p1, p0, Ldd/h$a;->b:[Lcd/d;

    iget v0, p0, Ldd/h$a;->c:I

    aget-object p1, p1, v0

    new-instance v5, Ldd/h$a$a;

    invoke-direct {v5, v3, v0}, Ldd/h$a$a;-><init>(Lbd/b;I)V

    iput v4, p0, Ldd/h$a;->a:I

    invoke-interface {p1, v5, p0}, Lcd/d;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p1
    :try_end_2e
    .catchall {:try_start_1d .. :try_end_2e} :catchall_10

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_33

    return-object v0

    :cond_33
    :goto_33
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result p1

    if-nez p1, :cond_3c

    invoke-virtual {v3, v1}, Lbd/b;->g(Ljava/lang/Throwable;)Z

    :cond_3c
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :goto_3f
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    if-nez v0, :cond_48

    invoke-virtual {v3, v1}, Lbd/b;->g(Ljava/lang/Throwable;)Z

    :cond_48
    throw p1
.end method

###### Class dd.h.a.C0214a (dd.h$a$a)
.class public final Ldd/h$a$a;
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
.field public final synthetic a:Lbd/b;

.field public final synthetic b:I


# direct methods
.method public constructor <init>(Lbd/b;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldd/h$a$a;->a:Lbd/b;

    iput p2, p0, Ldd/h$a$a;->b:I

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;
    .registers 13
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

    instance-of v0, p2, Ldd/h$a$a$a;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Ldd/h$a$a$a;

    iget v1, v0, Ldd/h$a$a$a;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Ldd/h$a$a$a;->c:I

    goto :goto_18

    :cond_13
    new-instance v0, Ldd/h$a$a$a;

    invoke-direct {v0, p0, p2}, Ldd/h$a$a$a;-><init>(Ldd/h$a$a;Lgc/d;)V

    :goto_18
    iget-object p2, v0, Ldd/h$a$a$a;->a:Ljava/lang/Object;

    iget v1, v0, Ldd/h$a$a$a;->c:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    sget-object v4, Lhc/a;->a:Lhc/a;

    if-eqz v1, :cond_37

    if-eq v1, v3, :cond_33

    if-ne v1, v2, :cond_2b

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto/16 :goto_e0

    :cond_2b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_33
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_4d

    :cond_37
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    new-instance p2, Ldc/x;

    iget v1, p0, Ldd/h$a$a;->b:I

    invoke-direct {p2, v1, p1}, Ldc/x;-><init>(ILjava/lang/Object;)V

    iput v3, v0, Ldd/h$a$a$a;->c:I

    iget-object p1, p0, Ldd/h$a$a;->a:Lbd/b;

    invoke-interface {p1, v0, p2}, Lbd/x;->b(Lgc/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v4, :cond_4d

    goto/16 :goto_df

    :cond_4d
    :goto_4d
    iput v2, v0, Ldd/h$a$a$a;->c:I

    invoke-interface {v0}, Lgc/d;->getContext()Lgc/f;

    move-result-object p1

    invoke-static {p1}, La1/h;->i(Lgc/f;)V

    invoke-static {v0}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object p2

    instance-of v0, p2, Led/h;

    const/4 v1, 0x0

    if-eqz v0, :cond_62

    check-cast p2, Led/h;

    goto :goto_63

    :cond_62
    move-object p2, v1

    :goto_63
    if-nez p2, :cond_69

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto/16 :goto_d8

    :cond_69
    iget-object v0, p2, Led/h;->d:Lzc/y;

    invoke-virtual {v0}, Lzc/y;->R()Z

    move-result v2

    if-eqz v2, :cond_7b

    sget-object v1, Lcc/r;->a:Lcc/r;

    iput-object v1, p2, Led/h;->f:Ljava/lang/Object;

    iput v3, p2, Lzc/p0;->c:I

    invoke-virtual {v0, p1, p2}, Lzc/y;->Q(Lgc/f;Ljava/lang/Runnable;)V

    goto :goto_b9

    :cond_7b
    new-instance v2, Lzc/l2;

    invoke-direct {v2}, Lzc/l2;-><init>()V

    invoke-interface {p1, v2}, Lgc/f;->plus(Lgc/f;)Lgc/f;

    move-result-object p1

    sget-object v5, Lcc/r;->a:Lcc/r;

    iput-object v5, p2, Led/h;->f:Ljava/lang/Object;

    iput v3, p2, Lzc/p0;->c:I

    invoke-virtual {v0, p1, p2}, Lzc/y;->Q(Lgc/f;Ljava/lang/Runnable;)V

    iget-boolean p1, v2, Lzc/l2;->a:Z

    if-eqz p1, :cond_b9

    invoke-static {}, Lzc/c2;->a()Lzc/w0;

    move-result-object p1

    iget-object v0, p1, Lzc/w0;->c:Ldc/i;

    if-eqz v0, :cond_9e

    invoke-virtual {v0}, Ldc/i;->isEmpty()Z

    move-result v0

    goto :goto_9f

    :cond_9e
    const/4 v0, 0x1

    :goto_9f
    if-eqz v0, :cond_a2

    goto :goto_d0

    :cond_a2
    iget-wide v6, p1, Lzc/w0;->a:J

    const-wide v8, 0x100000000L

    cmp-long v0, v6, v8

    if-ltz v0, :cond_af

    const/4 v0, 0x1

    goto :goto_b0

    :cond_af
    const/4 v0, 0x0

    :goto_b0
    if-eqz v0, :cond_bb

    iput-object v5, p2, Led/h;->f:Ljava/lang/Object;

    iput v3, p2, Lzc/p0;->c:I

    invoke-virtual {p1, p2}, Lzc/w0;->U(Lzc/p0;)V

    :cond_b9
    :goto_b9
    move-object p1, v4

    goto :goto_d8

    :cond_bb
    invoke-virtual {p1, v3}, Lzc/w0;->V(Z)V

    :try_start_be
    invoke-virtual {p2}, Lzc/p0;->run()V

    :cond_c1
    invoke-virtual {p1}, Lzc/w0;->X()Z

    move-result v0
    :try_end_c5
    .catchall {:try_start_be .. :try_end_c5} :catchall_cb

    if-nez v0, :cond_c1

    :goto_c7
    invoke-virtual {p1, v3}, Lzc/w0;->T(Z)V

    goto :goto_d0

    :catchall_cb
    move-exception v0

    :try_start_cc
    invoke-virtual {p2, v0, v1}, Lzc/p0;->f(Ljava/lang/Throwable;Ljava/lang/Throwable;)V
    :try_end_cf
    .catchall {:try_start_cc .. :try_end_cf} :catchall_d3

    goto :goto_c7

    :goto_d0
    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_d8

    :catchall_d3
    move-exception p2

    invoke-virtual {p1, v3}, Lzc/w0;->T(Z)V

    throw p2

    :goto_d8
    if-ne p1, v4, :cond_db

    goto :goto_dd

    :cond_db
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_dd
    if-ne p1, v4, :cond_e0

    :goto_df
    return-object v4

    :cond_e0
    :goto_e0
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class dd.h.a.C0214a.C0215a (dd.h$a$a$a)
.class public final Ldd/h$a$a$a;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.internal.CombineKt$combineInternal$2$1$1"
    f = "Combine.kt"
    l = {
        0x1d,
        0x1e
    }
    m = "emit"
.end annotation


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public final synthetic b:Ldd/h$a$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldd/h$a$a<",
            "TT;>;"
        }
    .end annotation
.end field

.field public c:I


# direct methods
.method public constructor <init>(Ldd/h$a$a;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldd/h$a$a<",
            "-TT;>;",
            "Lgc/d<",
            "-",
            "Ldd/h$a$a$a;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Ldd/h$a$a$a;->b:Ldd/h$a$a;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Ldd/h$a$a$a;->a:Ljava/lang/Object;

    iget p1, p0, Ldd/h$a$a$a;->c:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ldd/h$a$a$a;->c:I

    iget-object p1, p0, Ldd/h$a$a$a;->b:Ldd/h$a$a;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Ldd/h$a$a;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
