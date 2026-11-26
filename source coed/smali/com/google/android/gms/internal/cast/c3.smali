###### Class com.google.android.gms.internal.cast.c3 (com.google.android.gms.internal.cast.c3)
.class public final Lcom/google/android/gms/internal/cast/c3;
.super Ljava/lang/Object;


# static fields
.field public static final i:Lo7/b;

.field public static final j:Ljava/lang/String;

.field public static k:Lcom/google/android/gms/internal/cast/c3;


# instance fields
.field public final a:Lcom/google/android/gms/internal/cast/j0;

.field public final b:Landroid/content/SharedPreferences;

.field public final c:Ljava/lang/String;

.field public final d:Lcom/google/android/gms/internal/cast/d2;

.field public final e:Lcom/google/android/gms/internal/cast/i0;

.field public final f:Ljava/util/HashSet;

.field public final g:Ljava/util/HashSet;

.field public h:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "FeatureUsageAnalytics"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/google/android/gms/internal/cast/c3;->i:Lo7/b;

    const-string v0, "20.1.0"

    sput-object v0, Lcom/google/android/gms/internal/cast/c3;->j:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/SharedPreferences;Lcom/google/android/gms/internal/cast/j0;Ljava/lang/String;)V
    .registers 15

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/c3;->b:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/c3;->a:Lcom/google/android/gms/internal/cast/j0;

    iput-object p3, p0, Lcom/google/android/gms/internal/cast/c3;->c:Ljava/lang/String;

    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/c3;->f:Ljava/util/HashSet;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/c3;->g:Ljava/util/HashSet;

    new-instance v1, Lcom/google/android/gms/internal/cast/i0;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/google/android/gms/internal/cast/c3;->e:Lcom/google/android/gms/internal/cast/i0;

    new-instance v1, Lcom/google/android/gms/internal/cast/d2;

    invoke-direct {v1, p0}, Lcom/google/android/gms/internal/cast/d2;-><init>(Lcom/google/android/gms/internal/cast/c3;)V

    iput-object v1, p0, Lcom/google/android/gms/internal/cast/c3;->d:Lcom/google/android/gms/internal/cast/d2;

    const-string v1, "feature_usage_sdk_version"

    const/4 v2, 0x0

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "feature_usage_package_name"

    invoke-interface {p1, v4, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Ljava/util/HashSet;->clear()V

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    const-wide/16 v5, 0x0

    iput-wide v5, p0, Lcom/google/android/gms/internal/cast/c3;->h:J

    sget-object p2, Lcom/google/android/gms/internal/cast/c3;->j:Ljava/lang/String;

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v3, "feature_usage_timestamp_"

    const-string v7, "feature_usage_last_report_time"

    if-eqz v0, :cond_ea

    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_54

    goto/16 :goto_ea

    :cond_54
    invoke-interface {p1, v7, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p2

    iput-wide p2, p0, Lcom/google/android/gms/internal/cast/c3;->h:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6f
    :goto_6f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6f

    iget-object v2, p0, Lcom/google/android/gms/internal/cast/c3;->b:Landroid/content/SharedPreferences;

    invoke-interface {v2, v1, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    cmp-long v2, v7, v5

    if-eqz v2, :cond_98

    sub-long v7, p2, v7

    const-wide/32 v9, 0x48190800

    cmp-long v2, v7, v9

    if-lez v2, :cond_98

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_6f

    :cond_98
    const-string v2, "feature_usage_timestamp_reported_feature_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    sget-object v4, Lcom/google/android/gms/internal/cast/c2;->b:Lcom/google/android/gms/internal/cast/c2;

    const/16 v7, 0x29

    if-eqz v2, :cond_bb

    invoke-virtual {v1, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    :try_start_a8
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Lcom/google/android/gms/internal/cast/c2;->a(I)Lcom/google/android/gms/internal/cast/c2;

    move-result-object v4
    :try_end_b0
    .catch Ljava/lang/NumberFormatException; {:try_start_a8 .. :try_end_b0} :catch_b0

    :catch_b0
    iget-object v1, p0, Lcom/google/android/gms/internal/cast/c3;->g:Ljava/util/HashSet;

    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/c3;->f:Ljava/util/HashSet;

    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_6f

    :cond_bb
    const-string v2, "feature_usage_timestamp_detected_feature_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6f

    invoke-virtual {v1, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    :try_start_c7
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Lcom/google/android/gms/internal/cast/c2;->a(I)Lcom/google/android/gms/internal/cast/c2;

    move-result-object v4
    :try_end_cf
    .catch Ljava/lang/NumberFormatException; {:try_start_c7 .. :try_end_cf} :catch_cf

    :catch_cf
    iget-object v1, p0, Lcom/google/android/gms/internal/cast/c3;->f:Ljava/util/HashSet;

    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_6f

    :cond_d5
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/cast/c3;->b(Ljava/util/HashSet;)V

    iget-object p1, p0, Lcom/google/android/gms/internal/cast/c3;->e:Lcom/google/android/gms/internal/cast/i0;

    invoke-static {p1}, Lt7/g;->f(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/google/android/gms/internal/cast/c3;->d:Lcom/google/android/gms/internal/cast/d2;

    invoke-static {p1}, Lt7/g;->f(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/google/android/gms/internal/cast/c3;->e:Lcom/google/android/gms/internal/cast/i0;

    iget-object p2, p0, Lcom/google/android/gms/internal/cast/c3;->d:Lcom/google/android/gms/internal/cast/d2;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_ea
    :goto_ea
    new-instance p3, Ljava/util/HashSet;

    invoke-direct {p3}, Ljava/util/HashSet;-><init>()V

    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_fb
    :goto_fb
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_111

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_fb

    invoke-virtual {p3, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_fb

    :cond_111
    invoke-virtual {p3, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0, p3}, Lcom/google/android/gms/internal/cast/c3;->b(Ljava/util/HashSet;)V

    iget-object p1, p0, Lcom/google/android/gms/internal/cast/c3;->b:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, p0, Lcom/google/android/gms/internal/cast/c3;->c:Ljava/lang/String;

    invoke-interface {p1, v4, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static a(Lcom/google/android/gms/internal/cast/c2;)V
    .registers 6

    sget-object v0, Lcom/google/android/gms/internal/cast/c3;->k:Lcom/google/android/gms/internal/cast/c3;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v1, v0, Lcom/google/android/gms/internal/cast/c3;->b:Landroid/content/SharedPreferences;

    iget v2, p0, Lcom/google/android/gms/internal/cast/c2;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "feature_usage_timestamp_reported_feature_"

    invoke-static {v4, v2}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1e

    goto :goto_24

    :cond_1e
    const-string v1, "feature_usage_timestamp_detected_feature_"

    invoke-static {v1, v2}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_24
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {v3, v4, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v1, v0, Lcom/google/android/gms/internal/cast/c3;->f:Ljava/util/HashSet;

    invoke-virtual {v1, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object p0, v0, Lcom/google/android/gms/internal/cast/c3;->e:Lcom/google/android/gms/internal/cast/i0;

    iget-object v0, v0, Lcom/google/android/gms/internal/cast/c3;->d:Lcom/google/android/gms/internal/cast/d2;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public final b(Ljava/util/HashSet;)V
    .registers 4

    invoke-virtual {p1}, Ljava/util/HashSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/c3;->b:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {p1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_11
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_11

    :cond_21
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

###### Class com.google.android.gms.internal.cast.d2 (com.google.android.gms.internal.cast.d2)
.class public final synthetic Lcom/google/android/gms/internal/cast/d2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/google/android/gms/internal/cast/c3;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/gms/internal/cast/c3;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/d2;->a:Lcom/google/android/gms/internal/cast/c3;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 15

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/d2;->a:Lcom/google/android/gms/internal/cast/c3;

    iget-object v1, v0, Lcom/google/android/gms/internal/cast/c3;->f:Ljava/util/HashSet;

    iget-object v2, v0, Lcom/google/android/gms/internal/cast/c3;->b:Landroid/content/SharedPreferences;

    iget-object v3, v0, Lcom/google/android/gms/internal/cast/c3;->g:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_f

    goto :goto_30

    :cond_f
    const/4 v4, 0x1

    invoke-interface {v3, v1}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eq v4, v5, :cond_1a

    const-wide/32 v4, 0x5265c00

    goto :goto_1d

    :cond_1a
    const-wide/32 v4, 0xa4cb800

    :goto_1d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-wide v8, v0, Lcom/google/android/gms/internal/cast/c3;->h:J

    const-wide/16 v10, 0x0

    cmp-long v12, v8, v10

    if-eqz v12, :cond_31

    sub-long v8, v6, v8

    cmp-long v12, v8, v4

    if-ltz v12, :cond_30

    goto :goto_31

    :cond_30
    :goto_30
    return-void

    :cond_31
    :goto_31
    sget-object v4, Lcom/google/android/gms/internal/cast/c3;->i:Lo7/b;

    const-string v5, "Upload the feature usage report."

    const/4 v8, 0x0

    new-array v9, v8, [Ljava/lang/Object;

    invoke-virtual {v4, v5, v9}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Lcom/google/android/gms/internal/cast/n2;->i()Lcom/google/android/gms/internal/cast/m2;

    move-result-object v4

    sget-object v5, Lcom/google/android/gms/internal/cast/c3;->j:Ljava/lang/String;

    iget-boolean v9, v4, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v9, :cond_4a

    invoke-virtual {v4}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v8, v4, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_4a
    iget-object v9, v4, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v9, Lcom/google/android/gms/internal/cast/n2;

    invoke-static {v9, v5}, Lcom/google/android/gms/internal/cast/n2;->l(Lcom/google/android/gms/internal/cast/n2;Ljava/lang/String;)V

    iget-object v5, v0, Lcom/google/android/gms/internal/cast/c3;->c:Ljava/lang/String;

    iget-boolean v9, v4, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v9, :cond_5c

    invoke-virtual {v4}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v8, v4, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_5c
    iget-object v9, v4, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v9, Lcom/google/android/gms/internal/cast/n2;

    invoke-static {v9, v5}, Lcom/google/android/gms/internal/cast/n2;->k(Lcom/google/android/gms/internal/cast/n2;Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/google/android/gms/internal/cast/g6;->d()Lcom/google/android/gms/internal/cast/i6;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/cast/n2;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-static {}, Lcom/google/android/gms/internal/cast/h2;->i()Lcom/google/android/gms/internal/cast/g2;

    move-result-object v9

    iget-boolean v12, v9, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v12, :cond_7e

    invoke-virtual {v9}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v8, v9, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_7e
    iget-object v12, v9, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v12, Lcom/google/android/gms/internal/cast/h2;

    invoke-static {v12, v5}, Lcom/google/android/gms/internal/cast/h2;->l(Lcom/google/android/gms/internal/cast/h2;Ljava/util/ArrayList;)V

    iget-boolean v5, v9, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v5, :cond_8e

    invoke-virtual {v9}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v8, v9, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_8e
    iget-object v5, v9, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v5, Lcom/google/android/gms/internal/cast/h2;

    invoke-static {v5, v4}, Lcom/google/android/gms/internal/cast/h2;->k(Lcom/google/android/gms/internal/cast/h2;Lcom/google/android/gms/internal/cast/n2;)V

    invoke-virtual {v9}, Lcom/google/android/gms/internal/cast/g6;->d()Lcom/google/android/gms/internal/cast/i6;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/cast/h2;

    invoke-static {}, Lcom/google/android/gms/internal/cast/x2;->j()Lcom/google/android/gms/internal/cast/w2;

    move-result-object v5

    iget-boolean v9, v5, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v9, :cond_a8

    invoke-virtual {v5}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v8, v5, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_a8
    iget-object v8, v5, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v8, Lcom/google/android/gms/internal/cast/x2;

    invoke-static {v8, v4}, Lcom/google/android/gms/internal/cast/x2;->r(Lcom/google/android/gms/internal/cast/x2;Lcom/google/android/gms/internal/cast/h2;)V

    invoke-virtual {v5}, Lcom/google/android/gms/internal/cast/g6;->d()Lcom/google/android/gms/internal/cast/i6;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/cast/x2;

    iget-object v5, v0, Lcom/google/android/gms/internal/cast/c3;->a:Lcom/google/android/gms/internal/cast/j0;

    const/16 v8, 0xf3

    invoke-virtual {v5, v4, v8}, Lcom/google/android/gms/internal/cast/j0;->a(Lcom/google/android/gms/internal/cast/x2;I)V

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v3, v1}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_10e

    invoke-virtual {v3}, Ljava/util/HashSet;->clear()V

    invoke-interface {v3, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v3}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_d0
    :goto_d0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_10e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/cast/c2;

    iget v3, v3, Lcom/google/android/gms/internal/cast/c2;->a:I

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    const-string v5, "feature_usage_timestamp_reported_feature_"

    invoke-static {v5, v3}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v2, v8}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_ef

    goto :goto_f5

    :cond_ef
    const-string v8, "feature_usage_timestamp_detected_feature_"

    invoke-static {v8, v3}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :goto_f5
    invoke-static {v5, v3}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_d0

    invoke-interface {v2, v8, v10, v11}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v12

    invoke-interface {v4, v8}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    cmp-long v5, v12, v10

    if-eqz v5, :cond_d0

    invoke-interface {v4, v3, v12, v13}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    goto :goto_d0

    :cond_10e
    iput-wide v6, v0, Lcom/google/android/gms/internal/cast/c3;->h:J

    const-string v0, "feature_usage_last_report_time"

    invoke-interface {v4, v0, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
