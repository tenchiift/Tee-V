###### Class jh.d0 (jh.d0)
.class public final Ljh/d0;
.super Ljava/lang/Object;


# direct methods
.method public static a()Ljava/util/ArrayList;
    .registers 7

    sget-object v0, Lcg/l;->w:Lcg/l;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v0

    if-nez v0, :cond_12

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    :cond_12
    iget-object v0, v0, Lcg/w;->d:Lcg/r;

    check-cast v0, Lcg/s;

    if-eqz v0, :cond_62

    iget-object v0, v0, Lcg/s;->b:[B

    if-nez v0, :cond_1d

    goto :goto_62

    :cond_1d
    :try_start_1d
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_27} :catch_49

    :try_start_27
    invoke-static {v3}, Loe/g;->b(Ljava/io/InputStream;)Loe/m;

    move-result-object v0
    :try_end_2b
    .catchall {:try_start_27 .. :try_end_2b} :catchall_52

    :try_start_2b
    new-instance v4, Lag/m;

    invoke-direct {v4, v0}, Lag/m;-><init>(Loe/m;)V

    invoke-virtual {v0}, Loe/m;->v()B

    new-instance v5, Lah/a1;

    const/4 v6, 0x6

    invoke-direct {v5, v4, v6}, Lah/a1;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v4, v5}, Lag/m;->a(Lpc/a;)Ljava/util/ArrayList;

    move-result-object v4

    if-eqz v4, :cond_42

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
    :try_end_42
    .catchall {:try_start_2b .. :try_end_42} :catchall_4b

    :cond_42
    :try_start_42
    invoke-virtual {v0}, Loe/m;->close()V
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_52

    :try_start_45
    invoke-virtual {v3}, Ljava/io/ByteArrayInputStream;->close()V
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_48} :catch_49

    return-object v2

    :catch_49
    move-exception v0

    goto :goto_59

    :catchall_4b
    move-exception v2

    :try_start_4c
    throw v2
    :try_end_4d
    .catchall {:try_start_4c .. :try_end_4d} :catchall_4d

    :catchall_4d
    move-exception v4

    :try_start_4e
    invoke-static {v0, v2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4
    :try_end_52
    .catchall {:try_start_4e .. :try_end_52} :catchall_52

    :catchall_52
    move-exception v0

    :try_start_53
    throw v0
    :try_end_54
    .catchall {:try_start_53 .. :try_end_54} :catchall_54

    :catchall_54
    move-exception v2

    :try_start_55
    invoke-static {v3, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_55 .. :try_end_59} :catch_49

    :goto_59
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    :cond_62
    :goto_62
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public static b(Ljava/util/ArrayList;)V
    .registers 7

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    sget-object v2, Loe/g;->b:Loe/g$b;

    new-instance v3, Lorg/msgpack/core/buffer/OutputStreamBufferOutput;

    iget v4, v2, Loe/g$b;->c:I

    invoke-direct {v3, v1, v4}, Lorg/msgpack/core/buffer/OutputStreamBufferOutput;-><init>(Ljava/io/OutputStream;I)V

    new-instance v4, Loe/i;

    invoke-direct {v4, v3, v2}, Loe/i;-><init>(Lorg/msgpack/core/buffer/MessageBufferOutput;Loe/g$b;)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_14} :catch_71

    :try_start_14
    new-instance v2, Lag/n;

    invoke-direct {v2, v4}, Lag/n;-><init>(Loe/i;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lag/n;->c(B)V

    iget-object v3, v2, Lag/n;->a:Loe/i;

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_29

    invoke-virtual {v3}, Loe/i;->q()V

    goto :goto_57

    :cond_29
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v3, v5}, Loe/i;->h(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_34
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_57

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljh/d0$a;

    iget-object v5, v3, Ljh/d0$a;->a:Ljava/lang/String;

    invoke-virtual {v2, v5}, Lag/n;->e(Ljava/lang/String;)V

    iget-object v5, v3, Ljh/d0$a;->c:Ljava/lang/String;

    invoke-virtual {v2, v5}, Lag/n;->e(Ljava/lang/String;)V

    iget v5, v3, Ljh/d0$a;->d:I

    invoke-virtual {v2, v5}, Lag/n;->d(I)V

    iget-object v3, v3, Ljh/d0$a;->b:Ljava/lang/Object;

    invoke-virtual {v2, v3}, Lag/n;->a(Ljava/util/List;)V

    sget-object v3, Lcc/r;->a:Lcc/r;

    goto :goto_34

    :cond_57
    :goto_57
    sget-object p0, Lcc/r;->a:Lcc/r;
    :try_end_59
    .catchall {:try_start_14 .. :try_end_59} :catchall_73

    :try_start_59
    invoke-virtual {v4}, Loe/i;->close()V

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_59 .. :try_end_60} :catch_71

    sget-object v1, Lcg/l;->w:Lcg/l;

    new-instance v2, Lcg/w;

    new-instance v3, Lcg/s;

    invoke-direct {v3, p0}, Lcg/s;-><init>([B)V

    const/4 p0, 0x7

    invoke-direct {v2, v0, v0, v3, p0}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {v1, v2}, Lcg/l;->a(Lcg/w;)V

    return-void

    :catch_71
    move-exception p0

    goto :goto_7a

    :catchall_73
    move-exception p0

    :try_start_74
    throw p0
    :try_end_75
    .catchall {:try_start_74 .. :try_end_75} :catchall_75

    :catchall_75
    move-exception v1

    :try_start_76
    invoke-static {v4, p0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_7a
    .catch Ljava/lang/Exception; {:try_start_76 .. :try_end_7a} :catch_71

    :goto_7a
    invoke-static {p0, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class jh.d0.a (jh.d0$a)
.class public final Ljh/d0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/Object;

.field public final c:Ljava/lang/String;

.field public final d:I


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/util/List;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Ljh/d0$a;->a:Ljava/lang/String;

    iput-object p3, p0, Ljh/d0$a;->b:Ljava/lang/Object;

    iput-object p4, p0, Ljh/d0$a;->c:Ljava/lang/String;

    iput p1, p0, Ljh/d0$a;->d:I

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_3

    goto :goto_33

    :cond_3
    instance-of v0, p1, Ljh/d0$a;

    if-nez v0, :cond_8

    goto :goto_31

    :cond_8
    check-cast p1, Ljh/d0$a;

    iget-object v0, p0, Ljh/d0$a;->a:Ljava/lang/String;

    iget-object v1, p1, Ljh/d0$a;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_31

    :cond_15
    iget-object v0, p0, Ljh/d0$a;->b:Ljava/lang/Object;

    iget-object v1, p1, Ljh/d0$a;->b:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    goto :goto_31

    :cond_20
    iget-object v0, p0, Ljh/d0$a;->c:Ljava/lang/String;

    iget-object v1, p1, Ljh/d0$a;->c:Ljava/lang/String;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    goto :goto_31

    :cond_2b
    iget v0, p0, Ljh/d0$a;->d:I

    iget p1, p1, Ljh/d0$a;->d:I

    if-eq v0, p1, :cond_33

    :goto_31
    const/4 p1, 0x0

    return p1

    :cond_33
    :goto_33
    const/4 p1, 0x1

    return p1
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Ljh/d0$a;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Ljh/d0$a;->b:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Ljh/d0$a;->c:Ljava/lang/String;

    if-nez v0, :cond_17

    const/4 v0, 0x0

    goto :goto_1b

    :cond_17
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_1b
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget v0, p0, Ljh/d0$a;->d:I

    add-int/2addr v1, v0

    return v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Data(name="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Ljh/d0$a;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", path="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ljh/d0$a;->b:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", icon="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ljh/d0$a;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", providerId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ljh/d0$a;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
