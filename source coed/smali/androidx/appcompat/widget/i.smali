###### Class androidx.appcompat.widget.i (androidx.appcompat.widget.i)
.class public Landroidx/appcompat/widget/i;
.super Ljava/lang/Object;


# direct methods
.method public static final a(Ltf/d;Ljava/lang/String;)Z
    .registers 5

    iget-object p0, p0, Ltf/d;->b:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    if-nez p0, :cond_17

    goto :goto_25

    :cond_17
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    cmp-long v2, v0, p0

    if-gez v2, :cond_25

    const/4 p0, 0x1

    return p0

    :cond_25
    :goto_25
    const/4 p0, 0x0

    return p0
.end method

.method public static final b(Lec/c;Ljava/lang/String;Ljava/lang/Long;)V
    .registers 8

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_c

    const/4 p2, 0x0

    goto :goto_19

    :cond_c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    add-long/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    :goto_19
    invoke-virtual {p0, p1, p2}, Lec/c;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static final c(Ljava/lang/Appendable;I)V
    .registers 4

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p1, :cond_b

    const-string v1, "\t"

    invoke-interface {p0, v1}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_b
    return-void
.end method

.method public static final d(Ljava/lang/Throwable;Ljava/lang/Appendable;ILjava/lang/String;[Ljava/lang/StackTraceElement;ILjava/util/IdentityHashMap;)V
    .registers 17

    move-object/from16 v6, p6

    invoke-virtual {v6, p0}, Ljava/util/IdentityHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const/16 v2, 0xa

    const/4 v3, 0x1

    if-eqz v1, :cond_26

    invoke-static {p1, v3}, Landroidx/appcompat/widget/i;->c(Ljava/lang/Appendable;I)V

    const-string p2, "[CIRCULAR REFERENCE: "

    invoke-interface {p1, p2}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    move-result-object p0

    const-string p1, "]"

    invoke-interface {p0, p1}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    move-result-object p0

    invoke-interface {p0, v2}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    return-void

    :cond_26
    sget-object v1, Lcc/r;->a:Lcc/r;

    invoke-virtual {v6, p0, v1}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static/range {p1 .. p2}, Landroidx/appcompat/widget/i;->c(Ljava/lang/Appendable;I)V

    invoke-interface {p1, p3}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    move-result-object p3

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p3, v1}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    move-result-object p3

    invoke-interface {p3, v2}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    instance-of p3, p0, Ljava/lang/StackOverflowError;

    const/4 v1, 0x0

    if-eqz p3, :cond_53

    aget-object p3, p4, v1

    array-length v4, p4

    :goto_45
    if-ge v3, v4, :cond_53

    aget-object v5, p4, v3

    invoke-static {p3, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_50

    goto :goto_54

    :cond_50
    add-int/lit8 v3, v3, 0x1

    goto :goto_45

    :cond_53
    const/4 v3, 0x0

    :goto_54
    if-lez v3, :cond_58

    move p3, v3

    goto :goto_5a

    :cond_58
    array-length p3, p4

    sub-int/2addr p3, p5

    :goto_5a
    const/4 v4, 0x0

    :goto_5b
    if-ge v4, p3, :cond_68

    aget-object v5, p4, v4

    add-int/lit8 v7, p2, 0x1

    const/4 v8, 0x4

    invoke-static {v5, p1, v7, v8}, Landroidx/appcompat/widget/i;->e(Ljava/lang/StackTraceElement;Ljava/lang/Appendable;II)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_5b

    :cond_68
    const-string p3, "... "

    if-lez v3, :cond_87

    add-int/lit8 v4, p2, 0x1

    invoke-static {p1, v4}, Landroidx/appcompat/widget/i;->c(Ljava/lang/Appendable;I)V

    invoke-interface {p1, p3}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    move-result-object p3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p3, v3}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    move-result-object p3

    const-string v3, " calls repeat"

    invoke-interface {p3, v3}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    move-result-object p3

    invoke-interface {p3, v2}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    goto :goto_a3

    :cond_87
    if-eqz p5, :cond_a3

    add-int/lit8 v3, p2, 0x1

    invoke-static {p1, v3}, Landroidx/appcompat/widget/i;->c(Ljava/lang/Appendable;I)V

    invoke-interface {p1, p3}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    move-result-object p3

    invoke-static {p5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p3, v3}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    move-result-object p3

    const-string v3, " more"

    invoke-interface {p3, v3}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    move-result-object p3

    invoke-interface {p3, v2}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    :cond_a3
    :goto_a3
    invoke-virtual {p0}, Ljava/lang/Throwable;->getSuppressed()[Ljava/lang/Throwable;

    move-result-object p3

    array-length v8, p3

    const/4 v9, 0x0

    :goto_a9
    if-ge v9, v8, :cond_c4

    aget-object v1, p3, v9

    invoke-virtual {v1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v5

    add-int/lit8 v3, p2, 0x1

    const-string v4, "Suppressed: "

    invoke-static {p4, v5}, Landroidx/appcompat/widget/i;->l([Ljava/lang/StackTraceElement;[Ljava/lang/StackTraceElement;)I

    move-result v6

    move-object v2, p1

    move-object/from16 v7, p6

    invoke-static/range {v1 .. v7}, Landroidx/appcompat/widget/i;->d(Ljava/lang/Throwable;Ljava/lang/Appendable;ILjava/lang/String;[Ljava/lang/StackTraceElement;ILjava/util/IdentityHashMap;)V

    add-int/lit8 v9, v9, 0x1

    move-object/from16 v6, p6

    goto :goto_a9

    :cond_c4
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    if-eqz p0, :cond_dc

    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v4

    const-string v3, "Caused by: "

    invoke-static {p4, v4}, Landroidx/appcompat/widget/i;->l([Ljava/lang/StackTraceElement;[Ljava/lang/StackTraceElement;)I

    move-result v5

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object/from16 v6, p6

    invoke-static/range {v0 .. v6}, Landroidx/appcompat/widget/i;->d(Ljava/lang/Throwable;Ljava/lang/Appendable;ILjava/lang/String;[Ljava/lang/StackTraceElement;ILjava/util/IdentityHashMap;)V

    :cond_dc
    return-void
.end method

.method public static e(Ljava/lang/StackTraceElement;Ljava/lang/Appendable;II)V
    .registers 5

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_5

    const/4 p2, 0x1

    :cond_5
    invoke-static {p1, p2}, Landroidx/appcompat/widget/i;->c(Ljava/lang/Appendable;I)V

    const-string p2, "at "

    invoke-interface {p1, p2}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->isNativeMethod()Z

    move-result p2

    if-eqz p2, :cond_16

    const-string p2, "Native Method"

    goto :goto_1e

    :cond_16
    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1e

    const-string p2, "Unknown Source"

    :cond_1e
    :goto_1e
    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p3}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    move-result-object p3

    const-string v0, "."

    invoke-interface {p3, v0}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    move-result-object p3

    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    move-result-object p3

    const-string v0, "("

    invoke-interface {p3, v0}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    move-result-object p3

    invoke-interface {p3, p2}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result p2

    if-ltz p2, :cond_54

    const-string p2, ":"

    invoke-interface {p1, p2}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    move-result-object p2

    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    :cond_54
    const-string p0, ")"

    invoke-interface {p1, p0}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    move-result-object p0

    const/16 p1, 0xa

    invoke-interface {p0, p1}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    return-void
.end method

.method public static final f(I)V
    .registers 2

    const/4 v0, 0x1

    if-lt p0, v0, :cond_4

    return-void

    :cond_4
    const-string v0, "Expected positive parallelism level, but got "

    invoke-static {p0, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static g(FFF)F
    .registers 4

    cmpg-float v0, p0, p1

    if-gez v0, :cond_5

    return p1

    :cond_5
    cmpl-float p1, p0, p2

    if-lez p1, :cond_a

    return p2

    :cond_a
    return p0
.end method

.method public static h(III)I
    .registers 3

    if-ge p0, p1, :cond_3

    return p1

    :cond_3
    if-le p0, p2, :cond_6

    return p2

    :cond_6
    return p0
.end method

.method public static i(Lgc/d;Lgc/d;Lpc/p;)Lgc/d;
    .registers 5

    instance-of v0, p2, Lic/a;

    if-eqz v0, :cond_b

    check-cast p2, Lic/a;

    invoke-virtual {p2, p0, p1}, Lic/a;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p0

    return-object p0

    :cond_b
    invoke-interface {p1}, Lgc/d;->getContext()Lgc/f;

    move-result-object v0

    sget-object v1, Lgc/g;->a:Lgc/g;

    if-ne v0, v1, :cond_19

    new-instance v0, Lhc/b;

    invoke-direct {v0, p1, p0, p2}, Lhc/b;-><init>(Lgc/d;Lgc/d;Lpc/p;)V

    return-object v0

    :cond_19
    new-instance v1, Lhc/c;

    invoke-direct {v1, p1, v0, p2, p0}, Lhc/c;-><init>(Lgc/d;Lgc/f;Lpc/p;Lgc/d;)V

    return-object v1
.end method

.method public static final j(J)J
    .registers 4

    const/4 v0, 0x1

    shl-long/2addr p0, v0

    const-wide/16 v0, 0x1

    add-long/2addr p0, v0

    sget v0, Lyc/b;->d:I

    sget v0, Lyc/c;->a:I

    return-wide p0
.end method

.method public static k(Lcom/google/protobuf/ByteString;)Ljava/lang/String;
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/google/protobuf/ByteString;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    :goto_a
    invoke-virtual {p0}, Lcom/google/protobuf/ByteString;->size()I

    move-result v2

    if-ge v1, v2, :cond_8f

    invoke-virtual {p0, v1}, Lcom/google/protobuf/ByteString;->byteAt(I)B

    move-result v2

    const/16 v3, 0x22

    if-eq v2, v3, :cond_86

    const/16 v3, 0x27

    if-eq v2, v3, :cond_80

    const/16 v3, 0x5c

    if-eq v2, v3, :cond_7a

    packed-switch v2, :pswitch_data_94

    const/16 v4, 0x20

    if-lt v2, v4, :cond_30

    const/16 v4, 0x7e

    if-gt v2, v4, :cond_30

    int-to-char v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_8b

    :cond_30
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    ushr-int/lit8 v3, v2, 0x6

    and-int/lit8 v3, v3, 0x3

    add-int/lit8 v3, v3, 0x30

    int-to-char v3, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    ushr-int/lit8 v3, v2, 0x3

    and-int/lit8 v3, v3, 0x7

    add-int/lit8 v3, v3, 0x30

    int-to-char v3, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v2, v2, 0x7

    add-int/lit8 v2, v2, 0x30

    int-to-char v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_8b

    :pswitch_50
    const-string v2, "\\r"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8b

    :pswitch_56
    const-string v2, "\\f"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8b

    :pswitch_5c
    const-string v2, "\\v"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8b

    :pswitch_62
    const-string v2, "\\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8b

    :pswitch_68
    const-string v2, "\\t"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8b

    :pswitch_6e
    const-string v2, "\\b"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8b

    :pswitch_74
    const-string v2, "\\a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8b

    :cond_7a
    const-string v2, "\\\\"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8b

    :cond_80
    const-string v2, "\\\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8b

    :cond_86
    const-string v2, "\\\""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_8b
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_a

    :cond_8f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_data_94
    .packed-switch 0x7
        :pswitch_74
        :pswitch_6e
        :pswitch_68
        :pswitch_62
        :pswitch_5c
        :pswitch_56
        :pswitch_50
    .end packed-switch
.end method

.method public static final l([Ljava/lang/StackTraceElement;[Ljava/lang/StackTraceElement;)I
    .registers 6

    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    array-length v1, p1

    add-int/lit8 v1, v1, -0x1

    :goto_6
    if-ltz v0, :cond_19

    if-ltz v1, :cond_19

    aget-object v2, p0, v0

    aget-object v3, p1, v1

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    add-int/lit8 v0, v0, -0x1

    add-int/lit8 v1, v1, -0x1

    goto :goto_6

    :cond_19
    array-length p0, p0

    add-int/lit8 p0, p0, -0x1

    sub-int/2addr p0, v0

    return p0
.end method

.method public static m(Lwb/m;I)V
    .registers 22

    move-object/from16 v0, p0

    iget-object v1, v0, Lwb/m;->p:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_d

    goto :goto_44

    :cond_d
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lwb/q;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    :goto_1c
    if-ge v6, v5, :cond_3a

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lwb/q;

    iget v9, v8, Lwb/q;->a:I

    iget v10, v2, Lwb/q;->b:I

    if-ne v9, v10, :cond_2f

    iget v8, v8, Lwb/q;->b:I

    iput v8, v2, Lwb/q;->b:I

    goto :goto_37

    :cond_2f
    add-int/lit8 v7, v7, 0x1

    if-eq v7, v6, :cond_36

    invoke-virtual {v1, v7, v8}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_36
    move-object v2, v8

    :goto_37
    add-int/lit8 v6, v6, 0x1

    goto :goto_1c

    :cond_3a
    add-int/2addr v7, v4

    if-le v5, v7, :cond_44

    invoke-virtual {v1, v7, v5}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->clear()V

    :cond_44
    :goto_44
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lwb/q;

    iget v5, v2, Lwb/q;->a:I

    iget v6, v0, Lwb/m;->e:I

    iget v7, v0, Lwb/m;->o:I

    sub-int v7, v6, v7

    add-int/lit8 v8, v7, -0xc

    sub-int v9, v7, v5

    sub-int/2addr v6, v5

    add-int v10, v6, v9

    if-ge v8, v10, :cond_5d

    const/4 v10, 0x1

    goto :goto_5e

    :cond_5d
    const/4 v10, 0x0

    :goto_5e
    if-nez v10, :cond_6b

    iget-wide v11, v0, Lwb/m;->f:J

    iget-object v13, v0, Lwb/m;->i:Lwb/l;

    invoke-virtual {v13, v5, v6}, Lwb/l;->b(II)J

    move-result-wide v13

    xor-long/2addr v11, v13

    iput-wide v11, v0, Lwb/m;->f:J

    :cond_6b
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v6

    iget v11, v0, Lwb/m;->e:I

    add-int/lit8 v12, v6, -0x1

    invoke-virtual {v1, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lwb/q;

    iget v13, v13, Lwb/q;->b:I

    sub-int/2addr v11, v13

    if-lez v11, :cond_80

    move v13, v6

    goto :goto_81

    :cond_80
    move v13, v12

    :goto_81
    new-array v14, v13, [I

    new-array v15, v13, [I

    const/16 v16, 0x1

    iget v4, v2, Lwb/q;->a:I

    iget v2, v2, Lwb/q;->b:I

    const/4 v3, 0x1

    :goto_8c
    if-ge v3, v6, :cond_b7

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v18, v1

    move-object/from16 v1, v17

    check-cast v1, Lwb/q;

    move/from16 v17, v3

    iget v3, v1, Lwb/q;->a:I

    sub-int/2addr v3, v2

    move/from16 v19, v6

    iget-object v6, v0, Lwb/m;->i:Lwb/l;

    iget-object v6, v6, Lwb/l;->b:[B

    invoke-static {v6, v2, v6, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v6, v17, -0x1

    aput v2, v14, v6

    sub-int/2addr v2, v4

    aput v2, v15, v6

    add-int/2addr v4, v3

    iget v2, v1, Lwb/q;->b:I

    add-int/lit8 v3, v17, 0x1

    move-object/from16 v1, v18

    move/from16 v6, v19

    goto :goto_8c

    :cond_b7
    move-object/from16 v18, v1

    if-lez v11, :cond_c7

    iget-object v1, v0, Lwb/m;->i:Lwb/l;

    iget-object v1, v1, Lwb/l;->b:[B

    invoke-static {v1, v2, v1, v4, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aput v2, v14, v12

    sub-int/2addr v2, v4

    aput v2, v15, v12

    :cond_c7
    const/4 v1, 0x0

    iput v1, v0, Lwb/m;->o:I

    invoke-virtual/range {v18 .. v18}, Ljava/util/ArrayList;->clear()V

    if-eqz v10, :cond_da

    iget-object v1, v0, Lwb/m;->i:Lwb/l;

    const/16 v2, 0xc

    invoke-virtual {v1, v2, v8}, Lwb/l;->b(II)J

    move-result-wide v1

    iput-wide v1, v0, Lwb/m;->f:J

    goto :goto_e5

    :cond_da
    iget-wide v1, v0, Lwb/m;->f:J

    iget-object v3, v0, Lwb/m;->i:Lwb/l;

    invoke-virtual {v3, v5, v9}, Lwb/l;->b(II)J

    move-result-wide v3

    xor-long/2addr v1, v3

    iput-wide v1, v0, Lwb/m;->f:J

    :goto_e5
    iput v7, v0, Lwb/m;->e:I

    iget-object v1, v0, Lwb/m;->d:Lxb/a;

    if-eqz v1, :cond_ee

    const/high16 v1, 0x40000000    # 2.0f

    or-int/2addr v8, v1

    :cond_ee
    iget v1, v0, Lwb/m;->x:I

    const/4 v2, 0x4

    if-nez v1, :cond_12f

    iget-object v1, v0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    const/4 v3, -0x1

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v3}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    iget-object v1, v0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    iget-wide v6, v0, Lwb/m;->f:J

    invoke-virtual {v1, v2, v6, v7}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    iget-object v1, v0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v1, v5}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v1, v0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    iget-object v3, v0, Lwb/m;->i:Lwb/l;

    iget-object v3, v3, Lwb/l;->b:[B

    invoke-virtual {v1, v3, v5, v9}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    iget-object v1, v0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v1, v4, v8}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    iget-object v1, v0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v1, v4, v8}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    iget-object v1, v0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    iget-wide v3, v0, Lwb/m;->f:J

    invoke-virtual {v1, v2, v3, v4}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    iget-object v1, v0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v1, v5}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v1, v0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    iget-object v2, v0, Lwb/m;->i:Lwb/l;

    iget-object v2, v2, Lwb/l;->b:[B

    invoke-virtual {v1, v2, v5, v9}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    goto :goto_13c

    :cond_12f
    iget-object v1, v0, Lwb/m;->i:Lwb/l;

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v8}, Lwb/l;->m(II)V

    iget-object v1, v0, Lwb/m;->i:Lwb/l;

    iget-wide v3, v0, Lwb/m;->f:J

    invoke-virtual {v1, v2, v3, v4}, Lwb/l;->n(IJ)V

    :goto_13c
    iget v1, v0, Lwb/m;->e:I

    add-int v1, v1, p1

    iget-object v2, v0, Lwb/m;->i:Lwb/l;

    iget-object v2, v2, Lwb/l;->b:[B

    array-length v2, v2

    sub-int/2addr v2, v1

    const v3, 0x8000

    if-le v2, v3, :cond_159

    sget v2, Lwb/m;->B:I

    add-int/2addr v1, v2

    invoke-static {v2, v1}, Lwb/o;->e(II)I

    move-result v1

    iget-object v2, v0, Lwb/m;->i:Lwb/l;

    iget-object v2, v2, Lwb/l;->b:[B

    array-length v3, v2

    if-lt v1, v3, :cond_15b

    :cond_159
    const/4 v6, 0x0

    goto :goto_1a3

    :cond_15b
    new-array v3, v1, [B

    iget v4, v0, Lwb/m;->e:I

    const/4 v6, 0x0

    invoke-static {v2, v6, v3, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v2, v0, Lwb/m;->i:Lwb/l;

    iput-object v3, v2, Lwb/l;->b:[B

    iget v2, v0, Lwb/m;->x:I

    if-nez v2, :cond_19e

    iget-object v2, v0, Lwb/m;->s:Ljava/nio/channels/FileChannel;

    int-to-long v3, v1

    const/4 v7, 0x0

    :try_start_16f
    invoke-virtual {v2, v3, v4}, Ljava/nio/channels/FileChannel;->truncate(J)Ljava/nio/channels/FileChannel;

    invoke-static {v2, v1}, Lwb/o;->l(Ljava/nio/channels/FileChannel;I)Ljava/nio/MappedByteBuffer;

    move-result-object v2
    :try_end_176
    .catch Ljava/io/IOException; {:try_start_16f .. :try_end_176} :catch_177

    goto :goto_178

    :catch_177
    move-object v2, v7

    :goto_178
    iget-object v8, v0, Lwb/m;->t:Ljava/nio/channels/FileChannel;

    :try_start_17a
    invoke-virtual {v8, v3, v4}, Ljava/nio/channels/FileChannel;->truncate(J)Ljava/nio/channels/FileChannel;

    invoke-static {v8, v1}, Lwb/o;->l(Ljava/nio/channels/FileChannel;I)Ljava/nio/MappedByteBuffer;

    move-result-object v7
    :try_end_181
    .catch Ljava/io/IOException; {:try_start_17a .. :try_end_181} :catch_182

    goto :goto_183

    :catch_182
    nop

    :goto_183
    if-eqz v2, :cond_18d

    if-nez v7, :cond_188

    goto :goto_18d

    :cond_188
    iput-object v2, v0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    iput-object v7, v0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    goto :goto_19e

    :cond_18d
    :goto_18d
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "map failed"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    const-string v2, "FastKV"

    iget-object v3, v0, Lwb/m;->b:Ljava/lang/String;

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-static {v0}, Lwb/o;->q(Lwb/m;)V

    :cond_19e
    :goto_19e
    const-string v1, "truncate finish"

    invoke-static {v0, v1}, Ld7/j;->i(Lwb/m;Ljava/lang/String;)V

    :goto_1a3
    iget-object v1, v0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1ad
    :goto_1ad
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1ec

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lwb/b;

    iget v3, v2, Lwb/b;->a:I

    if-le v3, v5, :cond_1ad

    add-int/lit8 v4, v13, -0x1

    move v7, v4

    const/4 v4, 0x0

    :goto_1c1
    if-gt v4, v7, :cond_1d6

    add-int v8, v4, v7

    ushr-int/lit8 v8, v8, 0x1

    aget v9, v14, v8

    if-ge v9, v3, :cond_1cf

    add-int/lit8 v8, v8, 0x1

    move v4, v8

    goto :goto_1c1

    :cond_1cf
    if-le v9, v3, :cond_1d5

    add-int/lit8 v8, v8, -0x1

    move v7, v8

    goto :goto_1c1

    :cond_1d5
    move v7, v8

    :cond_1d6
    aget v3, v15, v7

    iget v4, v2, Lwb/b;->a:I

    sub-int/2addr v4, v3

    iput v4, v2, Lwb/b;->a:I

    invoke-virtual {v2}, Lwb/b;->a()B

    move-result v4

    const/4 v7, 0x6

    if-lt v4, v7, :cond_1ad

    check-cast v2, Lwb/j;

    iget v4, v2, Lwb/j;->c:I

    sub-int/2addr v4, v3

    iput v4, v2, Lwb/j;->c:I

    goto :goto_1ad

    :cond_1ec
    const-string v1, "gc finish"

    invoke-static {v0, v1}, Ld7/j;->i(Lwb/m;Ljava/lang/String;)V

    return-void
.end method

.method public static n(Lgc/d;)Lgc/d;
    .registers 2

    instance-of v0, p0, Lic/c;

    if-eqz v0, :cond_8

    move-object v0, p0

    check-cast v0, Lic/c;

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lic/c;->intercepted()Lgc/d;

    move-result-object v0

    if-nez v0, :cond_12

    goto :goto_13

    :cond_12
    return-object v0

    :cond_13
    :goto_13
    return-object p0
.end method

.method public static o(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v0, v1

    if-ltz v0, :cond_3f

    const/4 v1, 0x1

    if-gt v0, v1, :cond_3f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v1

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    :goto_1d
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_3a

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-le v2, v1, :cond_37

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_37
    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    :cond_3a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid input received"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static p(Landroid/view/inputmethod/EditorInfo;Landroid/view/inputmethod/InputConnection;Landroid/widget/TextView;)V
    .registers 3

    if-eqz p1, :cond_20

    iget-object p1, p0, Landroid/view/inputmethod/EditorInfo;->hintText:Ljava/lang/CharSequence;

    if-nez p1, :cond_20

    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    :goto_a
    instance-of p2, p1, Landroid/view/View;

    if-eqz p2, :cond_20

    instance-of p2, p1, Landroidx/appcompat/widget/d1;

    if-eqz p2, :cond_1b

    check-cast p1, Landroidx/appcompat/widget/d1;

    invoke-interface {p1}, Landroidx/appcompat/widget/d1;->a()Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, p0, Landroid/view/inputmethod/EditorInfo;->hintText:Ljava/lang/CharSequence;

    return-void

    :cond_1b
    invoke-interface {p1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    goto :goto_a

    :cond_20
    return-void
.end method

.method public static q(Loe/i;Ljava/util/List;Ljava/lang/StringBuilder;)V
    .registers 9

    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    if-eqz v0, :cond_27

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_27

    :cond_c
    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    check-cast p1, Ljava/lang/Iterable;

    move-object v0, p1

    check-cast v0, Ljava/util/List;

    const/4 v5, 0x0

    const-string v3, ""

    const-string v2, "|"

    move-object v4, v3

    move-object v1, p2

    invoke-static/range {v0 .. v5}, Ldc/s;->g0(Ljava/lang/Iterable;Ljava/lang/Appendable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;)V

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Loe/i;->u(Ljava/lang/String;)V

    return-void

    :cond_27
    :goto_27
    invoke-virtual {p0}, Loe/i;->q()V

    return-void
.end method

.method public static r(Loe/i;Ljava/lang/String;)V
    .registers 3

    if-eqz p1, :cond_d

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_d

    :cond_9
    invoke-virtual {p0, p1}, Loe/i;->u(Ljava/lang/String;)V

    return-void

    :cond_d
    :goto_d
    invoke-virtual {p0}, Loe/i;->q()V

    return-void
.end method

.method public static final s(JLyc/d;)J
    .registers 10

    sget-object v0, Lyc/d;->b:Lyc/d;

    iget-object v1, p2, Lyc/d;->a:Ljava/util/concurrent/TimeUnit;

    iget-object p2, p2, Lyc/d;->a:Ljava/util/concurrent/TimeUnit;

    iget-object v2, v0, Lyc/d;->a:Ljava/util/concurrent/TimeUnit;

    const-wide v3, 0x3ffffffffffa14bfL    # 1.9999999999138678

    invoke-virtual {v1, v3, v4, v2}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v1

    neg-long v3, v1

    cmp-long v5, v3, p0

    if-gtz v5, :cond_27

    cmp-long v3, p0, v1

    if-gtz v3, :cond_27

    iget-object v0, v0, Lyc/d;->a:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, p0, p1, p2}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide p0

    const/4 p2, 0x1

    shl-long/2addr p0, p2

    sget p2, Lyc/b;->d:I

    sget p2, Lyc/c;->a:I

    return-wide p0

    :cond_27
    sget-object v0, Lyc/d;->c:Lyc/d;

    iget-object v0, v0, Lyc/d;->a:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, p0, p1, p2}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v1

    const-wide v3, -0x3fffffffffffffffL    # -2.0000000000000004

    const-wide v5, 0x3fffffffffffffffL    # 1.9999999999999998

    invoke-static/range {v1 .. v6}, Luc/j;->r(JJJ)J

    move-result-wide p0

    invoke-static {p0, p1}, Landroidx/appcompat/widget/i;->j(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static t(Loe/m;)Ljava/util/List;
    .registers 4

    invoke-virtual {p0}, Loe/m;->d()Loe/b;

    move-result-object v0

    sget-object v1, Loe/b;->f:Loe/b;

    if-ne v0, v1, :cond_d

    invoke-virtual {p0}, Loe/m;->D()V

    const/4 p0, 0x0

    return-object p0

    :cond_d
    invoke-virtual {p0}, Loe/m;->G()Ljava/lang/String;

    move-result-object p0

    const-string v0, "|"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x6

    invoke-static {p0, v0, v1, v2}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static u(Loe/m;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Loe/m;->d()Loe/b;

    move-result-object v0

    sget-object v1, Loe/b;->f:Loe/b;

    if-ne v0, v1, :cond_d

    invoke-virtual {p0}, Loe/m;->D()V

    const/4 p0, 0x0

    return-object p0

    :cond_d
    invoke-virtual {p0}, Loe/m;->G()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static v(Lpc/p;Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;
    .registers 5

    invoke-interface {p2}, Lgc/d;->getContext()Lgc/f;

    move-result-object v0

    sget-object v1, Lgc/g;->a:Lgc/g;

    if-ne v0, v1, :cond_e

    new-instance v0, Lhc/d;

    invoke-direct {v0, p2}, Lic/g;-><init>(Lgc/d;)V

    goto :goto_14

    :cond_e
    new-instance v1, Lhc/e;

    invoke-direct {v1, p2, v0}, Lic/c;-><init>(Lgc/d;Lgc/f;)V

    move-object v0, v1

    :goto_14
    const/4 p2, 0x2

    invoke-static {p2, p0}, Lkotlin/jvm/internal/d0;->b(ILjava/lang/Object;)V

    invoke-interface {p0, p1, v0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
