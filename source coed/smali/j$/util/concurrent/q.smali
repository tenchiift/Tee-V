###### Class j$.util.concurrent.q (j$.util.concurrent.q)
.class public final Lj$/util/concurrent/q;
.super Lj$/util/concurrent/l;


# static fields
.field public static final h:Lj$/sun/misc/a;

.field public static final i:J


# instance fields
.field public e:Lj$/util/concurrent/r;

.field public volatile f:Lj$/util/concurrent/r;

.field public volatile g:Ljava/lang/Thread;

.field volatile lockState:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-class v0, Lj$/util/concurrent/ConcurrentHashMap;

    sget-object v0, Lj$/sun/misc/a;->b:Lj$/sun/misc/a;

    sput-object v0, Lj$/util/concurrent/q;->h:Lj$/sun/misc/a;

    const-class v1, Lj$/util/concurrent/q;

    const-string v2, "lockState"

    invoke-virtual {v0, v1, v2}, Lj$/sun/misc/a;->h(Ljava/lang/Class;Ljava/lang/String;)J

    move-result-wide v0

    sput-wide v0, Lj$/util/concurrent/q;->i:J

    return-void
.end method

.method public constructor <init>(Lj$/util/concurrent/r;)V
    .registers 12

    const/4 v0, -0x2

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, v1}, Lj$/util/concurrent/l;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object p1, p0, Lj$/util/concurrent/q;->f:Lj$/util/concurrent/r;

    move-object v0, v1

    :goto_8
    if-eqz p1, :cond_6c

    iget-object v2, p1, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    check-cast v2, Lj$/util/concurrent/r;

    iput-object v1, p1, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    iput-object v1, p1, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    const/4 v3, 0x0

    if-nez v0, :cond_1b

    iput-object v1, p1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    iput-boolean v3, p1, Lj$/util/concurrent/r;->i:Z

    :goto_19
    move-object v0, p1

    goto :goto_68

    :cond_1b
    iget-object v4, p1, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    iget v5, p1, Lj$/util/concurrent/l;->a:I

    move-object v6, v0

    move-object v7, v1

    :goto_21
    iget-object v8, v6, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    iget v9, v6, Lj$/util/concurrent/l;->a:I

    if-le v9, v5, :cond_29

    const/4 v8, -0x1

    goto :goto_51

    :cond_29
    if-ge v9, v5, :cond_2d

    const/4 v8, 0x1

    goto :goto_51

    :cond_2d
    if-nez v7, :cond_35

    invoke-static {v4}, Lj$/util/concurrent/ConcurrentHashMap;->c(Ljava/lang/Object;)Ljava/lang/Class;

    move-result-object v7

    if-eqz v7, :cond_4b

    :cond_35
    sget v9, Lj$/util/concurrent/ConcurrentHashMap;->g:I

    if-eqz v8, :cond_48

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    if-eq v9, v7, :cond_40

    goto :goto_48

    :cond_40
    move-object v9, v4

    check-cast v9, Ljava/lang/Comparable;

    invoke-interface {v9, v8}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v9

    goto :goto_49

    :cond_48
    :goto_48
    const/4 v9, 0x0

    :goto_49
    if-nez v9, :cond_50

    :cond_4b
    invoke-static {v4, v8}, Lj$/util/concurrent/q;->i(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v8

    goto :goto_51

    :cond_50
    move v8, v9

    :goto_51
    if-gtz v8, :cond_56

    iget-object v9, v6, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    goto :goto_58

    :cond_56
    iget-object v9, v6, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    :goto_58
    if-nez v9, :cond_6a

    iput-object v6, p1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    if-gtz v8, :cond_61

    iput-object p1, v6, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    goto :goto_63

    :cond_61
    iput-object p1, v6, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    :goto_63
    invoke-static {v0, p1}, Lj$/util/concurrent/q;->c(Lj$/util/concurrent/r;Lj$/util/concurrent/r;)Lj$/util/concurrent/r;

    move-result-object p1

    goto :goto_19

    :goto_68
    move-object p1, v2

    goto :goto_8

    :cond_6a
    move-object v6, v9

    goto :goto_21

    :cond_6c
    iput-object v0, p0, Lj$/util/concurrent/q;->e:Lj$/util/concurrent/r;

    return-void
.end method

.method public static b(Lj$/util/concurrent/r;Lj$/util/concurrent/r;)Lj$/util/concurrent/r;
    .registers 10

    :goto_0
    if-eqz p1, :cond_dc

    if-ne p1, p0, :cond_6

    goto/16 :goto_dc

    :cond_6
    iget-object v0, p1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    const/4 v1, 0x0

    if-nez v0, :cond_e

    iput-boolean v1, p1, Lj$/util/concurrent/r;->i:Z

    return-object p1

    :cond_e
    iget-boolean v2, p1, Lj$/util/concurrent/r;->i:Z

    if-eqz v2, :cond_15

    iput-boolean v1, p1, Lj$/util/concurrent/r;->i:Z

    return-object p0

    :cond_15
    iget-object v2, v0, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v2, p1, :cond_7d

    iget-object v2, v0, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    if-eqz v2, :cond_33

    iget-boolean v5, v2, Lj$/util/concurrent/r;->i:Z

    if-eqz v5, :cond_33

    iput-boolean v1, v2, Lj$/util/concurrent/r;->i:Z

    iput-boolean v4, v0, Lj$/util/concurrent/r;->i:Z

    invoke-static {p0, v0}, Lj$/util/concurrent/q;->g(Lj$/util/concurrent/r;Lj$/util/concurrent/r;)Lj$/util/concurrent/r;

    move-result-object p0

    iget-object v0, p1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    if-nez v0, :cond_31

    move-object v2, v3

    goto :goto_33

    :cond_31
    iget-object v2, v0, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    :cond_33
    :goto_33
    if-nez v2, :cond_37

    :goto_35
    move-object p1, v0

    goto :goto_0

    :cond_37
    iget-object v5, v2, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    iget-object v6, v2, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    if-eqz v6, :cond_41

    iget-boolean v7, v6, Lj$/util/concurrent/r;->i:Z

    if-nez v7, :cond_48

    :cond_41
    if-eqz v5, :cond_7a

    iget-boolean v7, v5, Lj$/util/concurrent/r;->i:Z

    if-nez v7, :cond_48

    goto :goto_7a

    :cond_48
    if-eqz v6, :cond_4e

    iget-boolean v6, v6, Lj$/util/concurrent/r;->i:Z

    if-nez v6, :cond_60

    :cond_4e
    if-eqz v5, :cond_52

    iput-boolean v1, v5, Lj$/util/concurrent/r;->i:Z

    :cond_52
    iput-boolean v4, v2, Lj$/util/concurrent/r;->i:Z

    invoke-static {p0, v2}, Lj$/util/concurrent/q;->h(Lj$/util/concurrent/r;Lj$/util/concurrent/r;)Lj$/util/concurrent/r;

    move-result-object p0

    iget-object v0, p1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    if-nez v0, :cond_5d

    goto :goto_5f

    :cond_5d
    iget-object v3, v0, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    :goto_5f
    move-object v2, v3

    :cond_60
    if-eqz v2, :cond_70

    if-nez v0, :cond_66

    const/4 p1, 0x0

    goto :goto_68

    :cond_66
    iget-boolean p1, v0, Lj$/util/concurrent/r;->i:Z

    :goto_68
    iput-boolean p1, v2, Lj$/util/concurrent/r;->i:Z

    iget-object p1, v2, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    if-eqz p1, :cond_70

    iput-boolean v1, p1, Lj$/util/concurrent/r;->i:Z

    :cond_70
    if-eqz v0, :cond_78

    iput-boolean v1, v0, Lj$/util/concurrent/r;->i:Z

    invoke-static {p0, v0}, Lj$/util/concurrent/q;->g(Lj$/util/concurrent/r;Lj$/util/concurrent/r;)Lj$/util/concurrent/r;

    move-result-object p0

    :cond_78
    :goto_78
    move-object p1, p0

    goto :goto_0

    :cond_7a
    :goto_7a
    iput-boolean v4, v2, Lj$/util/concurrent/r;->i:Z

    goto :goto_35

    :cond_7d
    if-eqz v2, :cond_93

    iget-boolean v5, v2, Lj$/util/concurrent/r;->i:Z

    if-eqz v5, :cond_93

    iput-boolean v1, v2, Lj$/util/concurrent/r;->i:Z

    iput-boolean v4, v0, Lj$/util/concurrent/r;->i:Z

    invoke-static {p0, v0}, Lj$/util/concurrent/q;->h(Lj$/util/concurrent/r;Lj$/util/concurrent/r;)Lj$/util/concurrent/r;

    move-result-object p0

    iget-object v0, p1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    if-nez v0, :cond_91

    move-object v2, v3

    goto :goto_93

    :cond_91
    iget-object v2, v0, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    :cond_93
    :goto_93
    if-nez v2, :cond_96

    goto :goto_35

    :cond_96
    iget-object v5, v2, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    iget-object v6, v2, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    if-eqz v5, :cond_a0

    iget-boolean v7, v5, Lj$/util/concurrent/r;->i:Z

    if-nez v7, :cond_a7

    :cond_a0
    if-eqz v6, :cond_d8

    iget-boolean v7, v6, Lj$/util/concurrent/r;->i:Z

    if-nez v7, :cond_a7

    goto :goto_d8

    :cond_a7
    if-eqz v5, :cond_ad

    iget-boolean v5, v5, Lj$/util/concurrent/r;->i:Z

    if-nez v5, :cond_bf

    :cond_ad
    if-eqz v6, :cond_b1

    iput-boolean v1, v6, Lj$/util/concurrent/r;->i:Z

    :cond_b1
    iput-boolean v4, v2, Lj$/util/concurrent/r;->i:Z

    invoke-static {p0, v2}, Lj$/util/concurrent/q;->g(Lj$/util/concurrent/r;Lj$/util/concurrent/r;)Lj$/util/concurrent/r;

    move-result-object p0

    iget-object v0, p1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    if-nez v0, :cond_bc

    goto :goto_be

    :cond_bc
    iget-object v3, v0, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    :goto_be
    move-object v2, v3

    :cond_bf
    if-eqz v2, :cond_cf

    if-nez v0, :cond_c5

    const/4 p1, 0x0

    goto :goto_c7

    :cond_c5
    iget-boolean p1, v0, Lj$/util/concurrent/r;->i:Z

    :goto_c7
    iput-boolean p1, v2, Lj$/util/concurrent/r;->i:Z

    iget-object p1, v2, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    if-eqz p1, :cond_cf

    iput-boolean v1, p1, Lj$/util/concurrent/r;->i:Z

    :cond_cf
    if-eqz v0, :cond_78

    iput-boolean v1, v0, Lj$/util/concurrent/r;->i:Z

    invoke-static {p0, v0}, Lj$/util/concurrent/q;->h(Lj$/util/concurrent/r;Lj$/util/concurrent/r;)Lj$/util/concurrent/r;

    move-result-object p0

    goto :goto_78

    :cond_d8
    :goto_d8
    iput-boolean v4, v2, Lj$/util/concurrent/r;->i:Z

    goto/16 :goto_35

    :cond_dc
    :goto_dc
    return-object p0
.end method

.method public static c(Lj$/util/concurrent/r;Lj$/util/concurrent/r;)Lj$/util/concurrent/r;
    .registers 10

    const/4 v0, 0x1

    iput-boolean v0, p1, Lj$/util/concurrent/r;->i:Z

    :cond_3
    :goto_3
    iget-object v1, p1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    const/4 v2, 0x0

    if-nez v1, :cond_b

    iput-boolean v2, p1, Lj$/util/concurrent/r;->i:Z

    return-object p1

    :cond_b
    iget-boolean v3, v1, Lj$/util/concurrent/r;->i:Z

    if-eqz v3, :cond_77

    iget-object v3, v1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    if-nez v3, :cond_15

    goto/16 :goto_77

    :cond_15
    iget-object v4, v3, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    const/4 v5, 0x0

    if-ne v1, v4, :cond_49

    iget-object v4, v3, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    if-eqz v4, :cond_29

    iget-boolean v6, v4, Lj$/util/concurrent/r;->i:Z

    if-eqz v6, :cond_29

    iput-boolean v2, v4, Lj$/util/concurrent/r;->i:Z

    iput-boolean v2, v1, Lj$/util/concurrent/r;->i:Z

    iput-boolean v0, v3, Lj$/util/concurrent/r;->i:Z

    goto :goto_55

    :cond_29
    iget-object v4, v1, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    if-ne p1, v4, :cond_3c

    invoke-static {p0, v1}, Lj$/util/concurrent/q;->g(Lj$/util/concurrent/r;Lj$/util/concurrent/r;)Lj$/util/concurrent/r;

    move-result-object p0

    iget-object p1, v1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    if-nez p1, :cond_37

    move-object v3, v5

    goto :goto_39

    :cond_37
    iget-object v3, p1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    :goto_39
    move-object v7, v1

    move-object v1, p1

    move-object p1, v7

    :cond_3c
    if-eqz v1, :cond_3

    iput-boolean v2, v1, Lj$/util/concurrent/r;->i:Z

    if-eqz v3, :cond_3

    iput-boolean v0, v3, Lj$/util/concurrent/r;->i:Z

    invoke-static {p0, v3}, Lj$/util/concurrent/q;->h(Lj$/util/concurrent/r;Lj$/util/concurrent/r;)Lj$/util/concurrent/r;

    move-result-object p0

    goto :goto_3

    :cond_49
    if-eqz v4, :cond_57

    iget-boolean v6, v4, Lj$/util/concurrent/r;->i:Z

    if-eqz v6, :cond_57

    iput-boolean v2, v4, Lj$/util/concurrent/r;->i:Z

    iput-boolean v2, v1, Lj$/util/concurrent/r;->i:Z

    iput-boolean v0, v3, Lj$/util/concurrent/r;->i:Z

    :goto_55
    move-object p1, v3

    goto :goto_3

    :cond_57
    iget-object v4, v1, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    if-ne p1, v4, :cond_6a

    invoke-static {p0, v1}, Lj$/util/concurrent/q;->h(Lj$/util/concurrent/r;Lj$/util/concurrent/r;)Lj$/util/concurrent/r;

    move-result-object p0

    iget-object p1, v1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    if-nez p1, :cond_65

    move-object v3, v5

    goto :goto_67

    :cond_65
    iget-object v3, p1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    :goto_67
    move-object v7, v1

    move-object v1, p1

    move-object p1, v7

    :cond_6a
    if-eqz v1, :cond_3

    iput-boolean v2, v1, Lj$/util/concurrent/r;->i:Z

    if-eqz v3, :cond_3

    iput-boolean v0, v3, Lj$/util/concurrent/r;->i:Z

    invoke-static {p0, v3}, Lj$/util/concurrent/q;->g(Lj$/util/concurrent/r;Lj$/util/concurrent/r;)Lj$/util/concurrent/r;

    move-result-object p0

    goto :goto_3

    :cond_77
    :goto_77
    return-object p0
.end method

.method public static g(Lj$/util/concurrent/r;Lj$/util/concurrent/r;)Lj$/util/concurrent/r;
    .registers 5

    if-eqz p1, :cond_26

    iget-object v0, p1, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    if-eqz v0, :cond_26

    iget-object v1, v0, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    iput-object v1, p1, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    if-eqz v1, :cond_e

    iput-object p1, v1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    :cond_e
    iget-object v1, p1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    iput-object v1, v0, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    if-nez v1, :cond_19

    const/4 p0, 0x0

    iput-boolean p0, v0, Lj$/util/concurrent/r;->i:Z

    move-object p0, v0

    goto :goto_22

    :cond_19
    iget-object v2, v1, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    if-ne v2, p1, :cond_20

    iput-object v0, v1, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    goto :goto_22

    :cond_20
    iput-object v0, v1, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    :goto_22
    iput-object p1, v0, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    iput-object v0, p1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    :cond_26
    return-object p0
.end method

.method public static h(Lj$/util/concurrent/r;Lj$/util/concurrent/r;)Lj$/util/concurrent/r;
    .registers 5

    if-eqz p1, :cond_26

    iget-object v0, p1, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    if-eqz v0, :cond_26

    iget-object v1, v0, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    iput-object v1, p1, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    if-eqz v1, :cond_e

    iput-object p1, v1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    :cond_e
    iget-object v1, p1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    iput-object v1, v0, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    if-nez v1, :cond_19

    const/4 p0, 0x0

    iput-boolean p0, v0, Lj$/util/concurrent/r;->i:Z

    move-object p0, v0

    goto :goto_22

    :cond_19
    iget-object v2, v1, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    if-ne v2, p1, :cond_20

    iput-object v0, v1, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    goto :goto_22

    :cond_20
    iput-object v0, v1, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    :goto_22
    iput-object p1, v0, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    iput-object v0, p1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    :cond_26
    return-object p0
.end method

.method public static i(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    if-eqz p0, :cond_1c

    if-eqz p1, :cond_1c

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1b

    goto :goto_1c

    :cond_1b
    return v0

    :cond_1c
    :goto_1c
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    if-gt p0, p1, :cond_28

    const/4 p0, -0x1

    return p0

    :cond_28
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public final a(ILjava/lang/Object;)Lj$/util/concurrent/l;
    .registers 11

    iget-object v0, p0, Lj$/util/concurrent/q;->f:Lj$/util/concurrent/r;

    :cond_2
    :goto_2
    const/4 v1, 0x0

    if-eqz v0, :cond_59

    iget v6, p0, Lj$/util/concurrent/q;->lockState:I

    and-int/lit8 v2, v6, 0x3

    if-eqz v2, :cond_20

    iget v1, v0, Lj$/util/concurrent/l;->a:I

    if-ne v1, p1, :cond_1c

    iget-object v1, v0, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    if-eq v1, p2, :cond_1b

    if-eqz v1, :cond_1c

    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    :cond_1b
    return-object v0

    :cond_1c
    iget-object v0, v0, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    move-object v3, p0

    goto :goto_2

    :cond_20
    sget-object v2, Lj$/util/concurrent/q;->h:Lj$/sun/misc/a;

    sget-wide v4, Lj$/util/concurrent/q;->i:J

    add-int/lit8 v7, v6, 0x4

    move-object v3, p0

    invoke-virtual/range {v2 .. v7}, Lj$/sun/misc/a;->c(Ljava/lang/Object;JII)Z

    move-result v6

    if-eqz v6, :cond_2

    const/4 v6, 0x6

    :try_start_2e
    iget-object v0, v3, Lj$/util/concurrent/q;->e:Lj$/util/concurrent/r;

    if-nez v0, :cond_33

    goto :goto_37

    :cond_33
    invoke-virtual {v0, p1, p2, v1}, Lj$/util/concurrent/r;->b(ILjava/lang/Object;Ljava/lang/Class;)Lj$/util/concurrent/r;

    move-result-object v1
    :try_end_37
    .catchall {:try_start_2e .. :try_end_37} :catchall_45

    :goto_37
    invoke-virtual {v2, p0, v4, v5}, Lj$/sun/misc/a;->e(Lj$/util/concurrent/q;J)I

    move-result p1

    if-ne p1, v6, :cond_44

    iget-object p1, v3, Lj$/util/concurrent/q;->g:Ljava/lang/Thread;

    if-eqz p1, :cond_44

    invoke-static {p1}, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V

    :cond_44
    return-object v1

    :catchall_45
    move-exception v0

    move-object p1, v0

    sget-object p2, Lj$/util/concurrent/q;->h:Lj$/sun/misc/a;

    sget-wide v0, Lj$/util/concurrent/q;->i:J

    invoke-virtual {p2, p0, v0, v1}, Lj$/sun/misc/a;->e(Lj$/util/concurrent/q;J)I

    move-result p2

    if-ne p2, v6, :cond_58

    iget-object p2, v3, Lj$/util/concurrent/q;->g:Ljava/lang/Thread;

    if-eqz p2, :cond_58

    invoke-static {p2}, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V

    :cond_58
    throw p1

    :cond_59
    move-object v3, p0

    return-object v1
.end method

.method public final d()V
    .registers 8

    sget-object v0, Lj$/util/concurrent/q;->h:Lj$/sun/misc/a;

    sget-wide v2, Lj$/util/concurrent/q;->i:J

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v1, p0

    invoke-virtual/range {v0 .. v5}, Lj$/sun/misc/a;->c(Ljava/lang/Object;JII)Z

    move-result v0

    move-object v2, v1

    if-nez v0, :cond_44

    const/4 v0, 0x0

    :cond_f
    :goto_f
    iget v5, v2, Lj$/util/concurrent/q;->lockState:I

    and-int/lit8 v1, v5, -0x3

    if-nez v1, :cond_26

    sget-object v1, Lj$/util/concurrent/q;->h:Lj$/sun/misc/a;

    sget-wide v3, Lj$/util/concurrent/q;->i:J

    const/4 v6, 0x1

    invoke-virtual/range {v1 .. v6}, Lj$/sun/misc/a;->c(Ljava/lang/Object;JII)Z

    move-result v1

    if-eqz v1, :cond_f

    if-eqz v0, :cond_44

    const/4 v0, 0x0

    iput-object v0, v2, Lj$/util/concurrent/q;->g:Ljava/lang/Thread;

    return-void

    :cond_26
    and-int/lit8 v1, v5, 0x2

    if-nez v1, :cond_3e

    sget-object v1, Lj$/util/concurrent/q;->h:Lj$/sun/misc/a;

    sget-wide v3, Lj$/util/concurrent/q;->i:J

    or-int/lit8 v6, v5, 0x2

    invoke-virtual/range {v1 .. v6}, Lj$/sun/misc/a;->c(Ljava/lang/Object;JII)Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iput-object v0, v2, Lj$/util/concurrent/q;->g:Ljava/lang/Thread;

    const/4 v0, 0x1

    goto :goto_f

    :cond_3e
    if-eqz v0, :cond_f

    invoke-static {p0}, Ljava/util/concurrent/locks/LockSupport;->park(Ljava/lang/Object;)V

    goto :goto_f

    :cond_44
    return-void
.end method

.method public final e(ILjava/lang/Object;Ljava/lang/Object;)Lj$/util/concurrent/r;
    .registers 15

    iget-object v0, p0, Lj$/util/concurrent/q;->e:Lj$/util/concurrent/r;

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v6, v0

    move-object v0, v7

    const/4 v1, 0x0

    :goto_7
    if-nez v6, :cond_18

    new-instance v1, Lj$/util/concurrent/r;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v1 .. v6}, Lj$/util/concurrent/r;-><init>(ILjava/lang/Object;Ljava/lang/Object;Lj$/util/concurrent/l;Lj$/util/concurrent/r;)V

    iput-object v1, p0, Lj$/util/concurrent/q;->e:Lj$/util/concurrent/r;

    iput-object v1, p0, Lj$/util/concurrent/q;->f:Lj$/util/concurrent/r;

    return-object v7

    :cond_18
    iget v4, v6, Lj$/util/concurrent/l;->a:I

    const/4 v9, 0x1

    if-le v4, p1, :cond_20

    const/4 v4, -0x1

    const/4 v10, -0x1

    goto :goto_71

    :cond_20
    if-ge v4, p1, :cond_24

    const/4 v10, 0x1

    goto :goto_71

    :cond_24
    iget-object v4, v6, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    if-eq v4, p2, :cond_ad

    if-eqz v4, :cond_32

    invoke-virtual {p2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_32

    goto/16 :goto_ad

    :cond_32
    if-nez v0, :cond_3a

    invoke-static {p2}, Lj$/util/concurrent/ConcurrentHashMap;->c(Ljava/lang/Object;)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_50

    :cond_3a
    sget v5, Lj$/util/concurrent/ConcurrentHashMap;->g:I

    if-eqz v4, :cond_4d

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    if-eq v5, v0, :cond_45

    goto :goto_4d

    :cond_45
    move-object v5, p2

    check-cast v5, Ljava/lang/Comparable;

    invoke-interface {v5, v4}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v5

    goto :goto_4e

    :cond_4d
    :goto_4d
    const/4 v5, 0x0

    :goto_4e
    if-nez v5, :cond_70

    :cond_50
    if-nez v1, :cond_6a

    iget-object v1, v6, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    if-eqz v1, :cond_5e

    invoke-virtual {v1, p1, p2, v0}, Lj$/util/concurrent/r;->b(ILjava/lang/Object;Ljava/lang/Class;)Lj$/util/concurrent/r;

    move-result-object v1

    if-nez v1, :cond_5d

    goto :goto_5e

    :cond_5d
    return-object v1

    :cond_5e
    :goto_5e
    iget-object v1, v6, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    if-eqz v1, :cond_69

    invoke-virtual {v1, p1, p2, v0}, Lj$/util/concurrent/r;->b(ILjava/lang/Object;Ljava/lang/Class;)Lj$/util/concurrent/r;

    move-result-object v1

    if-eqz v1, :cond_69

    return-object v1

    :cond_69
    const/4 v1, 0x1

    :cond_6a
    invoke-static {p2, v4}, Lj$/util/concurrent/q;->i(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v4

    move v10, v4

    goto :goto_71

    :cond_70
    move v10, v5

    :goto_71
    if-gtz v10, :cond_76

    iget-object v4, v6, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    goto :goto_78

    :cond_76
    iget-object v4, v6, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    :goto_78
    if-nez v4, :cond_aa

    iget-object v5, p0, Lj$/util/concurrent/q;->f:Lj$/util/concurrent/r;

    new-instance v1, Lj$/util/concurrent/r;

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v1 .. v6}, Lj$/util/concurrent/r;-><init>(ILjava/lang/Object;Ljava/lang/Object;Lj$/util/concurrent/l;Lj$/util/concurrent/r;)V

    iput-object v1, p0, Lj$/util/concurrent/q;->f:Lj$/util/concurrent/r;

    if-eqz v5, :cond_8a

    iput-object v1, v5, Lj$/util/concurrent/r;->h:Lj$/util/concurrent/r;

    :cond_8a
    if-gtz v10, :cond_8f

    iput-object v1, v6, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    goto :goto_91

    :cond_8f
    iput-object v1, v6, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    :goto_91
    iget-boolean v0, v6, Lj$/util/concurrent/r;->i:Z

    if-nez v0, :cond_98

    iput-boolean v9, v1, Lj$/util/concurrent/r;->i:Z

    return-object v7

    :cond_98
    invoke-virtual {p0}, Lj$/util/concurrent/q;->d()V

    :try_start_9b
    iget-object v0, p0, Lj$/util/concurrent/q;->e:Lj$/util/concurrent/r;

    invoke-static {v0, v1}, Lj$/util/concurrent/q;->c(Lj$/util/concurrent/r;Lj$/util/concurrent/r;)Lj$/util/concurrent/r;

    move-result-object v0

    iput-object v0, p0, Lj$/util/concurrent/q;->e:Lj$/util/concurrent/r;
    :try_end_a3
    .catchall {:try_start_9b .. :try_end_a3} :catchall_a6

    iput v8, p0, Lj$/util/concurrent/q;->lockState:I

    return-object v7

    :catchall_a6
    move-exception v0

    iput v8, p0, Lj$/util/concurrent/q;->lockState:I

    throw v0

    :cond_aa
    move-object v6, v4

    goto/16 :goto_7

    :cond_ad
    :goto_ad
    return-object v6
.end method

.method public final f(Lj$/util/concurrent/r;)Z
    .registers 12

    iget-object v0, p1, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    check-cast v0, Lj$/util/concurrent/r;

    iget-object v1, p1, Lj$/util/concurrent/r;->h:Lj$/util/concurrent/r;

    if-nez v1, :cond_b

    iput-object v0, p0, Lj$/util/concurrent/q;->f:Lj$/util/concurrent/r;

    goto :goto_d

    :cond_b
    iput-object v0, v1, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    :goto_d
    if-eqz v0, :cond_11

    iput-object v1, v0, Lj$/util/concurrent/r;->h:Lj$/util/concurrent/r;

    :cond_11
    iget-object v0, p0, Lj$/util/concurrent/q;->f:Lj$/util/concurrent/r;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1a

    iput-object v2, p0, Lj$/util/concurrent/q;->e:Lj$/util/concurrent/r;

    return v1

    :cond_1a
    iget-object v0, p0, Lj$/util/concurrent/q;->e:Lj$/util/concurrent/r;

    if-eqz v0, :cond_ce

    iget-object v3, v0, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    if-eqz v3, :cond_ce

    iget-object v3, v0, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    if-eqz v3, :cond_ce

    iget-object v3, v3, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    if-nez v3, :cond_2c

    goto/16 :goto_ce

    :cond_2c
    invoke-virtual {p0}, Lj$/util/concurrent/q;->d()V

    const/4 v1, 0x0

    :try_start_30
    iget-object v3, p1, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    iget-object v4, p1, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    if-eqz v3, :cond_87

    if-eqz v4, :cond_87

    move-object v5, v4

    :goto_39
    iget-object v6, v5, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    if-eqz v6, :cond_3f

    move-object v5, v6

    goto :goto_39

    :cond_3f
    iget-boolean v6, v5, Lj$/util/concurrent/r;->i:Z

    iget-boolean v7, p1, Lj$/util/concurrent/r;->i:Z

    iput-boolean v7, v5, Lj$/util/concurrent/r;->i:Z

    iput-boolean v6, p1, Lj$/util/concurrent/r;->i:Z

    iget-object v6, v5, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    iget-object v7, p1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    if-ne v5, v4, :cond_55

    iput-object v5, p1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    iput-object p1, v5, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    goto :goto_68

    :catchall_52
    move-exception p1

    goto/16 :goto_cb

    :cond_55
    iget-object v8, v5, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    iput-object v8, p1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    if-eqz v8, :cond_64

    iget-object v9, v8, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    if-ne v5, v9, :cond_62

    iput-object p1, v8, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    goto :goto_64

    :cond_62
    iput-object p1, v8, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    :cond_64
    :goto_64
    iput-object v4, v5, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    iput-object v5, v4, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    :goto_68
    iput-object v2, p1, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    iput-object v6, p1, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    if-eqz v6, :cond_70

    iput-object p1, v6, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    :cond_70
    iput-object v3, v5, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    iput-object v5, v3, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    iput-object v7, v5, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    if-nez v7, :cond_7a

    move-object v0, v5

    goto :goto_83

    :cond_7a
    iget-object v3, v7, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    if-ne p1, v3, :cond_81

    iput-object v5, v7, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    goto :goto_83

    :cond_81
    iput-object v5, v7, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    :goto_83
    if-eqz v6, :cond_8e

    move-object v3, v6

    goto :goto_8f

    :cond_87
    if-eqz v3, :cond_8a

    goto :goto_8f

    :cond_8a
    if-eqz v4, :cond_8e

    move-object v3, v4

    goto :goto_8f

    :cond_8e
    move-object v3, p1

    :goto_8f
    if-eq v3, p1, :cond_a8

    iget-object v4, p1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    iput-object v4, v3, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    if-nez v4, :cond_99

    move-object v0, v3

    goto :goto_a2

    :cond_99
    iget-object v5, v4, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    if-ne p1, v5, :cond_a0

    iput-object v3, v4, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    goto :goto_a2

    :cond_a0
    iput-object v3, v4, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    :goto_a2
    iput-object v2, p1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    iput-object v2, p1, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    iput-object v2, p1, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    :cond_a8
    iget-boolean v4, p1, Lj$/util/concurrent/r;->i:Z

    if-eqz v4, :cond_ad

    goto :goto_b1

    :cond_ad
    invoke-static {v0, v3}, Lj$/util/concurrent/q;->b(Lj$/util/concurrent/r;Lj$/util/concurrent/r;)Lj$/util/concurrent/r;

    move-result-object v0

    :goto_b1
    iput-object v0, p0, Lj$/util/concurrent/q;->e:Lj$/util/concurrent/r;

    if-ne p1, v3, :cond_c8

    iget-object v0, p1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;

    if-eqz v0, :cond_c8

    iget-object v3, v0, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    if-ne p1, v3, :cond_c0

    iput-object v2, v0, Lj$/util/concurrent/r;->f:Lj$/util/concurrent/r;

    goto :goto_c6

    :cond_c0
    iget-object v3, v0, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    if-ne p1, v3, :cond_c6

    iput-object v2, v0, Lj$/util/concurrent/r;->g:Lj$/util/concurrent/r;

    :cond_c6
    :goto_c6
    iput-object v2, p1, Lj$/util/concurrent/r;->e:Lj$/util/concurrent/r;
    :try_end_c8
    .catchall {:try_start_30 .. :try_end_c8} :catchall_52

    :cond_c8
    iput v1, p0, Lj$/util/concurrent/q;->lockState:I

    return v1

    :goto_cb
    iput v1, p0, Lj$/util/concurrent/q;->lockState:I

    throw p1

    :cond_ce
    :goto_ce
    return v1
.end method
