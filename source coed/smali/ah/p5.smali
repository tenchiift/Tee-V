###### Class ah.p5 (ah.p5)
.class public final synthetic Lah/p5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/p5;->a:I

    iput-object p1, p0, Lah/p5;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 11

    iget v0, p0, Lah/p5;->a:I

    const/4 v1, 0x1

    iget-object v2, p0, Lah/p5;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_23c

    check-cast v2, Lwb/m;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Lwb/o;->t(Lwb/m;)Z

    return-void

    :pswitch_11
    check-cast v2, Ltf/d;

    :try_start_13
    iget-object v0, v2, Ltf/d;->b:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-static {v0}, Ldc/b0;->o(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    new-instance v3, Ljava/io/DataOutputStream;

    new-instance v4, Ljava/io/BufferedOutputStream;

    new-instance v5, Ljava/io/FileOutputStream;

    iget-object v2, v2, Ltf/d;->a:Lkotlin/jvm/internal/m;

    invoke-interface {v2}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    invoke-direct {v5, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v3, v4}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_3c} :catch_f5

    :try_start_3c
    invoke-virtual {v3, v1}, Ljava/io/DataOutputStream;->writeInt(I)V

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/io/DataOutputStream;->writeInt(I)V

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    instance-of v4, v2, Ljava/lang/Boolean;

    if-eqz v4, :cond_7c

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Ljava/io/DataOutputStream;->writeInt(I)V

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v3, v2}, Ljava/io/DataOutputStream;->writeBoolean(Z)V

    goto :goto_4e

    :catchall_79
    move-exception v0

    goto/16 :goto_ef

    :cond_7c
    instance-of v4, v2, Ljava/lang/Integer;

    if-eqz v4, :cond_8e

    const/4 v4, 0x3

    invoke-virtual {v3, v4}, Ljava/io/DataOutputStream;->writeInt(I)V

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/io/DataOutputStream;->writeInt(I)V

    goto :goto_4e

    :cond_8e
    instance-of v4, v2, Ljava/lang/Long;

    if-eqz v4, :cond_a0

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Ljava/io/DataOutputStream;->writeInt(I)V

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/io/DataOutputStream;->writeLong(J)V

    goto :goto_4e

    :cond_a0
    instance-of v4, v2, Ljava/lang/Float;

    if-eqz v4, :cond_b2

    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Ljava/io/DataOutputStream;->writeInt(I)V

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-virtual {v3, v2}, Ljava/io/DataOutputStream;->writeFloat(F)V

    goto :goto_4e

    :cond_b2
    instance-of v4, v2, Ljava/lang/Double;

    if-eqz v4, :cond_c4

    const/4 v4, 0x6

    invoke-virtual {v3, v4}, Ljava/io/DataOutputStream;->writeInt(I)V

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/io/DataOutputStream;->writeDouble(D)V

    goto :goto_4e

    :cond_c4
    instance-of v4, v2, Ljava/lang/String;

    if-eqz v4, :cond_d2

    invoke-virtual {v3, v1}, Ljava/io/DataOutputStream;->writeInt(I)V

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    goto/16 :goto_4e

    :cond_d2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Write unknown type of value "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e9
    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_eb
    .catchall {:try_start_3c .. :try_end_eb} :catchall_79

    :try_start_eb
    invoke-interface {v3}, Ljava/io/Closeable;->close()V
    :try_end_ee
    .catch Ljava/lang/Exception; {:try_start_eb .. :try_end_ee} :catch_f5

    goto :goto_f5

    :goto_ef
    :try_start_ef
    throw v0
    :try_end_f0
    .catchall {:try_start_ef .. :try_end_f0} :catchall_f0

    :catchall_f0
    move-exception v1

    :try_start_f1
    invoke-static {v3, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_f5
    .catch Ljava/lang/Exception; {:try_start_f1 .. :try_end_f5} :catch_f5

    :catch_f5
    :goto_f5
    return-void

    :pswitch_f6
    check-cast v2, Lcom/google/android/exoplayer2/source/rtsp/f;

    invoke-static {v2}, Lcom/google/android/exoplayer2/source/rtsp/f;->a(Lcom/google/android/exoplayer2/source/rtsp/f;)V

    return-void

    :pswitch_fc
    check-cast v2, Ljava/lang/Runnable;

    :try_start_fe
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V
    :try_end_101
    .catch Ljava/lang/Exception; {:try_start_fe .. :try_end_101} :catch_102

    goto :goto_11a

    :catch_102
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "postOrRun: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Util"

    invoke-static {v2, v1, v0}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_11a
    return-void

    :pswitch_11b
    check-cast v2, Lcom/google/android/material/textfield/g;

    invoke-virtual {v2, v1}, Lcom/google/android/material/textfield/g;->s(Z)V

    return-void

    :pswitch_121
    check-cast v2, Lcom/applovin/mediation/nativeAds/MaxNativeAdView;

    invoke-static {v2}, Lcom/applovin/mediation/nativeAds/MaxNativeAdView;->c(Lcom/applovin/mediation/nativeAds/MaxNativeAdView;)V

    return-void

    :pswitch_127
    check-cast v2, Lcom/applovin/impl/sdk/b;

    invoke-static {v2}, Lcom/applovin/impl/sdk/b;->a(Lcom/applovin/impl/sdk/b;)V

    return-void

    :pswitch_12d
    check-cast v2, Lcom/applovin/impl/n4;

    invoke-static {v2}, Lcom/applovin/impl/n4;->k(Lcom/applovin/impl/n4;)V

    return-void

    :pswitch_133
    check-cast v2, Lcom/applovin/impl/l4;

    invoke-static {v2}, Lcom/applovin/impl/l4;->a(Lcom/applovin/impl/l4;)V

    return-void

    :pswitch_139
    check-cast v2, Landroid/content/SharedPreferences$Editor;

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void

    :pswitch_13f
    check-cast v2, Lcom/applovin/impl/adview/a;

    invoke-static {v2}, Lcom/applovin/impl/adview/a;->m(Lcom/applovin/impl/adview/a;)V

    return-void

    :pswitch_145
    check-cast v2, Landroidx/lifecycle/a0;

    iget-object v0, v2, Landroidx/lifecycle/a0;->f:Landroidx/lifecycle/t;

    iget v3, v2, Landroidx/lifecycle/a0;->b:I

    if-nez v3, :cond_154

    iput-boolean v1, v2, Landroidx/lifecycle/a0;->c:Z

    sget-object v3, Landroidx/lifecycle/k$a;->ON_PAUSE:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v3}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    :cond_154
    iget v3, v2, Landroidx/lifecycle/a0;->a:I

    if-nez v3, :cond_163

    iget-boolean v3, v2, Landroidx/lifecycle/a0;->c:Z

    if-eqz v3, :cond_163

    sget-object v3, Landroidx/lifecycle/k$a;->ON_STOP:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v3}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    iput-boolean v1, v2, Landroidx/lifecycle/a0;->d:Z

    :cond_163
    return-void

    :pswitch_164
    check-cast v2, Lah/q5;

    iget-object v0, v2, Lah/q5;->b:Lag/z;

    sget-object v2, Lcg/l;->q:Lcg/l;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v2

    sget-object v4, Ldc/u;->a:Ldc/u;

    if-eqz v2, :cond_180

    iget-object v2, v2, Lcg/w;->d:Lcg/r;

    check-cast v2, Lcg/t;

    if-eqz v2, :cond_180

    iget-object v2, v2, Lcg/t;->b:Ljava/util/List;

    if-nez v2, :cond_181

    :cond_180
    move-object v2, v4

    :cond_181
    sget-object v5, Lcg/l;->r:Lcg/l;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v5, v3}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v3

    if-eqz v3, :cond_198

    iget-object v3, v3, Lcg/w;->d:Lcg/r;

    check-cast v3, Lcg/t;

    if-eqz v3, :cond_198

    iget-object v3, v3, Lcg/t;->b:Ljava/util/List;

    if-nez v3, :cond_197

    goto :goto_198

    :cond_197
    move-object v4, v3

    :cond_198
    :goto_198
    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1a7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1bc

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lfg/c;

    new-instance v6, Lah/q5$a;

    invoke-direct {v6, v5, v1}, Lah/q5$a;-><init>(Lfg/c;Z)V

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1a7

    :cond_1bc
    invoke-static {v3}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-static {v1}, Ldc/a0;->c(I)I

    move-result v1

    const/16 v2, 0x10

    if-ge v1, v2, :cond_1ca

    const/16 v1, 0x10

    :cond_1ca
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5, v1}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_1d5
    if-ge v7, v1, :cond_1e8

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    move-object v9, v8

    check-cast v9, Lah/q5$a;

    invoke-virtual {v9}, Lah/q5$a;->a()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v5, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1d5

    :cond_1e8
    invoke-virtual {v0, v5}, Lag/z;->g(Ljava/util/Map;)V

    check-cast v4, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v4}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1fa
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_20f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lfg/c;

    new-instance v5, Lah/q5$a;

    invoke-direct {v5, v4, v6}, Lah/q5$a;-><init>(Lfg/c;Z)V

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1fa

    :cond_20f
    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-static {v3}, Ldc/a0;->c(I)I

    move-result v3

    if-ge v3, v2, :cond_21a

    goto :goto_21b

    :cond_21a
    move v2, v3

    :goto_21b
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_224
    if-ge v6, v2, :cond_237

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v6, v6, 0x1

    move-object v5, v4

    check-cast v5, Lah/q5$a;

    invoke-virtual {v5}, Lah/q5$a;->a()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_224

    :cond_237
    invoke-virtual {v0, v3}, Lag/z;->g(Ljava/util/Map;)V

    return-void

    nop

    :pswitch_data_23c
    .packed-switch 0x0
        :pswitch_164
        :pswitch_145
        :pswitch_13f
        :pswitch_139
        :pswitch_133
        :pswitch_12d
        :pswitch_127
        :pswitch_121
        :pswitch_11b
        :pswitch_fc
        :pswitch_f6
        :pswitch_11
    .end packed-switch
.end method
