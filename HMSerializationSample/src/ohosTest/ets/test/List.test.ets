import abilityTest from './Ability.test';
import ComplexModelTestSuite from './ComplexModelTestSuite.test';
import RawJsonNodeTest from './RawJsonNode.test';

export default function testsuite() {
  abilityTest();
  RawJsonNodeTest();
  ComplexModelTestSuite();
}