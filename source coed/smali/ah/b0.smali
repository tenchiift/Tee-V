###### Class ah.b0 (ah.b0)
.class public final synthetic Lah/b0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lhh/f;Lhh/g0;)V
    .registers 3

    const/4 p1, 0x2

    iput p1, p0, Lah/b0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lah/b0;->b:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/b0;->a:I

    iput-object p1, p0, Lah/b0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lah/b0;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_156

    iget-object v0, p0, Lah/b0;->b:Ljava/lang/Object;

    check-cast v0, Ljh/x;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, p1}, Ljh/x;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_16
    iget-object v0, p0, Lah/b0;->b:Ljava/lang/Object;

    check-cast v0, Lhh/i;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lhh/i;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_2a
    iget-object v0, p0, Lah/b0;->b:Ljava/lang/Object;

    check-cast v0, Lpc/a;

    check-cast p1, Ljava/lang/String;

    sget-object v1, Lxa/j;->a:[Ljava/lang/String;

    sget-object v2, Lwh/a;->a:Lwh/t0;

    invoke-static {p1}, Lwh/t0$c;->a(Ljava/lang/String;)Lwh/t0;

    move-result-object p1

    invoke-static {p1}, Lwh/a;->d(Lwh/t0;)V

    sget-object p1, Lwh/a;->a:Lwh/t0;

    if-eqz p1, :cond_43

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    goto :goto_6f

    :cond_43
    sget-object p1, Lwh/p0$a;->a:Lcg/z;

    invoke-virtual {p1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_54

    const-wide v2, 0x30800000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_54
    sget-object v2, Lwh/p0$a;->b:Lcg/z;

    invoke-virtual {v2}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_65

    const-wide v2, 0x30900000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_65
    new-instance v1, Ljh/e;

    const/16 v3, 0x8

    invoke-direct {v1, v0, v3}, Ljh/e;-><init>(Ljava/lang/Object;I)V

    invoke-static {p1, v2, v1}, Lwh/a;->b(Ljava/lang/String;Ljava/lang/String;Lpc/l;)V

    :goto_6f
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_72
    iget-object v0, p0, Lah/b0;->b:Ljava/lang/Object;

    check-cast v0, Lpc/l;

    check-cast p1, Ljava/io/Reader;

    const-wide v1, 0x3cf100000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-interface {v0, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_88
    iget-object v0, p0, Lah/b0;->b:Ljava/lang/Object;

    check-cast v0, Lsh/q1;

    check-cast p1, Log/i0;

    iget-object p1, v0, Lsh/q1;->e:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz p1, :cond_97

    goto :goto_98

    :cond_97
    const/4 p1, 0x0

    :goto_98
    invoke-virtual {p1, v2}, Log/i0;->w(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_9e
    iget-object v0, p0, Lah/b0;->b:Ljava/lang/Object;

    check-cast v0, Loh/k4;

    check-cast p1, Ljava/lang/String;

    sget-object v1, Lkg/f3;->r:Lcg/z;

    invoke-virtual {v1, p1}, Lcg/z;->e(Ljava/lang/Object;)V

    iget-object v0, v0, Loh/k4;->a:Loh/d4;

    iget-object v1, v0, Loh/d4;->o0:Ljh/c0;

    iput-object p1, v1, Ljh/c0;->a:Ljava/lang/String;

    invoke-virtual {v0, v2}, Loh/d4;->X(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_b5
    iget-object v0, p0, Lah/b0;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/c;

    check-cast p1, Landroid/app/Activity;

    sget-object v1, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    invoke-virtual {v0, p1}, Lstudio/scillarium/ottnavigator/c;->e0(Landroid/app/Activity;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_c3
    iget-object v0, p0, Lah/b0;->b:Ljava/lang/Object;

    check-cast v0, Lhh/g0;

    check-cast p1, Ljava/io/InputStream;

    new-instance v3, Ljava/io/BufferedInputStream;

    const/16 v4, 0x2000

    invoke-direct {v3, p1, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    :try_start_d0
    invoke-static {v3}, Lhh/f;->a(Ljava/io/BufferedInputStream;)I

    move-result p1

    if-eq p1, v2, :cond_e3

    const/4 v5, 0x2

    if-eq p1, v5, :cond_db

    move-object p1, v3

    goto :goto_e8

    :cond_db
    new-instance p1, Lqe/c0;

    invoke-direct {p1, v3}, Lqe/c0;-><init>(Ljava/io/InputStream;)V

    goto :goto_e8

    :catchall_e1
    move-exception p1

    goto :goto_11b

    :cond_e3
    new-instance p1, Ljava/util/zip/GZIPInputStream;

    invoke-direct {p1, v3, v4}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;I)V

    :goto_e8
    new-instance v5, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/InputStreamReader;

    invoke-direct {v6, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v5, v6, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_f2
    .catchall {:try_start_d0 .. :try_end_f2} :catchall_e1

    :try_start_f2
    invoke-virtual {v5, v2}, Ljava/io/BufferedReader;->mark(I)V

    new-array p1, v2, [C

    invoke-virtual {v5, p1}, Ljava/io/Reader;->read([C)I

    aget-char p1, p1, v1

    const v1, 0xfeff

    if-ne p1, v1, :cond_102

    goto :goto_105

    :cond_102
    invoke-virtual {v5}, Ljava/io/BufferedReader;->reset()V

    :goto_105
    invoke-virtual {v0, v5}, Lhh/g0;->c(Ljava/io/BufferedReader;)I

    move-result p1
    :try_end_109
    .catchall {:try_start_f2 .. :try_end_109} :catchall_114

    :try_start_109
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_10c
    .catchall {:try_start_109 .. :try_end_10c} :catchall_e1

    invoke-virtual {v3}, Ljava/io/BufferedInputStream;->close()V

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :catchall_114
    move-exception p1

    :try_start_115
    throw p1
    :try_end_116
    .catchall {:try_start_115 .. :try_end_116} :catchall_116

    :catchall_116
    move-exception v0

    :try_start_117
    invoke-static {v5, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_11b
    .catchall {:try_start_117 .. :try_end_11b} :catchall_e1

    :goto_11b
    :try_start_11b
    throw p1
    :try_end_11c
    .catchall {:try_start_11b .. :try_end_11c} :catchall_11c

    :catchall_11c
    move-exception v0

    invoke-static {v3, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :pswitch_121
    iget-object v0, p0, Lah/b0;->b:Ljava/lang/Object;

    check-cast v0, Landroid/util/SparseIntArray;

    check-cast p1, Lng/e;

    iget p1, p1, Lng/e;->m:I

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result v1

    add-int/2addr v1, v2

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->put(II)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_134
    iget-object v0, p0, Lah/b0;->b:Ljava/lang/Object;

    check-cast v0, Lng/e;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object v0, v0, Lng/e;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_156
    .packed-switch 0x0
        :pswitch_134
        :pswitch_121
        :pswitch_c3
        :pswitch_b5
        :pswitch_9e
        :pswitch_88
        :pswitch_72
        :pswitch_2a
        :pswitch_16
    .end packed-switch
.end method
