import isTermDecimalNaturalNumber from "decimal-numbers";

Boolean isTermIntegerPolynomial(Node termNode, Node indeterminateTermNode) {
  Boolean termIntegerMonomial = isTermIntegerMonomial(termNode, indeterminateTermNode);
  Boolean termCompoudIntegerPolynomial = isTermCompoudIntegerPolynomial(termNode, indeterminateTermNode);

  Boolean termPositiveIntegerPolynomial = (termIntegerMonomial || termCompoudIntegerPolynomial);

  return termPositiveIntegerPolynomial;
}

Boolean isTermCompoudIntegerPolynomial(Node termNode, Node indeterminateTermNode) {
  { List<Node> childNodes } = termNode;

  Boolean termCompoudIntegerPolynomial = apply(childNodes, [
    isArgumentTermIntegerPolynomial, 
    isPlusOrMinus, 
    isArgumentTermIntegerMonomial
  ], indeterminateTermNode);

  return termCompoudIntegerPolynomial;
}

Boolean isTermIntegerMonomial(Node termNode, Node indeterminateTermNode) {
  Boolean termPositiveIntegerMonomial = isTermPositiveIntegerMonomial(termNode, indeterminateTermNode);
  Boolean termNegativeIntegerMonomial = isTermNegativeIntegerMonomial(termNode, indeterminateTermNode);

  Boolean termIntegerMonomial = (termPositiveIntegerMonomial || termNegativeIntegerMonomial);

  return termIntegerMonomial;
}

Boolean isTermPositiveIntegerMonomial(Node termNode, Node indeterminateTermNode) {
  Boolean termDecimalNaturalNumber = isTermDecimalNaturalNumber(termNode);
  Boolean termIndeterminate = isTermIndeterminate(termNode, indeterminateTermNode);
  Boolean termExponential = isTermExponential(termNode, indeterminateTermNode);
  Boolean termCompound = isTermCompound(termNode, indeterminateTermNode);

  Boolean termPositiveIntegerMonomial = (termDecimalNaturalNumber || termIndeterminate || termExponential || termCompound);

  return termPositiveIntegerMonomial;
}

Boolean isTermNegativeIntegerMonomial(Node termNode, Node indeterminateTermNode) {
  { List<Node> childNodes } = termNode;

  Boolean termNegative = apply(childNodes, [
    isMinus, 
    isNoWhitespace, 
    isArgumentTermPositiveIntegerMonomial
  ], indeterminateTermNode);

  return termNegative;
}

Boolean isTermCompound(Node termNode, Node indeterminateTermNode) {
  Boolean termPositiveCompound = isTermPositiveCompound(termNode, indeterminateTermNode);
  Boolean termNegativeCompound = isTermNegativeCompound(termNode, indeterminateTermNode);

  Boolean termCompound = (termPositiveCompound || termNegativeCompound);

  return termCompound;
}

Boolean isTermExponential(Node termNode, Node indeterminateTermNode) {
  { List<Node> childNodes } = termNode;

  Boolean termExponential = apply(childNodes, [
    isArgumentTermIndeterminate, 
    isNoWhitespace, 
    isCaret, 
    isNoWhitespace, 
    isArgumentTermDecimalNaturalNumber
  ], indeterminateTermNode);

  return termExponential;
}

Boolean isTermIndeterminate(Node termNode, Node indeterminateTermNode) {
  Boolean indeterminate = (termNode == indeterminateTermNode);  

  return indeterminate;
}

Boolean isTermPositiveCompound(Node termNode, Node indeterminateTermNode) {
  { List<Node> childNodes } = termNode;

  Boolean termPositiveCompound = apply(childNodes, [
    isArgumentTermDecimalNaturalNumber,
    isNoWhitespace,
    isArgumentTermIndeterminateOrExponential
  ], indeterminateTermNode);

  return termPositiveCompound;
}

Boolean isTermNegativeCompound(Node termNode, Node indeterminateTermNode) {
  { List<Node> childNodes } = termNode;

  Boolean termNegativeCompound = apply(childNodes, [
    isMinus,
    isNoWhitespace,
    isArgumentTermPositiveCompound
  ], indeterminateTermNode);

  return termNegativeCompound;
}

Boolean isTermIndeterminateOrExponential(Node termNode, Node indeterminateTermNode) {
  Boolean termExponential = isTermExponential(termNode, indeterminateTermNode);
  Boolean termIndeterminate = isTermIndeterminate(termNode, indeterminateTermNode);

  Boolean termIndeterminateOrExponential = (termExponential || termIndeterminate);

  return termIndeterminateOrExponential;
}

