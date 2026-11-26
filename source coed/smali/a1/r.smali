###### Class a1.r (a1.r)
.class public final La1/r;
.super Ljava/lang/Object;

# interfaces
.implements La1/i;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "La1/i<",
        "TT;>;"
    }
.end annotation


# static fields
.field public static final j:Ljava/util/LinkedHashSet;

.field public static final k:Ljava/lang/Object;


# instance fields
.field public final a:Lkotlin/jvm/internal/m;

.field public final b:La1/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "La1/n<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final c:La1/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "La1/b<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final d:Lcd/i0;

.field public final e:Ljava/lang/String;

.field public final f:Lcc/n;

.field public final g:Lcd/s0;

.field public h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lpc/p<",
            "-",
            "La1/l<",
            "TT;>;-",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;+",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field public final i:La1/q;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "La1/q<",
            "La1/r$a<",
            "TT;>;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    sput-object v0, La1/r;->j:Ljava/util/LinkedHashSet;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, La1/r;->k:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lpc/a;La1/n;Ljava/util/List;La1/b;Led/e;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    check-cast p1, Lkotlin/jvm/internal/m;

    iput-object p1, p0, La1/r;->a:Lkotlin/jvm/internal/m;

    iput-object p2, p0, La1/r;->b:La1/n;

    iput-object p4, p0, La1/r;->c:La1/b;

    new-instance p1, La1/v;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, La1/v;-><init>(La1/r;Lgc/d;)V

    new-instance p4, Lcd/i0;

    invoke-direct {p4, p1}, Lcd/i0;-><init>(Lpc/p;)V

    iput-object p4, p0, La1/r;->d:Lcd/i0;

    const-string p1, ".tmp"

    iput-object p1, p0, La1/r;->e:Ljava/lang/String;

    new-instance p1, La1/x;

    invoke-direct {p1, p0}, La1/x;-><init>(La1/r;)V

    new-instance p4, Lcc/n;

    invoke-direct {p4, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p4, p0, La1/r;->f:Lcc/n;

    sget-object p1, La1/k0;->a:La1/k0;

    invoke-static {p1}, Lcd/t0;->a(Ljava/lang/Object;)Lcd/s0;

    move-result-object p1

    iput-object p1, p0, La1/r;->g:Lcd/s0;

    check-cast p3, Ljava/lang/Iterable;

    invoke-static {p3}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, La1/r;->h:Ljava/util/List;

    new-instance p1, La1/q;

    new-instance p3, La1/s;

    const/4 p4, 0x0

    invoke-direct {p3, p0, p4}, La1/s;-><init>(Ljava/lang/Object;I)V

    new-instance p4, La1/u;

    invoke-direct {p4, p0, p2}, La1/u;-><init>(La1/r;Lgc/d;)V

    sget-object p2, La1/t;->a:La1/t;

    invoke-direct {p1, p5, p3, p2, p4}, La1/q;-><init>(Led/e;La1/s;Lpc/p;La1/u;)V

    iput-object p1, p0, La1/r;->i:La1/q;

    return-void
.end method

.method public static final b(La1/r;La1/r$a$b;Lic/c;)Ljava/lang/Object;
    .registers 11

    instance-of v0, p2, La1/y;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, La1/y;

    iget v1, v0, La1/y;->f:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, La1/y;->f:I

    goto :goto_18

    :cond_13
    new-instance v0, La1/y;

    invoke-direct {v0, p0, p2}, La1/y;-><init>(La1/r;Lic/c;)V

    :goto_18
    iget-object p2, v0, La1/y;->d:Ljava/lang/Object;

    iget v1, v0, La1/y;->f:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    sget-object v5, Lhc/a;->a:Lhc/a;

    if-eqz v1, :cond_4c

    if-eq v1, v4, :cond_29

    if-eq v1, v3, :cond_3d

    if-ne v1, v2, :cond_35

    :cond_29
    iget-object p0, v0, La1/y;->a:Ljava/lang/Object;

    check-cast p0, Lzc/o;

    :try_start_2d
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_32

    goto/16 :goto_bc

    :catchall_32
    move-exception p1

    goto/16 :goto_b7

    :cond_35
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3d
    iget-object p0, v0, La1/y;->c:Lzc/p;

    iget-object p1, v0, La1/y;->b:La1/r;

    iget-object v1, v0, La1/y;->a:Ljava/lang/Object;

    check-cast v1, La1/r$a$b;

    :try_start_45
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_48
    .catchall {:try_start_45 .. :try_end_48} :catchall_32

    move-object p2, p0

    move-object p0, p1

    move-object p1, v1

    goto :goto_8f

    :cond_4c
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p2, p1, La1/r$a$b;->b:Lzc/p;

    :try_start_51
    iget-object v1, p0, La1/r;->g:Lcd/s0;

    invoke-virtual {v1}, Lcd/s0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La1/j0;

    instance-of v6, v1, La1/c;

    if-eqz v6, :cond_73

    iget-object v1, p1, La1/r$a$b;->a:Lic/i;

    iget-object p1, p1, La1/r$a$b;->d:Lgc/f;

    iput-object p2, v0, La1/y;->a:Ljava/lang/Object;

    iput v4, v0, La1/y;->f:I

    invoke-virtual {p0, v1, p1, v0}, La1/r;->i(Lpc/p;Lgc/f;Lic/c;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v5, :cond_6c

    goto :goto_a2

    :cond_6c
    move-object v7, p2

    move-object p2, p0

    move-object p0, v7

    goto :goto_bc

    :catchall_70
    move-exception p1

    move-object p0, p2

    goto :goto_b7

    :cond_73
    instance-of v6, v1, La1/m;

    if-eqz v6, :cond_78

    goto :goto_7a

    :cond_78
    instance-of v4, v1, La1/k0;

    :goto_7a
    if-eqz v4, :cond_a8

    iget-object v4, p1, La1/r$a$b;->c:La1/j0;

    if-ne v1, v4, :cond_a3

    iput-object p1, v0, La1/y;->a:Ljava/lang/Object;

    iput-object p0, v0, La1/y;->b:La1/r;

    iput-object p2, v0, La1/y;->c:Lzc/p;

    iput v3, v0, La1/y;->f:I

    invoke-virtual {p0, v0}, La1/r;->e(Lic/c;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v5, :cond_8f

    goto :goto_a2

    :cond_8f
    :goto_8f
    iget-object v1, p1, La1/r$a$b;->a:Lic/i;

    iget-object p1, p1, La1/r$a$b;->d:Lgc/f;

    iput-object p2, v0, La1/y;->a:Ljava/lang/Object;

    const/4 v3, 0x0

    iput-object v3, v0, La1/y;->b:La1/r;

    iput-object v3, v0, La1/y;->c:Lzc/p;

    iput v2, v0, La1/y;->f:I

    invoke-virtual {p0, v1, p1, v0}, La1/r;->i(Lpc/p;Lgc/f;Lic/c;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v5, :cond_6c

    :goto_a2
    return-object v5

    :cond_a3
    check-cast v1, La1/m;

    iget-object p0, v1, La1/m;->a:Ljava/lang/Throwable;

    throw p0

    :cond_a8
    instance-of p0, v1, La1/k;

    if-eqz p0, :cond_b1

    check-cast v1, La1/k;

    iget-object p0, v1, La1/k;->a:Ljava/lang/Throwable;

    throw p0

    :cond_b1
    new-instance p0, Lcc/h;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0
    :try_end_b7
    .catchall {:try_start_51 .. :try_end_b7} :catchall_70

    :goto_b7
    new-instance p2, Lcc/k$a;

    invoke-direct {p2, p1}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    :goto_bc
    invoke-static {p2}, Lcc/k;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-nez p1, :cond_c6

    invoke-interface {p0, p2}, Lzc/o;->i(Ljava/lang/Object;)Z

    goto :goto_c9

    :cond_c6
    invoke-interface {p0, p1}, Lzc/o;->h(Ljava/lang/Throwable;)Z

    :goto_c9
    sget-object p0, Lcc/r;->a:Lcc/r;

    return-object p0
.end method


# virtual methods
.method public final a(Lpc/p;Lgc/d;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/p<",
            "-TT;-",
            "Lgc/d<",
            "-TT;>;+",
            "Ljava/lang/Object;",
            ">;",
            "Lgc/d<",
            "-TT;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-static {}, Lcom/google/android/gms/common/api/internal/n;->a()Lzc/p;

    move-result-object v0

    iget-object v1, p0, La1/r;->g:Lcd/s0;

    invoke-virtual {v1}, Lcd/s0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La1/j0;

    new-instance v2, La1/r$a$b;

    invoke-interface {p2}, Lgc/d;->getContext()Lgc/f;

    move-result-object v3

    invoke-direct {v2, p1, v0, v1, v3}, La1/r$a$b;-><init>(Lpc/p;Lzc/p;La1/j0;Lgc/f;)V

    iget-object p1, p0, La1/r;->i:La1/q;

    invoke-virtual {p1, v2}, La1/q;->a(La1/r$a;)V

    invoke-virtual {v0, p2}, Lzc/p1;->B(Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final c()Ljava/io/File;
    .registers 2

    iget-object v0, p0, La1/r;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    return-object v0
.end method

.method public final d(Lic/c;)Ljava/lang/Object;
    .registers 14

    instance-of v0, p1, La1/z;

    if-eqz v0, :cond_13

    move-object v0, p1

    check-cast v0, La1/z;

    iget v1, v0, La1/z;->i:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, La1/z;->i:I

    goto :goto_18

    :cond_13
    new-instance v0, La1/z;

    invoke-direct {v0, p0, p1}, La1/z;-><init>(La1/r;Lic/c;)V

    :goto_18
    iget-object p1, v0, La1/z;->g:Ljava/lang/Object;

    iget v1, v0, La1/z;->i:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    sget-object v6, Lhc/a;->a:Lhc/a;

    if-eqz v1, :cond_6e

    if-eq v1, v4, :cond_5c

    if-eq v1, v3, :cond_45

    if-ne v1, v2, :cond_3d

    iget-object v1, v0, La1/z;->d:Ljava/lang/Object;

    check-cast v1, Lid/a;

    iget-object v2, v0, La1/z;->c:Ljava/io/Serializable;

    check-cast v2, Lkotlin/jvm/internal/w;

    iget-object v3, v0, La1/z;->b:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/internal/a0;

    iget-object v0, v0, La1/z;->a:La1/r;

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto/16 :goto_10d

    :cond_3d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_45
    iget-object v1, v0, La1/z;->f:Ljava/util/Iterator;

    iget-object v7, v0, La1/z;->e:La1/b0;

    iget-object v8, v0, La1/z;->d:Ljava/lang/Object;

    check-cast v8, Lkotlin/jvm/internal/w;

    iget-object v9, v0, La1/z;->c:Ljava/io/Serializable;

    check-cast v9, Lkotlin/jvm/internal/a0;

    iget-object v10, v0, La1/z;->b:Ljava/lang/Object;

    check-cast v10, Lid/a;

    iget-object v11, v0, La1/z;->a:La1/r;

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto/16 :goto_d0

    :cond_5c
    iget-object v1, v0, La1/z;->d:Ljava/lang/Object;

    check-cast v1, Lkotlin/jvm/internal/a0;

    iget-object v7, v0, La1/z;->c:Ljava/io/Serializable;

    check-cast v7, Lkotlin/jvm/internal/a0;

    iget-object v8, v0, La1/z;->b:Ljava/lang/Object;

    check-cast v8, Lid/a;

    iget-object v9, v0, La1/z;->a:La1/r;

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_ae

    :cond_6e
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, La1/r;->g:Lcd/s0;

    invoke-virtual {p1}, Lcd/s0;->getValue()Ljava/lang/Object;

    move-result-object v1

    sget-object v7, La1/k0;->a:La1/k0;

    invoke-static {v1, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_90

    invoke-virtual {p1}, Lcd/s0;->getValue()Ljava/lang/Object;

    move-result-object p1

    instance-of p1, p1, La1/m;

    if-eqz p1, :cond_88

    goto :goto_90

    :cond_88
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Check failed."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_90
    :goto_90
    new-instance v8, Lid/d;

    invoke-direct {v8}, Lid/d;-><init>()V

    new-instance v1, Lkotlin/jvm/internal/a0;

    invoke-direct {v1}, Lkotlin/jvm/internal/a0;-><init>()V

    iput-object p0, v0, La1/z;->a:La1/r;

    iput-object v8, v0, La1/z;->b:Ljava/lang/Object;

    iput-object v1, v0, La1/z;->c:Ljava/io/Serializable;

    iput-object v1, v0, La1/z;->d:Ljava/lang/Object;

    iput v4, v0, La1/z;->i:I

    invoke-virtual {p0, v0}, La1/r;->h(Lic/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v6, :cond_ac

    goto/16 :goto_10b

    :cond_ac
    move-object v9, p0

    move-object v7, v1

    :goto_ae
    iput-object p1, v1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    new-instance p1, Lkotlin/jvm/internal/w;

    invoke-direct {p1}, Lkotlin/jvm/internal/w;-><init>()V

    new-instance v1, La1/b0;

    invoke-direct {v1, v8, p1, v7, v9}, La1/b0;-><init>(Lid/a;Lkotlin/jvm/internal/w;Lkotlin/jvm/internal/a0;La1/r;)V

    iget-object v10, v9, La1/r;->h:Ljava/util/List;

    if-nez v10, :cond_c4

    move-object v3, v7

    move-object v1, v8

    move-object v8, p1

    move-object p1, v0

    move-object v0, v9

    goto :goto_f5

    :cond_c4
    check-cast v10, Ljava/lang/Iterable;

    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    move-object v11, v9

    move-object v9, v7

    move-object v7, v1

    move-object v1, v10

    move-object v10, v8

    move-object v8, p1

    :cond_d0
    :goto_d0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_f1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lpc/p;

    iput-object v11, v0, La1/z;->a:La1/r;

    iput-object v10, v0, La1/z;->b:Ljava/lang/Object;

    iput-object v9, v0, La1/z;->c:Ljava/io/Serializable;

    iput-object v8, v0, La1/z;->d:Ljava/lang/Object;

    iput-object v7, v0, La1/z;->e:La1/b0;

    iput-object v1, v0, La1/z;->f:Ljava/util/Iterator;

    iput v3, v0, La1/z;->i:I

    invoke-interface {p1, v7, v0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v6, :cond_d0

    goto :goto_10b

    :cond_f1
    move-object p1, v0

    move-object v3, v9

    move-object v1, v10

    move-object v0, v11

    :goto_f5
    iput-object v5, v0, La1/r;->h:Ljava/util/List;

    iput-object v0, p1, La1/z;->a:La1/r;

    iput-object v3, p1, La1/z;->b:Ljava/lang/Object;

    iput-object v8, p1, La1/z;->c:Ljava/io/Serializable;

    iput-object v1, p1, La1/z;->d:Ljava/lang/Object;

    iput-object v5, p1, La1/z;->e:La1/b0;

    iput-object v5, p1, La1/z;->f:Ljava/util/Iterator;

    iput v2, p1, La1/z;->i:I

    invoke-interface {v1, p1}, Lid/a;->c(Lic/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v6, :cond_10c

    :goto_10b
    return-object v6

    :cond_10c
    move-object v2, v8

    :goto_10d
    :try_start_10d
    iput-boolean v4, v2, Lkotlin/jvm/internal/w;->a:Z

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_111
    .catchall {:try_start_10d .. :try_end_111} :catchall_12e

    invoke-interface {v1, v5}, Lid/a;->b(Ljava/lang/Object;)V

    iget-object p1, v0, La1/r;->g:Lcd/s0;

    new-instance v0, La1/c;

    iget-object v1, v3, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-eqz v1, :cond_121

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_122

    :cond_121
    const/4 v2, 0x0

    :goto_122
    invoke-direct {v0, v1, v2}, La1/c;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1, v5, v0}, Lcd/s0;->g(Ljava/lang/Object;Ljava/lang/Object;)Z

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_12e
    move-exception p1

    invoke-interface {v1, v5}, Lid/a;->b(Ljava/lang/Object;)V

    throw p1
.end method

.method public final e(Lic/c;)Ljava/lang/Object;
    .registers 6

    instance-of v0, p1, La1/c0;

    if-eqz v0, :cond_13

    move-object v0, p1

    check-cast v0, La1/c0;

    iget v1, v0, La1/c0;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, La1/c0;->d:I

    goto :goto_18

    :cond_13
    new-instance v0, La1/c0;

    invoke-direct {v0, p0, p1}, La1/c0;-><init>(La1/r;Lic/c;)V

    :goto_18
    iget-object p1, v0, La1/c0;->b:Ljava/lang/Object;

    iget v1, v0, La1/c0;->d:I

    const/4 v2, 0x1

    if-eqz v1, :cond_31

    if-ne v1, v2, :cond_29

    iget-object v0, v0, La1/c0;->a:La1/r;

    :try_start_23
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_27

    goto :goto_41

    :catchall_27
    move-exception p1

    goto :goto_46

    :cond_29
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_31
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    :try_start_34
    iput-object p0, v0, La1/c0;->a:La1/r;

    iput v2, v0, La1/c0;->d:I

    invoke-virtual {p0, v0}, La1/r;->d(Lic/c;)Ljava/lang/Object;

    move-result-object p1
    :try_end_3c
    .catchall {:try_start_34 .. :try_end_3c} :catchall_44

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_41

    return-object v0

    :cond_41
    :goto_41
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_44
    move-exception p1

    move-object v0, p0

    :goto_46
    iget-object v0, v0, La1/r;->g:Lcd/s0;

    new-instance v1, La1/m;

    invoke-direct {v1, p1}, La1/m;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Lcd/s0;->g(Ljava/lang/Object;Ljava/lang/Object;)Z

    throw p1
.end method

.method public final f(Lic/c;)Ljava/lang/Object;
    .registers 6

    instance-of v0, p1, La1/d0;

    if-eqz v0, :cond_13

    move-object v0, p1

    check-cast v0, La1/d0;

    iget v1, v0, La1/d0;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, La1/d0;->d:I

    goto :goto_18

    :cond_13
    new-instance v0, La1/d0;

    invoke-direct {v0, p0, p1}, La1/d0;-><init>(La1/r;Lic/c;)V

    :goto_18
    iget-object p1, v0, La1/d0;->b:Ljava/lang/Object;

    iget v1, v0, La1/d0;->d:I

    const/4 v2, 0x1

    if-eqz v1, :cond_31

    if-ne v1, v2, :cond_29

    iget-object v0, v0, La1/d0;->a:La1/r;

    :try_start_23
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_27

    goto :goto_51

    :catchall_27
    move-exception p1

    goto :goto_43

    :cond_29
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_31
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    :try_start_34
    iput-object p0, v0, La1/d0;->a:La1/r;

    iput v2, v0, La1/d0;->d:I

    invoke-virtual {p0, v0}, La1/r;->d(Lic/c;)Ljava/lang/Object;

    move-result-object p1
    :try_end_3c
    .catchall {:try_start_34 .. :try_end_3c} :catchall_41

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_51

    return-object v0

    :catchall_41
    move-exception p1

    move-object v0, p0

    :goto_43
    iget-object v0, v0, La1/r;->g:Lcd/s0;

    new-instance v1, La1/m;

    invoke-direct {v1, p1}, La1/m;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    invoke-virtual {v0, p1, v1}, Lcd/s0;->g(Ljava/lang/Object;Ljava/lang/Object;)Z

    :cond_51
    :goto_51
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

.method public final g(Lic/c;)Ljava/lang/Object;
    .registers 6

    instance-of v0, p1, La1/e0;

    if-eqz v0, :cond_13

    move-object v0, p1

    check-cast v0, La1/e0;

    iget v1, v0, La1/e0;->e:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, La1/e0;->e:I

    goto :goto_18

    :cond_13
    new-instance v0, La1/e0;

    invoke-direct {v0, p0, p1}, La1/e0;-><init>(La1/r;Lic/c;)V

    :goto_18
    iget-object p1, v0, La1/e0;->c:Ljava/lang/Object;

    iget v1, v0, La1/e0;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_33

    if-ne v1, v2, :cond_2b

    iget-object v1, v0, La1/e0;->b:Ljava/io/FileInputStream;

    iget-object v0, v0, La1/e0;->a:La1/r;

    :try_start_25
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    goto :goto_51

    :catchall_29
    move-exception p1

    goto :goto_5a

    :cond_2b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_33
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    :try_start_36
    new-instance v1, Ljava/io/FileInputStream;

    invoke-virtual {p0}, La1/r;->c()Ljava/io/File;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_3f
    .catch Ljava/io/FileNotFoundException; {:try_start_36 .. :try_end_3f} :catch_60

    :try_start_3f
    iget-object p1, p0, La1/r;->b:La1/n;

    iput-object p0, v0, La1/e0;->a:La1/r;

    iput-object v1, v0, La1/e0;->b:Ljava/io/FileInputStream;

    iput v2, v0, La1/e0;->e:I

    invoke-interface {p1, v1, v0}, La1/n;->readFrom(Ljava/io/InputStream;Lgc/d;)Ljava/lang/Object;

    move-result-object p1
    :try_end_4b
    .catchall {:try_start_3f .. :try_end_4b} :catchall_58

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_50

    return-object v0

    :cond_50
    move-object v0, p0

    :goto_51
    const/4 v2, 0x0

    :try_start_52
    invoke-static {v1, v2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_55
    .catch Ljava/io/FileNotFoundException; {:try_start_52 .. :try_end_55} :catch_56

    return-object p1

    :catch_56
    move-exception p1

    goto :goto_62

    :catchall_58
    move-exception p1

    move-object v0, p0

    :goto_5a
    :try_start_5a
    throw p1
    :try_end_5b
    .catchall {:try_start_5a .. :try_end_5b} :catchall_5b

    :catchall_5b
    move-exception v2

    :try_start_5c
    invoke-static {v1, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_60
    .catch Ljava/io/FileNotFoundException; {:try_start_5c .. :try_end_60} :catch_56

    :catch_60
    move-exception p1

    move-object v0, p0

    :goto_62
    invoke-virtual {v0}, La1/r;->c()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_73

    iget-object p1, v0, La1/r;->b:La1/n;

    invoke-interface {p1}, La1/n;->getDefaultValue()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_73
    throw p1
.end method

.method public final getData()Lcd/i0;
    .registers 2

    iget-object v0, p0, La1/r;->d:Lcd/i0;

    return-object v0
.end method

.method public final h(Lic/c;)Ljava/lang/Object;
    .registers 9

    instance-of v0, p1, La1/f0;

    if-eqz v0, :cond_13

    move-object v0, p1

    check-cast v0, La1/f0;

    iget v1, v0, La1/f0;->e:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, La1/f0;->e:I

    goto :goto_18

    :cond_13
    new-instance v0, La1/f0;

    invoke-direct {v0, p0, p1}, La1/f0;-><init>(La1/r;Lic/c;)V

    :goto_18
    iget-object p1, v0, La1/f0;->c:Ljava/lang/Object;

    iget v1, v0, La1/f0;->e:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    sget-object v5, Lhc/a;->a:Lhc/a;

    if-eqz v1, :cond_53

    if-eq v1, v4, :cond_49

    if-eq v1, v3, :cond_3d

    if-ne v1, v2, :cond_35

    iget-object v1, v0, La1/f0;->b:Ljava/lang/Object;

    iget-object v0, v0, La1/f0;->a:Ljava/lang/Object;

    check-cast v0, La1/a;

    :try_start_2f
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_32} :catch_33

    return-object v1

    :catch_33
    move-exception p1

    goto :goto_87

    :cond_35
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3d
    iget-object v1, v0, La1/f0;->b:Ljava/lang/Object;

    check-cast v1, La1/a;

    iget-object v3, v0, La1/f0;->a:Ljava/lang/Object;

    check-cast v3, La1/r;

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_77

    :cond_49
    iget-object v1, v0, La1/f0;->a:Ljava/lang/Object;

    check-cast v1, La1/r;

    :try_start_4d
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_50
    .catch La1/a; {:try_start_4d .. :try_end_50} :catch_51

    return-object p1

    :catch_51
    move-exception p1

    goto :goto_64

    :cond_53
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    :try_start_56
    iput-object p0, v0, La1/f0;->a:Ljava/lang/Object;

    iput v4, v0, La1/f0;->e:I

    invoke-virtual {p0, v0}, La1/r;->g(Lic/c;)Ljava/lang/Object;

    move-result-object p1
    :try_end_5e
    .catch La1/a; {:try_start_56 .. :try_end_5e} :catch_62

    if-ne p1, v5, :cond_61

    goto :goto_83

    :cond_61
    return-object p1

    :catch_62
    move-exception p1

    move-object v1, p0

    :goto_64
    iget-object v4, v1, La1/r;->c:La1/b;

    iput-object v1, v0, La1/f0;->a:Ljava/lang/Object;

    iput-object p1, v0, La1/f0;->b:Ljava/lang/Object;

    iput v3, v0, La1/f0;->e:I

    invoke-interface {v4, p1}, La1/b;->a(La1/a;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v5, :cond_73

    goto :goto_83

    :cond_73
    move-object v6, v1

    move-object v1, p1

    move-object p1, v3

    move-object v3, v6

    :goto_77
    :try_start_77
    iput-object v1, v0, La1/f0;->a:Ljava/lang/Object;

    iput-object p1, v0, La1/f0;->b:Ljava/lang/Object;

    iput v2, v0, La1/f0;->e:I

    invoke-virtual {v3, p1, v0}, La1/r;->j(Ljava/lang/Object;Lic/c;)Ljava/lang/Object;

    move-result-object v0
    :try_end_81
    .catch Ljava/io/IOException; {:try_start_77 .. :try_end_81} :catch_85

    if-ne v0, v5, :cond_84

    :goto_83
    return-object v5

    :cond_84
    return-object p1

    :catch_85
    move-exception p1

    move-object v0, v1

    :goto_87
    invoke-static {v0, p1}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public final i(Lpc/p;Lgc/f;Lic/c;)Ljava/lang/Object;
    .registers 13

    instance-of v0, p3, La1/g0;

    if-eqz v0, :cond_13

    move-object v0, p3

    check-cast v0, La1/g0;

    iget v1, v0, La1/g0;->f:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, La1/g0;->f:I

    goto :goto_18

    :cond_13
    new-instance v0, La1/g0;

    invoke-direct {v0, p0, p3}, La1/g0;-><init>(La1/r;Lic/c;)V

    :goto_18
    iget-object p3, v0, La1/g0;->d:Ljava/lang/Object;

    iget v1, v0, La1/g0;->f:I

    const-string v2, "Data in DataStore was mutated but DataStore is only compatible with Immutable types."

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    sget-object v7, Lhc/a;->a:Lhc/a;

    if-eqz v1, :cond_47

    if-eq v1, v5, :cond_3b

    if-ne v1, v4, :cond_33

    iget-object p1, v0, La1/g0;->b:Ljava/lang/Object;

    iget-object p2, v0, La1/g0;->a:La1/r;

    invoke-static {p3}, Lcc/l;->a(Ljava/lang/Object;)V

    goto/16 :goto_a0

    :cond_33
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3b
    iget-object p1, v0, La1/g0;->c:Ljava/lang/Object;

    iget-object p2, v0, La1/g0;->b:Ljava/lang/Object;

    check-cast p2, La1/c;

    iget-object v1, v0, La1/g0;->a:La1/r;

    invoke-static {p3}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_7a

    :cond_47
    invoke-static {p3}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p3, p0, La1/r;->g:Lcd/s0;

    invoke-virtual {p3}, Lcd/s0;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, La1/c;

    iget-object v1, p3, La1/c;->a:Ljava/lang/Object;

    if-eqz v1, :cond_5b

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    goto :goto_5c

    :cond_5b
    const/4 v1, 0x0

    :goto_5c
    iget v8, p3, La1/c;->b:I

    if-ne v1, v8, :cond_ba

    iget-object v1, p3, La1/c;->a:Ljava/lang/Object;

    new-instance v8, La1/h0;

    invoke-direct {v8, p1, v1, v6}, La1/h0;-><init>(Lpc/p;Ljava/lang/Object;Lgc/d;)V

    iput-object p0, v0, La1/g0;->a:La1/r;

    iput-object p3, v0, La1/g0;->b:Ljava/lang/Object;

    iput-object v1, v0, La1/g0;->c:Ljava/lang/Object;

    iput v5, v0, La1/g0;->f:I

    invoke-static {p2, v8, v0}, Lzc/f;->d(Lgc/f;Lpc/p;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v7, :cond_76

    goto :goto_9d

    :cond_76
    move-object p2, p3

    move-object p3, p1

    move-object p1, v1

    move-object v1, p0

    :goto_7a
    iget-object v5, p2, La1/c;->a:Ljava/lang/Object;

    if-eqz v5, :cond_83

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v5

    goto :goto_84

    :cond_83
    const/4 v5, 0x0

    :goto_84
    iget p2, p2, La1/c;->b:I

    if-ne v5, p2, :cond_b4

    invoke-static {p1, p3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_8f

    return-object p1

    :cond_8f
    iput-object v1, v0, La1/g0;->a:La1/r;

    iput-object p3, v0, La1/g0;->b:Ljava/lang/Object;

    iput-object v6, v0, La1/g0;->c:Ljava/lang/Object;

    iput v4, v0, La1/g0;->f:I

    invoke-virtual {v1, p3, v0}, La1/r;->j(Ljava/lang/Object;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v7, :cond_9e

    :goto_9d
    return-object v7

    :cond_9e
    move-object p1, p3

    move-object p2, v1

    :goto_a0
    iget-object p2, p2, La1/r;->g:Lcd/s0;

    new-instance p3, La1/c;

    if-eqz p1, :cond_aa

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v3

    :cond_aa
    invoke-direct {p3, p1, v3}, La1/c;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2, v6, p3}, Lcd/s0;->g(Ljava/lang/Object;Ljava/lang/Object;)Z

    return-object p1

    :cond_b4
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_ba
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final j(Ljava/lang/Object;Lic/c;)Ljava/lang/Object;
    .registers 9

    const-string v0, "Unable to rename "

    instance-of v1, p2, La1/i0;

    if-eqz v1, :cond_15

    move-object v1, p2

    check-cast v1, La1/i0;

    iget v2, v1, La1/i0;->g:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_15

    sub-int/2addr v2, v3

    iput v2, v1, La1/i0;->g:I

    goto :goto_1a

    :cond_15
    new-instance v1, La1/i0;

    invoke-direct {v1, p0, p2}, La1/i0;-><init>(La1/r;Lic/c;)V

    :goto_1a
    iget-object p2, v1, La1/i0;->e:Ljava/lang/Object;

    iget v2, v1, La1/i0;->g:I

    const/4 v3, 0x1

    if-eqz v2, :cond_3a

    if-ne v2, v3, :cond_32

    iget-object p1, v1, La1/i0;->d:Ljava/io/FileOutputStream;

    iget-object v2, v1, La1/i0;->c:Ljava/io/FileOutputStream;

    iget-object v3, v1, La1/i0;->b:Ljava/io/File;

    iget-object v1, v1, La1/i0;->a:La1/r;

    :try_start_2b
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_2e
    .catchall {:try_start_2b .. :try_end_2e} :catchall_2f

    goto :goto_95

    :catchall_2f
    move-exception p1

    goto/16 :goto_cb

    :cond_32
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3a
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    invoke-virtual {p0}, La1/r;->c()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_4c

    goto :goto_55

    :cond_4c
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_dc

    :goto_55
    new-instance p2, Ljava/io/File;

    invoke-virtual {p0}, La1/r;->c()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, La1/r;->e:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p2, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :try_start_73
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_78
    .catch Ljava/io/IOException; {:try_start_73 .. :try_end_78} :catch_d1

    :try_start_78
    iget-object v4, p0, La1/r;->b:La1/n;

    new-instance v5, La1/r$b;

    invoke-direct {v5, v2}, La1/r$b;-><init>(Ljava/io/FileOutputStream;)V

    iput-object p0, v1, La1/i0;->a:La1/r;

    iput-object p2, v1, La1/i0;->b:Ljava/io/File;

    iput-object v2, v1, La1/i0;->c:Ljava/io/FileOutputStream;

    iput-object v2, v1, La1/i0;->d:Ljava/io/FileOutputStream;

    iput v3, v1, La1/i0;->g:I

    invoke-interface {v4, p1, v5, v1}, La1/n;->writeTo(Ljava/lang/Object;Ljava/io/OutputStream;Lgc/d;)Ljava/lang/Object;

    move-result-object p1
    :try_end_8d
    .catchall {:try_start_78 .. :try_end_8d} :catchall_c9

    sget-object v1, Lhc/a;->a:Lhc/a;

    if-ne p1, v1, :cond_92

    return-object v1

    :cond_92
    move-object v1, p0

    move-object v3, p2

    move-object p1, v2

    :goto_95
    :try_start_95
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/FileDescriptor;->sync()V

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_9e
    .catchall {:try_start_95 .. :try_end_9e} :catchall_2f

    const/4 p1, 0x0

    :try_start_9f
    invoke-static {v2, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    invoke-virtual {v1}, La1/r;->c()Ljava/io/File;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1
    :try_end_aa
    .catch Ljava/io/IOException; {:try_start_9f .. :try_end_aa} :catch_c6

    if-eqz p1, :cond_af

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_af
    :try_start_af
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ".This likely means that there are multiple instances of DataStore for this file. Ensure that you are only creating a single instance of datastore for this file."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_c6
    .catch Ljava/io/IOException; {:try_start_af .. :try_end_c6} :catch_c6

    :catch_c6
    move-exception p1

    move-object p2, v3

    goto :goto_d2

    :catchall_c9
    move-exception p1

    move-object v3, p2

    :goto_cb
    :try_start_cb
    throw p1
    :try_end_cc
    .catchall {:try_start_cb .. :try_end_cc} :catchall_cc

    :catchall_cc
    move-exception p2

    :try_start_cd
    invoke-static {v2, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2
    :try_end_d1
    .catch Ljava/io/IOException; {:try_start_cd .. :try_end_d1} :catch_c6

    :catch_d1
    move-exception p1

    :goto_d2
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_db

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    :cond_db
    throw p1

    :cond_dc
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unable to create parent directories of "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class a1.r.a (a1.r$a)
.class public abstract La1/r$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        La1/r$a$a;,
        La1/r$a$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class a1.r.a.C0000a (a1.r$a$a)
.class public final La1/r$a$a;
.super La1/r$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "La1/r$a<",
        "TT;>;"
    }
.end annotation


# instance fields
.field public final a:La1/j0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "La1/j0<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(La1/j0;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "La1/j0<",
            "TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, La1/r$a;-><init>()V

    iput-object p1, p0, La1/r$a$a;->a:La1/j0;

    return-void
.end method

###### Class a1.r.a.b (a1.r$a$b)
.class public final La1/r$a$b;
.super La1/r$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "La1/r$a<",
        "TT;>;"
    }
.end annotation


# instance fields
.field public final a:Lic/i;

.field public final b:Lzc/p;

.field public final c:La1/j0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "La1/j0<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final d:Lgc/f;


# direct methods
.method public constructor <init>(Lpc/p;Lzc/p;La1/j0;Lgc/f;)V
    .registers 5

    invoke-direct {p0}, La1/r$a;-><init>()V

    check-cast p1, Lic/i;

    iput-object p1, p0, La1/r$a$b;->a:Lic/i;

    iput-object p2, p0, La1/r$a$b;->b:Lzc/p;

    iput-object p3, p0, La1/r$a$b;->c:La1/j0;

    iput-object p4, p0, La1/r$a$b;->d:Lgc/f;

    return-void
.end method

###### Class a1.r.b (a1.r$b)
.class public final La1/r$b;
.super Ljava/io/OutputStream;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Ljava/io/FileOutputStream;


# direct methods
.method public constructor <init>(Ljava/io/FileOutputStream;)V
    .registers 2

    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    iput-object p1, p0, La1/r$b;->a:Ljava/io/FileOutputStream;

    return-void
.end method


# virtual methods
.method public final close()V
    .registers 1

    return-void
.end method

.method public final flush()V
    .registers 2

    iget-object v0, p0, La1/r$b;->a:Ljava/io/FileOutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public final write(I)V
    .registers 3

    iget-object v0, p0, La1/r$b;->a:Ljava/io/FileOutputStream;

    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write(I)V

    return-void
.end method

.method public final write([B)V
    .registers 3

    iget-object v0, p0, La1/r$b;->a:Ljava/io/FileOutputStream;

    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V

    return-void
.end method

.method public final write([BII)V
    .registers 5

    iget-object v0, p0, La1/r$b;->a:Ljava/io/FileOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/FileOutputStream;->write([BII)V

    return-void
.end method
