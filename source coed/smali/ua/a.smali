###### Class ua.a (ua.a)
.class public final Lua/a;
.super Ljava/lang/Object;


# static fields
.field public static final h:Lua/a;

.field public static final i:Landroid/os/Handler;

.field public static j:Landroid/os/Handler;

.field public static final k:Lua/a$c;

.field public static final l:Lua/a$d;


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public b:I

.field public final c:Ljava/util/ArrayList;

.field public final d:Lc4/a0;

.field public final e:Lua/b;

.field public final f:Lua/c;

.field public g:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lua/a;

    invoke-direct {v0}, Lua/a;-><init>()V

    sput-object v0, Lua/a;->h:Lua/a;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lua/a;->i:Landroid/os/Handler;

    const/4 v0, 0x0

    sput-object v0, Lua/a;->j:Landroid/os/Handler;

    new-instance v0, Lua/a$c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lua/a;->k:Lua/a$c;

    new-instance v0, Lua/a$d;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lua/a;->l:Lua/a$d;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lua/a;->a:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lua/a;->c:Ljava/util/ArrayList;

    new-instance v0, Lua/b;

    invoke-direct {v0}, Lua/b;-><init>()V

    iput-object v0, p0, Lua/a;->e:Lua/b;

    new-instance v0, Lc4/a0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Lra/a;

    invoke-direct {v1}, Lra/a;-><init>()V

    iput-object v1, v0, Lc4/a0;->a:Ljava/lang/Object;

    new-instance v2, Lo7/t;

    invoke-direct {v2, v1}, Lo7/t;-><init>(Ljava/lang/Object;)V

    iput-object v2, v0, Lc4/a0;->b:Ljava/lang/Object;

    iput-object v0, p0, Lua/a;->d:Lc4/a0;

    new-instance v0, Lua/c;

    new-instance v1, Lt3/h;

    invoke-direct {v1}, Lt3/h;-><init>()V

    invoke-direct {v0, v1}, Lua/c;-><init>(Lt3/h;)V

    iput-object v0, p0, Lua/a;->f:Lua/c;

    return-void
.end method

