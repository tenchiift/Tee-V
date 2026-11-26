###### Class pg.l (pg.l)
.class public final Lpg/l;
.super Lq6/b;


# static fields
.field public static final c:Lxc/g;

.field public static final d:Lxc/g;

.field public static final e:Lxc/g;


# instance fields
.field public final b:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    const-wide v0, 0x64f000000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    new-instance v0, Lxc/g;

    const-wide v1, 0x651500000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lxc/g;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lpg/l;->c:Lxc/g;

    new-instance v0, Lxc/g;

    const-wide v4, 0x652700000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v2}, Lxc/g;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lpg/l;->d:Lxc/g;

    new-instance v0, Lxc/g;

    const-wide v4, 0x653800000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v2}, Lxc/g;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lpg/l;->e:Lxc/g;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Lq6/b;-><init>()V

    iput-object p1, p0, Lpg/l;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final bridge synthetic a(Landroid/net/Uri;Lc7/k;)Ljava/lang/Object;
    .registers 3

    invoke-virtual {p0, p1, p2}, Lpg/l;->b(Landroid/net/Uri;Ljava/io/InputStream;)Lq6/a;

    move-result-object p1

    return-object p1
.end method

.method public final b(Landroid/net/Uri;Ljava/io/InputStream;)Lq6/a;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide v0, 0x63ea00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x63ee00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lpg/l;->b:Ljava/lang/String;

    if-nez v0, :cond_23

    invoke-super {p0, p1, p2}, Lq6/b;->b(Landroid/net/Uri;Ljava/io/InputStream;)Lq6/a;

    move-result-object p1

    const-wide v0, 0x63fa00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object p1

    :cond_23
    new-instance v0, Ljava/io/InputStreamReader;

    invoke-direct {v0, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    :try_start_28
    new-instance p2, Ljava/io/BufferedReader;

    invoke-direct {p2, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2d
    .catchall {:try_start_28 .. :try_end_2d} :catchall_c0

    const/16 v1, 0x2000

    :try_start_2f
    new-array v1, v1, [C

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_38
    invoke-virtual {p2, v1}, Ljava/io/Reader;->read([C)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_57

    add-int/2addr v5, v6

    const/high16 v7, 0xa00000

    if-gt v5, v7, :cond_48

    invoke-virtual {v3, v1, v4, v6}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    goto :goto_38

    :cond_48
    new-instance p1, Ljava/io/IOException;

    const-wide v3, 0x64b400000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_57
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-wide v3, 0x64e200000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v3, Lpg/l;->c:Lxc/g;

    iget-object v3, v3, Lxc/g;->a:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_93

    const-wide v3, 0x640500000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-static {v1, v3, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_8e

    sget-object v3, Lag/g0;->c:Lcc/n;

    const-wide v3, 0x642a00000000L

    invoke-static {v3, v4}, Lxa/k;->a(J)Ljava/lang/String;

    goto :goto_97

    :catchall_8c
    move-exception p1

    goto :goto_c9

    :cond_8e
    invoke-virtual {p0, v1}, Lpg/l;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_97

    :cond_93
    invoke-virtual {p0, v1}, Lpg/l;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_97
    new-instance v3, Ljava/io/ByteArrayInputStream;

    sget-object v4, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    const-wide v4, 0x642e00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {v3, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_aa
    .catchall {:try_start_2f .. :try_end_aa} :catchall_8c

    :try_start_aa
    invoke-super {p0, p1, v3}, Lq6/b;->b(Landroid/net/Uri;Ljava/io/InputStream;)Lq6/a;

    move-result-object p1

    const-wide v4, 0x643c00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;
    :try_end_b6
    .catchall {:try_start_aa .. :try_end_b6} :catchall_c2

    :try_start_b6
    invoke-virtual {v3}, Ljava/io/ByteArrayInputStream;->close()V
    :try_end_b9
    .catchall {:try_start_b6 .. :try_end_b9} :catchall_8c

    :try_start_b9
    invoke-virtual {p2}, Ljava/io/BufferedReader;->close()V
    :try_end_bc
    .catchall {:try_start_b9 .. :try_end_bc} :catchall_c0

    invoke-virtual {v0}, Ljava/io/InputStreamReader;->close()V

    return-object p1

    :catchall_c0
    move-exception p1

    goto :goto_cf

    :catchall_c2
    move-exception p1

    :try_start_c3
    throw p1
    :try_end_c4
    .catchall {:try_start_c3 .. :try_end_c4} :catchall_c4

    :catchall_c4
    move-exception v1

    :try_start_c5
    invoke-static {v3, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_c9
    .catchall {:try_start_c5 .. :try_end_c9} :catchall_8c

    :goto_c9
    :try_start_c9
    throw p1
    :try_end_ca
    .catchall {:try_start_c9 .. :try_end_ca} :catchall_ca

    :catchall_ca
    move-exception v1

    :try_start_cb
    invoke-static {p2, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_cf
    .catchall {:try_start_cb .. :try_end_cf} :catchall_c0

    :goto_cf
    :try_start_cf
    throw p1
    :try_end_d0
    .catchall {:try_start_cf .. :try_end_d0} :catchall_d0

    :catchall_d0
    move-exception p2

    invoke-static {v0, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public final c()Ljava/lang/String;
    .registers 12

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p0, Lpg/l;->b:Ljava/lang/String;

    const-wide v3, 0x646900000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x646b00000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v2, v3, v4, v5}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v3, v3}, Lb5/i;->a(II)V

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    div-int/lit8 v6, v4, 0x2

    rem-int/lit8 v7, v4, 0x2

    const/4 v8, 0x1

    if-nez v7, :cond_2d

    const/4 v7, 0x0

    goto :goto_2e

    :cond_2d
    const/4 v7, 0x1

    :goto_2e
    add-int/2addr v6, v7

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v6}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v6, 0x0

    :goto_35
    if-ltz v6, :cond_50

    if-ge v6, v4, :cond_50

    add-int/lit8 v9, v6, 0x2

    if-ltz v9, :cond_42

    if-le v9, v4, :cond_40

    goto :goto_42

    :cond_40
    move v10, v9

    goto :goto_43

    :cond_42
    :goto_42
    move v10, v4

    :goto_43
    invoke-virtual {v2, v6, v10}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v6, v9

    goto :goto_35

    :cond_50
    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v7}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v6, 0x0

    :goto_5e
    const/16 v9, 0x10

    if-ge v6, v4, :cond_7a

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v6, v6, 0x1

    check-cast v10, Ljava/lang/String;

    invoke-static {v9}, La4/c;->e(I)V

    invoke-static {v10, v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v9

    int-to-byte v9, v9

    invoke-static {v9}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5e

    :cond_7a
    invoke-static {v2}, Ldc/s;->u0(Ljava/util/ArrayList;)[B

    move-result-object v2
    :try_end_7e
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_7e} :catch_e5

    array-length v4, v2

    if-eq v4, v9, :cond_8c

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v2, 0x647000000000L

    invoke-static {v2, v3}, Lxa/k;->a(J)Ljava/lang/String;

    return-object v1

    :cond_8c
    array-length v1, v2

    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    const-wide v6, 0x647400000000L

    invoke-static {v6, v7, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    aget-byte v2, v1, v5

    const/4 v4, 0x3

    aget-byte v6, v1, v4

    aput-byte v6, v1, v5

    aput-byte v2, v1, v4

    aget-byte v2, v1, v8

    aget-byte v4, v1, v3

    aput-byte v4, v1, v8

    aput-byte v2, v1, v3

    const/4 v2, 0x4

    aget-byte v4, v1, v2

    const/4 v5, 0x5

    aget-byte v6, v1, v5

    aput-byte v6, v1, v2

    aput-byte v4, v1, v5

    const/4 v2, 0x6

    aget-byte v4, v1, v2

    const/4 v5, 0x7

    aget-byte v6, v1, v5

    aput-byte v6, v1, v2

    aput-byte v4, v1, v5

    invoke-static {v1, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    const-string v2, "<WRMHEADER><DATA><KID>"

    const-string v4, "</KID></DATA></WRMHEADER>"

    invoke-static {v2, v1, v4}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lxc/a;->c:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    const-wide v4, 0x648000000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v1, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    const-string v1, "<ProtectionHeader SystemID=\"{e2719d58-a985-b3c9-781a-b030af78d30e}\">"

    const-string v2, "</ProtectionHeader>"

    invoke-static {v1, v0, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :catch_e5
    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v2, 0x646c00000000L

    invoke-static {v2, v3}, Lxa/k;->a(J)Ljava/lang/String;

    return-object v1
.end method

.method public final d(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    invoke-virtual {p0}, Lpg/l;->c()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_f

    :cond_7
    sget-object v1, Lpg/l;->d:Lxc/g;

    invoke-static {v1, p1}, Lxc/g;->a(Lxc/g;Ljava/lang/CharSequence;)Lxc/f;

    move-result-object v1

    if-nez v1, :cond_10

    :goto_f
    return-object p1

    :cond_10
    sget-object v2, Lag/g0;->c:Lcc/n;

    const-wide v2, 0x644700000000L

    invoke-static {v2, v3}, Lxa/k;->a(J)Ljava/lang/String;

    invoke-virtual {v1}, Lxc/f;->b()Luc/f;

    move-result-object v2

    iget v2, v2, Luc/d;->a:I

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x644b00000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v1}, Lxc/f;->b()Luc/f;

    move-result-object v1

    iget v1, v1, Luc/d;->a:I

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-wide v3, 0x645a00000000L

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string v1, "\n"

    invoke-static {v2, v1, v0, v1, p1}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final e(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    invoke-virtual {p0}, Lpg/l;->c()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7

    return-object p1

    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\n            <Protection>\n                "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n            </Protection>\n        "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lxc/h;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lpg/l;->e:Lxc/g;

    invoke-static {v1, p1}, Lxc/g;->a(Lxc/g;Ljava/lang/CharSequence;)Lxc/f;

    move-result-object v1

    if-eqz v1, :cond_5a

    sget-object v2, Lag/g0;->c:Lcc/n;

    const-wide v2, 0x648e00000000L

    invoke-static {v2, v3}, Lxa/k;->a(J)Ljava/lang/String;

    invoke-virtual {v1}, Lxc/f;->b()Luc/f;

    move-result-object v1

    iget v1, v1, Luc/d;->b:I

    add-int/lit8 v1, v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x649200000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-wide v3, 0x64a100000000L

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string v1, "\n"

    invoke-static {v2, v1, v0, v1, p1}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_5a
    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x64b000000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    return-object p1
.end method
