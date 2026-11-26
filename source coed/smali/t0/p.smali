###### Class t0.p (t0.p)
.class public final Lt0/p;
.super Ljava/lang/Object;


# instance fields
.field public a:Landroid/view/ViewParent;

.field public b:Landroid/view/ViewParent;

.field public final c:Landroid/view/ViewGroup;

.field public d:Z

.field public e:[I


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt0/p;->c:Landroid/view/ViewGroup;

    return-void
.end method


# virtual methods
.method public final a(FFZ)Z
    .registers 7

    iget-boolean v0, p0, Lt0/p;->d:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2b

    invoke-virtual {p0, v1}, Lt0/p;->e(I)Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_2b

    iget-object v2, p0, Lt0/p;->c:Landroid/view/ViewGroup;

    :try_start_d
    invoke-interface {v0, v2, p1, p2, p3}, Landroid/view/ViewParent;->onNestedFling(Landroid/view/View;FFZ)Z

    move-result p1
    :try_end_11
    .catch Ljava/lang/AbstractMethodError; {:try_start_d .. :try_end_11} :catch_12

    return p1

    :catch_12
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "ViewParent "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, " does not implement interface method onNestedFling"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "ViewParentCompat"

    invoke-static {p3, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2b
    return v1
.end method

.method public final b(FF)Z
    .registers 6

    iget-boolean v0, p0, Lt0/p;->d:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2b

    invoke-virtual {p0, v1}, Lt0/p;->e(I)Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_2b

    iget-object v2, p0, Lt0/p;->c:Landroid/view/ViewGroup;

    :try_start_d
    invoke-interface {v0, v2, p1, p2}, Landroid/view/ViewParent;->onNestedPreFling(Landroid/view/View;FF)Z

    move-result p1
    :try_end_11
    .catch Ljava/lang/AbstractMethodError; {:try_start_d .. :try_end_11} :catch_12

    return p1

    :catch_12
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "ViewParent "

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " does not implement interface method onNestedPreFling"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "ViewParentCompat"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2b
    return v1
.end method

.method public final c(III[I[I)Z
    .registers 18

    move v6, p3

    move-object/from16 v7, p5

    iget-boolean v0, p0, Lt0/p;->d:Z

    const/4 v8, 0x0

    if-eqz v0, :cond_85

    invoke-virtual {p0, p3}, Lt0/p;->e(I)Landroid/view/ViewParent;

    move-result-object v1

    if-nez v1, :cond_10

    goto/16 :goto_85

    :cond_10
    const/4 v9, 0x1

    if-nez p1, :cond_1d

    if-eqz p2, :cond_16

    goto :goto_1d

    :cond_16
    if-eqz v7, :cond_85

    aput v8, v7, v8

    aput v8, v7, v9

    return v8

    :cond_1d
    :goto_1d
    iget-object v2, p0, Lt0/p;->c:Landroid/view/ViewGroup;

    if-eqz v7, :cond_2b

    invoke-virtual {v2, v7}, Landroid/view/View;->getLocationInWindow([I)V

    aget v0, v7, v8

    aget v3, v7, v9

    move v10, v0

    move v11, v3

    goto :goto_2d

    :cond_2b
    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_2d
    if-nez p4, :cond_3c

    iget-object v0, p0, Lt0/p;->e:[I

    if-nez v0, :cond_38

    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lt0/p;->e:[I

    :cond_38
    iget-object v0, p0, Lt0/p;->e:[I

    move-object v5, v0

    goto :goto_3e

    :cond_3c
    move-object/from16 v5, p4

    :goto_3e
    aput v8, v5, v8

    aput v8, v5, v9

    instance-of v0, v1, Lt0/q;

    if-eqz v0, :cond_4e

    check-cast v1, Lt0/q;

    move v3, p1

    move v4, p2

    invoke-interface/range {v1 .. v6}, Lt0/q;->k(Landroid/view/View;II[II)V

    goto :goto_6d

    :cond_4e
    if-nez p3, :cond_6d

    :try_start_50
    invoke-interface {v1, v2, p1, p2, v5}, Landroid/view/ViewParent;->onNestedPreScroll(Landroid/view/View;II[I)V
    :try_end_53
    .catch Ljava/lang/AbstractMethodError; {:try_start_50 .. :try_end_53} :catch_54

    goto :goto_6d

    :catch_54
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ViewParent "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " does not implement interface method onNestedPreScroll"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "ViewParentCompat"

    invoke-static {v3, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_6d
    :goto_6d
    if-eqz v7, :cond_7c

    invoke-virtual {v2, v7}, Landroid/view/View;->getLocationInWindow([I)V

    aget v0, v7, v8

    sub-int/2addr v0, v10

    aput v0, v7, v8

    aget v0, v7, v9

    sub-int/2addr v0, v11

    aput v0, v7, v9

    :cond_7c
    aget v0, v5, v8

    if-nez v0, :cond_84

    aget v0, v5, v9

    if-eqz v0, :cond_85

    :cond_84
    const/4 v8, 0x1

    :cond_85
    :goto_85
    return v8
.end method

.method public final d(IIII[II[I)Z
    .registers 22

    move-object/from16 v1, p5

    move/from16 v8, p6

    iget-boolean v0, p0, Lt0/p;->d:Z

    const/4 v10, 0x0

    if-eqz v0, :cond_ae

    invoke-virtual {p0, v8}, Lt0/p;->e(I)Landroid/view/ViewParent;

    move-result-object v2

    if-nez v2, :cond_11

    goto/16 :goto_ae

    :cond_11
    const/4 v11, 0x1

    if-nez p1, :cond_22

    if-nez p2, :cond_22

    if-nez p3, :cond_22

    if-eqz p4, :cond_1b

    goto :goto_22

    :cond_1b
    if-eqz v1, :cond_ae

    aput v10, v1, v10

    aput v10, v1, v11

    return v10

    :cond_22
    :goto_22
    iget-object v3, p0, Lt0/p;->c:Landroid/view/ViewGroup;

    if-eqz v1, :cond_30

    invoke-virtual {v3, v1}, Landroid/view/View;->getLocationInWindow([I)V

    aget v0, v1, v10

    aget v4, v1, v11

    move v12, v0

    move v13, v4

    goto :goto_32

    :cond_30
    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_32
    if-nez p7, :cond_45

    iget-object v0, p0, Lt0/p;->e:[I

    if-nez v0, :cond_3d

    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lt0/p;->e:[I

    :cond_3d
    iget-object v0, p0, Lt0/p;->e:[I

    aput v10, v0, v10

    aput v10, v0, v11

    move-object v9, v0

    goto :goto_47

    :cond_45
    move-object/from16 v9, p7

    :goto_47
    instance-of v0, v2, Lt0/r;

    if-eqz v0, :cond_58

    check-cast v2, Lt0/r;

    move v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    invoke-interface/range {v2 .. v9}, Lt0/r;->m(Landroid/view/View;IIIII[I)V

    goto :goto_9e

    :cond_58
    aget v0, v9, v10

    add-int v0, v0, p3

    aput v0, v9, v10

    aget v0, v9, v11

    add-int v0, v0, p4

    aput v0, v9, v11

    instance-of v0, v2, Lt0/q;

    if-eqz v0, :cond_77

    check-cast v2, Lt0/q;

    move v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p6

    invoke-interface/range {v2 .. v8}, Lt0/q;->n(Landroid/view/View;IIIII)V

    goto :goto_9e

    :cond_77
    if-nez p6, :cond_9e

    move v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    :try_start_80
    invoke-interface/range {v2 .. v7}, Landroid/view/ViewParent;->onNestedScroll(Landroid/view/View;IIII)V
    :try_end_83
    .catch Ljava/lang/AbstractMethodError; {:try_start_80 .. :try_end_83} :catch_84

    goto :goto_9e

    :catch_84
    move-exception v0

    move-object p1, v0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "ViewParent "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " does not implement interface method onNestedScroll"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ViewParentCompat"

    invoke-static {v2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_9e
    :goto_9e
    if-eqz v1, :cond_ad

    invoke-virtual {v3, v1}, Landroid/view/View;->getLocationInWindow([I)V

    aget p1, v1, v10

    sub-int/2addr p1, v12

    aput p1, v1, v10

    aget p1, v1, v11

    sub-int/2addr p1, v13

    aput p1, v1, v11

    :cond_ad
    return v11

    :cond_ae
    :goto_ae
    return v10
.end method

.method public final e(I)Landroid/view/ViewParent;
    .registers 3

    if-eqz p1, :cond_a

    const/4 v0, 0x1

    if-eq p1, v0, :cond_7

    const/4 p1, 0x0

    return-object p1

    :cond_7
    iget-object p1, p0, Lt0/p;->b:Landroid/view/ViewParent;

    return-object p1

    :cond_a
    iget-object p1, p0, Lt0/p;->a:Landroid/view/ViewParent;

    return-object p1
.end method

.method public final f(I)Z
    .registers 2

    invoke-virtual {p0, p1}, Lt0/p;->e(I)Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public final g(II)Z
    .registers 14

    invoke-virtual {p0, p2}, Lt0/p;->f(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_9

    goto/16 :goto_73

    :cond_9
    iget-boolean v0, p0, Lt0/p;->d:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_80

    iget-object v0, p0, Lt0/p;->c:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    move-object v4, v0

    :goto_15
    if-eqz v3, :cond_80

    instance-of v5, v3, Lt0/q;

    const-string v6, "ViewParent "

    const-string v7, "ViewParentCompat"

    if-eqz v5, :cond_27

    move-object v8, v3

    check-cast v8, Lt0/q;

    invoke-interface {v8, v4, v0, p1, p2}, Lt0/q;->o(Landroid/view/View;Landroid/view/View;II)Z

    move-result v8

    goto :goto_44

    :cond_27
    if-nez p2, :cond_43

    :try_start_29
    invoke-interface {v3, v4, v0, p1}, Landroid/view/ViewParent;->onStartNestedScroll(Landroid/view/View;Landroid/view/View;I)Z

    move-result v8
    :try_end_2d
    .catch Ljava/lang/AbstractMethodError; {:try_start_29 .. :try_end_2d} :catch_2e

    goto :goto_44

    :catch_2e
    move-exception v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, " does not implement interface method onStartNestedScroll"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v9, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_43
    const/4 v8, 0x0

    :goto_44
    if-eqz v8, :cond_74

    if-eqz p2, :cond_4e

    if-eq p2, v1, :cond_4b

    goto :goto_50

    :cond_4b
    iput-object v3, p0, Lt0/p;->b:Landroid/view/ViewParent;

    goto :goto_50

    :cond_4e
    iput-object v3, p0, Lt0/p;->a:Landroid/view/ViewParent;

    :goto_50
    if-eqz v5, :cond_58

    check-cast v3, Lt0/q;

    invoke-interface {v3, v4, v0, p1, p2}, Lt0/q;->j(Landroid/view/View;Landroid/view/View;II)V

    goto :goto_73

    :cond_58
    if-nez p2, :cond_73

    :try_start_5a
    invoke-interface {v3, v4, v0, p1}, Landroid/view/ViewParent;->onNestedScrollAccepted(Landroid/view/View;Landroid/view/View;I)V
    :try_end_5d
    .catch Ljava/lang/AbstractMethodError; {:try_start_5a .. :try_end_5d} :catch_5e

    goto :goto_73

    :catch_5e
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " does not implement interface method onNestedScrollAccepted"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v7, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_73
    :goto_73
    return v1

    :cond_74
    instance-of v5, v3, Landroid/view/View;

    if-eqz v5, :cond_7b

    move-object v4, v3

    check-cast v4, Landroid/view/View;

    :cond_7b
    invoke-interface {v3}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    goto :goto_15

    :cond_80
    return v2
.end method

.method public final h(I)V
    .registers 6

    invoke-virtual {p0, p1}, Lt0/p;->e(I)Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_3d

    instance-of v1, v0, Lt0/q;

    iget-object v2, p0, Lt0/p;->c:Landroid/view/ViewGroup;

    if-eqz v1, :cond_12

    check-cast v0, Lt0/q;

    invoke-interface {v0, p1, v2}, Lt0/q;->i(ILandroid/view/View;)V

    goto :goto_31

    :cond_12
    if-nez p1, :cond_31

    :try_start_14
    invoke-interface {v0, v2}, Landroid/view/ViewParent;->onStopNestedScroll(Landroid/view/View;)V
    :try_end_17
    .catch Ljava/lang/AbstractMethodError; {:try_start_14 .. :try_end_17} :catch_18

    goto :goto_31

    :catch_18
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ViewParent "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " does not implement interface method onStopNestedScroll"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ViewParentCompat"

    invoke-static {v2, v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_31
    :goto_31
    const/4 v0, 0x0

    if-eqz p1, :cond_3b

    const/4 v1, 0x1

    if-eq p1, v1, :cond_38

    goto :goto_3d

    :cond_38
    iput-object v0, p0, Lt0/p;->b:Landroid/view/ViewParent;

    goto :goto_3d

    :cond_3b
    iput-object v0, p0, Lt0/p;->a:Landroid/view/ViewParent;

    :cond_3d
    :goto_3d
    return-void
.end method
