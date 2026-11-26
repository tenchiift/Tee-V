###### Class ag.f (ag.f)
.class public final synthetic Lag/f;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lag/f;->a:I

    iput-object p2, p0, Lag/f;->b:Ljava/lang/Object;

    iput-object p3, p0, Lag/f;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lag/f;->a:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    iget-object v4, p0, Lag/f;->c:Ljava/lang/Object;

    iget-object v5, p0, Lag/f;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_118

    check-cast v5, Lvg/a1$e;

    check-cast v4, Lvg/a1;

    check-cast p1, Ljava/io/Reader;

    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object p1

    :try_start_18
    new-instance v0, Lvg/z0;

    invoke-direct {v0, p1, v5, v4}, Lvg/z0;-><init>(Landroid/util/JsonReader;Lvg/a1$e;Lvg/a1;)V

    invoke-static {p1, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_22
    .catchall {:try_start_18 .. :try_end_22} :catchall_28

    invoke-virtual {p1}, Landroid/util/JsonReader;->close()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_28
    move-exception v0

    :try_start_29
    throw v0
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_2a

    :catchall_2a
    move-exception v1

    invoke-static {p1, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1

    :pswitch_2f
    check-cast v5, Landroid/util/JsonReader;

    check-cast v4, Ljava/util/ArrayList;

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x490100000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x490600000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_59

    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Loh/d1;

    invoke-direct {v0, v5, v4, p1, v3}, Loh/d1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v5, v0}, Lag/k;->a(Landroid/util/JsonReader;Lpc/a;)Ljava/util/List;

    goto :goto_5c

    :cond_59
    invoke-virtual {v5}, Landroid/util/JsonReader;->skipValue()V

    :goto_5c
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_5f
    check-cast v5, Lkotlin/jvm/internal/a0;

    check-cast v4, Lcom/google/android/gms/internal/cast/h;

    check-cast p1, Ljava/io/Reader;

    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object p1

    :try_start_6b
    invoke-virtual {v4, p1}, Lcom/google/android/gms/internal/cast/h;->b(Landroid/util/JsonReader;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, v5, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;
    :try_end_71
    .catch Ljava/lang/Exception; {:try_start_6b .. :try_end_71} :catch_74
    .catchall {:try_start_6b .. :try_end_71} :catchall_72

    goto :goto_7e

    :catchall_72
    move-exception v0

    goto :goto_86

    :catch_74
    move-exception v0

    :try_start_75
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Landroid/util/JsonReader;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_7e
    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_80
    .catchall {:try_start_75 .. :try_end_80} :catchall_72

    invoke-virtual {p1}, Landroid/util/JsonReader;->close()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :goto_86
    :try_start_86
    throw v0
    :try_end_87
    .catchall {:try_start_86 .. :try_end_87} :catchall_87

    :catchall_87
    move-exception v1

    invoke-static {p1, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1

    :pswitch_8c
    check-cast v5, Lhh/n;

    check-cast v4, Lng/e;

    check-cast p1, Lfg/c;

    iget-object v0, p1, Lfg/c;->p:Ljava/lang/String;

    if-eqz v0, :cond_a6

    const-string v3, "data:image/"

    invoke-static {v0, v3, v2}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-ne v0, v1, :cond_a6

    iget-object v0, p1, Lfg/c;->p:Ljava/lang/String;

    invoke-static {v0}, Lhh/g;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lfg/c;->p:Ljava/lang/String;

    :cond_a6
    iget-object v0, v5, Lhh/n;->b:Lag/x;

    iget-object v0, v0, Lag/x;->b:Lag/x$a;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lhh/y;

    invoke-virtual {v0, p1}, Lhh/y;->b(Lfg/c;)V

    iget-object v0, v5, Lhh/n;->a:Lag/x;

    iget-object v0, v0, Lag/x;->b:Lag/x$a;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfh/j;

    iget-object v1, v4, Lng/e;->f:Lng/c;

    if-eqz v1, :cond_c7

    iget-object v1, v1, Lng/c;->a:Log/i;

    if-eqz v1, :cond_c7

    iget v2, v1, Log/i;->a:I

    :cond_c7
    invoke-virtual {v0, p1, v2}, Lfh/j;->c(Lfg/c;I)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_cd
    check-cast v5, Landroid/util/JsonReader;

    check-cast v4, Lorg/json/JSONObject;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v5}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v0

    if-nez v0, :cond_db

    const/4 v0, -0x1

    goto :goto_e3

    :cond_db
    sget-object v6, Lag/k$a;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v6, v0

    :goto_e3
    if-eq v0, v1, :cond_10d

    if-eq v0, v3, :cond_105

    const/4 v1, 0x5

    if-eq v0, v1, :cond_f2

    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_114

    :cond_f2
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    sget-object v1, Lag/k;->a:Lcc/n;

    new-instance v1, Lag/h;

    invoke-direct {v1, v2, v5, v0}, Lag/h;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v5, v1}, Lag/k;->a(Landroid/util/JsonReader;Lpc/a;)Ljava/util/List;

    invoke-virtual {v4, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_114

    :cond_105
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextDouble()D

    move-result-wide v0

    invoke-virtual {v4, p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    goto :goto_114

    :cond_10d
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextBoolean()Z

    move-result v0

    invoke-virtual {v4, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    :goto_114
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_118
    .packed-switch 0x0
        :pswitch_cd
        :pswitch_8c
        :pswitch_5f
        :pswitch_2f
    .end packed-switch
.end method

###### Class vg.z0 (vg.z0)
.class public final synthetic Lvg/z0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Landroid/util/JsonReader;

.field public final synthetic b:Lvg/a1$e;

.field public final synthetic c:Lvg/a1;


# direct methods
.method public synthetic constructor <init>(Landroid/util/JsonReader;Lvg/a1$e;Lvg/a1;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/z0;->a:Landroid/util/JsonReader;

    iput-object p2, p0, Lvg/z0;->b:Lvg/a1$e;

    iput-object p3, p0, Lvg/z0;->c:Lvg/a1;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Ljava/lang/String;

    const-string v0, "info"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    iget-object v1, p0, Lvg/z0;->a:Landroid/util/JsonReader;

    iget-object v2, p0, Lvg/z0;->b:Lvg/a1$e;

    if-eqz v0, :cond_1b

    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Lah/n2;

    iget-object v3, p0, Lvg/z0;->c:Lvg/a1;

    invoke-direct {v0, v2, v1, v3, p1}, Lah/n2;-><init>(Lvg/a1$e;Landroid/util/JsonReader;Lvg/a1;Ljava/lang/String;)V

    invoke-static {v1, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    goto :goto_33

    :cond_1b
    const-string v0, "movie_data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Ljh/r;

    invoke-direct {v0, v2, v1, p1}, Ljh/r;-><init>(Lvg/a1$e;Landroid/util/JsonReader;Ljava/lang/String;)V

    invoke-static {v1, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    goto :goto_33

    :cond_2e
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Landroid/util/JsonReader;->skipValue()V

    :goto_33
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