.method public static b()V
    .registers 4

    sget-object v0, Lua/a;->j:Landroid/os/Handler;

    if-nez v0, :cond_1d

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lua/a;->j:Landroid/os/Handler;

    sget-object v1, Lua/a;->k:Lua/a$c;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    sget-object v0, Lua/a;->j:Landroid/os/Handler;

    sget-object v1, Lua/a;->l:Lua/a$d;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1d
    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;Lra/a;Lorg/json/JSONObject;Z)V
    .registers 14

    const-string v0, "OMIDLIB"

    invoke-static {p1}, Lta/d;->a(Landroid/view/View;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_11a

    iget-object v1, p0, Lua/a;->e:Lua/b;

    iget-object v2, v1, Lua/b;->d:Ljava/util/HashSet;

    invoke-virtual {v2, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    sget-object v3, Lua/d;->a:Lua/d;

    sget-object v4, Lua/d;->c:Lua/d;

    if-eqz v2, :cond_18

    move-object v2, v3

    goto :goto_20

    :cond_18
    iget-boolean v2, v1, Lua/b;->i:Z

    if-eqz v2, :cond_1f

    sget-object v2, Lua/d;->b:Lua/d;

    goto :goto_20

    :cond_1f
    move-object v2, v4

    :goto_20
    if-ne v2, v4, :cond_24

    goto/16 :goto_11a

    :cond_24
    invoke-virtual {p2, p1}, Lra/a;->a(Landroid/view/View;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {p3, v4}, Lta/a;->c(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    iget-object p3, v1, Lua/b;->a:Ljava/util/HashMap;

    invoke-virtual {p3}, Ljava/util/HashMap;->size()I

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_36

    move-object v5, v6

    goto :goto_41

    :cond_36
    invoke-virtual {p3, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_41

    invoke-virtual {p3, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_41
    :goto_41
    const/4 p3, 0x0

    const/4 v7, 0x1

    if-eqz v5, :cond_74

    :try_start_45
    const-string p2, "adSessionId"

    invoke-virtual {v4, p2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4a
    .catch Lorg/json/JSONException; {:try_start_45 .. :try_end_4a} :catch_4b

    goto :goto_51

    :catch_4b
    move-exception p2

    const-string p4, "Error with setting ad session id"

    invoke-static {v0, p4, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_51
    iget-object p2, v1, Lua/b;->h:Ljava/util/WeakHashMap;

    invoke-virtual {p2, p1}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_5f

    sget-object p4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p2, p1, p4}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_60

    :cond_5f
    const/4 p3, 0x1

    :goto_60
    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    :try_start_64
    const-string p2, "hasWindowFocus"

    invoke-virtual {v4, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_69
    .catch Lorg/json/JSONException; {:try_start_64 .. :try_end_69} :catch_6a

    goto :goto_70

    :catch_6a
    move-exception p1

    const-string p2, "Error with setting has window focus"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_70
    iput-boolean v7, v1, Lua/b;->i:Z

    goto/16 :goto_10e

    :cond_74
    iget-object v0, v1, Lua/b;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lua/b$a;

    if-eqz v1, :cond_81

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_81
    if-nez v1, :cond_114

    if-ne v2, v3, :cond_86

    const/4 p3, 0x1

    :cond_86
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_8f

    goto/16 :goto_10e

    :cond_8f
    check-cast p1, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    if-eqz p3, :cond_fe

    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x0

    :goto_9a
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_ca

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getZ()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {p3, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    if-nez v3, :cond_c4

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Landroid/view/View;->getZ()F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {p3, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c4
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_9a

    :cond_ca
    new-instance p1, Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :cond_db
    if-ge v2, v1, :cond_10e

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {p3, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_f0
    if-ge v6, v5, :cond_db

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v6, v6, 0x1

    check-cast v8, Landroid/view/View;

    invoke-virtual {p0, v8, p2, v4, p4}, Lua/a;->a(Landroid/view/View;Lra/a;Lorg/json/JSONObject;Z)V

    goto :goto_f0

    :cond_fe
    :goto_fe
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p3

    if-ge v0, p3, :cond_10e

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    invoke-virtual {p0, p3, p2, v4, p4}, Lua/a;->a(Landroid/view/View;Lra/a;Lorg/json/JSONObject;Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_fe

    :cond_10e
    :goto_10e
    iget p1, p0, Lua/a;->b:I

    add-int/2addr p1, v7

    iput p1, p0, Lua/a;->b:I

    return-void

    :cond_114
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    throw v6

    :cond_11a
    :goto_11a
    return-void
.end method

###### Class ua.a.InterfaceC0372a (ua.a$a)
.class public interface abstract Lua/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lua/a$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract b()V
.end method

###### Class ua.a.b (ua.a$b)
.class public interface abstract Lua/a$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a()V
.end method

###### Class ua.a.c (ua.a$c)
.class public final Lua/a$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final run()V
    .registers 23

    const-string v1, "OMIDLIB"

    sget-object v2, Lua/a;->h:Lua/a;

    const/4 v3, 0x0

    iput v3, v2, Lua/a;->b:I

    iget-object v0, v2, Lua/a;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    sget-object v0, Lqa/c;->c:Lqa/c;

    iget-object v0, v0, Lqa/c;->b:Ljava/util/ArrayList;

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_28

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Loa/l;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_18

    :cond_28
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    iput-wide v4, v2, Lua/a;->g:J

    iget-object v4, v2, Lua/a;->d:Lc4/a0;

    iget-object v6, v2, Lua/a;->f:Lua/c;

    iget-object v11, v2, Lua/a;->e:Lua/b;

    iget-object v12, v11, Lua/b;->g:Ljava/util/HashMap;

    iget-object v13, v11, Lua/b;->a:Ljava/util/HashMap;

    iget-object v14, v11, Lua/b;->d:Ljava/util/HashSet;

    iget-object v15, v11, Lua/b;->c:Ljava/util/HashMap;

    iget-object v5, v11, Lua/b;->e:Ljava/util/HashSet;

    iget-object v7, v11, Lua/b;->f:Ljava/util/HashSet;

    sget-object v0, Lqa/c;->c:Lqa/c;

    if-eqz v0, :cond_135

    iget-object v0, v0, Lqa/c;->b:Ljava/util/ArrayList;

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_135

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Loa/l;

    iget-object v10, v9, Loa/l;->d:Lwa/a;

    invoke-virtual {v10}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/view/View;

    iget-boolean v3, v9, Loa/l;->f:Z

    if-eqz v3, :cond_12c

    iget-boolean v3, v9, Loa/l;->g:Z

    if-nez v3, :cond_12c

    iget-object v3, v9, Loa/l;->h:Ljava/lang/String;

    if-eqz v10, :cond_119

    invoke-virtual {v10}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v16

    const/16 v17, 0x0

    const-string v8, "noWindowFocus"

    if-nez v16, :cond_86

    const-string v16, "notAttached"

    move-object/from16 v18, v16

    move-object/from16 v16, v0

    move-object/from16 v0, v18

    move-object/from16 v19, v2

    move-object/from16 v18, v11

    goto/16 :goto_e6

    :cond_86
    move-object/from16 v16, v0

    iget-object v0, v11, Lua/b;->h:Ljava/util/WeakHashMap;

    invoke-virtual {v10}, Landroid/view/View;->hasWindowFocus()Z

    move-result v18

    if-eqz v18, :cond_98

    invoke-virtual {v0, v10}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_95
    move-object/from16 v18, v11

    goto :goto_ad

    :cond_98
    invoke-virtual {v0, v10}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_a5

    invoke-virtual {v0, v10}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    goto :goto_95

    :cond_a5
    move-object/from16 v18, v11

    sget-object v11, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v10, v11}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, v11

    :goto_ad
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_b7

    move-object/from16 v19, v2

    move-object v0, v8

    goto :goto_e6

    :cond_b7
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    move-object v11, v10

    :goto_bd
    if-eqz v11, :cond_df

    invoke-static {v11}, Lta/d;->a(Landroid/view/View;)Ljava/lang/String;

    move-result-object v19

    if-eqz v19, :cond_ca

    move-object/from16 v0, v19

    move-object/from16 v19, v2

    goto :goto_e6

    :cond_ca
    invoke-virtual {v0, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v11}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v11

    move-object/from16 v19, v2

    instance-of v2, v11, Landroid/view/View;

    if-eqz v2, :cond_dc

    check-cast v11, Landroid/view/View;

    :goto_d9
    move-object/from16 v2, v19

    goto :goto_bd

    :cond_dc
    move-object/from16 v11, v17

    goto :goto_d9

    :cond_df
    move-object/from16 v19, v2

    invoke-virtual {v14, v0}, Ljava/util/AbstractCollection;->addAll(Ljava/util/Collection;)Z

    move-object/from16 v0, v17

    :goto_e6
    if-nez v0, :cond_10d

    invoke-virtual {v5, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v13, v10, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, v9, Loa/l;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_103

    :cond_fa
    :goto_fa
    move-object/from16 v0, v16

    move-object/from16 v11, v18

    move-object/from16 v2, v19

    :goto_100
    const/4 v3, 0x0

    goto/16 :goto_4e

    :cond_103
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lqa/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    throw v17

    :cond_10d
    if-eq v0, v8, :cond_fa

    invoke-virtual {v7, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v15, v3, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v12, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_fa

    :cond_119
    move-object/from16 v16, v0

    move-object/from16 v19, v2

    move-object/from16 v18, v11

    const/16 v17, 0x0

    invoke-virtual {v7, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    const-string v0, "noAdView"

    invoke-virtual {v12, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v0, v16

    goto :goto_100

    :cond_12c
    move-object/from16 v16, v0

    move-object/from16 v19, v2

    move-object/from16 v18, v11

    const/16 v17, 0x0

    goto :goto_fa

    :cond_135
    move-object/from16 v19, v2

    move-object/from16 v18, v11

    const/16 v17, 0x0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v9

    iget-object v0, v4, Lc4/a0;->b:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lo7/t;

    invoke-virtual {v7}, Ljava/util/HashSet;->size()I

    move-result v0

    if-lez v0, :cond_1d1

    invoke-virtual {v7}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_14e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/lang/String;

    move-object/from16 v16, v3

    move-object/from16 v11, v17

    invoke-virtual {v2, v11}, Lo7/t;->a(Landroid/view/View;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v15, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    iget-object v11, v4, Lc4/a0;->a:Ljava/lang/Object;

    check-cast v11, Lra/a;

    invoke-virtual {v12, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v21, v4

    move-object/from16 v4, v20

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_19d

    invoke-virtual {v11, v0}, Lra/a;->a(Landroid/view/View;)Lorg/json/JSONObject;

    move-result-object v11

    :try_start_17d
    const-string v0, "adSessionId"

    invoke-virtual {v11, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_182
    .catch Lorg/json/JSONException; {:try_start_17d .. :try_end_182} :catch_185

    move-object/from16 v20, v5

    goto :goto_18d

    :catch_185
    move-exception v0

    move-object/from16 v20, v5

    const-string v5, "Error with setting ad session id"

    invoke-static {v1, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_18d
    :try_start_18d
    const-string v0, "notVisibleReason"

    invoke-virtual {v11, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_192
    .catch Lorg/json/JSONException; {:try_start_18d .. :try_end_192} :catch_193

    goto :goto_199

    :catch_193
    move-exception v0

    const-string v4, "Error with setting not visible reason"

    invoke-static {v1, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_199
    invoke-static {v3, v11}, Lta/a;->c(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    goto :goto_19f

    :cond_19d
    move-object/from16 v20, v5

    :goto_19f
    invoke-static {v3}, Lta/a;->d(Lorg/json/JSONObject;)V

    move-object v4, v7

    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object v0, v6, Lua/c;->b:Lt3/h;

    new-instance v5, Lva/d;

    move-object v8, v3

    const/4 v11, 0x0

    invoke-direct/range {v5 .. v10}, Lva/a;-><init>(Lva/b$a;Ljava/util/HashSet;Lorg/json/JSONObject;J)V

    iput-object v0, v5, Lva/b;->a:Lt3/h;

    iget-object v3, v0, Lt3/h;->b:Ljava/lang/Object;

    check-cast v3, Ljava/util/ArrayDeque;

    invoke-virtual {v3, v5}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    iget-object v3, v0, Lt3/h;->c:Ljava/lang/Object;

    check-cast v3, Lva/b;

    if-nez v3, :cond_1c6

    invoke-virtual {v0}, Lt3/h;->a()V

    :cond_1c6
    move-object v7, v4

    move-object/from16 v17, v11

    move-object/from16 v3, v16

    move-object/from16 v5, v20

    move-object/from16 v4, v21

    goto/16 :goto_14e

    :cond_1d1
    move-object/from16 v20, v5

    move-object v4, v7

    move-object/from16 v11, v17

    invoke-virtual/range {v20 .. v20}, Ljava/util/HashSet;->size()I

    move-result v0

    if-lez v0, :cond_2b9

    invoke-virtual {v2, v11}, Lo7/t;->a(Landroid/view/View;)Lorg/json/JSONObject;

    move-result-object v8

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Lqa/c;->c:Lqa/c;

    if-eqz v1, :cond_27a

    iget-object v1, v1, Lqa/c;->b:Ljava/util/ArrayList;

    invoke-static {v1}, Lj$/util/DesugarCollections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    add-int/lit8 v3, v3, 0x3

    new-instance v5, Ljava/util/IdentityHashMap;

    invoke-direct {v5, v3}, Ljava/util/IdentityHashMap;-><init>(I)V

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_203
    :goto_203
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_27a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Loa/l;

    iget-object v3, v3, Loa/l;->d:Lwa/a;

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    if-eqz v3, :cond_203

    invoke-virtual {v3}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v7

    if-nez v7, :cond_220

    goto :goto_203

    :cond_220
    invoke-virtual {v3}, Landroid/view/View;->isShown()Z

    move-result v7

    if-nez v7, :cond_227

    goto :goto_203

    :cond_227
    move-object v7, v3

    :goto_228
    if-eqz v7, :cond_242

    invoke-virtual {v7}, Landroid/view/View;->getAlpha()F

    move-result v11

    const/16 v16, 0x0

    cmpl-float v11, v11, v16

    if-nez v11, :cond_235

    goto :goto_203

    :cond_235
    invoke-virtual {v7}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    instance-of v11, v7, Landroid/view/View;

    if-eqz v11, :cond_240

    check-cast v7, Landroid/view/View;

    goto :goto_228

    :cond_240
    const/4 v7, 0x0

    goto :goto_228

    :cond_242
    invoke-virtual {v3}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_203

    invoke-virtual {v5, v3}, Ljava/util/IdentityHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_203

    invoke-virtual {v5, v3, v3}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v3}, Landroid/view/View;->getZ()F

    move-result v7

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v11

    :goto_259
    if-lez v11, :cond_272

    move-object/from16 v16, v1

    add-int/lit8 v1, v11, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getZ()F

    move-result v1

    cmpl-float v1, v1, v7

    if-lez v1, :cond_274

    add-int/lit8 v11, v11, -0x1

    move-object/from16 v1, v16

    goto :goto_259

    :cond_272
    move-object/from16 v16, v1

    :cond_274
    invoke-virtual {v0, v11, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    move-object/from16 v1, v16

    goto :goto_203

    :cond_27a
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x0

    :goto_27f
    if-ge v3, v1, :cond_298

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    check-cast v5, Landroid/view/View;

    iget-object v7, v2, Lo7/t;->a:Ljava/lang/Object;

    check-cast v7, Lra/a;

    const/4 v11, 0x0

    move/from16 v16, v1

    move-object/from16 v1, v19

    invoke-virtual {v1, v5, v7, v8, v11}, Lua/a;->a(Landroid/view/View;Lra/a;Lorg/json/JSONObject;Z)V

    move/from16 v1, v16

    goto :goto_27f

    :cond_298
    move-object/from16 v1, v19

    invoke-static {v8}, Lta/a;->d(Lorg/json/JSONObject;)V

    iget-object v0, v6, Lua/c;->b:Lt3/h;

    new-instance v5, Lva/e;

    move-object/from16 v7, v20

    invoke-direct/range {v5 .. v10}, Lva/a;-><init>(Lva/b$a;Ljava/util/HashSet;Lorg/json/JSONObject;J)V

    iput-object v0, v5, Lva/b;->a:Lt3/h;

    iget-object v2, v0, Lt3/h;->b:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayDeque;

    invoke-virtual {v2, v5}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    iget-object v2, v0, Lt3/h;->c:Ljava/lang/Object;

    check-cast v2, Lva/b;

    if-nez v2, :cond_2d4

    invoke-virtual {v0}, Lt3/h;->a()V

    goto :goto_2d4

    :cond_2b9
    move-object/from16 v1, v19

    iget-object v0, v6, Lua/c;->b:Lt3/h;

    new-instance v2, Lva/c;

    invoke-direct {v2, v6}, Lva/b;-><init>(Lva/b$a;)V

    iput-object v0, v2, Lva/b;->a:Lt3/h;

    iget-object v3, v0, Lt3/h;->b:Ljava/lang/Object;

    check-cast v3, Ljava/util/ArrayDeque;

    invoke-virtual {v3, v2}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    iget-object v2, v0, Lt3/h;->c:Ljava/lang/Object;

    check-cast v2, Lva/b;

    if-nez v2, :cond_2d4

    invoke-virtual {v0}, Lt3/h;->a()V

    :cond_2d4
    :goto_2d4
    invoke-virtual {v13}, Ljava/util/HashMap;->clear()V

    move-object/from16 v2, v18

    iget-object v0, v2, Lua/b;->b:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    invoke-virtual {v15}, Ljava/util/HashMap;->clear()V

    invoke-virtual {v14}, Ljava/util/HashSet;->clear()V

    invoke-virtual/range {v20 .. v20}, Ljava/util/HashSet;->clear()V

    invoke-virtual {v4}, Ljava/util/HashSet;->clear()V

    invoke-virtual {v12}, Ljava/util/HashMap;->clear()V

    const/4 v3, 0x0

    iput-boolean v3, v2, Lua/b;->i:Z

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    iget-wide v6, v1, Lua/a;->g:J

    sub-long/2addr v4, v6

    iget-object v0, v1, Lua/a;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_31f

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :cond_303
    :goto_303
    if-ge v3, v1, :cond_31f

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, v3, 0x1

    check-cast v2, Lua/a$b;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v6, v4, v5}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    invoke-interface {v2}, Lua/a$b;->a()V

    instance-of v6, v2, Lua/a$a;

    if-eqz v6, :cond_303

    check-cast v2, Lua/a$a;

    invoke-interface {v2}, Lua/a$a;->b()V

    goto :goto_303

    :cond_31f
    return-void
.end method

###### Class ua.a.d (ua.a$d)
.class public final Lua/a$d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final run()V
    .registers 5

    sget-object v0, Lua/a;->j:Landroid/os/Handler;

    if-eqz v0, :cond_12

    sget-object v1, Lua/a;->k:Lua/a$c;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    sget-object v0, Lua/a;->j:Landroid/os/Handler;

    sget-object v1, Lua/a;->l:Lua/a$d;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_12
    return-void
.end method
