###### Class ag.g (ag.g)
.class public final synthetic Lag/g;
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

    iput p1, p0, Lag/g;->a:I

    iput-object p2, p0, Lag/g;->b:Ljava/lang/Object;

    iput-object p3, p0, Lag/g;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lag/g;->a:I

    iget-object v1, p0, Lag/g;->c:Ljava/lang/Object;

    iget-object v2, p0, Lag/g;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_f2

    check-cast v2, Ljava/util/ArrayList;

    check-cast v1, Ljava/lang/String;

    check-cast p1, Ljava/io/Reader;

    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object p1

    :try_start_15
    invoke-virtual {p1}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;
    :try_end_18
    .catch Ljava/io/EOFException; {:try_start_15 .. :try_end_18} :catch_3e
    .catchall {:try_start_15 .. :try_end_18} :catchall_4f

    :try_start_18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Landroid/util/JsonReader;->beginArray()V

    :goto_20
    invoke-virtual {p1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3a

    new-instance v3, Lvg/a1$c;

    invoke-direct {v3}, Lvg/a1$c;-><init>()V

    sget-object v4, Lag/k;->a:Lcc/n;

    new-instance v4, Lhh/i;

    const/4 v5, 0x4

    invoke-direct {v4, v3, p1, v1, v5}, Lhh/i;-><init>(Ljava/lang/Object;Landroid/util/JsonReader;Ljava/lang/Object;I)V

    invoke-static {p1, v4}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_20

    :cond_3a
    invoke-virtual {p1}, Landroid/util/JsonReader;->endArray()V

    goto :goto_42

    :catch_3e
    sget-object v0, Lag/g0;->c:Lcc/n;

    sget-object v0, Ldc/u;->a:Ldc/u;

    :goto_42
    check-cast v0, Ljava/util/Collection;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_49
    .catchall {:try_start_18 .. :try_end_49} :catchall_4f

    invoke-virtual {p1}, Landroid/util/JsonReader;->close()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_4f
    move-exception v0

    :try_start_50
    throw v0
    :try_end_51
    .catchall {:try_start_50 .. :try_end_51} :catchall_51

    :catchall_51
    move-exception v1

    invoke-static {p1, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1

    :pswitch_56
    check-cast v2, Loh/s2;

    check-cast v1, Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    const-wide v3, 0x6e9c00000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, v2, Loh/s2;->V:Loh/s2$a;

    const/4 v3, 0x0

    if-nez v0, :cond_74

    const-wide v4, 0x6e9f00000000L

    invoke-static {v4, v5, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v3

    :cond_74
    iget-object v0, v0, Loh/s2$a;->b:Landroid/widget/TextView;

    const/16 v4, 0x2f

    invoke-static {v4, v1, v1}, Lxc/n;->j0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v2, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_a5

    const-wide v5, 0x6ea100000000L

    invoke-static {v5, v6, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_a6

    :cond_a5
    move-object v3, v0

    :goto_a6
    iget-object p1, v3, Loh/s2$a;->h:Landroid/widget/TextView;

    invoke-static {v4, v1, v1}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_ba
    check-cast v2, Ljava/util/LinkedHashMap;

    check-cast v1, Landroid/util/JsonReader;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v1}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v0

    if-nez v0, :cond_c8

    const/4 v0, -0x1

    goto :goto_d0

    :cond_c8
    sget-object v3, Lag/k$a;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v3, v0

    :goto_d0
    const/4 v3, 0x1

    if-eq v0, v3, :cond_e4

    const/4 v3, 0x2

    if-eq v0, v3, :cond_db

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    goto :goto_ec

    :cond_db
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_ec

    :cond_e4
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextBoolean()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    :goto_ec
    invoke-interface {v2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_f2
    .packed-switch 0x0
        :pswitch_ba
        :pswitch_56
    .end packed-switch
.end method
