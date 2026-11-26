###### Class kotlin.jvm.internal.e (kotlin.jvm.internal.e)
.class public final Lkotlin/jvm/internal/e;
.super Ljava/lang/Object;

# interfaces
.implements Lvc/c;
.implements Lkotlin/jvm/internal/d;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lvc/c<",
        "Ljava/lang/Object;",
        ">;",
        "Lkotlin/jvm/internal/d;"
    }
.end annotation


# static fields
.field public static final b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "+",
            "Lcc/a<",
            "*>;>;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final a:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 6

    const/16 v0, 0x17

    new-array v0, v0, [Ljava/lang/Class;

    const/4 v1, 0x0

    const-class v2, Lpc/a;

    aput-object v2, v0, v1

    const-class v2, Lpc/l;

    const/4 v3, 0x1

    aput-object v2, v0, v3

    const-class v2, Lpc/p;

    const/4 v3, 0x2

    aput-object v2, v0, v3

    const-class v2, Lpc/q;

    const/4 v3, 0x3

    aput-object v2, v0, v3

    const-class v2, Lpc/r;

    const/4 v3, 0x4

    aput-object v2, v0, v3

    const-class v2, Lpc/s;

    const/4 v3, 0x5

    aput-object v2, v0, v3

    const-class v2, Lpc/t;

    const/4 v3, 0x6

    aput-object v2, v0, v3

    const-class v2, Lpc/u;

    const/4 v3, 0x7

    aput-object v2, v0, v3

    const-class v2, Lpc/v;

    const/16 v3, 0x8

    aput-object v2, v0, v3

    const-class v2, Lpc/w;

    const/16 v3, 0x9

    aput-object v2, v0, v3

    const-class v2, Lpc/b;

    const/16 v3, 0xa

    aput-object v2, v0, v3

    const-class v2, Lpc/c;

    const/16 v3, 0xb

    aput-object v2, v0, v3

    const-class v2, Lpc/d;

    const/16 v3, 0xc

    aput-object v2, v0, v3

    const-class v2, Lpc/e;

    const/16 v3, 0xd

    aput-object v2, v0, v3

    const-class v2, Lpc/f;

    const/16 v3, 0xe

    aput-object v2, v0, v3

    const-class v2, Lpc/g;

    const/16 v3, 0xf

    aput-object v2, v0, v3

    const-class v2, Lpc/h;

    const/16 v3, 0x10

    aput-object v2, v0, v3

    const-class v2, Lpc/i;

    const/16 v3, 0x11

    aput-object v2, v0, v3

    const-class v2, Lpc/j;

    const/16 v3, 0x12

    aput-object v2, v0, v3

    const-class v2, Lpc/k;

    const/16 v3, 0x13

    aput-object v2, v0, v3

    const-class v2, Lpc/m;

    const/16 v3, 0x14

    aput-object v2, v0, v3

    const-class v2, Lpc/n;

    const/16 v3, 0x15

    aput-object v2, v0, v3

    const-class v2, Lpc/o;

    const/16 v3, 0x16

    aput-object v2, v0, v3

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_99
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_bc

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v4, v1, 0x1

    if-ltz v1, :cond_b7

    check-cast v3, Ljava/lang/Class;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v5, Lcc/j;

    invoke-direct {v5, v3, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v1, v4

    goto :goto_99

    :cond_b7
    invoke-static {}, Ldc/l;->N()V

    const/4 v0, 0x0

    throw v0

    :cond_bc
    invoke-static {v2}, Ldc/b0;->n(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lkotlin/jvm/internal/e;->b:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Class;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkotlin/jvm/internal/e;->a:Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Class;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    iget-object v0, p0, Lkotlin/jvm/internal/e;->a:Ljava/lang/Class;

    return-object v0
.end method

.method public final b(Ljava/lang/Object;)Z
    .registers 4

    sget-object v0, Lkotlin/jvm/internal/e;->b:Ljava/util/Map;

    iget-object v1, p0, Lkotlin/jvm/internal/e;->a:Ljava/lang/Class;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-static {v0, p1}, Lkotlin/jvm/internal/d0;->c(ILjava/lang/Object;)Z

    move-result p1

    return p1

    :cond_15
    invoke-virtual {v1}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-static {v1}, Lkotlin/jvm/internal/b0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/common/api/internal/n;->d(Lvc/c;)Ljava/lang/Class;

    move-result-object v1

    :cond_23
    invoke-virtual {v1, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final c()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lkotlin/jvm/internal/e;->a:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->isAnonymousClass()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    return-object v2

    :cond_a
    invoke-virtual {v0}, Ljava/lang/Class;->isLocalClass()Z

    move-result v1

    if-eqz v1, :cond_5a

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Class;->getEnclosingMethod()Ljava/lang/reflect/Method;

    move-result-object v2

    const/16 v3, 0x24

    if-eqz v2, :cond_37

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_36

    goto :goto_37

    :cond_36
    return-object v2

    :cond_37
    :goto_37
    invoke-virtual {v0}, Ljava/lang/Class;->getEnclosingConstructor()Ljava/lang/reflect/Constructor;

    move-result-object v0

    if-eqz v0, :cond_55

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/reflect/Constructor;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_55
    invoke-static {v3, v1, v1}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_5a
    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v1

    if-eqz v1, :cond_7e

    invoke-virtual {v0}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v1

    const-string v3, "Array"

    if-eqz v1, :cond_7a

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/e$a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7a

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_7a
    if-nez v2, :cond_7d

    return-object v3

    :cond_7d
    return-object v2

    :cond_7e
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/e$a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_8d

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_8d
    return-object v1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    instance-of v0, p1, Lkotlin/jvm/internal/e;

    if-eqz v0, :cond_16

    invoke-static {p0}, Lcom/google/android/gms/common/api/internal/n;->d(Lvc/c;)Ljava/lang/Class;

    move-result-object v0

    check-cast p1, Lvc/c;

    invoke-static {p1}, Lcom/google/android/gms/common/api/internal/n;->d(Lvc/c;)Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_16

    const/4 p1, 0x1

    return p1

    :cond_16
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 2

    invoke-static {p0}, Lcom/google/android/gms/common/api/internal/n;->d(Lvc/c;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public final k()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lkotlin/jvm/internal/e;->a:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->isAnonymousClass()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    goto :goto_10

    :cond_a
    invoke-virtual {v0}, Ljava/lang/Class;->isLocalClass()Z

    move-result v1

    if-eqz v1, :cond_11

    :goto_10
    return-object v2

    :cond_11
    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-virtual {v0}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v1

    if-eqz v1, :cond_31

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/e$a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_31

    const-string v1, "Array"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_31
    if-nez v2, :cond_36

    const-string v0, "kotlin.Array"

    return-object v0

    :cond_36
    return-object v2

    :cond_37
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/e$a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_46

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_46
    return-object v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lkotlin/jvm/internal/e;->a:Ljava/lang/Class;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " (Kotlin reflection is not available)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class kotlin.jvm.internal.e.a (kotlin.jvm.internal.e$a)
.class public final Lkotlin/jvm/internal/e$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_34c

    packed-switch v0, :pswitch_data_3fa

    packed-switch v0, :pswitch_data_412

    packed-switch v0, :pswitch_data_41c

    goto/16 :goto_347

    :pswitch_12
    const-string v0, "kotlin.jvm.functions.Function9"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1c

    goto/16 :goto_347

    :cond_1c
    const-string p0, "kotlin.Function9"

    return-object p0

    :pswitch_1f
    const-string v0, "kotlin.jvm.functions.Function8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_29

    goto/16 :goto_347

    :cond_29
    const-string p0, "kotlin.Function8"

    return-object p0

    :pswitch_2c
    const-string v0, "kotlin.jvm.functions.Function7"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_36

    goto/16 :goto_347

    :cond_36
    const-string p0, "kotlin.Function7"

    return-object p0

    :pswitch_39
    const-string v0, "kotlin.jvm.functions.Function6"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_43

    goto/16 :goto_347

    :cond_43
    const-string p0, "kotlin.Function6"

    return-object p0

    :pswitch_46
    const-string v0, "kotlin.jvm.functions.Function5"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_50

    goto/16 :goto_347

    :cond_50
    const-string p0, "kotlin.Function5"

    return-object p0

    :pswitch_53
    const-string v0, "kotlin.jvm.functions.Function4"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5d

    goto/16 :goto_347

    :cond_5d
    const-string p0, "kotlin.Function4"

    return-object p0

    :pswitch_60
    const-string v0, "kotlin.jvm.functions.Function3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6a

    goto/16 :goto_347

    :cond_6a
    const-string p0, "kotlin.Function3"

    return-object p0

    :pswitch_6d
    const-string v0, "kotlin.jvm.functions.Function2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_77

    goto/16 :goto_347

    :cond_77
    const-string p0, "kotlin.Function2"

    return-object p0

    :pswitch_7a
    const-string v0, "kotlin.jvm.functions.Function1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_84

    goto/16 :goto_347

    :cond_84
    const-string p0, "kotlin.Function1"

    return-object p0

    :pswitch_87
    const-string v0, "kotlin.jvm.functions.Function0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_91

    goto/16 :goto_347

    :cond_91
    const-string p0, "kotlin.Function0"

    return-object p0

    :pswitch_94
    const-string v0, "kotlin.jvm.functions.Function22"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9e

    goto/16 :goto_347

    :cond_9e
    const-string p0, "kotlin.Function22"

    return-object p0

    :pswitch_a1
    const-string v0, "kotlin.jvm.functions.Function21"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_ab

    goto/16 :goto_347

    :cond_ab
    const-string p0, "kotlin.Function21"

    return-object p0

    :pswitch_ae
    const-string v0, "kotlin.jvm.functions.Function20"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b8

    goto/16 :goto_347

    :cond_b8
    const-string p0, "kotlin.Function20"

    return-object p0

    :pswitch_bb
    const-string v0, "kotlin.jvm.functions.Function19"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c5

    goto/16 :goto_347

    :cond_c5
    const-string p0, "kotlin.Function19"

    return-object p0

    :pswitch_c8
    const-string v0, "kotlin.jvm.functions.Function18"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_d2

    goto/16 :goto_347

    :cond_d2
    const-string p0, "kotlin.Function18"

    return-object p0

    :pswitch_d5
    const-string v0, "kotlin.jvm.functions.Function17"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_df

    goto/16 :goto_347

    :cond_df
    const-string p0, "kotlin.Function17"

    return-object p0

    :pswitch_e2
    const-string v0, "kotlin.jvm.functions.Function16"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_ec

    goto/16 :goto_347

    :cond_ec
    const-string p0, "kotlin.Function16"

    return-object p0

    :pswitch_ef
    const-string v0, "kotlin.jvm.functions.Function15"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_f9

    goto/16 :goto_347

    :cond_f9
    const-string p0, "kotlin.Function15"

    return-object p0

    :pswitch_fc
    const-string v0, "kotlin.jvm.functions.Function14"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_106

    goto/16 :goto_347

    :cond_106
    const-string p0, "kotlin.Function14"

    return-object p0

    :pswitch_109
    const-string v0, "kotlin.jvm.functions.Function13"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_113

    goto/16 :goto_347

    :cond_113
    const-string p0, "kotlin.Function13"

    return-object p0

    :pswitch_116
    const-string v0, "kotlin.jvm.functions.Function12"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_120

    goto/16 :goto_347

    :cond_120
    const-string p0, "kotlin.Function12"

    return-object p0

    :pswitch_123
    const-string v0, "kotlin.jvm.functions.Function11"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12d

    goto/16 :goto_347

    :cond_12d
    const-string p0, "kotlin.Function11"

    return-object p0

    :pswitch_130
    const-string v0, "kotlin.jvm.functions.Function10"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_13a

    goto/16 :goto_347

    :cond_13a
    const-string p0, "kotlin.Function10"

    return-object p0

    :sswitch_13d
    const-string v0, "kotlin.jvm.internal.IntCompanionObject"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_147

    goto/16 :goto_347

    :cond_147
    const-string p0, "kotlin.Int.Companion"

    return-object p0

    :sswitch_14a
    const-string v0, "java.lang.Throwable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_154

    goto/16 :goto_347

    :cond_154
    const-string p0, "kotlin.Throwable"

    return-object p0

    :sswitch_157
    const-string v0, "kotlin.jvm.internal.BooleanCompanionObject"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_161

    goto/16 :goto_347

    :cond_161
    const-string p0, "kotlin.Boolean.Companion"

    return-object p0

    :sswitch_164
    const-string v0, "java.lang.Iterable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_16e

    goto/16 :goto_347

    :cond_16e
    const-string p0, "kotlin.collections.Iterable"

    return-object p0

    :sswitch_171
    const-string v0, "java.lang.String"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_17b

    goto/16 :goto_347

    :cond_17b
    const-string p0, "kotlin.String"

    return-object p0

    :sswitch_17e
    const-string v0, "java.lang.Object"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_188

    goto/16 :goto_347

    :cond_188
    const-string p0, "kotlin.Any"

    return-object p0

    :sswitch_18b
    const-string v0, "java.lang.Number"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_195

    goto/16 :goto_347

    :cond_195
    const-string p0, "kotlin.Number"

    return-object p0

    :sswitch_198
    const-string v0, "java.lang.Double"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2f4

    goto/16 :goto_347

    :sswitch_1a2
    const-string v0, "kotlin.jvm.internal.StringCompanionObject"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1ac

    goto/16 :goto_347

    :cond_1ac
    const-string p0, "kotlin.String.Companion"

    return-object p0

    :sswitch_1af
    const-string v0, "java.util.ListIterator"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1b9

    goto/16 :goto_347

    :cond_1b9
    const-string p0, "kotlin.collections.ListIterator"

    return-object p0

    :sswitch_1bc
    const-string v0, "java.util.Iterator"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1c6

    goto/16 :goto_347

    :cond_1c6
    const-string p0, "kotlin.collections.Iterator"

    return-object p0

    :sswitch_1c9
    const-string v0, "kotlin.jvm.internal.FloatCompanionObject"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1d3

    goto/16 :goto_347

    :cond_1d3
    const-string p0, "kotlin.Float.Companion"

    return-object p0

    :sswitch_1d6
    const-string v0, "java.lang.Long"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_25d

    goto/16 :goto_347

    :sswitch_1e0
    const-string v0, "java.lang.Enum"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1ea

    goto/16 :goto_347

    :cond_1ea
    const-string p0, "kotlin.Enum"

    return-object p0

    :sswitch_1ed
    const-string v0, "java.lang.Byte"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_277

    goto/16 :goto_347

    :sswitch_1f7
    const-string v0, "java.lang.Boolean"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_250

    goto/16 :goto_347

    :sswitch_201
    const-string v0, "kotlin.jvm.internal.EnumCompanionObject"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_20b

    goto/16 :goto_347

    :cond_20b
    const-string p0, "kotlin.Enum.Companion"

    return-object p0

    :sswitch_20e
    const-string v0, "java.lang.Character"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_26a

    goto/16 :goto_347

    :sswitch_218
    const-string v0, "short"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2b5

    goto/16 :goto_347

    :sswitch_222
    const-string v0, "float"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2c2

    goto/16 :goto_347

    :sswitch_22c
    const-string v0, "kotlin.jvm.internal.ShortCompanionObject"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_236

    goto/16 :goto_347

    :cond_236
    const-string p0, "kotlin.Short.Companion"

    return-object p0

    :sswitch_239
    const-string v0, "java.util.List"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_243

    goto/16 :goto_347

    :cond_243
    const-string p0, "kotlin.collections.List"

    return-object p0

    :sswitch_246
    const-string v0, "boolean"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_250

    goto/16 :goto_347

    :cond_250
    const-string p0, "kotlin.Boolean"

    return-object p0

    :sswitch_253
    const-string v0, "long"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_25d

    goto/16 :goto_347

    :cond_25d
    const-string p0, "kotlin.Long"

    return-object p0

    :sswitch_260
    const-string v0, "char"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_26a

    goto/16 :goto_347

    :cond_26a
    const-string p0, "kotlin.Char"

    return-object p0

    :sswitch_26d
    const-string v0, "byte"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_277

    goto/16 :goto_347

    :cond_277
    const-string p0, "kotlin.Byte"

    return-object p0

    :sswitch_27a
    const-string v0, "int"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_33c

    goto/16 :goto_347

    :sswitch_284
    const-string v0, "java.util.Map$Entry"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_28e

    goto/16 :goto_347

    :cond_28e
    const-string p0, "kotlin.collections.Map.Entry"

    return-object p0

    :sswitch_291
    const-string v0, "kotlin.jvm.internal.LongCompanionObject"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_29b

    goto/16 :goto_347

    :cond_29b
    const-string p0, "kotlin.Long.Companion"

    return-object p0

    :sswitch_29e
    const-string v0, "kotlin.jvm.internal.CharCompanionObject"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2a8

    goto/16 :goto_347

    :cond_2a8
    const-string p0, "kotlin.Char.Companion"

    return-object p0

    :sswitch_2ab
    const-string v0, "java.lang.Short"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2b5

    goto/16 :goto_347

    :cond_2b5
    const-string p0, "kotlin.Short"

    return-object p0

    :sswitch_2b8
    const-string v0, "java.lang.Float"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2c2

    goto/16 :goto_347

    :cond_2c2
    const-string p0, "kotlin.Float"

    return-object p0

    :sswitch_2c5
    const-string v0, "java.util.Collection"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2cf

    goto/16 :goto_347

    :cond_2cf
    const-string p0, "kotlin.collections.Collection"

    return-object p0

    :sswitch_2d2
    const-string v0, "java.lang.CharSequence"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2dc

    goto/16 :goto_347

    :cond_2dc
    const-string p0, "kotlin.CharSequence"

    return-object p0

    :sswitch_2df
    const-string v0, "kotlin.jvm.internal.ByteCompanionObject"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2e8

    goto :goto_347

    :cond_2e8
    const-string p0, "kotlin.Byte.Companion"

    return-object p0

    :sswitch_2eb
    const-string v0, "double"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2f4

    goto :goto_347

    :cond_2f4
    const-string p0, "kotlin.Double"

    return-object p0

    :sswitch_2f7
    const-string v0, "java.util.Set"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_300

    goto :goto_347

    :cond_300
    const-string p0, "kotlin.collections.Set"

    return-object p0

    :sswitch_303
    const-string v0, "java.util.Map"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_30c

    goto :goto_347

    :cond_30c
    const-string p0, "kotlin.collections.Map"

    return-object p0

    :sswitch_30f
    const-string v0, "java.lang.Comparable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_318

    goto :goto_347

    :cond_318
    const-string p0, "kotlin.Comparable"

    return-object p0

    :sswitch_31b
    const-string v0, "java.lang.annotation.Annotation"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_324

    goto :goto_347

    :cond_324
    const-string p0, "kotlin.Annotation"

    return-object p0

    :sswitch_327
    const-string v0, "java.lang.Cloneable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_330

    goto :goto_347

    :cond_330
    const-string p0, "kotlin.Cloneable"

    return-object p0

    :sswitch_333
    const-string v0, "java.lang.Integer"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_33c

    goto :goto_347

    :cond_33c
    const-string p0, "kotlin.Int"

    return-object p0

    :sswitch_33f
    const-string v0, "kotlin.jvm.internal.DoubleCompanionObject"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_349

    :goto_347
    const/4 p0, 0x0

    return-object p0

    :cond_349
    const-string p0, "kotlin.Double.Companion"

    return-object p0

    :sswitch_data_34c
    .sparse-switch
        -0x7ae0c43d -> :sswitch_33f
        -0x7a988a96 -> :sswitch_333
        -0x793eea9d -> :sswitch_327
        -0x75fda146 -> :sswitch_31b
        -0x5dab6ad2 -> :sswitch_30f
        -0x52743c64 -> :sswitch_303
        -0x5274255e -> :sswitch_2f7
        -0x4f08842f -> :sswitch_2eb
        -0x46781814 -> :sswitch_2df
        -0x3f507f75 -> :sswitch_2d2
        -0x2906f7a2 -> :sswitch_2c5
        -0x1f76ce78 -> :sswitch_2b8
        -0x1ec16c58 -> :sswitch_2ab
        -0xeb0f022 -> :sswitch_29e
        -0xc5a9408 -> :sswitch_291
        -0x9d7d2b6 -> :sswitch_284
        0x197ef -> :sswitch_27a
        0x2e6108 -> :sswitch_26d
        0x2e9356 -> :sswitch_260
        0x32c67c -> :sswitch_253
        0x3db6c28 -> :sswitch_246
        0x3ec5a5e -> :sswitch_239
        0x49a71c6 -> :sswitch_22c
        0x5d0225c -> :sswitch_222
        0x685847c -> :sswitch_218
        0x9415455 -> :sswitch_20e
        0xd7b22d3 -> :sswitch_201
        0x148d6054 -> :sswitch_1f7
        0x17c0bc5c -> :sswitch_1ed
        0x17c1f055 -> :sswitch_1e0
        0x17c521d0 -> :sswitch_1d6
        0x1cc457e6 -> :sswitch_1c9
        0x1dcad22e -> :sswitch_1bc
        0x226988ec -> :sswitch_1af
        0x23b44f83 -> :sswitch_1a2
        0x2d605225 -> :sswitch_198
        0x3ec1b19d -> :sswitch_18b
        0x3f697993 -> :sswitch_17e
        0x473e3665 -> :sswitch_171
        0x4c0855c6 -> :sswitch_164
        0x52797ada -> :sswitch_157
        0x612cf26c -> :sswitch_14a
        0x6fe35bb3 -> :sswitch_13d
    .end sparse-switch

    :pswitch_data_3fa
    .packed-switch -0x6bf3d83c
        :pswitch_130
        :pswitch_123
        :pswitch_116
        :pswitch_109
        :pswitch_fc
        :pswitch_ef
        :pswitch_e2
        :pswitch_d5
        :pswitch_c8
        :pswitch_bb
    .end packed-switch

    :pswitch_data_412
    .packed-switch -0x6bf3d81d
        :pswitch_ae
        :pswitch_a1
        :pswitch_94
    .end packed-switch

    :pswitch_data_41c
    .packed-switch 0x4c695eb
        :pswitch_87
        :pswitch_7a
        :pswitch_6d
        :pswitch_60
        :pswitch_53
        :pswitch_46
        :pswitch_39
        :pswitch_2c
        :pswitch_1f
        :pswitch_12
    .end packed-switch
.end method

.method public static b(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_332

    packed-switch v0, :pswitch_data_3e0

    packed-switch v0, :pswitch_data_3f8

    packed-switch v0, :pswitch_data_402

    goto/16 :goto_32c

    :pswitch_12
    const-string v0, "kotlin.jvm.functions.Function9"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1c

    goto/16 :goto_32c

    :cond_1c
    const-string p0, "Function9"

    return-object p0

    :pswitch_1f
    const-string v0, "kotlin.jvm.functions.Function8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_29

    goto/16 :goto_32c

    :cond_29
    const-string p0, "Function8"

    return-object p0

    :pswitch_2c
    const-string v0, "kotlin.jvm.functions.Function7"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_36

    goto/16 :goto_32c

    :cond_36
    const-string p0, "Function7"

    return-object p0

    :pswitch_39
    const-string v0, "kotlin.jvm.functions.Function6"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_43

    goto/16 :goto_32c

    :cond_43
    const-string p0, "Function6"

    return-object p0

    :pswitch_46
    const-string v0, "kotlin.jvm.functions.Function5"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_50

    goto/16 :goto_32c

    :cond_50
    const-string p0, "Function5"

    return-object p0

    :pswitch_53
    const-string v0, "kotlin.jvm.functions.Function4"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5d

    goto/16 :goto_32c

    :cond_5d
    const-string p0, "Function4"

    return-object p0

    :pswitch_60
    const-string v0, "kotlin.jvm.functions.Function3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6a

    goto/16 :goto_32c

    :cond_6a
    const-string p0, "Function3"

    return-object p0

    :pswitch_6d
    const-string v0, "kotlin.jvm.functions.Function2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_77

    goto/16 :goto_32c

    :cond_77
    const-string p0, "Function2"

    return-object p0

    :pswitch_7a
    const-string v0, "kotlin.jvm.functions.Function1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_84

    goto/16 :goto_32c

    :cond_84
    const-string p0, "Function1"

    return-object p0

    :pswitch_87
    const-string v0, "kotlin.jvm.functions.Function0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_91

    goto/16 :goto_32c

    :cond_91
    const-string p0, "Function0"

    return-object p0

    :pswitch_94
    const-string v0, "kotlin.jvm.functions.Function22"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9e

    goto/16 :goto_32c

    :cond_9e
    const-string p0, "Function22"

    return-object p0

    :pswitch_a1
    const-string v0, "kotlin.jvm.functions.Function21"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_ab

    goto/16 :goto_32c

    :cond_ab
    const-string p0, "Function21"

    return-object p0

    :pswitch_ae
    const-string v0, "kotlin.jvm.functions.Function20"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b8

    goto/16 :goto_32c

    :cond_b8
    const-string p0, "Function20"

    return-object p0

    :pswitch_bb
    const-string v0, "kotlin.jvm.functions.Function19"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c5

    goto/16 :goto_32c

    :cond_c5
    const-string p0, "Function19"

    return-object p0

    :pswitch_c8
    const-string v0, "kotlin.jvm.functions.Function18"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_d2

    goto/16 :goto_32c

    :cond_d2
    const-string p0, "Function18"

    return-object p0

    :pswitch_d5
    const-string v0, "kotlin.jvm.functions.Function17"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_df

    goto/16 :goto_32c

    :cond_df
    const-string p0, "Function17"

    return-object p0

    :pswitch_e2
    const-string v0, "kotlin.jvm.functions.Function16"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_ec

    goto/16 :goto_32c

    :cond_ec
    const-string p0, "Function16"

    return-object p0

    :pswitch_ef
    const-string v0, "kotlin.jvm.functions.Function15"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_f9

    goto/16 :goto_32c

    :cond_f9
    const-string p0, "Function15"

    return-object p0

    :pswitch_fc
    const-string v0, "kotlin.jvm.functions.Function14"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_106

    goto/16 :goto_32c

    :cond_106
    const-string p0, "Function14"

    return-object p0

    :pswitch_109
    const-string v0, "kotlin.jvm.functions.Function13"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_113

    goto/16 :goto_32c

    :cond_113
    const-string p0, "Function13"

    return-object p0

    :pswitch_116
    const-string v0, "kotlin.jvm.functions.Function12"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_120

    goto/16 :goto_32c

    :cond_120
    const-string p0, "Function12"

    return-object p0

    :pswitch_123
    const-string v0, "kotlin.jvm.functions.Function11"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12d

    goto/16 :goto_32c

    :cond_12d
    const-string p0, "Function11"

    return-object p0

    :pswitch_130
    const-string v0, "kotlin.jvm.functions.Function10"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_13a

    goto/16 :goto_32c

    :cond_13a
    const-string p0, "Function10"

    return-object p0

    :sswitch_13d
    const-string v0, "kotlin.jvm.internal.IntCompanionObject"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_32e

    goto/16 :goto_32c

    :sswitch_147
    const-string v0, "java.lang.Throwable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_151

    goto/16 :goto_32c

    :cond_151
    const-string p0, "Throwable"

    return-object p0

    :sswitch_154
    const-string v0, "kotlin.jvm.internal.BooleanCompanionObject"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_32e

    goto/16 :goto_32c

    :sswitch_15e
    const-string v0, "java.lang.Iterable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_168

    goto/16 :goto_32c

    :cond_168
    const-string p0, "Iterable"

    return-object p0

    :sswitch_16b
    const-string v0, "java.lang.String"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_175

    goto/16 :goto_32c

    :cond_175
    const-string p0, "String"

    return-object p0

    :sswitch_178
    const-string v0, "java.lang.Object"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_182

    goto/16 :goto_32c

    :cond_182
    const-string p0, "Any"

    return-object p0

    :sswitch_185
    const-string v0, "java.lang.Number"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_18f

    goto/16 :goto_32c

    :cond_18f
    const-string p0, "Number"

    return-object p0

    :sswitch_192
    const-string v0, "java.lang.Double"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2d9

    goto/16 :goto_32c

    :sswitch_19c
    const-string v0, "kotlin.jvm.internal.StringCompanionObject"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_32e

    goto/16 :goto_32c

    :sswitch_1a6
    const-string v0, "java.util.ListIterator"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1b0

    goto/16 :goto_32c

    :cond_1b0
    const-string p0, "ListIterator"

    return-object p0

    :sswitch_1b3
    const-string v0, "java.util.Iterator"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1bd

    goto/16 :goto_32c

    :cond_1bd
    const-string p0, "Iterator"

    return-object p0

    :sswitch_1c0
    const-string v0, "kotlin.jvm.internal.FloatCompanionObject"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_32e

    goto/16 :goto_32c

    :sswitch_1ca
    const-string v0, "java.lang.Long"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_24b

    goto/16 :goto_32c

    :sswitch_1d4
    const-string v0, "java.lang.Enum"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1de

    goto/16 :goto_32c

    :cond_1de
    const-string p0, "Enum"

    return-object p0

    :sswitch_1e1
    const-string v0, "java.lang.Byte"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_265

    goto/16 :goto_32c

    :sswitch_1eb
    const-string v0, "java.lang.Boolean"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23e

    goto/16 :goto_32c

    :sswitch_1f5
    const-string v0, "kotlin.jvm.internal.EnumCompanionObject"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_32e

    goto/16 :goto_32c

    :sswitch_1ff
    const-string v0, "java.lang.Character"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_258

    goto/16 :goto_32c

    :sswitch_209
    const-string v0, "short"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_29d

    goto/16 :goto_32c

    :sswitch_213
    const-string v0, "float"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2aa

    goto/16 :goto_32c

    :sswitch_21d
    const-string v0, "kotlin.jvm.internal.ShortCompanionObject"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_32e

    goto/16 :goto_32c

    :sswitch_227
    const-string v0, "java.util.List"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_231

    goto/16 :goto_32c

    :cond_231
    const-string p0, "List"

    return-object p0

    :sswitch_234
    const-string v0, "boolean"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23e

    goto/16 :goto_32c

    :cond_23e
    const-string p0, "Boolean"

    return-object p0

    :sswitch_241
    const-string v0, "long"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_24b

    goto/16 :goto_32c

    :cond_24b
    const-string p0, "Long"

    return-object p0

    :sswitch_24e
    const-string v0, "char"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_258

    goto/16 :goto_32c

    :cond_258
    const-string p0, "Char"

    return-object p0

    :sswitch_25b
    const-string v0, "byte"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_265

    goto/16 :goto_32c

    :cond_265
    const-string p0, "Byte"

    return-object p0

    :sswitch_268
    const-string v0, "int"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_321

    goto/16 :goto_32c

    :sswitch_272
    const-string v0, "java.util.Map$Entry"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_27c

    goto/16 :goto_32c

    :cond_27c
    const-string p0, "Entry"

    return-object p0

    :sswitch_27f
    const-string v0, "kotlin.jvm.internal.LongCompanionObject"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_32e

    goto/16 :goto_32c

    :sswitch_289
    const-string v0, "kotlin.jvm.internal.CharCompanionObject"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_32e

    goto/16 :goto_32c

    :sswitch_293
    const-string v0, "java.lang.Short"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_29d

    goto/16 :goto_32c

    :cond_29d
    const-string p0, "Short"

    return-object p0

    :sswitch_2a0
    const-string v0, "java.lang.Float"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2aa

    goto/16 :goto_32c

    :cond_2aa
    const-string p0, "Float"

    return-object p0

    :sswitch_2ad
    const-string v0, "java.util.Collection"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2b7

    goto/16 :goto_32c

    :cond_2b7
    const-string p0, "Collection"

    return-object p0

    :sswitch_2ba
    const-string v0, "java.lang.CharSequence"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2c4

    goto/16 :goto_32c

    :cond_2c4
    const-string p0, "CharSequence"

    return-object p0

    :sswitch_2c7
    const-string v0, "kotlin.jvm.internal.ByteCompanionObject"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_32e

    goto :goto_32c

    :sswitch_2d0
    const-string v0, "double"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2d9

    goto :goto_32c

    :cond_2d9
    const-string p0, "Double"

    return-object p0

    :sswitch_2dc
    const-string v0, "java.util.Set"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2e5

    goto :goto_32c

    :cond_2e5
    const-string p0, "Set"

    return-object p0

    :sswitch_2e8
    const-string v0, "java.util.Map"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2f1

    goto :goto_32c

    :cond_2f1
    const-string p0, "Map"

    return-object p0

    :sswitch_2f4
    const-string v0, "java.lang.Comparable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2fd

    goto :goto_32c

    :cond_2fd
    const-string p0, "Comparable"

    return-object p0

    :sswitch_300
    const-string v0, "java.lang.annotation.Annotation"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_309

    goto :goto_32c

    :cond_309
    const-string p0, "Annotation"

    return-object p0

    :sswitch_30c
    const-string v0, "java.lang.Cloneable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_315

    goto :goto_32c

    :cond_315
    const-string p0, "Cloneable"

    return-object p0

    :sswitch_318
    const-string v0, "java.lang.Integer"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_321

    goto :goto_32c

    :cond_321
    const-string p0, "Int"

    return-object p0

    :sswitch_324
    const-string v0, "kotlin.jvm.internal.DoubleCompanionObject"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_32e

    :goto_32c
    const/4 p0, 0x0

    return-object p0

    :cond_32e
    const-string p0, "Companion"

    return-object p0

    nop

    :sswitch_data_332
    .sparse-switch
        -0x7ae0c43d -> :sswitch_324
        -0x7a988a96 -> :sswitch_318
        -0x793eea9d -> :sswitch_30c
        -0x75fda146 -> :sswitch_300
        -0x5dab6ad2 -> :sswitch_2f4
        -0x52743c64 -> :sswitch_2e8
        -0x5274255e -> :sswitch_2dc
        -0x4f08842f -> :sswitch_2d0
        -0x46781814 -> :sswitch_2c7
        -0x3f507f75 -> :sswitch_2ba
        -0x2906f7a2 -> :sswitch_2ad
        -0x1f76ce78 -> :sswitch_2a0
        -0x1ec16c58 -> :sswitch_293
        -0xeb0f022 -> :sswitch_289
        -0xc5a9408 -> :sswitch_27f
        -0x9d7d2b6 -> :sswitch_272
        0x197ef -> :sswitch_268
        0x2e6108 -> :sswitch_25b
        0x2e9356 -> :sswitch_24e
        0x32c67c -> :sswitch_241
        0x3db6c28 -> :sswitch_234
        0x3ec5a5e -> :sswitch_227
        0x49a71c6 -> :sswitch_21d
        0x5d0225c -> :sswitch_213
        0x685847c -> :sswitch_209
        0x9415455 -> :sswitch_1ff
        0xd7b22d3 -> :sswitch_1f5
        0x148d6054 -> :sswitch_1eb
        0x17c0bc5c -> :sswitch_1e1
        0x17c1f055 -> :sswitch_1d4
        0x17c521d0 -> :sswitch_1ca
        0x1cc457e6 -> :sswitch_1c0
        0x1dcad22e -> :sswitch_1b3
        0x226988ec -> :sswitch_1a6
        0x23b44f83 -> :sswitch_19c
        0x2d605225 -> :sswitch_192
        0x3ec1b19d -> :sswitch_185
        0x3f697993 -> :sswitch_178
        0x473e3665 -> :sswitch_16b
        0x4c0855c6 -> :sswitch_15e
        0x52797ada -> :sswitch_154
        0x612cf26c -> :sswitch_147
        0x6fe35bb3 -> :sswitch_13d
    .end sparse-switch

    :pswitch_data_3e0
    .packed-switch -0x6bf3d83c
        :pswitch_130
        :pswitch_123
        :pswitch_116
        :pswitch_109
        :pswitch_fc
        :pswitch_ef
        :pswitch_e2
        :pswitch_d5
        :pswitch_c8
        :pswitch_bb
    .end packed-switch

    :pswitch_data_3f8
    .packed-switch -0x6bf3d81d
        :pswitch_ae
        :pswitch_a1
        :pswitch_94
    .end packed-switch

    :pswitch_data_402
    .packed-switch 0x4c695eb
        :pswitch_87
        :pswitch_7a
        :pswitch_6d
        :pswitch_60
        :pswitch_53
        :pswitch_46
        :pswitch_39
        :pswitch_2c
        :pswitch_1f
        :pswitch_12
    .end packed-switch
.end method
