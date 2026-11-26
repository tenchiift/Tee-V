###### Class coil.memory.c (coil.memory.c)
.class public final Lcoil/memory/c;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ly2/f;


# direct methods
.method public constructor <init>(Ly2/f;Lh3/o;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcoil/memory/c;->a:Ly2/f;

    return-void
.end method

.method public static c(Ld3/i$a;Lh3/g;Lcoil/memory/MemoryCache$Key;Lcoil/memory/MemoryCache$b;)Lh3/p;
    .registers 12

    new-instance v0, Lh3/p;

    iget-object v1, p3, Lcoil/memory/MemoryCache$b;->a:Landroid/graphics/Bitmap;

    iget-object v2, p1, Lh3/g;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    move-object v3, v1

    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iget-object p3, p3, Lcoil/memory/MemoryCache$b;->b:Ljava/util/Map;

    const-string v2, "coil#disk_cache_key"

    invoke-interface {p3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Ljava/lang/String;

    const/4 v4, 0x0

    if-eqz v3, :cond_21

    check-cast v2, Ljava/lang/String;

    move-object v5, v2

    goto :goto_22

    :cond_21
    move-object v5, v4

    :goto_22
    const-string v2, "coil#is_sampled"

    invoke-interface {p3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    instance-of v2, p3, Ljava/lang/Boolean;

    if-eqz v2, :cond_2f

    move-object v4, p3

    check-cast v4, Ljava/lang/Boolean;

    :cond_2f
    const/4 p3, 0x0

    if-eqz v4, :cond_38

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    move v6, v2

    goto :goto_39

    :cond_38
    const/4 v6, 0x0

    :goto_39
    sget-object v2, Lm3/j;->a:[Landroid/graphics/Bitmap$Config;

    instance-of v2, p0, Ld3/k;

    if-eqz v2, :cond_48

    check-cast p0, Ld3/k;

    iget-boolean p0, p0, Ld3/k;->g:Z

    if-eqz p0, :cond_48

    const/4 p3, 0x1

    const/4 v7, 0x1

    goto :goto_49

    :cond_48
    const/4 v7, 0x0

    :goto_49
    sget-object v3, Lz2/d;->a:Lz2/d;

    move-object v2, p1

    move-object v4, p2

    invoke-direct/range {v0 .. v7}, Lh3/p;-><init>(Landroid/graphics/drawable/Drawable;Lh3/g;Lz2/d;Lcoil/memory/MemoryCache$Key;Ljava/lang/String;ZZ)V

    return-object v0
.end method


# virtual methods
.method public final a(Lh3/g;Lcoil/memory/MemoryCache$Key;Li3/g;Li3/f;)Lcoil/memory/MemoryCache$b;
    .registers 24

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    iget v3, v0, Lh3/g;->A:I

    invoke-static {v3}, Landroidx/appcompat/view/menu/r;->b(I)Z

    move-result v3

    if-nez v3, :cond_14

    move-object/from16 v3, p0

    :cond_10
    const/16 v17, 0x0

    goto/16 :goto_10d

    :cond_14
    move-object/from16 v3, p0

    iget-object v5, v3, Lcoil/memory/c;->a:Ly2/f;

    invoke-virtual {v5}, Ly2/f;->d()Lcoil/memory/MemoryCache;

    move-result-object v5

    if-eqz v5, :cond_23

    invoke-interface {v5, v1}, Lcoil/memory/MemoryCache;->b(Lcoil/memory/MemoryCache$Key;)Lcoil/memory/MemoryCache$b;

    move-result-object v5

    goto :goto_24

    :cond_23
    const/4 v5, 0x0

    :goto_24
    if-eqz v5, :cond_10

    iget-object v6, v5, Lcoil/memory/MemoryCache$b;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v7

    if-nez v7, :cond_30

    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    :cond_30
    invoke-static {v0, v7}, Lh3/o;->b(Lh3/g;Landroid/graphics/Bitmap$Config;)Z

    move-result v7

    if-nez v7, :cond_3d

    move-object/from16 v18, v5

    const/4 v8, 0x0

    :goto_39
    const/16 v17, 0x0

    goto/16 :goto_10a

    :cond_3d
    iget-object v7, v5, Lcoil/memory/MemoryCache$b;->b:Ljava/util/Map;

    const-string v9, "coil#is_sampled"

    invoke-interface {v7, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    instance-of v9, v7, Ljava/lang/Boolean;

    if-eqz v9, :cond_4c

    check-cast v7, Ljava/lang/Boolean;

    goto :goto_4d

    :cond_4c
    const/4 v7, 0x0

    :goto_4d
    if-eqz v7, :cond_54

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    goto :goto_55

    :cond_54
    const/4 v7, 0x0

    :goto_55
    sget-object v9, Li3/g;->c:Li3/g;

    invoke-virtual {v2, v9}, Li3/g;->equals(Ljava/lang/Object;)Z

    move-result v9

    const/4 v10, 0x1

    if-eqz v9, :cond_66

    move-object/from16 v18, v5

    const/16 v17, 0x0

    if-eqz v7, :cond_109

    goto/16 :goto_107

    :cond_66
    iget-object v1, v1, Lcoil/memory/MemoryCache$Key;->b:Ljava/util/Map;

    const-string v9, "coil#transformation_size"

    invoke-interface {v1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_7d

    invoke-virtual {v2}, Li3/g;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    move-object/from16 v18, v5

    goto :goto_39

    :cond_7d
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    iget-object v9, v2, Li3/g;->a:Li3/a;

    instance-of v11, v9, Li3/a$a;

    const v12, 0x7fffffff

    if-eqz v11, :cond_93

    check-cast v9, Li3/a$a;

    iget v9, v9, Li3/a$a;->a:I

    goto :goto_96

    :cond_93
    const v9, 0x7fffffff

    :goto_96
    iget-object v2, v2, Li3/g;->b:Li3/a;

    instance-of v11, v2, Li3/a$a;

    if-eqz v11, :cond_a3

    check-cast v2, Li3/a$a;

    iget v2, v2, Li3/a$a;->a:I

    :goto_a0
    move-object/from16 v11, p4

    goto :goto_a7

    :cond_a3
    const v2, 0x7fffffff

    goto :goto_a0

    :goto_a7
    invoke-static {v1, v6, v9, v2, v11}, La4/c;->g(IIIILi3/f;)D

    move-result-wide v13

    invoke-static {v0}, Lm3/h;->a(Lh3/g;)Z

    move-result v0

    const-wide/high16 v15, 0x3ff0000000000000L    # 1.0

    if-eqz v0, :cond_da

    cmpl-double v11, v13, v15

    if-lez v11, :cond_bd

    move-wide v11, v15

    :goto_b8
    move-object/from16 v18, v5

    const/16 v17, 0x0

    goto :goto_bf

    :cond_bd
    move-wide v11, v13

    goto :goto_b8

    :goto_bf
    int-to-double v4, v9

    int-to-double v8, v1

    mul-double v8, v8, v11

    sub-double/2addr v4, v8

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    cmpg-double v1, v4, v15

    if-lez v1, :cond_109

    int-to-double v1, v2

    int-to-double v4, v6

    mul-double v11, v11, v4

    sub-double/2addr v1, v11

    invoke-static {v1, v2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v1

    cmpg-double v4, v1, v15

    if-gtz v4, :cond_f9

    goto :goto_109

    :cond_da
    move-object/from16 v18, v5

    const/16 v17, 0x0

    const/high16 v4, -0x80000000

    if-eq v9, v4, :cond_ec

    if-ne v9, v12, :cond_e5

    goto :goto_ec

    :cond_e5
    sub-int/2addr v9, v1

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-gt v1, v10, :cond_f9

    :cond_ec
    :goto_ec
    if-eq v2, v4, :cond_109

    if-ne v2, v12, :cond_f1

    goto :goto_109

    :cond_f1
    sub-int/2addr v2, v6

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-gt v1, v10, :cond_f9

    goto :goto_109

    :cond_f9
    cmpg-double v1, v13, v15

    if-nez v1, :cond_fe

    goto :goto_101

    :cond_fe
    if-nez v0, :cond_101

    goto :goto_107

    :cond_101
    :goto_101
    cmpl-double v0, v13, v15

    if-lez v0, :cond_109

    if-eqz v7, :cond_109

    :goto_107
    const/4 v8, 0x0

    goto :goto_10a

    :cond_109
    :goto_109
    const/4 v8, 0x1

    :goto_10a
    if-eqz v8, :cond_10d

    return-object v18

    :cond_10d
    :goto_10d
    return-object v17
.end method

.method public final b(Lh3/g;Ljava/lang/Object;Lh3/l;Ly2/c;)Lcoil/memory/MemoryCache$Key;
    .registers 13

    iget-object p4, p1, Lh3/g;->g:Ljava/util/List;

    iget-object v0, p0, Lcoil/memory/c;->a:Ly2/f;

    iget-object v0, v0, Ly2/f;->i:Ly2/b;

    iget-object v0, v0, Ly2/b;->c:Ljava/util/List;

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_11
    const/4 v4, 0x0

    if-ge v3, v1, :cond_36

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcc/j;

    iget-object v6, v5, Lcc/j;->a:Ljava/lang/Object;

    check-cast v6, Le3/b;

    iget-object v5, v5, Lcc/j;->b:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v5

    if-eqz v5, :cond_33

    invoke-interface {v6, p2, p3}, Le3/b;->a(Ljava/lang/Object;Lh3/l;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_33

    goto :goto_37

    :cond_33
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    :cond_36
    move-object v5, v4

    :goto_37
    if-nez v5, :cond_3a

    return-object v4

    :cond_3a
    iget-object p1, p1, Lh3/g;->v:Lh3/m;

    iget-object p1, p1, Lh3/m;->a:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p2

    sget-object v0, Ldc/v;->a:Ldc/v;

    if-eqz p2, :cond_48

    move-object p2, v0

    goto :goto_6b

    :cond_48
    new-instance p2, Ljava/util/LinkedHashMap;

    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_55
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh3/m$b;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_55

    :cond_6b
    :goto_6b
    invoke-interface {p4}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_7d

    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_7d

    new-instance p1, Lcoil/memory/MemoryCache$Key;

    invoke-direct {p1, v5, v0}, Lcoil/memory/MemoryCache$Key;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    return-object p1

    :cond_7d
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1, p2}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    move-object p2, p4

    check-cast p2, Ljava/util/Collection;

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b2

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result p2

    :goto_8f
    if-ge v2, p2, :cond_a7

    invoke-interface {p4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lk3/b;

    const-string v1, "coil#transformation_"

    invoke-static {v2, v1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0}, Lk3/b;->a()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_8f

    :cond_a7
    iget-object p2, p3, Lh3/l;->d:Li3/g;

    invoke-virtual {p2}, Li3/g;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "coil#transformation_size"

    invoke-interface {p1, p3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_b2
    new-instance p2, Lcoil/memory/MemoryCache$Key;

    invoke-direct {p2, v5, p1}, Lcoil/memory/MemoryCache$Key;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    return-object p2
.end method
