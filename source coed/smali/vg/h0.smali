###### Class vg.h0 (vg.h0)
.class public final synthetic Lvg/h0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/io/Serializable;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/ArrayList;I)V
    .registers 5

    iput p4, p0, Lvg/h0;->a:I

    iput-object p1, p0, Lvg/h0;->c:Ljava/lang/Object;

    iput-object p2, p0, Lvg/h0;->d:Ljava/lang/Object;

    iput-object p3, p0, Lvg/h0;->b:Ljava/io/Serializable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/a0;Landroid/util/JsonReader;Lkotlin/jvm/internal/z;Ljava/lang/String;)V
    .registers 5

    const/4 p4, 0x2

    iput p4, p0, Lvg/h0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/h0;->c:Ljava/lang/Object;

    iput-object p2, p0, Lvg/h0;->d:Ljava/lang/Object;

    iput-object p3, p0, Lvg/h0;->b:Ljava/io/Serializable;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lvg/h0;->a:I

    iget-object v1, p0, Lvg/h0;->b:Ljava/io/Serializable;

    iget-object v2, p0, Lvg/h0;->d:Ljava/lang/Object;

    iget-object v3, p0, Lvg/h0;->c:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_a8

    check-cast v3, Lkotlin/jvm/internal/a0;

    check-cast v2, Landroid/util/JsonReader;

    check-cast v1, Lkotlin/jvm/internal/z;

    check-cast p1, Ljava/lang/String;

    const-wide v4, 0x10400000000L

    sget-object v0, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0x10b00000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3b

    invoke-virtual {v2}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    const-wide v1, 0x11400000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object p1, v3, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    goto :goto_5e

    :cond_3b
    const-wide v3, 0x12400000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_51

    invoke-virtual {v2}, Landroid/util/JsonReader;->nextLong()J

    move-result-wide v2

    iput-wide v2, v1, Lkotlin/jvm/internal/z;->a:J

    goto :goto_5e

    :cond_51
    sget-object p1, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x12900000000L

    invoke-static {v0, v1}, Lxa/j;->a(J)V

    invoke-virtual {v2}, Landroid/util/JsonReader;->skipValue()V

    :goto_5e
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_61
    check-cast v3, Lvg/a1;

    check-cast v2, Lah/d5$a;

    move-object v4, v1

    check-cast v4, Ljava/util/ArrayList;

    check-cast p1, Ljava/io/Reader;

    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object p1

    :try_start_70
    new-instance v0, Lah/n3;
    :try_end_72
    .catchall {:try_start_70 .. :try_end_72} :catchall_86

    const/4 v5, 0x5

    move-object v1, v3

    move-object v3, p1

    :try_start_75
    invoke-direct/range {v0 .. v5}, Lah/n3;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v3, v0}, Lag/k;->g(Landroid/util/JsonReader;Lpc/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_7d
    .catchall {:try_start_75 .. :try_end_7d} :catchall_83

    invoke-virtual {v3}, Landroid/util/JsonReader;->close()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_83
    move-exception v0

    :goto_84
    move-object p1, v0

    goto :goto_89

    :catchall_86
    move-exception v0

    move-object v3, p1

    goto :goto_84

    :goto_89
    :try_start_89
    throw p1
    :try_end_8a
    .catchall {:try_start_89 .. :try_end_8a} :catchall_8a

    :catchall_8a
    move-exception v0

    invoke-static {v3, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :pswitch_8f
    check-cast v3, Lvg/m0;

    check-cast v2, Ljava/util/List;

    check-cast v1, Ljava/util/ArrayList;

    check-cast p1, Ljava/util/Map;

    const-wide v4, 0x462f00000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v0, 0x0

    invoke-virtual {v3, p1, v2, v1, v0}, Lvg/m0;->N(Ljava/util/Map;Ljava/util/List;Ljava/util/ArrayList;Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_a8
    .packed-switch 0x0
        :pswitch_8f
        :pswitch_61
    .end packed-switch
.end method
