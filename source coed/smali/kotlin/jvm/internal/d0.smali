###### Class kotlin.jvm.internal.d0 (kotlin.jvm.internal.d0)
.class public final Lkotlin/jvm/internal/d0;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/Object;)Ljava/util/List;
    .registers 2

    instance-of v0, p0, Lqc/a;

    if-eqz v0, :cond_10

    instance-of v0, p0, Lqc/c;

    if-eqz v0, :cond_9

    goto :goto_10

    :cond_9
    const-string v0, "kotlin.collections.MutableList"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/d0;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_10
    :goto_10
    :try_start_10
    check-cast p0, Ljava/util/List;
    :try_end_12
    .catch Ljava/lang/ClassCastException; {:try_start_10 .. :try_end_12} :catch_13

    return-object p0

    :catch_13
    move-exception p0

    const-class v0, Lkotlin/jvm/internal/d0;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->c(Ljava/lang/RuntimeException;Ljava/lang/String;)V

    throw p0
.end method

.method public static b(ILjava/lang/Object;)V
    .registers 4

    if-eqz p1, :cond_1c

    invoke-static {p0, p1}, Lkotlin/jvm/internal/d0;->c(ILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_1c

    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "kotlin.jvm.functions.Function"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlin/jvm/internal/d0;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1c
    :goto_1c
    return-void
.end method

.method public static c(ILjava/lang/Object;)Z
    .registers 5

    instance-of v0, p1, Lcc/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_b9

    instance-of v0, p1, Lkotlin/jvm/internal/i;

    const/4 v2, 0x1

    if-eqz v0, :cond_12

    check-cast p1, Lkotlin/jvm/internal/i;

    invoke-interface {p1}, Lkotlin/jvm/internal/i;->getArity()I

    move-result p1

    goto/16 :goto_b6

    :cond_12
    instance-of v0, p1, Lpc/a;

    if-eqz v0, :cond_19

    const/4 p1, 0x0

    goto/16 :goto_b6

    :cond_19
    instance-of v0, p1, Lpc/l;

    if-eqz v0, :cond_20

    const/4 p1, 0x1

    goto/16 :goto_b6

    :cond_20
    instance-of v0, p1, Lpc/p;

    if-eqz v0, :cond_27

    const/4 p1, 0x2

    goto/16 :goto_b6

    :cond_27
    instance-of v0, p1, Lpc/q;

    if-eqz v0, :cond_2e

    const/4 p1, 0x3

    goto/16 :goto_b6

    :cond_2e
    instance-of v0, p1, Lpc/r;

    if-eqz v0, :cond_35

    const/4 p1, 0x4

    goto/16 :goto_b6

    :cond_35
    instance-of v0, p1, Lpc/s;

    if-eqz v0, :cond_3c

    const/4 p1, 0x5

    goto/16 :goto_b6

    :cond_3c
    instance-of v0, p1, Lpc/t;

    if-eqz v0, :cond_43

    const/4 p1, 0x6

    goto/16 :goto_b6

    :cond_43
    instance-of v0, p1, Lpc/u;

    if-eqz v0, :cond_4a

    const/4 p1, 0x7

    goto/16 :goto_b6

    :cond_4a
    instance-of v0, p1, Lpc/v;

    if-eqz v0, :cond_52

    const/16 p1, 0x8

    goto/16 :goto_b6

    :cond_52
    instance-of v0, p1, Lpc/w;

    if-eqz v0, :cond_5a

    const/16 p1, 0x9

    goto/16 :goto_b6

    :cond_5a
    instance-of v0, p1, Lpc/b;

    if-eqz v0, :cond_61

    const/16 p1, 0xa

    goto :goto_b6

    :cond_61
    instance-of v0, p1, Lpc/c;

    if-eqz v0, :cond_68

    const/16 p1, 0xb

    goto :goto_b6

    :cond_68
    instance-of v0, p1, Lpc/d;

    if-eqz v0, :cond_6f

    const/16 p1, 0xc

    goto :goto_b6

    :cond_6f
    instance-of v0, p1, Lpc/e;

    if-eqz v0, :cond_76

    const/16 p1, 0xd

    goto :goto_b6

    :cond_76
    instance-of v0, p1, Lpc/f;

    if-eqz v0, :cond_7d

    const/16 p1, 0xe

    goto :goto_b6

    :cond_7d
    instance-of v0, p1, Lpc/g;

    if-eqz v0, :cond_84

    const/16 p1, 0xf

    goto :goto_b6

    :cond_84
    instance-of v0, p1, Lpc/h;

    if-eqz v0, :cond_8b

    const/16 p1, 0x10

    goto :goto_b6

    :cond_8b
    instance-of v0, p1, Lpc/i;

    if-eqz v0, :cond_92

    const/16 p1, 0x11

    goto :goto_b6

    :cond_92
    instance-of v0, p1, Lpc/j;

    if-eqz v0, :cond_99

    const/16 p1, 0x12

    goto :goto_b6

    :cond_99
    instance-of v0, p1, Lpc/k;

    if-eqz v0, :cond_a0

    const/16 p1, 0x13

    goto :goto_b6

    :cond_a0
    instance-of v0, p1, Lpc/m;

    if-eqz v0, :cond_a7

    const/16 p1, 0x14

    goto :goto_b6

    :cond_a7
    instance-of v0, p1, Lpc/n;

    if-eqz v0, :cond_ae

    const/16 p1, 0x15

    goto :goto_b6

    :cond_ae
    instance-of p1, p1, Lpc/o;

    if-eqz p1, :cond_b5

    const/16 p1, 0x16

    goto :goto_b6

    :cond_b5
    const/4 p1, -0x1

    :goto_b6
    if-ne p1, p0, :cond_b9

    return v2

    :cond_b9
    return v1
.end method

.method public static d(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 3

    if-nez p0, :cond_5

    const-string p0, "null"

    goto :goto_d

    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    :goto_d
    const-string v0, " cannot be cast to "

    invoke-static {p0, v0, p1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1, p0}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    const-class p0, Lkotlin/jvm/internal/d0;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlin/jvm/internal/l;->c(Ljava/lang/RuntimeException;Ljava/lang/String;)V

    throw p1
.end method
