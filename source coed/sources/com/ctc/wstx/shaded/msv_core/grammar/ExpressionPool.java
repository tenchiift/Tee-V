package com.ctc.wstx.shaded.msv_core.grammar;

import com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype;
import com.ctc.wstx.shaded.msv_core.grammar.util.PossibleNamesCollector;
import com.ctc.wstx.shaded.msv_core.util.StringPair;
import com.huawei.hms.framework.common.NetworkUtil;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.ObjectStreamField;
import java.io.Serializable;

/* JADX INFO: loaded from: classes.dex */
public class ExpressionPool implements Serializable {
    private static final long serialVersionUID = 1;
    private final ClosedHash expTable;

    public static final class ClosedHash implements Serializable {
        private static final int initialCapacity = 191;
        private static final float loadFactor = 0.3f;
        private static final ObjectStreamField[] serialPersistentFields = {new ObjectStreamField("count", Integer.TYPE), new ObjectStreamField("streamVersion", Byte.TYPE), new ObjectStreamField("parent", ExpressionPool.class)};
        private static final long serialVersionUID = -2924295970572669668L;
        private int count;
        private ClosedHash parent;
        private Expression[] table;
        private int threshold;

        public ClosedHash() {
            this(null);
        }

        public ClosedHash(ClosedHash closedHash) {
            this.table = new Expression[initialCapacity];
            this.threshold = 57;
            this.parent = closedHash;
        }

        private Expression getBinExp(int i10, Expression expression, Expression expression2, Class<?> cls) {
            Expression binExp;
            ClosedHash closedHash = this.parent;
            if (closedHash != null && (binExp = closedHash.getBinExp(i10, expression, expression2, cls)) != null) {
                return binExp;
            }
            Expression[] expressionArr = this.table;
            int i11 = Integer.MAX_VALUE & i10;
            int length = expressionArr.length;
            while (true) {
                int i12 = i11 % length;
                Expression expression3 = expressionArr[i12];
                if (expression3 == null) {
                    return null;
                }
                if (expression3.hashCode() == i10 && expression3.getClass() == cls) {
                    BinaryExp binaryExp = (BinaryExp) expression3;
                    if (binaryExp.exp1 == expression && binaryExp.exp2 == expression2) {
                        return binaryExp;
                    }
                }
                i11 = i12 + 1;
                length = expressionArr.length;
            }
        }

        private void readObject(ObjectInputStream objectInputStream) throws ClassNotFoundException, IOException {
            ObjectInputStream.GetField fields = objectInputStream.readFields();
            if (fields.get("streamVersion", (byte) 0) == 0) {
                this.count = fields.get("count", 0);
                this.parent = (ClosedHash) fields.get("parent", (Object) null);
                this.table = (Expression[]) fields.get("table", (Object) null);
                this.threshold = fields.get("threshold", 0);
                return;
            }
            int i10 = fields.get("count", 0);
            this.parent = (ClosedHash) fields.get("parent", (Object) null);
            int i11 = (((int) (i10 / loadFactor)) * 2) + 10;
            this.threshold = this.count * 2;
            this.count = 0;
            this.table = new Expression[i11];
            for (int i12 = 0; i12 < this.count; i12++) {
                put((Expression) objectInputStream.readObject());
            }
        }

        private void rehash() {
            int i10;
            Expression[] expressionArr = this.table;
            int length = expressionArr.length;
            int i11 = (length * 2) + 1;
            Expression[] expressionArr2 = new Expression[i11];
            while (true) {
                int i12 = length - 1;
                if (length <= 0) {
                    this.threshold = (int) (i11 * loadFactor);
                    this.table = expressionArr2;
                    return;
                }
                Expression expression = expressionArr[i12];
                if (expression != null) {
                    int iHashCode = expression.hashCode() & NetworkUtil.UNAVAILABLE;
                    while (true) {
                        i10 = iHashCode % i11;
                        if (expressionArr2[i10] == null) {
                            break;
                        } else {
                            iHashCode = i10 + 1;
                        }
                    }
                    expressionArr2[i10] = expressionArr[i12];
                }
                length = i12;
            }
        }

        private void writeObject(ObjectOutputStream objectOutputStream) throws IOException {
            ObjectOutputStream.PutField putFieldPutFields = objectOutputStream.putFields();
            putFieldPutFields.put("count", this.count);
            putFieldPutFields.put("parent", this.parent);
            putFieldPutFields.put("streamVersion", (byte) 1);
            objectOutputStream.writeFields();
            int i10 = 0;
            while (true) {
                Expression[] expressionArr = this.table;
                if (i10 >= expressionArr.length) {
                    return;
                }
                Expression expression = expressionArr[i10];
                if (expression != null) {
                    objectOutputStream.writeObject(expression);
                }
                i10++;
            }
        }

