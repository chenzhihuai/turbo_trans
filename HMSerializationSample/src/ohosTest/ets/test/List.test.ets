import abilityTest from './Ability.test';
import ComplexModelTestSuite from './ComplexModelTestSuite.test';
import PrimitiveTestSuite from './PrimitiveTestSuite.test';
import RawJsonNodeTest from './RawJsonNode.test';

export default function testsuite() {
  abilityTest();
  RawJsonNodeTest();
  PrimitiveTestSuite();
  ComplexModelTestSuite();
}