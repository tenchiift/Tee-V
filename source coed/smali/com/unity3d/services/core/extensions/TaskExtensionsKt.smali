###### Class com.unity3d.services.core.extensions.TaskExtensionsKt (com.unity3d.services.core.extensions.TaskExtensionsKt)
.class public final Lcom/unity3d/services/core/extensions/TaskExtensionsKt;
.super Ljava/lang/Object;


# direct methods
.method public static final withRetry(JIDLjava/lang/Exception;Lpc/p;Lgc/d;)Ljava/lang/Object;
    .registers 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(JID",
            "Ljava/lang/Exception;",
            "Lpc/p<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Lgc/d<",
            "-TT;>;+",
            "Ljava/lang/Object;",
            ">;",
            "Lgc/d<",
            "-TT;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p7

    instance-of v1, v0, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;

    if-eqz v1, :cond_15

    move-object v1, v0

    check-cast v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;

    iget v2, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->label:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_15

    sub-int/2addr v2, v3

    iput v2, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->label:I

    goto :goto_1a

    :cond_15
    new-instance v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;

    invoke-direct {v1, v0}, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;-><init>(Lgc/d;)V

    :goto_1a
    iget-object v0, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->result:Ljava/lang/Object;

    iget v2, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->label:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    sget-object v5, Lhc/a;->a:Lhc/a;

    if-eqz v2, :cond_6f

    if-eq v2, v4, :cond_52

    if-ne v2, v3, :cond_4a

    iget v2, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->I$1:I

    iget-wide v6, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->D$0:D

    iget v8, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->I$0:I

    iget-wide v9, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->J$0:J

    iget-object v11, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->L$2:Ljava/lang/Object;

    check-cast v11, Lkotlin/jvm/internal/z;

    iget-object v12, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->L$1:Ljava/lang/Object;

    check-cast v12, Lpc/p;

    iget-object v13, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->L$0:Ljava/lang/Object;

    check-cast v13, Ljava/lang/Exception;

    invoke-static {v0}, Lcc/l;->a(Ljava/lang/Object;)V

    move-object v14, v13

    const/16 p7, 0x1

    move-object v13, v12

    move-object v12, v11

    move-wide v10, v9

    move v9, v8

    move-wide v7, v6

    move-object v6, v5

    goto/16 :goto_11b

    :cond_4a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_52
    iget v2, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->I$2:I

    iget v6, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->I$1:I

    iget-wide v7, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->D$0:D

    iget v9, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->I$0:I

    iget-wide v10, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->J$0:J

    iget-object v12, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->L$2:Ljava/lang/Object;

    check-cast v12, Lkotlin/jvm/internal/z;

    iget-object v13, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->L$1:Ljava/lang/Object;

    check-cast v13, Lpc/p;

    iget-object v14, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->L$0:Ljava/lang/Object;

    check-cast v14, Ljava/lang/Exception;

    :try_start_68
    invoke-static {v0}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_6b
    .catchall {:try_start_68 .. :try_end_6b} :catchall_6c

    goto :goto_b5

    :catchall_6c
    move-exception v0

    goto/16 :goto_c8

    :cond_6f
    invoke-static {v0}, Lcc/l;->a(Ljava/lang/Object;)V

    new-instance v0, Lkotlin/jvm/internal/z;

    invoke-direct {v0}, Lkotlin/jvm/internal/z;-><init>()V

    move-wide/from16 v6, p0

    iput-wide v6, v0, Lkotlin/jvm/internal/z;->a:J

    const/4 v2, 0x0

    move-wide/from16 v8, p3

    move-object/from16 v2, p5

    move-object/from16 v10, p6

    move-object v13, v0

    move-object v11, v1

    const/4 v12, 0x0

    move/from16 v1, p2

    :goto_87
    if-ge v12, v1, :cond_137

    :try_start_89
    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, v12}, Ljava/lang/Integer;-><init>(I)V

    iput-object v2, v11, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->L$0:Ljava/lang/Object;

    iput-object v10, v11, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->L$1:Ljava/lang/Object;

    iput-object v13, v11, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->L$2:Ljava/lang/Object;

    iput-wide v6, v11, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->J$0:J

    iput v1, v11, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->I$0:I

    iput-wide v8, v11, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->D$0:D

    iput v12, v11, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->I$1:I

    iput v12, v11, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->I$2:I

    iput v4, v11, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->label:I

    invoke-interface {v10, v0, v11}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_a4
    .catchall {:try_start_89 .. :try_end_a4} :catchall_bb

    if-ne v0, v5, :cond_a9

    move-object v6, v5

    goto/16 :goto_11a

    :cond_a9
    move-object v14, v2

    move v2, v12

    move-object v12, v13

    move-object v13, v10

    move-wide/from16 v16, v8

    move v9, v1

    move-object v1, v11

    move-wide v10, v6

    move-wide/from16 v7, v16

    move v6, v2

    :goto_b5
    move/from16 v16, v6

    move v6, v2

    move/from16 v2, v16

    goto :goto_d1

    :catchall_bb
    move-exception v0

    move-object v14, v2

    move v2, v12

    move-object v12, v13

    move-object v13, v10

    move-wide/from16 v16, v8

    move v9, v1

    move-object v1, v11

    move-wide v10, v6

    move-wide/from16 v7, v16

    move v6, v2

    :goto_c8
    new-instance v15, Lcc/k$a;

    invoke-direct {v15, v0}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    move v0, v6

    move v6, v2

    move v2, v0

    move-object v0, v15

    :goto_d1
    nop

    instance-of v15, v0, Lcc/k$a;

    if-nez v15, :cond_da

    invoke-static {v0}, Lcc/l;->a(Ljava/lang/Object;)V

    return-object v0

    :cond_da
    if-eqz v15, :cond_127

    invoke-static {v0}, Lcc/k;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    instance-of v15, v0, Lcom/unity3d/services/core/extensions/AbortRetryException;

    if-nez v15, :cond_126

    add-int/2addr v6, v4

    if-eq v6, v9, :cond_125

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "Unity Ads init: retrying in "

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object v6, v5

    const/16 p7, 0x1

    iget-wide v4, v12, Lkotlin/jvm/internal/z;->a:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " milliseconds"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/unity3d/services/core/log/DeviceLog;->debug(Ljava/lang/String;)V

    iget-wide v4, v12, Lkotlin/jvm/internal/z;->a:J

    iput-object v14, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->L$0:Ljava/lang/Object;

    iput-object v13, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->L$1:Ljava/lang/Object;

    iput-object v12, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->L$2:Ljava/lang/Object;

    iput-wide v10, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->J$0:J

    iput v9, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->I$0:I

    iput-wide v7, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->D$0:D

    iput v2, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->I$1:I

    iput v3, v1, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->label:I

    invoke-static {v4, v5, v1}, Lzc/m0;->a(JLic/c;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v6, :cond_11b

    :goto_11a
    return-object v6

    :cond_11b
    :goto_11b
    long-to-double v4, v10

    mul-double v4, v4, v7

    double-to-long v4, v4

    iput-wide v4, v12, Lkotlin/jvm/internal/z;->a:J

    :goto_121
    move-object v0, v1

    move v1, v9

    move-wide v8, v7

    goto :goto_12b

    :cond_125
    throw v14

    :cond_126
    throw v0

    :cond_127
    move-object v6, v5

    const/16 p7, 0x1

    goto :goto_121

    :goto_12b
    add-int/lit8 v2, v2, 0x1

    move-object v5, v6

    move-wide v6, v10

    move-object v10, v13

    const/4 v4, 0x1

    move-object v11, v0

    move-object v13, v12

    move v12, v2

    move-object v2, v14

    goto/16 :goto_87

    :cond_137
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Unknown exception from withRetry"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static synthetic withRetry$default(JIDLjava/lang/Exception;Lpc/p;Lgc/d;ILjava/lang/Object;)Ljava/lang/Object;
    .registers 10

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_6

    const-wide/16 p0, 0x1388

    :cond_6
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_b

    const/4 p2, 0x6

    :cond_b
    and-int/lit8 p8, p8, 0x4

    if-eqz p8, :cond_11

    const-wide/high16 p3, 0x4000000000000000L    # 2.0

    :cond_11
    move-object p8, p6

    move-object p9, p7

    move-object p7, p5

    move-wide p5, p3

    move p4, p2

    move-wide p2, p0

    invoke-static/range {p2 .. p9}, Lcom/unity3d/services/core/extensions/TaskExtensionsKt;->withRetry(JIDLjava/lang/Exception;Lpc/p;Lgc/d;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

###### Class com.unity3d.services.core.extensions.TaskExtensionsKt.AnonymousClass1 (com.unity3d.services.core.extensions.TaskExtensionsKt$withRetry$1)
.class final Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lic/c;"
    }
.end annotation

.annotation runtime Lic/e;
    c = "com.unity3d.services.core.extensions.TaskExtensionsKt"
    f = "TaskExtensions.kt"
    l = {
        0x11,
        0x1e
    }
    m = "withRetry"
.end annotation


# instance fields
.field D$0:D

.field I$0:I

.field I$1:I

.field I$2:I

.field J$0:J

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lgc/d;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "-",
            "Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    iput-object p1, p0, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/unity3d/services/core/extensions/TaskExtensionsKt$withRetry$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    move-object v7, p0

    invoke-static/range {v0 .. v7}, Lcom/unity3d/services/core/extensions/TaskExtensionsKt;->withRetry(JIDLjava/lang/Exception;Lpc/p;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