        public Expression get(int i10, Expression expression, Class<?> cls) {
            Expression expression2;
            ClosedHash closedHash = this.parent;
            if (closedHash != null && (expression2 = closedHash.get(i10, expression, cls)) != null) {
                return expression2;
            }
            Expression[] expressionArr = this.table;
            int i11 = Integer.MAX_VALUE & i10;
            int length = expressionArr.length;
            while (true) {
                int i12 = i11 % length;
                Expression expression3 = expressionArr[i12];
                if (expression3 == null) {
                    return null;
                }
                if (expression3.hashCode() == i10 && expression3.getClass() == cls) {
                    UnaryExp unaryExp = (UnaryExp) expression3;
                    if (unaryExp.exp == expression) {
                        return unaryExp;
                    }
                }
                i11 = i12 + 1;
                length = expressionArr.length;
            }
        }

        public Expression get(Expression expression) {
            Expression expression2;
            ClosedHash closedHash = this.parent;
            if (closedHash != null && (expression2 = closedHash.get(expression)) != null) {
                return expression2;
            }
            Expression[] expressionArr = this.table;
            int iHashCode = expression.hashCode() & NetworkUtil.UNAVAILABLE;
            int length = expressionArr.length;
            while (true) {
                int i10 = iHashCode % length;
                Expression expression3 = expressionArr[i10];
                if (expression3 == null) {
                    return null;
                }
                if (expression3.equals(expression)) {
                    return expression3;
                }
                iHashCode = i10 + 1;
                length = expressionArr.length;
            }
        }

        public Expression getBinExp(Expression expression, Expression expression2, Class<?> cls) {
            return getBinExp(cls.hashCode() ^ (expression2.hashCode() + expression.hashCode()), expression, expression2, cls);
        }

        public void put(Expression expression) {
            if (this.count >= this.threshold) {
                rehash();
            }
            Expression[] expressionArr = this.table;
            int iHashCode = expression.hashCode() & NetworkUtil.UNAVAILABLE;
            int length = expressionArr.length;
            while (true) {
                int i10 = iHashCode % length;
                if (expressionArr[i10] == null) {
                    expressionArr[i10] = expression;
                    this.count++;
                    return;
                } else {
                    iHashCode = i10 + 1;
                    length = expressionArr.length;
                }
            }
        }
    }

    public ExpressionPool() {
        this.expTable = new ClosedHash();
    }

    public ExpressionPool(ExpressionPool expressionPool) {
        this.expTable = new ClosedHash(expressionPool.expTable);
    }

    public final Expression createAnyString() {
        return Expression.anyString;
    }

    public final Expression createAttribute(NameClass nameClass) {
        return unify(new AttributeExp(nameClass, Expression.anyString));
    }

    public final Expression createAttribute(NameClass nameClass, Expression expression, String str) {
        if (expression == Expression.nullSet) {
            return expression;
        }
        AttributeExp attributeExp = new AttributeExp(nameClass, expression);
        attributeExp.setDefaultValue(str);
        return unify(attributeExp);
    }

    public final Expression createChoice(Expression expression, Expression expression2) {
        Expression expression3 = Expression.nullSet;
        if (expression == expression3) {
            return expression2;
        }
        if (expression2 != expression3) {
            Expression expression4 = Expression.epsilon;
            if (expression == expression4 && expression2.isEpsilonReducible()) {
                return expression2;
            }
            if (expression2 == expression4 && expression.isEpsilonReducible()) {
                return expression;
            }
            if (expression2 instanceof ChoiceExp) {
                ChoiceExp choiceExp = (ChoiceExp) expression2;
                return createChoice(createChoice(expression, choiceExp.exp1), choiceExp.exp2);
            }
            Expression expression5 = expression;
            while (expression5 != expression2) {
                if (!(expression5 instanceof ChoiceExp)) {
                    Expression binExp = this.expTable.getBinExp(expression, expression2, ChoiceExp.class);
                    return binExp == null ? unify(new ChoiceExp(expression, expression2)) : binExp;
                }
                ChoiceExp choiceExp2 = (ChoiceExp) expression5;
                if (choiceExp2.exp2 == expression2) {
                    break;
                }
                expression5 = choiceExp2.exp1;
            }
        }
        return expression;
    }