export Boolean isArgumentTermDecimalNaturalNumber(Node argumentNode, Node indeterminateTermNode) {
  Node termNode = nodeQuery(argumentNode, "/argument/term!");

  Boolean argumentTermDecimalNaturalNumber = 

    if (termNode != null) {
      Boolean termDecimalNaturalNumber = isTermDecimalNaturalNumber(termNode);

      return termDecimalNaturalNumber;
    }

    else
      false
  ;

  return argumentTermDecimalNaturalNumber;
}

Boolean isArgumentTermIndeterminate(Node argumentNode, Node indeterminateTermNode) {
  Node termNode = nodeQuery(argumentNode, "/argument/term!");

  Boolean isArgumentTermIndeterminate = 

    if (termNode != null) {
      Boolean termIndeterminate = isTermIndeterminate(termNode, indeterminateTermNode);

      return termIndeterminate;
    }

    else
      false
  ;

  return isArgumentTermIndeterminate;
}

Boolean isArgumentTermIntegerMonomial(Node argumentNode, Node indeterminateTermNode) {
  Node termNode = nodeQuery(argumentNode, "/argument/term!");

  Boolean argumentTermIntegerMonomial = 

    if (termNode != null) {
      Boolean termIntegerMonomial = isTermIntegerMonomial(termNode, indeterminateTermNode);

      return termIntegerMonomial;
    }

    else
      false
  ;

  return argumentTermIntegerMonomial;
}

Boolean isArgumentTermPositiveCompound(Node argumentNode, Node indeterminateTermNode) {
  Node termNode = nodeQuery(argumentNode, "/argument/term!");

  Boolean isArgumentTermPositiveCompound = 

    if (termNode != null) {
      Boolean termPositiveCompound = isTermPositiveCompound(termNode, indeterminateTermNode);

      return termPositiveCompound;
    }

    else
      false
  ;

  return isArgumentTermPositiveCompound;
}

Boolean isArgumentTermIntegerPolynomial(Node argumentNode, Node indeterminateTermNode) {
  Node termNode = nodeQuery(argumentNode, "/argument/term!");

  Boolean argumentTermIntegerPolynomial = 

    if (termNode != null) {
      Boolean termIntegerPolynomial = isTermIntegerPolynomial(termNode, indeterminateTermNode);

      return termIntegerPolynomial;
    }

    else
      false
  ;

  return argumentTermIntegerPolynomial;
}

Boolean isArgumentTermPositiveIntegerMonomial(Node argumentNode, Node indeterminateTermNode) {
  Node termNode = nodeQuery(argumentNode, "/argument/term!");

  Boolean argumentTermPositiveIntegerMonomial = 

    if (termNode != null) {
      Boolean termPositiveIntegerMonomial = isTermPositiveIntegerMonomial(termNode, indeterminateTermNode);

      return termPositiveIntegerMonomial;
    }

    else
      false
  ;

  return argumentTermPositiveIntegerMonomial;
}

Boolean isArgumentTermIndeterminateOrExponential(Node argumentNode, Node indeterminateTermNode) {
  Node termNode = nodeQuery(argumentNode, "/argument/term!");

  Boolean argumentTermIndeterminateOrExponential = 

    if (termNode != null) {
      Boolean termIndeterminateOrExponential = isTermIndeterminateOrExponential(termNode, indeterminateTermNode);

      return termIndeterminateOrExponential;
    }

    else
      false
  ;

  return argumentTermIndeterminateOrExponential;
}

Boolean isMinus(Node node, Node indeterminateTermNode) {
  { Boolean terminal } = node;

  Boolean minus = 

    if (terminal) {
      Node terminalNode = node;

      { String content } = terminalNode;

      Boolean minus = (content == "-");

      return minus;
    }
    else
      false

  ;

  return minus;
}

Boolean isCaret(Node node, Node indeterminateTermNode) {
  { Boolean terminal } = node;

  Boolean caret = 

    if (terminal) {
      Node terminalNode = node;

      { String content } = terminalNode;

      Boolean caret = (content == "^");

      return caret;
    }
    else
      false

  ;

  return caret;
}

Boolean isPlusOrMinus(Node node, Node indeterminateTermNode) {
  { Boolean terminal } = node;

  Boolean plusOrMinus = 

    if (terminal) {
      Node terminalNode = node;

      { String content } = terminalNode;

      Boolean plusOrMinus = ((content == "+") || (content == "-"));

      return plusOrMinus;
    }
    else
      false

  ;

  return plusOrMinus;
}

Boolean isNoWhitespace(Node node, Node indeterminateTermNode) {
  { Boolean terminal } = node;

  Boolean noWhitespace = 

    if (terminal) {
      Node terminalNode = node;

      { Boolean noWhitespace } = terminalNode;

      return noWhitespace;
    }
    else
      false

  ;

  return noWhitespace;
}
