###### Class cg.w (cg.w)
.class public final Lcg/w;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:Lfg/c;

.field public final c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Lcg/r;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/16 v1, 0xf

    invoke-direct {p0, v0, v0, v0, v1}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    return-void
.end method

.method public constructor <init>(ILfg/c;Ljava/util/Map;Lcg/r;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lfg/c;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcg/r;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcg/w;->a:I

    iput-object p2, p0, Lcg/w;->b:Lfg/c;

    iput-object p3, p0, Lcg/w;->c:Ljava/util/Map;

    iput-object p4, p0, Lcg/w;->d:Lcg/r;

    return-void
.end method

.method public constructor <init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V
    .registers 9

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    const/16 v2, 0x3e8

    int-to-long v2, v2

    div-long/2addr v0, v2

    long-to-int v1, v0

    and-int/lit8 v0, p4, 0x2

    const/4 v2, 0x0

    if-eqz v0, :cond_14

    move-object p1, v2

    :cond_14
    and-int/lit8 v0, p4, 0x4

    if-eqz v0, :cond_1a

    sget-object p2, Ldc/v;->a:Ldc/v;

    :cond_1a
    and-int/lit8 p4, p4, 0x8

    if-eqz p4, :cond_1f

    move-object p3, v2

    :cond_1f
    invoke-direct {p0, v1, p1, p2, p3}, Lcg/w;-><init>(ILfg/c;Ljava/util/Map;Lcg/r;)V

    return-void
.end method


# virtual methods
.method public final a()[B
    .registers 6

    iget-object v0, p0, Lcg/w;->c:Ljava/util/Map;

    :try_start_2
    invoke-static {}, Loe/g;->a()Loe/a;

    move-result-object v1
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_6} :catch_6f

    const/4 v2, 0x3

    :try_start_7
    invoke-virtual {v1, v2}, Loe/i;->k(B)V

    iget v2, p0, Lcg/w;->a:I

    invoke-virtual {v1, v2}, Loe/i;->m(I)V
    :try_end_f
    .catchall {:try_start_7 .. :try_end_f} :catchall_18

    iget-object v2, p0, Lcg/w;->b:Lfg/c;

    const/4 v3, 0x0

    if-nez v2, :cond_1a

    :try_start_14
    invoke-virtual {v1, v3}, Loe/i;->k(B)V

    goto :goto_26

    :catchall_18
    move-exception v0

    goto :goto_71

    :cond_1a
    const/4 v4, 0x6

    invoke-virtual {v1, v4}, Loe/i;->k(B)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1, v2, v4}, Lfg/d;->b(Loe/i;Lfg/c;Ljava/lang/StringBuilder;)V

    :goto_26
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Loe/i;->p(I)V

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_35
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_54

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v4}, Loe/i;->u(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Loe/i;->u(Ljava/lang/String;)V
    :try_end_53
    .catchall {:try_start_14 .. :try_end_53} :catchall_18

    goto :goto_35

    :cond_54
    iget-object v0, p0, Lcg/w;->d:Lcg/r;

    if-eqz v0, :cond_5d

    :try_start_58
    iget-object v2, v0, Lcg/r;->a:Lcg/r$a;

    iget-short v3, v2, Lcg/r$a;->a:S

    goto :goto_5f

    :cond_5d
    sget-object v2, Lcg/r$a;->c:Lcc/n;

    :goto_5f
    invoke-virtual {v1, v3}, Loe/i;->s(S)V

    if-eqz v0, :cond_67

    invoke-virtual {v0, v1}, Lcg/r;->a(Loe/a;)V

    :cond_67
    invoke-virtual {v1}, Loe/a;->F()[B

    move-result-object v0
    :try_end_6b
    .catchall {:try_start_58 .. :try_end_6b} :catchall_18

    :try_start_6b
    invoke-virtual {v1}, Loe/i;->close()V
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_6b .. :try_end_6e} :catch_6f

    return-object v0

    :catch_6f
    move-exception v0

    goto :goto_77

    :goto_71
    :try_start_71
    throw v0
    :try_end_72
    .catchall {:try_start_71 .. :try_end_72} :catchall_72

    :catchall_72
    move-exception v2

    :try_start_73
    invoke-static {v1, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_77
    .catch Ljava/lang/Exception; {:try_start_73 .. :try_end_77} :catch_6f

    :goto_77
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-object v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MMM-dd HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iget v1, p0, Lcg/w;->a:I

    int-to-long v1, v1

    const-wide/16 v3, 0x3e8

    mul-long v1, v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcg/w;->d:Lcg/r;

    if-eqz v1, :cond_21

    iget-object v1, v1, Lcg/r;->a:Lcg/r$a;

    goto :goto_22

    :cond_21
    const/4 v1, 0x0

    :goto_22
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "DB{"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ; "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcg/w;->b:Lfg/c;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcg/w;->c:Ljava/util/Map;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class cg.w.a (cg.w$a)
.class public final Lcg/w$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a([B)Lcg/w;
    .registers 12

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    :try_start_4
    invoke-static {p0}, Loe/g;->c([B)Loe/m;

    move-result-object p0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_8} :catch_13

    :try_start_8
    invoke-virtual {p0}, Loe/m;->v()B

    move-result v1
    :try_end_c
    .catchall {:try_start_8 .. :try_end_c} :catchall_2f

    const/4 v2, 0x3

    if-le v1, v2, :cond_16

    :try_start_f
    invoke-virtual {p0}, Loe/m;->close()V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_12} :catch_13

    return-object v0

    :catch_13
    move-exception p0

    goto/16 :goto_84

    :cond_16
    :try_start_16
    invoke-virtual {p0}, Loe/m;->x()I

    move-result v2

    invoke-virtual {p0}, Loe/m;->v()B

    move-result v3

    if-nez v3, :cond_22

    move-object v3, v0

    goto :goto_26

    :cond_22
    invoke-static {p0, v3}, Lfg/d;->c(Loe/m;B)Lfg/c;

    move-result-object v3

    :goto_26
    invoke-virtual {p0}, Loe/m;->A()I

    move-result v4

    if-nez v4, :cond_31

    sget-object v4, Ldc/v;->a:Ldc/v;

    goto :goto_4a

    :catchall_2f
    move-exception v1

    goto :goto_7e

    :cond_31
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5, v4}, Ljava/util/HashMap;-><init>(I)V

    const/4 v6, 0x1

    if-gt v6, v4, :cond_49

    :goto_39
    invoke-virtual {p0}, Loe/m;->G()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0}, Loe/m;->G()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eq v6, v4, :cond_49

    add-int/lit8 v6, v6, 0x1

    goto :goto_39

    :cond_49
    move-object v4, v5

    :goto_4a
    invoke-virtual {p0}, Loe/m;->F()S

    move-result v5

    sget-object v6, Lcg/r$a;->c:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Lcg/r$a;

    array-length v7, v6

    const/4 v8, 0x0

    :goto_58
    if-ge v8, v7, :cond_64

    aget-object v9, v6, v8

    iget-short v10, v9, Lcg/r$a;->a:S

    if-ne v10, v5, :cond_61

    goto :goto_65

    :cond_61
    add-int/lit8 v8, v8, 0x1

    goto :goto_58

    :cond_64
    move-object v9, v0

    :goto_65
    if-eqz v9, :cond_72

    iget-object v5, v9, Lcg/r$a;->b:Lpc/p;

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    invoke-interface {v5, p0, v1}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_73

    :cond_72
    move-object v1, v0

    :goto_73
    new-instance v5, Lcg/w;

    check-cast v1, Lcg/r;

    invoke-direct {v5, v2, v3, v4, v1}, Lcg/w;-><init>(ILfg/c;Ljava/util/Map;Lcg/r;)V
    :try_end_7a
    .catchall {:try_start_16 .. :try_end_7a} :catchall_2f

    :try_start_7a
    invoke-virtual {p0}, Loe/m;->close()V
    :try_end_7d
    .catch Ljava/lang/Exception; {:try_start_7a .. :try_end_7d} :catch_13

    return-object v5

    :goto_7e
    :try_start_7e
    throw v1
    :try_end_7f
    .catchall {:try_start_7e .. :try_end_7f} :catchall_7f

    :catchall_7f
    move-exception v2

    :try_start_80
    invoke-static {p0, v1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_84
    .catch Ljava/lang/Exception; {:try_start_80 .. :try_end_84} :catch_13

    :goto_84
    invoke-static {p0, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-object v0
.end method
