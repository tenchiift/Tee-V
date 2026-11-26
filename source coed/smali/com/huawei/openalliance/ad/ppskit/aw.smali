###### Class com.huawei.openalliance.ad.ppskit.aw (com.huawei.openalliance.ad.ppskit.aw)
.class public Lcom/huawei/openalliance/ad/ppskit/aw;
.super Lcom/huawei/openalliance/ad/ppskit/aq;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/bd;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 8

    const-string v0, "AnalysisReport"

    const-string v1, "report dialog action:"

    :try_start_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p3, :cond_1d

    const-string p1, "reportDialogActionEvent, contentRecord is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_1b
    move-exception p1

    goto :goto_4e

    :cond_1d
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aj()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->c:Ljava/lang/String;

    invoke-virtual {p0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/aq;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_2a

    return-void

    :cond_2a
    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_36

    invoke-virtual {v1, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    :cond_36
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v2

    invoke-static {p4, v2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v2

    invoke-direct {p2, p4, v2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    const/4 p3, 0x0

    const/4 p4, 0x1

    invoke-virtual {p2, p1, v1, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_4d
    .catchall {:try_start_4 .. :try_end_4d} :catchall_1b

    return-void

    :goto_4e
    const-string p2, "reportDialogActionEvent:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method public a(IILcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 8

    const-string v0, "AnalysisReport"

    if-nez p3, :cond_c

    :try_start_4
    const-string p1, "onDownloadClick, contentRecord is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_4a

    :cond_c
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aj()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->c:Ljava/lang/String;

    invoke-virtual {p0, p3}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_19

    return-void

    :cond_19
    const-string v2, "14"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TouchPoint;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p1, p2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TouchPoint;-><init>(IILjava/lang/String;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v2

    invoke-static {p2, v2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v2

    invoke-direct {p1, p2, v2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    const/4 v2, 0x1

    invoke-virtual {p1, p2, v1, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_49
    .catchall {:try_start_4 .. :try_end_49} :catchall_a

    return-void

    :goto_4a
    const-string p2, "onDownloadClick:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v0

    const-string v1, "18"

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 12

    const-string v0, "AnalysisReport"

    const-string v1, "127"

    const-string v2, "128"

    const-string v3, "129"

    const-string v4, "130"

    const-string v5, "adType is "

    :try_start_c
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v6

    if-nez v6, :cond_13

    return-void

    :cond_13
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v7

    const v8, 0xbe4e

    if-eq v7, v8, :cond_40

    packed-switch v7, :pswitch_data_80

    goto :goto_49

    :pswitch_20
    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_49

    invoke-virtual {v6, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    goto :goto_49

    :catchall_2a
    move-exception p1

    goto :goto_79

    :pswitch_2c
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_49

    invoke-virtual {v6, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    goto :goto_49

    :pswitch_36
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_49

    invoke-virtual {v6, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    goto :goto_49

    :cond_40
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_49

    invoke-virtual {v6, v4}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    :cond_49
    :goto_49
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/am;->v()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/am;->v()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v2

    invoke-direct {p2, v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {p2, p1, v6, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_78
    .catchall {:try_start_c .. :try_end_78} :catchall_2a

    return-void

    :goto_79
    const-string p2, "onRewardAdPopUpReport:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    nop

    :pswitch_data_80
    .packed-switch 0xbe36
        :pswitch_36
        :pswitch_2c
        :pswitch_20
    .end packed-switch
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)V
    .registers 7

    const-string v0, "AnalysisReport"

    if-nez p1, :cond_c

    :try_start_4
    const-string p1, "onLandPageOpen, contentRecord is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_69

    :cond_c
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    const-string v2, "109"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->L(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->z()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/Integer;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ak()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->u(Ljava/lang/String;)V

    if-eqz p2, :cond_4c

    const-string p2, "1"

    goto :goto_4e

    :cond_4c
    const-string p2, "0"

    :goto_4e
    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->O(Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v3

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v3

    invoke-direct {p2, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {p2, p1, v1, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_68
    .catchall {:try_start_4 .. :try_end_68} :catchall_a

    return-void

    :goto_69
    const-string p2, "onLandPageOpen:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Lha/z;)V
    .registers 12

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "AnalysisReport"

    if-nez p1, :cond_f

    :try_start_6
    const-string p1, "onPrivacyStatementOpen, privacyInfo is null"

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_c
    move-exception v0

    move-object p1, v0

    goto :goto_67

    :cond_f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v6

    if-nez v6, :cond_1c

    return-void

    :cond_1c
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_2d

    const-string v0, "onPrivacyStatementOpen, type: %s"

    iget-object v4, p1, Lha/z;->a:Ljava/lang/String;

    new-array v5, v2, [Ljava/lang/Object;

    aput-object v4, v5, v1

    invoke-static {v3, v0, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2d
    const-string v0, "120"

    invoke-virtual {v6, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    iget-object v0, p1, Lha/z;->a:Ljava/lang/String;

    invoke-virtual {v6, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->at(Ljava/lang/String;)V

    iget-object v0, p1, Lha/z;->b:Ljava/lang/String;

    invoke-virtual {v6, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->au(Ljava/lang/String;)V

    iget-wide v4, p1, Lha/z;->c:J

    invoke-virtual {v6, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/am;->q(J)V

    iget-wide v4, p1, Lha/z;->d:J

    invoke-virtual {v6, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/am;->r(J)V

    iget-object v0, p1, Lha/z;->e:Ljava/lang/String;

    invoke-virtual {v6, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->av(Ljava/lang/String;)V

    iget-object p1, p1, Lha/z;->f:Ljava/lang/String;

    invoke-virtual {v6, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->aw(Ljava/lang/String;)V

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/wn;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/wn;-><init>(Landroid/content/Context;)V

    invoke-direct {v4, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x1

    const/4 v9, 0x1

    const/4 v7, 0x1

    invoke-virtual/range {v4 .. v9}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZZ)V
    :try_end_66
    .catchall {:try_start_6 .. :try_end_66} :catchall_c

    return-void

    :goto_67
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p1, v0, v1

    const-string p1, "onPrivacyStatementOpen\uff1a%s"

    invoke-static {v3, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 6

    :try_start_0
    const-string v0, ""

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    const-string v1, "69"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-direct {p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {p1, v1, v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_22
    .catchall {:try_start_0 .. :try_end_22} :catchall_23

    return-void

    :catchall_23
    move-exception p1

    const-string v0, "AnalysisReport"

    const-string v1, "onActiveAppFromBackBtn:"

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 7

    const-string v0, "AnalysisReport"

    if-nez p2, :cond_c

    :try_start_4
    const-string p1, "onAppointFailed, contentRecord is null."

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_4f

    :cond_c
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_13

    return-void

    :cond_13
    const-string v2, "93"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->L(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p2

    invoke-static {v3, p2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p2

    invoke-direct {v2, v3, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 p2, 0x0

    invoke-virtual {v2, p1, v1, p2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_4e
    .catchall {:try_start_4 .. :try_end_4e} :catchall_a

    return-void

    :goto_4f
    const-string p2, "onAppointSuccess:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V
    .registers 7

    const-string v0, "AnalysisReport"

    if-nez p2, :cond_c

    :try_start_4
    const-string p1, "onAppointFailed, contentRecord is null."

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_52

    :cond_c
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_13

    return-void

    :cond_13
    const-string v2, "94"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->L(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p2

    invoke-static {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p2

    invoke-direct {p3, v2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 p2, 0x0

    invoke-virtual {p3, p1, v1, p2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_51
    .catchall {:try_start_4 .. :try_end_51} :catchall_a

    return-void

    :goto_52
    const-string p2, "onAppointSuccess:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 5

    const-string v0, "64"

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;Lcom/huawei/openalliance/ad/ppskit/vn;)V
    .registers 12

    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;->a()Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_d
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_ba

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/aq;->a(Ljava/lang/String;Z)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v2

    if-nez v2, :cond_21

    return-void

    :cond_21
    const-string v3, "66"

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    const-string v3, "yyyy-MM-dd HH:mm:ss.SSSZ"

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Ljava/lang/String;)Ljava/text/SimpleDateFormat;

    move-result-object v3

    new-instance v4, Ljava/util/Date;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->e()J

    move-result-wide v5

    invoke-direct {v4, v5, v6}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v3, v4}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->b(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->g()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->I(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->C(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->D(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->c()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->b(I)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->d()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->j()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->F(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->i()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_8d

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/xs;->a()Lcom/huawei/openalliance/ad/ppskit/utils/be;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/be;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v3

    if-eqz v3, :cond_92

    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    :goto_87
    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->G(Ljava/lang/String;)V

    goto :goto_92

    :catchall_8b
    move-exception p1

    goto :goto_ca

    :cond_8d
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->i()Ljava/lang/String;

    move-result-object v3

    goto :goto_87

    :cond_92
    :goto_92
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->h()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_9f

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->K(Ljava/lang/String;)V

    :cond_9f
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->J(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ao;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ks;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/ks;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->E(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_d

    :cond_ba
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    const/4 v1, -0x1

    invoke-static {p3, v1}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v1

    invoke-direct {p2, p3, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p2, p1, v0, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Ljava/util/List;Lcom/huawei/openalliance/ad/ppskit/vn;)V
    :try_end_c9
    .catchall {:try_start_0 .. :try_end_c9} :catchall_8b

    return-void

    :goto_ca
    const-string p2, "AnalysisReport"

    const-string p3, "onApiStatisticsReport:"

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 5

    const/4 v0, 0x0

    invoke-direct {p0, p2, p1, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_2
    invoke-virtual {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/aq;->a(Ljava/lang/String;Z)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v2

    if-nez v2, :cond_9

    return-void

    :cond_9
    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    invoke-virtual {v2, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    invoke-virtual {v2, p5}, Lcom/huawei/openalliance/ad/ppskit/am;->B(Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    new-instance p4, Lcom/huawei/openalliance/ad/ppskit/wn;

    invoke-direct {p4, p3}, Lcom/huawei/openalliance/ad/ppskit/wn;-><init>(Landroid/content/Context;)V

    invoke-direct {p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p2, p1, v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_27
    .catchall {:try_start_2 .. :try_end_27} :catchall_28

    return-void

    :catchall_28
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v1, [Ljava/lang/Object;

    aput-object p1, p2, v0

    const-string p1, "AnalysisReport"

    const-string p3, "onDbSizeReport ex: %s"

    invoke-static {p1, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v0

    const-string v1, "17"

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 7

    const-string v0, "AnalysisReport"

    if-nez p1, :cond_c

    :try_start_4
    const-string p1, "onLandingOpenAppDialogCancel, data is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_34

    :cond_c
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_13

    return-void

    :cond_13
    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    const-string p2, "1"

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v3

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v3

    invoke-direct {p2, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {p2, p1, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_33
    .catchall {:try_start_4 .. :try_end_33} :catchall_a

    return-void

    :goto_34
    const-string p2, "onLandPagePopUpReport:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V
    .registers 7

    const-string v0, "AnalysisReport"

    if-nez p2, :cond_c

    :try_start_4
    const-string p1, "onCancelAppointmentSuccess, contentRecord is null."

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_52

    :cond_c
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_13

    return-void

    :cond_13
    const-string v2, "95"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->L(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p2

    invoke-static {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p2

    invoke-direct {p3, v2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 p2, 0x0

    invoke-virtual {p3, p1, v1, p2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_51
    .catchall {:try_start_4 .. :try_end_51} :catchall_a

    return-void

    :goto_52
    const-string p2, "onCancelAppointmentSuccess:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 8

    const-string v0, "AnalysisReport"

    if-nez p2, :cond_c

    :try_start_4
    const-string p1, "onAppNotificationOperateAction, contentRecord is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_39

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/aq;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_13

    return-void

    :cond_13
    const-string v2, "70"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_21

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    :cond_21
    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v3

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v3

    invoke-direct {p3, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    const/4 p2, 0x0

    const/4 v2, 0x1

    invoke-virtual {p3, p1, v1, p2, v2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_38
    .catchall {:try_start_4 .. :try_end_38} :catchall_a

    return-void

    :goto_39
    const-string p2, "onAppNotificationOperateAction:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 7

    const-string v0, "AnalysisReport"

    if-nez p1, :cond_c

    :try_start_4
    const-string p1, "onLandingOpenAppDialogAccept, data is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_31

    :cond_c
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_13

    return-void

    :cond_13
    const-string v2, "61"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v4

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v2, p1, v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_30
    .catchall {:try_start_4 .. :try_end_30} :catchall_a

    return-void

    :goto_31
    const-string v1, "onLandingOpenAppDialogAcceptError:"

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 7

    const-string v0, "AnalysisReport"

    if-nez p1, :cond_c

    :try_start_4
    const-string p1, "reportInstallPopUpEvent, data is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_3d

    :cond_c
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_13

    return-void

    :cond_13
    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->L(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v3

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v3

    invoke-direct {p2, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {p2, p1, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_3c
    .catchall {:try_start_4 .. :try_end_3c} :catchall_a

    return-void

    :goto_3d
    const-string p2, "reportInstallPopUpEvent:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public c(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V
    .registers 7

    const-string v0, "AnalysisReport"

    if-nez p2, :cond_c

    :try_start_4
    const-string p1, "onCancelAppointmentFailed, contentRecord is null."

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_52

    :cond_c
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_13

    return-void

    :cond_13
    const-string v2, "96"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->L(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p2

    invoke-static {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p2

    invoke-direct {p3, v2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 p2, 0x0

    invoke-virtual {p3, p1, v1, p2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_51
    .catchall {:try_start_4 .. :try_end_51} :catchall_a

    return-void

    :goto_52
    const-string p2, "onCancelAppointmentFailed:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public c(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 9

    const-string v0, "AnalysisReport"

    if-nez p2, :cond_c

    :try_start_4
    const-string p1, "onFeedbackAction, contentRecord is null."

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_5b

    :cond_c
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_13

    return-void

    :cond_13
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_24

    const-string v2, "onFeedbackAction, extraStr1: %s"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p3, v4, v3

    invoke-static {v0, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_24
    const-string v2, "157"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->L(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p2

    invoke-static {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p2

    invoke-direct {p3, v2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p3, p1, v1, v3, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_5a
    .catchall {:try_start_4 .. :try_end_5a} :catchall_a

    return-void

    :goto_5b
    const-string p2, "onFeedbackAction:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public d(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 7

    const-string v0, "AnalysisReport"

    if-nez p1, :cond_c

    :try_start_4
    const-string p1, "onLandingOpenAppDialogCancel, data is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_31

    :cond_c
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_13

    return-void

    :cond_13
    const-string v2, "62"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v4

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v2, p1, v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_30
    .catchall {:try_start_4 .. :try_end_30} :catchall_a

    return-void

    :goto_31
    const-string v1, "onLandingOpenAppDialogCancelError:"

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
