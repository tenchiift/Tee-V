###### Class com.google.android.gms.common.api.internal.n (com.google.android.gms.common.api.internal.n)
.class public Lcom/google/android/gms/common/api/internal/n;
.super Ljava/lang/Object;


# direct methods
.method public static a()Lzc/p;
    .registers 2

    new-instance v0, Lzc/p;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lzc/p1;-><init>(Z)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lzc/p1;->U(Lzc/j1;)V

    return-object v0
.end method

.method public static b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I
    .registers 2

    if-ne p0, p1, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    if-nez p0, :cond_8

    const/4 p0, -0x1

    return p0

    :cond_8
    if-nez p1, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    invoke-interface {p0, p1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public static final c(Ljava/lang/String;Lorg/w3c/dom/Element;)Lorg/w3c/dom/Element;
    .registers 5

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_28

    new-instance v1, Lsd/a;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object p1, v1, Lsd/a;->a:Lorg/w3c/dom/Node;

    :cond_e
    invoke-virtual {v1}, Lsd/a;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_26

    invoke-virtual {v1}, Lsd/a;->next()Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lorg/w3c/dom/Element;

    invoke-interface {v2}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    move-object v0, p1

    :cond_26
    check-cast v0, Lorg/w3c/dom/Element;

    :cond_28
    return-object v0
.end method

.method public static final d(Lvc/c;)Ljava/lang/Class;
    .registers 3

    check-cast p0, Lkotlin/jvm/internal/d;

    invoke-interface {p0}, Lkotlin/jvm/internal/d;->a()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-nez v0, :cond_e

    goto/16 :goto_83

    :cond_e
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_88

    goto/16 :goto_83

    :sswitch_1b
    const-string v1, "short"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    goto :goto_83

    :cond_24
    const-class p0, Ljava/lang/Short;

    return-object p0

    :sswitch_27
    const-string v1, "float"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30

    goto :goto_83

    :cond_30
    const-class p0, Ljava/lang/Float;

    return-object p0

    :sswitch_33
    const-string v1, "boolean"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3c

    goto :goto_83

    :cond_3c
    const-class p0, Ljava/lang/Boolean;

    return-object p0

    :sswitch_3f
    const-string v1, "void"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_48

    goto :goto_83

    :cond_48
    const-class p0, Ljava/lang/Void;

    return-object p0

    :sswitch_4b
    const-string v1, "long"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_54

    goto :goto_83

    :cond_54
    const-class p0, Ljava/lang/Long;

    return-object p0

    :sswitch_57
    const-string v1, "char"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_60

    goto :goto_83

    :cond_60
    const-class p0, Ljava/lang/Character;

    return-object p0

    :sswitch_63
    const-string v1, "byte"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6c

    goto :goto_83

    :cond_6c
    const-class p0, Ljava/lang/Byte;

    return-object p0

    :sswitch_6f
    const-string v1, "int"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_78

    goto :goto_83

    :cond_78
    const-class p0, Ljava/lang/Integer;

    return-object p0

    :sswitch_7b
    const-string v1, "double"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_84

    :goto_83
    return-object p0

    :cond_84
    const-class p0, Ljava/lang/Double;

    return-object p0

    nop

    :sswitch_data_88
    .sparse-switch
        -0x4f08842f -> :sswitch_7b
        0x197ef -> :sswitch_6f
        0x2e6108 -> :sswitch_63
        0x2e9356 -> :sswitch_57
        0x32c67c -> :sswitch_4b
        0x375194 -> :sswitch_3f
        0x3db6c28 -> :sswitch_33
        0x5d0225c -> :sswitch_27
        0x685847c -> :sswitch_1b
    .end sparse-switch
.end method

.method public static e(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;)V
    .registers 14

    if-nez p0, :cond_3

    return-void

    :cond_3
    sget-boolean v0, Lvh/m1;->a:Z

    const/16 v0, 0xe

    invoke-static {v0}, Lvh/m1;->m(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->setItemSizePx(I)V

    const/4 v0, 0x1

    invoke-static {v0}, Lvh/m1;->m(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->setItemPaddingPx(I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f04027b

    invoke-static {v1, v0}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v0

    const/4 v5, 0x0

    const/16 v6, 0x18

    const-string v2, "bad"

    const/16 v3, 0x204

    const/4 v4, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->a(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;Ljava/lang/String;ILjava/lang/Integer;Lah/v2;I)Landroid/view/View;

    move-object v7, v1

    const/4 v11, 0x0

    const/16 v12, 0x18

    const-string v8, "dup"

    const/16 v9, 0x768

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->a(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;Ljava/lang/String;ILjava/lang/Integer;Lah/v2;I)Landroid/view/View;

    const-string v8, "arch"

    const/16 v9, 0x2d9

    invoke-static/range {v7 .. v12}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->a(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;Ljava/lang/String;ILjava/lang/Integer;Lah/v2;I)Landroid/view/View;

    const-string v8, "fav"

    const/16 v9, 0x4cd

    invoke-static/range {v7 .. v12}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->a(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;Ljava/lang/String;ILjava/lang/Integer;Lah/v2;I)Landroid/view/View;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/16 v12, 0x10

    const-string v8, "act"

    const/16 v9, 0x40b

    invoke-static/range {v7 .. v12}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->a(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;Ljava/lang/String;ILjava/lang/Integer;Lah/v2;I)Landroid/view/View;

    return-void
.end method

.method public static f(Lkh/b;Ljava/util/LinkedHashMap;)V
    .registers 8

    iget-object v0, p0, Lkh/b;->a:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v1, 0x0

    move-object v2, v1

    move-object v3, v2

    :goto_5
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v4

    const/4 v5, 0x1

    if-eq v4, v5, :cond_56

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v4

    const/4 v5, 0x2

    if-eq v4, v5, :cond_2d

    const/4 v5, 0x3

    if-eq v4, v5, :cond_17

    goto :goto_52

    :cond_17
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "item"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_52

    if-eqz v2, :cond_2a

    if-eqz v3, :cond_2a

    invoke-interface {p1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2a
    move-object v2, v1

    move-object v3, v2

    goto :goto_52

    :cond_2d
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "key"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_42

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_52

    :cond_42
    const-string v5, "value"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_52

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_52
    :goto_52
    invoke-virtual {p0}, Lkh/b;->next()I

    goto :goto_5

    :cond_56
    return-void
.end method

.method public static g(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;Lng/e;Landroid/app/Activity;)V
    .registers 7

    if-nez p0, :cond_3

    return-void

    :cond_3
    iget-boolean v0, p1, Lng/e;->k:Z

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    goto :goto_e

    :cond_c
    const/16 v0, 0x8

    :goto_e
    const-string v3, "arch"

    invoke-virtual {p0, v0, v3}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->c(ILjava/lang/String;)V

    sget-object v0, Lah/r0;->a:Lah/r0$b;

    sget-object v0, Lah/r0;->a:Lah/r0$b;

    iget-object v0, v0, Lah/r0$b;->a:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_20

    goto :goto_2c

    :cond_20
    sget-object v0, Lah/r0;->a:Lah/r0$b;

    iget-object v0, v0, Lah/r0$b;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2c

    const/4 v0, 0x0

    goto :goto_2e

    :cond_2c
    :goto_2c
    const/16 v0, 0x8

    :goto_2e
    const-string v3, "dup"

    invoke-virtual {p0, v0, v3}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->c(ILjava/lang/String;)V

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lah/v1;->h(Lng/e;)Z

    move-result v0

    if-eqz v0, :cond_45

    const/4 v0, 0x0

    goto :goto_47

    :cond_45
    const/16 v0, 0x8

    :goto_47
    const-string v3, "fav"

    invoke-virtual {p0, v0, v3}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->c(ILjava/lang/String;)V

    sget-object v0, Lah/e2;->e:Lah/i0;

    iget-object v0, v0, Lah/i0;->f:Lnh/f;

    invoke-virtual {v0, p1}, Lnh/f;->a(Lng/e;)Z

    move-result v0

    if-eqz v0, :cond_58

    const/4 v0, 0x0

    goto :goto_5a

    :cond_58
    const/16 v0, 0x8

    :goto_5a
    const-string v3, "bad"

    invoke-virtual {p0, v0, v3}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->c(ILjava/lang/String;)V

    instance-of v0, p2, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v0, :cond_74

    check-cast p2, Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p2, p2, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz p2, :cond_6a

    goto :goto_6b

    :cond_6a
    const/4 p2, 0x0

    :goto_6b
    iget-object p2, p2, Lnh/u;->b:Lng/e;

    invoke-virtual {p2, p1}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_74

    const/4 v1, 0x0

    :cond_74
    const-string p1, "act"

    invoke-virtual {p0, v1, p1}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->c(ILjava/lang/String;)V

    return-void
.end method

.method public static final h(Ljava/lang/String;JJJ)J
    .registers 11

    sget v0, Led/a0;->a:I

    :try_start_2
    invoke-static {p0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_6} :catch_7

    goto :goto_8

    :catch_7
    const/4 v0, 0x0

    :goto_8
    if-nez v0, :cond_b

    return-wide p1

    :cond_b
    invoke-static {v0}, Lxc/k;->o(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    const/16 p2, 0x27

    const-string v1, "System property \'"

    if-eqz p1, :cond_53

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    cmp-long p1, p3, v2

    if-gtz p1, :cond_22

    cmp-long p1, v2, p5

    if-gtz p1, :cond_22

    return-wide v2

    :cond_22
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\' should be in range "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, ".."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5, p6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, ", but is \'"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_53
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\' has unrecognized value \'"

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static i(IILjava/lang/String;)I
    .registers 10

    and-int/lit8 p1, p1, 0x8

    if-eqz p1, :cond_8

    const p1, 0x7fffffff

    goto :goto_b

    :cond_8
    const p1, 0x1ffffe

    :goto_b
    int-to-long v1, p0

    const/4 p0, 0x1

    int-to-long v3, p0

    int-to-long v5, p1

    move-object v0, p2

    invoke-static/range {v0 .. v6}, Lcom/google/android/gms/common/api/internal/n;->h(Ljava/lang/String;JJJ)J

    move-result-wide p0

    long-to-int p1, p0

    return p1
.end method
