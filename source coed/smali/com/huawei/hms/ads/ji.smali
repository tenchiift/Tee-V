###### Class com.huawei.hms.ads.ji (com.huawei.hms.ads.ji)
.class public Lcom/huawei/hms/ads/ji;
.super Ljava/lang/Object;


# direct methods
.method public static Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/inter/data/l;
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/inter/data/l;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/inter/data/l;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->S(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->x()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->p()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->Z(Ljava/util/List;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->n()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->V(Ljava/util/List;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->k()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->F(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->n(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->U()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->I(Ljava/util/List;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->a(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->i(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->F()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->m(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->v()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->j(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->i()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->Z(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->S()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->Code(Lcom/huawei/openalliance/ad/beans/metadata/MetaData;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->W()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->C(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->X()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->e(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->u()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->f(Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->s()Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/inter/data/u;-><init>(Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->Code(Lcom/huawei/openalliance/ad/inter/data/u;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->S()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v1

    if-eqz v1, :cond_f6

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->Z()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/inter/data/l;->D(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->B()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/inter/data/l;->L(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->S()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/inter/data/l;->V(J)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->F()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/inter/data/l;->B(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->S()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->D()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/inter/data/l;->p(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->L()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/inter/data/l;->b(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/inter/data/l;->c(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->Code()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/inter/data/l;->o(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->d()Lcom/huawei/openalliance/ad/beans/metadata/ApkInfo;

    move-result-object v2

    if-eqz v2, :cond_f6

    new-instance v3, Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-direct {v3, v2}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;-><init>(Lcom/huawei/openalliance/ad/beans/metadata/ApkInfo;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->k()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->v()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->V(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->I()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->D(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/inter/data/l;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    :cond_f6
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->b()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->Code(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->r()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->Z(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->q()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->I(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->B()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->C(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->o()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->S(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->af()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->V(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->ag()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->I(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->B(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->au()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/inter/data/l;->q(Ljava/lang/String;)V

    return-object v0
.end method