    /* JADX WARN: Code duplicated, block: B:14:0x001a A[RETURN] */
    public final Expression createConcur(Expression expression, Expression expression2) {
        Expression expression3 = Expression.nullSet;
        if (expression != expression3 && expression2 != expression3) {
            Expression expression4 = Expression.epsilon;
            if (expression == expression4) {
                if (expression2.isEpsilonReducible()) {
                    return expression4;
                }
            } else {
                if (expression2 != expression4) {
                    if (!(expression2 instanceof ConcurExp)) {
                        return unify(new ConcurExp(expression, expression2));
                    }
                    ConcurExp concurExp = (ConcurExp) expression2;
                    return createConcur(createConcur(expression, concurExp.exp1), concurExp.exp2);
                }
                if (expression.isEpsilonReducible()) {
                    return expression4;
                }
            }
        }
        return expression3;
    }

    public final Expression createData(Datatype datatype, StringPair stringPair) {
        return createData(datatype, stringPair, Expression.nullSet);
    }

    public final Expression createData(Datatype datatype, StringPair stringPair, Expression expression) {
        return unify(new DataExp(datatype, stringPair, expression));
    }

    public final Expression createData(XSDatatype xSDatatype) {
        String namespaceUri = xSDatatype.getNamespaceUri();
        if (namespaceUri == null) {
            namespaceUri = PossibleNamesCollector.MAGIC;
        }
        return createData(xSDatatype, new StringPair(namespaceUri, xSDatatype.displayName()));
    }

    public final Expression createEpsilon() {
        return Expression.epsilon;
    }

    public final Expression createInterleave(Expression expression, Expression expression2) {
        Expression expression3 = Expression.epsilon;
        if (expression == expression3) {
            return expression2;
        }
        if (expression2 == expression3) {
            return expression;
        }
        Expression expression4 = Expression.nullSet;
        if (expression == expression4 || expression2 == expression4) {
            return expression4;
        }
        if (!(expression2 instanceof InterleaveExp)) {
            return unify(new InterleaveExp(expression, expression2));
        }
        InterleaveExp interleaveExp = (InterleaveExp) expression2;
        return createInterleave(createInterleave(expression, interleaveExp.exp1), interleaveExp.exp2);
    }

    public final Expression createList(Expression expression) {
        return expression == Expression.nullSet ? expression : unify(new ListExp(expression));
    }

    public final Expression createMixed(Expression expression) {
        Expression expression2 = Expression.nullSet;
        if (expression == expression2) {
            return expression2;
        }
        return expression == Expression.epsilon ? Expression.anyString : unify(new MixedExp(expression));
    }

    public final Expression createNullSet() {
        return Expression.nullSet;
    }

    public final Expression createOneOrMore(Expression expression) {
        return (expression == Expression.epsilon || expression == Expression.anyString || expression == Expression.nullSet || (expression instanceof OneOrMoreExp)) ? expression : unify(new OneOrMoreExp(expression));
    }

    public final Expression createOptional(Expression expression) {
        return createChoice(expression, Expression.epsilon);
    }

    public final Expression createSequence(Expression expression, Expression expression2) {
        Expression binExp = Expression.nullSet;
        if (expression != binExp && expression2 != binExp) {
            Expression expression3 = Expression.epsilon;
            if (expression == expression3) {
                return expression2;
            }
            if (expression2 == expression3) {
                return expression;
            }
            if (expression2 instanceof SequenceExp) {
                SequenceExp sequenceExp = (SequenceExp) expression2;
                return createSequence(createSequence(expression, sequenceExp.exp1), sequenceExp.exp2);
            }
            binExp = this.expTable.getBinExp(expression, expression2, SequenceExp.class);
            if (binExp == null) {
                return unify(new SequenceExp(expression, expression2));
            }
        }
        return binExp;
    }

    public final Expression createValue(Datatype datatype, StringPair stringPair, Object obj) {
        return unify(new ValueExp(datatype, stringPair, obj));
    }

    public final Expression createValue(XSDatatype xSDatatype, Object obj) {
        return createValue(xSDatatype, new StringPair("", xSDatatype.displayName()), obj);
    }

    public final Expression createZeroOrMore(Expression expression) {
        return createOptional(createOneOrMore(expression));
    }

    public final Expression unify(Expression expression) {
        Expression expression2 = this.expTable.get(expression);
        if (expression2 != null) {
            return expression2;
        }
        synchronized (this.expTable) {
            try {
                Expression expression3 = this.expTable.get(expression);
                if (expression3 != null) {
                    return expression3;
                }
                this.expTable.put(expression);
                return expression;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
