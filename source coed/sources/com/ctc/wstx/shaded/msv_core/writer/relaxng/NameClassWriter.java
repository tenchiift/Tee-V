package com.ctc.wstx.shaded.msv_core.writer.relaxng;

import com.ctc.wstx.shaded.msv_core.grammar.AnyNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.ChoiceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.DifferenceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor;
import com.ctc.wstx.shaded.msv_core.grammar.NamespaceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NotNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.SimpleNameClass;
import com.ctc.wstx.shaded.msv_core.writer.XMLWriter;
import java.util.Stack;

/* JADX INFO: loaded from: classes.dex */
public class NameClassWriter implements NameClassVisitor {
    private final String defaultNs;
    private final XMLWriter writer;

    public NameClassWriter(Context context) {
        this.writer = context.getWriter();
        this.defaultNs = context.getTargetNamespace();
    }

    private void processChoice(ChoiceNameClass choiceNameClass) {
        Stack stack = new Stack();
        stack.push(choiceNameClass.nc1);
        stack.push(choiceNameClass.nc2);
        while (!stack.empty()) {
            NameClass nameClass = (NameClass) stack.pop();
            if (nameClass instanceof ChoiceNameClass) {
                ChoiceNameClass choiceNameClass2 = (ChoiceNameClass) nameClass;
                stack.push(choiceNameClass2.nc1);
                stack.push(choiceNameClass2.nc2);
            } else {
                nameClass.visit(this);
            }
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor
    public Object onAnyName(AnyNameClass anyNameClass) {
        this.writer.element("anyName");
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor
    public Object onChoice(ChoiceNameClass choiceNameClass) {
        this.writer.start("choice");
        processChoice(choiceNameClass);
        this.writer.end("choice");
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor
    public Object onDifference(DifferenceNameClass differenceNameClass) {
        NameClass nameClass = differenceNameClass.nc1;
        if (nameClass instanceof AnyNameClass) {
            this.writer.start("anyName");
            this.writer.start("except");
            NameClass nameClass2 = differenceNameClass.nc2;
            if (nameClass2 instanceof ChoiceNameClass) {
                processChoice((ChoiceNameClass) nameClass2);
            } else {
                nameClass2.visit(this);
            }
            this.writer.end("except");
            this.writer.end("anyName");
            return null;
        }
        if (!(nameClass instanceof NamespaceNameClass)) {
            throw new Error();
        }
        startWithNs("nsName", ((NamespaceNameClass) nameClass).namespaceURI);
        this.writer.start("except");
        NameClass nameClass3 = differenceNameClass.nc2;
        if (nameClass3 instanceof ChoiceNameClass) {
            processChoice((ChoiceNameClass) nameClass3);
        } else {
            nameClass3.visit(this);
        }
        this.writer.end("except");
        this.writer.end("nsName");
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor
    public Object onNot(NotNameClass notNameClass) {
        throw new Error();
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor
    public Object onNsName(NamespaceNameClass namespaceNameClass) {
        startWithNs("nsName", namespaceNameClass.namespaceURI);
        this.writer.end("nsName");
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor
    public Object onSimple(SimpleNameClass simpleNameClass) {
        startWithNs("name", simpleNameClass.namespaceURI);
        this.writer.characters(simpleNameClass.localName);
        this.writer.end("name");
        return null;
    }

    public void startWithNs(String str, String str2) {
        if (str2.equals(this.defaultNs)) {
            this.writer.start(str);
        } else {
            this.writer.start(str, new String[]{"ns", str2});
        }
    }
}
