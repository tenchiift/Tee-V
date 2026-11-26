###### Class rh.k (rh.k)
.class public final Lrh/k;
.super Ljava/lang/Object;


# static fields
.field public static final a:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-boolean v0, Lvh/m1;->a:Z

    const/16 v0, 0x64

    invoke-static {v0}, Lvh/m1;->m(I)I

    move-result v0

    sput v0, Lrh/k;->a:I

    return-void
.end method

.method public static a(Landroid/content/Context;Lpc/a;Lpc/l;Lpc/a;Lah/y0;Lah/r4;Lah/s4;I)Landroid/view/GestureDetector;
    .registers 11

    and-int/lit8 v0, p7, 0x10

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p4, v1

    :cond_6
    and-int/lit8 v0, p7, 0x20

    if-eqz v0, :cond_b

    move-object p5, v1

    :cond_b
    and-int/lit8 p7, p7, 0x40

    if-eqz p7, :cond_11

    move-object p7, v1

    goto :goto_12

    :cond_11
    move-object p7, p6

    :goto_12
    new-instance v0, Landroid/view/GestureDetector;

    move-object p6, p3

    move-object p3, p1

    new-instance p1, Lrh/j;

    move-object v2, p5

    move-object p5, p2

    move-object p2, p4

    move-object p4, v2

    invoke-direct/range {p1 .. p7}, Lrh/j;-><init>(Lpc/a;Lpc/a;Lpc/l;Lpc/l;Lpc/a;Lpc/l;)V

    invoke-direct {v0, p0, p1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    return-object v0
.end method

.method public static b(Ljava/lang/String;)Lkg/e3;
    .registers 4

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x62

    const/4 v2, 0x0

    if-eq v0, v1, :cond_8d

    const/16 v1, 0x63

    if-eq v0, v1, :cond_81

    const/16 v1, 0x6c

    if-eq v0, v1, :cond_75

    const/16 v1, 0x72

    if-eq v0, v1, :cond_69

    const/16 v1, 0x74

    if-eq v0, v1, :cond_5d

    const/16 v1, 0xc4a

    if-eq v0, v1, :cond_51

    const/16 v1, 0xc50

    if-eq v0, v1, :cond_45

    const/16 v1, 0xe78

    if-eq v0, v1, :cond_39

    const/16 v1, 0xe7e

    if-eq v0, v1, :cond_2b

    goto/16 :goto_95

    :cond_2b
    const-string v0, "tr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_35

    goto/16 :goto_95

    :cond_35
    sget-object p0, Lkg/g3;->B0:Lkg/g3;

    goto/16 :goto_99

    :cond_39
    const-string v0, "tl"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_42

    goto :goto_95

    :cond_42
    sget-object p0, Lkg/g3;->z0:Lkg/g3;

    goto :goto_99

    :cond_45
    const-string v0, "br"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4e

    goto :goto_95

    :cond_4e
    sget-object p0, Lkg/g3;->H0:Lkg/g3;

    goto :goto_99

    :cond_51
    const-string v0, "bl"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5a

    goto :goto_95

    :cond_5a
    sget-object p0, Lkg/g3;->F0:Lkg/g3;

    goto :goto_99

    :cond_5d
    const-string v0, "t"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_66

    goto :goto_95

    :cond_66
    sget-object p0, Lkg/g3;->A0:Lkg/g3;

    goto :goto_99

    :cond_69
    const-string v0, "r"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_72

    goto :goto_95

    :cond_72
    sget-object p0, Lkg/g3;->E0:Lkg/g3;

    goto :goto_99

    :cond_75
    const-string v0, "l"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7e

    goto :goto_95

    :cond_7e
    sget-object p0, Lkg/g3;->C0:Lkg/g3;

    goto :goto_99

    :cond_81
    const-string v0, "c"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8a

    goto :goto_95

    :cond_8a
    sget-object p0, Lkg/g3;->D0:Lkg/g3;

    goto :goto_99

    :cond_8d
    const-string v0, "b"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_97

    :goto_95
    move-object p0, v2

    goto :goto_99

    :cond_97
    sget-object p0, Lkg/g3;->G0:Lkg/g3;

    :goto_99
    if-eqz p0, :cond_a0

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_a0
    return-object v2
.end method

.method public static c(Ljava/lang/Float;Ljava/lang/Float;II)Ljava/lang/String;
    .registers 6

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    sget v0, Lrh/k;->a:I

    if-ltz p0, :cond_2b

    if-gt p0, v0, :cond_2b

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    if-ltz p0, :cond_15

    if-gt p0, v0, :cond_15

    const-string p0, "tl"

    return-object p0

    :cond_15
    sub-int p1, p3, v0

    invoke-static {p3, p1}, Luc/j;->s(II)Luc/d;

    move-result-object p1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1, p0}, Ldc/s;->U(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_28

    const-string p0, "bl"

    return-object p0

    :cond_28
    const-string p0, "l"

    return-object p0

    :cond_2b
    sub-int v1, p2, v0

    invoke-static {p2, v1}, Luc/j;->s(II)Luc/d;

    move-result-object p2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p2, p0}, Ldc/s;->U(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5c

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    if-ltz p0, :cond_46

    if-gt p0, v0, :cond_46

    const-string p0, "tr"

    return-object p0

    :cond_46
    sub-int p1, p3, v0

    invoke-static {p3, p1}, Luc/j;->s(II)Luc/d;

    move-result-object p1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1, p0}, Ldc/s;->U(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_59

    const-string p0, "br"

    return-object p0

    :cond_59
    const-string p0, "r"

    return-object p0

    :cond_5c
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    if-ltz p0, :cond_67

    if-gt p0, v0, :cond_67

    const-string p0, "t"

    return-object p0

    :cond_67
    sub-int p1, p3, v0

    invoke-static {p3, p1}, Luc/j;->s(II)Luc/d;

    move-result-object p1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1, p0}, Ldc/s;->U(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7a

    const-string p0, "b"

    return-object p0

    :cond_7a
    const-string p0, "c"

    return-object p0
.end method

.method public static d(Ljava/lang/String;ZZ)Lkg/e3;
    .registers 6

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x62

    const/4 v2, 0x0

    if-eq v0, v1, :cond_77

    const/16 v1, 0x63

    if-eq v0, v1, :cond_5a

    const/16 v1, 0x6c

    if-eq v0, v1, :cond_47

    const/16 v1, 0x72

    if-eq v0, v1, :cond_34

    const/16 v1, 0x74

    if-eq v0, v1, :cond_1b

    goto/16 :goto_7f

    :cond_1b
    const-string v0, "t"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_25

    goto/16 :goto_7f

    :cond_25
    if-eqz p1, :cond_31

    if-eqz p2, :cond_2d

    sget-object p0, Lkg/g3;->H3:Lkg/g3;

    goto/16 :goto_89

    :cond_2d
    sget-object p0, Lkg/g3;->I3:Lkg/g3;

    goto/16 :goto_89

    :cond_31
    :goto_31
    move-object p0, v2

    goto/16 :goto_89

    :cond_34
    const-string v0, "r"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3d

    goto :goto_7f

    :cond_3d
    if-nez p1, :cond_31

    if-eqz p2, :cond_44

    sget-object p0, Lkg/g3;->N3:Lkg/g3;

    goto :goto_89

    :cond_44
    sget-object p0, Lkg/g3;->O3:Lkg/g3;

    goto :goto_89

    :cond_47
    const-string v0, "l"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_50

    goto :goto_7f

    :cond_50
    if-nez p1, :cond_31

    if-eqz p2, :cond_57

    sget-object p0, Lkg/g3;->L3:Lkg/g3;

    goto :goto_89

    :cond_57
    sget-object p0, Lkg/g3;->M3:Lkg/g3;

    goto :goto_89

    :cond_5a
    const-string v0, "c"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_63

    goto :goto_7f

    :cond_63
    if-eqz p1, :cond_6a

    if-eqz p2, :cond_6a

    sget-object p0, Lkg/g3;->F3:Lkg/g3;

    goto :goto_89

    :cond_6a
    if-eqz p1, :cond_6f

    sget-object p0, Lkg/g3;->G3:Lkg/g3;

    goto :goto_89

    :cond_6f
    if-eqz p2, :cond_74

    sget-object p0, Lkg/g3;->J3:Lkg/g3;

    goto :goto_89

    :cond_74
    sget-object p0, Lkg/g3;->K3:Lkg/g3;

    goto :goto_89

    :cond_77
    const-string v0, "b"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_80

    :goto_7f
    goto :goto_31

    :cond_80
    if-eqz p1, :cond_31

    if-eqz p2, :cond_87

    sget-object p0, Lkg/g3;->D3:Lkg/g3;

    goto :goto_89

    :cond_87
    sget-object p0, Lkg/g3;->E3:Lkg/g3;

    :goto_89
    if-eqz p0, :cond_90

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_90
    return-object v2
.end method

.method public static e(Ljava/lang/String;)Lkg/e3;
    .registers 4

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x62

    const/4 v2, 0x0

    if-eq v0, v1, :cond_6a

    const/16 v1, 0x63

    if-eq v0, v1, :cond_5e

    const/16 v1, 0x74

    if-eq v0, v1, :cond_52

    const/16 v1, 0xc4a

    if-eq v0, v1, :cond_46

    const/16 v1, 0xc50

    if-eq v0, v1, :cond_3a

    const/16 v1, 0xe78

    if-eq v0, v1, :cond_2e

    const/16 v1, 0xe7e

    if-eq v0, v1, :cond_22

    goto :goto_72

    :cond_22
    const-string v0, "tr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2b

    goto :goto_72

    :cond_2b
    sget-object p0, Lkg/g3;->S3:Lkg/g3;

    goto :goto_76

    :cond_2e
    const-string v0, "tl"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_37

    goto :goto_72

    :cond_37
    sget-object p0, Lkg/g3;->Q3:Lkg/g3;

    goto :goto_76

    :cond_3a
    const-string v0, "br"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_43

    goto :goto_72

    :cond_43
    sget-object p0, Lkg/g3;->W3:Lkg/g3;

    goto :goto_76

    :cond_46
    const-string v0, "bl"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4f

    goto :goto_72

    :cond_4f
    sget-object p0, Lkg/g3;->U3:Lkg/g3;

    goto :goto_76

    :cond_52
    const-string v0, "t"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5b

    goto :goto_72

    :cond_5b
    sget-object p0, Lkg/g3;->R3:Lkg/g3;

    goto :goto_76

    :cond_5e
    const-string v0, "c"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_67

    goto :goto_72

    :cond_67
    sget-object p0, Lkg/g3;->T3:Lkg/g3;

    goto :goto_76

    :cond_6a
    const-string v0, "b"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_74

    :goto_72
    move-object p0, v2

    goto :goto_76

    :cond_74
    sget-object p0, Lkg/g3;->V3:Lkg/g3;

    :goto_76
    if-eqz p0, :cond_7d

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_7d
    return-object v2
.end method
