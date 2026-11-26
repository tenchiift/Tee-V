###### Class vg.c (vg.c)
.class public final synthetic Lvg/c;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/util/JsonReader;Ljava/lang/String;Ljava/lang/String;Lvg/u0$a;)V
    .registers 5

    const/4 p2, 0x1

    iput p2, p0, Lvg/c;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p4, p0, Lvg/c;->b:Ljava/lang/Object;

    iput-object p1, p0, Lvg/c;->c:Ljava/lang/Object;

    iput-object p3, p0, Lvg/c;->d:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/util/JsonReader;Lng/e;Ljava/util/ArrayList;)V
    .registers 5

    const/4 v0, 0x3

    iput v0, p0, Lvg/c;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/c;->c:Ljava/lang/Object;

    iput-object p2, p0, Lvg/c;->d:Ljava/lang/Object;

    iput-object p3, p0, Lvg/c;->b:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lvg/c;->a:I

    iput-object p1, p0, Lvg/c;->b:Ljava/lang/Object;

    iput-object p2, p0, Lvg/c;->c:Ljava/lang/Object;

    iput-object p3, p0, Lvg/c;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lvg/c;->a:I

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    iget-object v2, p0, Lvg/c;->b:Ljava/lang/Object;

    iget-object v3, p0, Lvg/c;->d:Ljava/lang/Object;

    iget-object v4, p0, Lvg/c;->c:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_122

    check-cast v4, Landroid/util/JsonReader;

    check-cast v3, Lng/e;

    check-cast v2, Ljava/util/ArrayList;

    check-cast p1, Ljava/lang/String;

    const-wide v5, 0x2a0a00000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v5, 0x2a1100000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4f

    invoke-virtual {v4}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object p1

    if-nez p1, :cond_34

    const/4 p1, -0x1

    goto :goto_3c

    :cond_34
    sget-object v0, Lwg/a$f;->a:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v0, p1

    :goto_3c
    const/4 v0, 0x1

    if-ne p1, v0, :cond_4b

    sget-object p1, Lag/k;->a:Lcc/n;

    new-instance p1, Lkg/q0;

    const/4 v0, 0x5

    invoke-direct {p1, v4, v3, v2, v0}, Lkg/q0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v4, p1}, Lag/k;->g(Landroid/util/JsonReader;Lpc/a;)V

    goto :goto_52

    :cond_4b
    invoke-virtual {v4}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_52

    :cond_4f
    invoke-virtual {v4}, Landroid/util/JsonReader;->skipValue()V

    :goto_52
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_55
    check-cast v2, Landroid/util/JsonReader;

    check-cast v4, Ljava/util/LinkedHashMap;

    check-cast v3, Lvg/c1;

    check-cast p1, Ljava/lang/String;

    const-wide v5, 0x3e6e00000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v5, 0x3e7500000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8e

    invoke-virtual {v2}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object p1

    sget-object v0, Landroid/util/JsonToken;->BEGIN_ARRAY:Landroid/util/JsonToken;

    if-eq p1, v0, :cond_88

    sget-object p1, Lag/k;->a:Lcc/n;

    new-instance p1, Lcg/b;

    const/4 v0, 0x4

    invoke-direct {p1, v4, v2, v3, v0}, Lcg/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v2, p1}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    goto :goto_9b

    :cond_88
    new-instance p1, Lvg/c1$a;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_8e
    sget-object p1, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x3e8200000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    invoke-virtual {v2}, Landroid/util/JsonReader;->skipValue()V

    :goto_9b
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_9e
    check-cast v2, Lvg/u0$a;

    check-cast v4, Landroid/util/JsonReader;

    check-cast v3, Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    const-wide v5, 0x49c300000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v5, 0x49c800000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d4

    invoke-virtual {v4}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    const-wide v3, 0x49cb00000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0x526800000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object p1, v2, Lvg/u0$a;->a:Ljava/lang/String;

    goto :goto_f1

    :cond_d4
    const-wide v5, 0x49db00000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ee

    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Lkg/k0;

    invoke-direct {v0, v4, v3, p1, v2}, Lkg/k0;-><init>(Landroid/util/JsonReader;Ljava/lang/String;Ljava/lang/String;Lvg/u0$a;)V

    invoke-static {v4, v0}, Lag/k;->a(Landroid/util/JsonReader;Lpc/a;)Ljava/util/List;

    goto :goto_f1

    :cond_ee
    invoke-virtual {v4}, Landroid/util/JsonReader;->skipValue()V

    :goto_f1
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_f4
    check-cast v2, Ljava/util/ArrayList;

    check-cast v4, Lvg/f;

    check-cast v3, Ljava/util/HashMap;

    check-cast p1, Ljava/io/Reader;

    const-wide v5, 0x4e0900000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object p1

    :try_start_10a
    new-instance v0, Lvg/d;

    invoke-direct {v0, p1, v2, v4, v3}, Lvg/d;-><init>(Landroid/util/JsonReader;Ljava/util/ArrayList;Lvg/f;Ljava/util/HashMap;)V

    invoke-static {p1, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_114
    .catchall {:try_start_10a .. :try_end_114} :catchall_11a

    invoke-virtual {p1}, Landroid/util/JsonReader;->close()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_11a
    move-exception v0

    :try_start_11b
    throw v0
    :try_end_11c
    .catchall {:try_start_11b .. :try_end_11c} :catchall_11c

    :catchall_11c
    move-exception v1

    invoke-static {p1, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1

    nop

    :pswitch_data_122
    .packed-switch 0x0
        :pswitch_f4
        :pswitch_9e
        :pswitch_55
    .end packed-switch
.end method

###### Class vg.d (vg.d)
.class public final synthetic Lvg/d;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Landroid/util/JsonReader;

.field public final synthetic b:Ljava/util/ArrayList;

.field public final synthetic c:Lvg/f;

.field public final synthetic d:Ljava/util/HashMap;


# direct methods
.method public synthetic constructor <init>(Landroid/util/JsonReader;Ljava/util/ArrayList;Lvg/f;Ljava/util/HashMap;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/d;->a:Landroid/util/JsonReader;

    iput-object p2, p0, Lvg/d;->b:Ljava/util/ArrayList;

    iput-object p3, p0, Lvg/d;->c:Lvg/f;

    iput-object p4, p0, Lvg/d;->d:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x4e0000000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x4e0400000000L    # 4.23804999371584E-310

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    iget-object v1, p0, Lvg/d;->a:Landroid/util/JsonReader;

    if-eqz p1, :cond_2f

    sget-object p1, Lag/k;->a:Lcc/n;

    new-instance v0, Lkg/r0;

    const/4 v5, 0x2

    iget-object v2, p0, Lvg/d;->b:Ljava/util/ArrayList;

    iget-object v3, p0, Lvg/d;->c:Lvg/f;

    iget-object v4, p0, Lvg/d;->d:Ljava/util/HashMap;

    invoke-direct/range {v0 .. v5}, Lkg/r0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v1, v0}, Lag/k;->g(Landroid/util/JsonReader;Lpc/a;)V

    goto :goto_32

    :cond_2f
    invoke-virtual {v1}, Landroid/util/JsonReader;->skipValue()V

    :goto_32
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
