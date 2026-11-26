###### Class ha.c0 (ha.c0)
.class public final Lha/c0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lha/c0;->a:I

    iput-object p2, p0, Lha/c0;->b:Ljava/lang/Object;

    iput-object p3, p0, Lha/c0;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lm2/a;Lt2/p;)V
    .registers 4

    const/4 v0, 0x2

    iput v0, p0, Lha/c0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lha/c0;->c:Ljava/lang/Object;

    iput-object p2, p0, Lha/c0;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 15

    iget v0, p0, Lha/c0;->a:I

    iget-object v1, p0, Lha/c0;->c:Ljava/lang/Object;

    iget-object v2, p0, Lha/c0;->b:Ljava/lang/Object;

    const/4 v3, 0x1

    const/4 v4, 0x0

    packed-switch v0, :pswitch_data_178

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    sget v5, Lm2/a;->d:I

    check-cast v2, Lt2/p;

    new-array v5, v4, [Ljava/lang/Throwable;

    invoke-virtual {v0, v5}, Lk2/k;->a([Ljava/lang/Throwable;)V

    check-cast v1, Lm2/a;

    iget-object v0, v1, Lm2/a;->a:Lm2/b;

    new-array v1, v3, [Lt2/p;

    aput-object v2, v1, v4

    invoke-virtual {v0, v1}, Lm2/b;->f([Lt2/p;)V

    return-void

    :pswitch_24
    check-cast v2, Li7/b0;

    check-cast v1, Lcom/google/android/gms/cast/internal/zzy;

    iget-object v0, v2, Li7/b0;->a:Li7/c0;

    sget-object v2, Li7/c0;->F:Lo7/b;

    iget-object v2, v1, Lcom/google/android/gms/cast/internal/zzy;->d:Lcom/google/android/gms/cast/ApplicationMetadata;

    iget-object v5, v1, Lcom/google/android/gms/cast/internal/zzy;->f:Lcom/google/android/gms/cast/zzar;

    iget-object v6, v0, Li7/c0;->s:Lcom/google/android/gms/cast/ApplicationMetadata;

    iget-object v7, v0, Li7/c0;->C:Lj7/e0;

    invoke-static {v2, v6}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3f

    iput-object v2, v0, Li7/c0;->s:Lcom/google/android/gms/cast/ApplicationMetadata;

    invoke-virtual {v7, v2}, Lj7/e0;->c(Lcom/google/android/gms/cast/ApplicationMetadata;)V

    :cond_3f
    iget-wide v8, v1, Lcom/google/android/gms/cast/internal/zzy;->a:D

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_5c

    iget-wide v10, v0, Li7/c0;->u:D

    sub-double v10, v8, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v10

    const-wide v12, 0x3e7ad7f29abcaf48L    # 1.0E-7

    cmpl-double v2, v10, v12

    if-lez v2, :cond_5c

    iput-wide v8, v0, Li7/c0;->u:D

    const/4 v2, 0x1

    goto :goto_5d

    :cond_5c
    const/4 v2, 0x0

    :goto_5d
    iget-boolean v6, v1, Lcom/google/android/gms/cast/internal/zzy;->b:Z

    iget-boolean v8, v0, Li7/c0;->v:Z

    if-eq v6, v8, :cond_66

    iput-boolean v6, v0, Li7/c0;->v:Z

    const/4 v2, 0x1

    :cond_66
    sget-object v6, Li7/c0;->F:Lo7/b;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    iget-boolean v9, v0, Li7/c0;->l:Z

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    const/4 v10, 0x2

    new-array v11, v10, [Ljava/lang/Object;

    aput-object v8, v11, v4

    aput-object v9, v11, v3

    const-string v8, "hasVolumeChanged=%b, mFirstDeviceStatusUpdate=%b"

    invoke-virtual {v6, v8, v11}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v7, :cond_89

    if-nez v2, :cond_86

    iget-boolean v2, v0, Li7/c0;->l:Z

    if-eqz v2, :cond_89

    :cond_86
    invoke-virtual {v7}, Lj7/e0;->f()V

    :cond_89
    iget-wide v8, v1, Lcom/google/android/gms/cast/internal/zzy;->g:D

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    iget v2, v1, Lcom/google/android/gms/cast/internal/zzy;->c:I

    iget v8, v0, Li7/c0;->w:I

    if-eq v2, v8, :cond_98

    iput v2, v0, Li7/c0;->w:I

    const/4 v2, 0x1

    goto :goto_99

    :cond_98
    const/4 v2, 0x0

    :goto_99
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    iget-boolean v9, v0, Li7/c0;->l:Z

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    new-array v11, v10, [Ljava/lang/Object;

    aput-object v8, v11, v4

    aput-object v9, v11, v3

    const-string v8, "hasActiveInputChanged=%b, mFirstDeviceStatusUpdate=%b"

    invoke-virtual {v6, v8, v11}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v7, :cond_bb

    if-nez v2, :cond_b6

    iget-boolean v2, v0, Li7/c0;->l:Z

    if-eqz v2, :cond_bb

    :cond_b6
    iget v2, v0, Li7/c0;->w:I

    invoke-virtual {v7, v2}, Lj7/e0;->a(I)V

    :cond_bb
    iget v1, v1, Lcom/google/android/gms/cast/internal/zzy;->e:I

    iget v2, v0, Li7/c0;->x:I

    if-eq v1, v2, :cond_c5

    iput v1, v0, Li7/c0;->x:I

    const/4 v1, 0x1

    goto :goto_c6

    :cond_c5
    const/4 v1, 0x0

    :goto_c6
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean v8, v0, Li7/c0;->l:Z

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    new-array v9, v10, [Ljava/lang/Object;

    aput-object v2, v9, v4

    aput-object v8, v9, v3

    const-string v2, "hasStandbyStateChanged=%b, mFirstDeviceStatusUpdate=%b"

    invoke-virtual {v6, v2, v9}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v7, :cond_e8

    if-nez v1, :cond_e3

    iget-boolean v1, v0, Li7/c0;->l:Z

    if-eqz v1, :cond_e8

    :cond_e3
    iget v1, v0, Li7/c0;->x:I

    invoke-virtual {v7, v1}, Lj7/e0;->e(I)V

    :cond_e8
    iget-object v1, v0, Li7/c0;->y:Lcom/google/android/gms/cast/zzar;

    invoke-static {v1, v5}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f2

    iput-object v5, v0, Li7/c0;->y:Lcom/google/android/gms/cast/zzar;

    :cond_f2
    iput-boolean v4, v0, Li7/c0;->l:Z

    return-void

    :pswitch_f5
    check-cast v2, Lcom/huawei/opendevice/open/PpsAdActivity;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v5, v3, v4

    const-string v4, "PrivacyUrlUtil"

    const-string v5, "config ad info url, isChina: %s."

    invoke-static {v4, v5, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v2, v0}, Lag/h0;->c(Lcom/huawei/opendevice/open/BaseWebActivity;Z)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->a(Ljava/lang/String;)Lha/z;

    move-result-object v5

    invoke-static {v2, v3}, Lag/h0;->h(Lcom/huawei/opendevice/open/BaseWebActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v0, :cond_11e

    move-object v7, v3

    goto :goto_137

    :cond_11e
    const/4 v7, 0x0

    invoke-static {v3, v7}, Lcom/huawei/openalliance/ad/ppskit/utils/ad;->b(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_135

    invoke-static {v3, v7}, Lcom/huawei/openalliance/ad/ppskit/utils/ad;->c(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_135

    invoke-static {v3, v7}, Lcom/huawei/openalliance/ad/ppskit/utils/ad;->d(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_132

    goto :goto_135

    :cond_132
    const-string v7, "NOSERVICE"

    goto :goto_137

    :cond_135
    :goto_135
    const-string v7, "OVERSEA"

    :goto_137
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "hiad_adInfoPath"

    invoke-static {v2, v9}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v3}, Lag/h0;->k(Lcom/huawei/opendevice/open/BaseWebActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_160

    const-string v3, "configAdInfoUrl grs url return null or empty, use local defalut url."

    invoke-static {v4, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_164

    :cond_160
    invoke-static {v3, v7}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_164
    if-eqz v0, :cond_169

    const-string v0, "20221030"

    goto :goto_16b

    :cond_169
    const-string v0, "20221216"

    :goto_16b
    invoke-static {v2, v5, v0}, Lag/h0;->e(Lcom/huawei/opendevice/open/BaseWebActivity;Lha/z;Ljava/lang/String;)V

    invoke-static {v6, v5}, Lag/h0;->i(Ljava/lang/String;Lha/z;)Ljava/lang/String;

    move-result-object v0

    check-cast v1, Lcom/huawei/opendevice/open/BaseWebActivity;

    invoke-static {v0, v1, v5}, Lag/h0;->f(Ljava/lang/String;Lcom/huawei/opendevice/open/BaseWebActivity;Lha/z;)V

    return-void

    :pswitch_data_178
    .packed-switch 0x0
        :pswitch_f5
        :pswitch_24
    .end packed-switch
.end method
