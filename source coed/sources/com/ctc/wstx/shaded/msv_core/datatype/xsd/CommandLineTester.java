package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.NoSuchElementException;
import java.util.StringTokenizer;

/* JADX INFO: loaded from: classes.dex */
public class CommandLineTester {
    public static void help() {
        System.out.println("base <typeName>\n  set base type name.\n  this will reset all the facets you've added\nadd <facet name> <facet value>\n  add facet\ntest <value>\n  test if the value is accepted by the current base type and facets\nquit\n  quit this tool");
    }

    public static void main(String[] strArr) throws IOException {
        System.out.println("XML Schema Part 2 command line tool");
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(System.in));
        TypeIncubator typeIncubator = new TypeIncubator(StringType.theInstance);
        while (true) {
            try {
                try {
                    System.out.print("-->");
                    StringTokenizer stringTokenizer = new StringTokenizer(bufferedReader.readLine());
                    String strNextToken = stringTokenizer.nextToken();
                    if (strNextToken.equals("base")) {
                        XSDatatype typeByName = DatatypeFactory.getTypeByName(stringTokenizer.nextToken());
                        if (typeByName == null) {
                            System.out.println("no such type");
                        } else {
                            typeIncubator = new TypeIncubator(typeByName);
                        }
                    } else if (strNextToken.equals("add")) {
                        typeIncubator.addFacet(stringTokenizer.nextToken(), stringTokenizer.nextToken(), false, null);
                    } else if (strNextToken.equals("test")) {
                        String strNextToken2 = stringTokenizer.nextToken();
                        XSDatatypeImpl xSDatatypeImplDerive = typeIncubator.derive("", "anonymous");
                        if (xSDatatypeImplDerive.isValid(strNextToken2, null)) {
                            System.out.println("valid value");
                        } else {
                            try {
                                xSDatatypeImplDerive.checkValid(strNextToken2, null);
                                System.out.println("valid");
                            } catch (DatatypeException e10) {
                                if (e10.getMessage() == null) {
                                    System.out.println("invalid: no diagnosys available");
                                } else {
                                    System.out.println("invalid: " + e10.getMessage());
                                }
                            }
                        }
                    } else if (strNextToken.equals("quit")) {
                        return;
                    } else {
                        help();
                    }
                } catch (DatatypeException e11) {
                    System.out.println("DatatypeException: " + e11.getMessage());
                }
            } catch (NoSuchElementException unused) {
                System.out.println("???");
                help();
            } catch (RuntimeException e12) {
                e12.printStackTrace();
            }
        }
    }
}
