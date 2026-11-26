###### Class com.huawei.hms.ads.ie (com.huawei.hms.ads.ie)
.class public Lcom/huawei/hms/ads/ie;
.super Lcom/huawei/hms/ads/fz;

# interfaces
.implements Lcom/huawei/hms/ads/ir;


# static fields
.field private static final V:Ljava/lang/String; = "ie"


# instance fields
.field private B:Lcom/huawei/openalliance/ad/views/PPSNativeView$e;

.field private I:Landroid/content/Context;

.field private Z:Lcom/huawei/openalliance/ad/inter/data/m;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/hms/ads/jy;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/hms/ads/fz;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/ie;->I:Landroid/content/Context;

    invoke-virtual {p0, p2}, Lcom/huawei/hms/ads/fz;->Code(Lcom/huawei/hms/ads/gb;)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/uriaction/q;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;Ljava/lang/Integer;)V
    .registers 13

    iget-object v0, p0, Lcom/huawei/hms/ads/ie;->I:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/uriaction/q;->I()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/b;->Code(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bb;->V(Lcom/huawei/hms/ads/gb;)[I

    move-result-object v8

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v6, p2

    invoke-static/range {v0 .. v8}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;ILcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;Ljava/lang/String;[I)V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/ie;->I:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

.method public Code(JI)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/ie;->I:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v1, p1, p2, p3}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;JI)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/m;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ie;->Z:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p1

    :goto_8
    iput-object p1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-void

    :cond_b
    const/4 p1, 0x0

    goto :goto_8
.end method

.method public Code(Lcom/huawei/openalliance/ad/views/PPSNativeView$e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ie;->B:Lcom/huawei/openalliance/ad/views/PPSNativeView$e;

    return-void
.end method

.method public Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V
    .registers 11

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->B()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/ie;->Z:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v1, :cond_25

    sget-object v2, Lcom/huawei/hms/ads/ie;->V:Ljava/lang/String;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/c;->n()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/hms/ads/ie;->Z:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/inter/data/c;->L()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    const/4 v1, 0x1

    aput-object v3, v4, v1

    const/4 v1, 0x2

    aput-object v0, v4, v1

    const-string v1, "slotId: %s, contentId: %s, slot pos: %s"

    invoke-static {v2, v1, v4}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_25
    new-instance v1, Lcom/huawei/hms/ads/jg$a;

    invoke-direct {v1}, Lcom/huawei/hms/ads/jg$a;-><init>()V

    if-eqz p4, :cond_37

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-virtual {v1, p4}, Lcom/huawei/hms/ads/jg$a;->V(Ljava/lang/Long;)Lcom/huawei/hms/ads/jg$a;

    :cond_37
    invoke-virtual {v1, p1}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/Long;)Lcom/huawei/hms/ads/jg$a;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/Integer;)Lcom/huawei/hms/ads/jg$a;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/huawei/hms/ads/jg$a;->V(Ljava/lang/Integer;)Lcom/huawei/hms/ads/jg$a;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/huawei/hms/ads/jg$a;->I(Ljava/lang/String;)Lcom/huawei/hms/ads/jg$a;

    move-result-object p1

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/b;->Code(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/String;)Lcom/huawei/hms/ads/jg$a;

    iget-object p1, p0, Lcom/huawei/hms/ads/ie;->I:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/jg$a;->Code()Lcom/huawei/hms/ads/jg;

    move-result-object p3

    invoke-static {p1, p2, p3}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/hms/ads/jg;)V

    return-void
.end method

.method public Code(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/ie;->I:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2, v2, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/util/List;)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;Ljava/lang/Integer;)Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/ie;->Z:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/m;->Code(Z)V

    sget-object v0, Lcom/huawei/hms/ads/ie;->V:Ljava/lang/String;

    const-string v1, "deal click"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ie;->Z:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->ak()Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/ie;->I:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/uriaction/r;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/Map;)Lcom/huawei/openalliance/ad/uriaction/q;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/uriaction/q;->Code()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-direct {p0, v0, p1, p2}, Lcom/huawei/hms/ads/ie;->Code(Lcom/huawei/openalliance/ad/uriaction/q;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;Ljava/lang/Integer;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ie;->B:Lcom/huawei/openalliance/ad/views/PPSNativeView$e;

    if-eqz p1, :cond_34

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView$e;->V()V

    iget-object p1, p0, Lcom/huawei/hms/ads/ie;->B:Lcom/huawei/openalliance/ad/views/PPSNativeView$e;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView$e;->I()V

    :cond_34
    return v1
.end method

.method public V()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/ie;->I:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/jh;->V(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

.method public V(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->c(Ljava/lang/String;)V

    return-void
.end method
