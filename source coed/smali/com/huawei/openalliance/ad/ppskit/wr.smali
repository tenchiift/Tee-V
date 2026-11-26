###### Class com.huawei.openalliance.ad.ppskit.wr (com.huawei.openalliance.ad.ppskit.wr)
.class public Lcom/huawei/openalliance/ad/ppskit/wr;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/uu$a;


# static fields
.field private static final a:Ljava/lang/String; = "clickInfoFormatStrategy"

.field private static final b:Ljava/lang/String; = "__HW_SLD__"

.field private static final c:I = 0x0

.field private static final d:I = 0x1

.field private static final e:I = 0x2

.field private static final f:I = 0x3

.field private static final g:Ljava/lang/String; = "3"

.field private static final h:Ljava/lang/String; = "__HW_DENSITY__"

.field private static final i:Ljava/lang/String; = "__HW_W__"

.field private static final j:Ljava/lang/String; = "__HW_H__"

.field private static final k:Ljava/lang/String; = "__HW_DOWN_X__"

.field private static final l:Ljava/lang/String; = "__HW_DOWN_Y__"

.field private static final m:Ljava/lang/String; = "__HW_UP_X__"

.field private static final n:Ljava/lang/String; = "__HW_UP_Y__"


# instance fields
.field private o:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wr;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "clickInfoFormatStrategy"

    if-nez v0, :cond_149

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wr;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    if-nez v0, :cond_e

    goto/16 :goto_149

    :cond_e
    const-string v2, "click"

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_2c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wr;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v0

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    const-string v0, "event type not match click, is %s"

    invoke-static {v1, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p1

    :cond_2c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wr;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->ah()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v4, v3, [Ljava/lang/Object;

    aput-object v0, v4, v2

    const-string v0, "sld = %s"

    invoke-static {v1, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wr;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->ah()I

    move-result v0

    const-string v1, "__HW_SLD__"

    const/4 v4, 0x2

    if-eqz v0, :cond_53

    if-eq v0, v3, :cond_bb

    if-eq v0, v4, :cond_bb

    const/4 v5, 0x3

    if-eq v0, v5, :cond_bb

    goto/16 :goto_c9

    :cond_53
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wr;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->Y()I

    move-result v0

    const-string v5, "__HW_DOWN_X__"

    if-gez v0, :cond_5f

    move-object v0, v5

    goto :goto_69

    :cond_5f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wr;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->Y()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_69
    invoke-virtual {p1, v5, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wr;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->Z()I

    move-result v0

    const-string v5, "__HW_DOWN_Y__"

    if-gez v0, :cond_79

    move-object v0, v5

    goto :goto_83

    :cond_79
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wr;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->Z()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_83
    invoke-virtual {p1, v5, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wr;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->aj()I

    move-result v0

    const-string v5, "__HW_UP_X__"

    if-gez v0, :cond_93

    move-object v0, v5

    goto :goto_9d

    :cond_93
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wr;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->aj()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_9d
    invoke-virtual {p1, v5, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wr;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->ak()I

    move-result v0

    const-string v5, "__HW_UP_Y__"

    if-gez v0, :cond_ad

    move-object v0, v5

    goto :goto_b7

    :cond_ad
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wr;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->ak()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_b7
    invoke-virtual {p1, v5, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    :cond_bb
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wr;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->ah()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    :goto_c9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wr;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->ai()F

    move-result v0

    const/4 v5, 0x0

    const-string v6, "__HW_DENSITY__"

    cmpg-float v0, v0, v5

    if-gez v0, :cond_d8

    move-object v0, v6

    goto :goto_e2

    :cond_d8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wr;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->ai()F

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v0

    :goto_e2
    invoke-virtual {p1, v6, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wr;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->ah()I

    move-result v0

    const v5, -0x1b207

    if-ne v0, v5, :cond_f3

    move-object v0, v1

    goto :goto_f5

    :cond_f3
    const-string v0, "3"

    :goto_f5
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wr;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->aa()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_148

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v4, :cond_148

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\*"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    if-ne v1, v4, :cond_148

    aget-object v1, v0, v2

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->g(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_148

    aget-object v1, v0, v3

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->g(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_148

    aget-object v1, v0, v2

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->g(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "__HW_W__"

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    aget-object v0, v0, v3

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->g(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "__HW_H__"

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    :cond_148
    return-object p1

    :cond_149
    :goto_149
    const-string v0, "invalid para"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method
