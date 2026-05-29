/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import { HMRouter } from '@hadss/hmrouter';
import { CaseDescriptor, LogContainer, PageConstants, PageRouteConstants } from 'common';
import { buffer } from '@kit.ArkTS';
import { JsonNode, JsonNodeType, TJSON } from '@hadss/turbo-trans-json';
import promptAction from '@ohos.promptAction';

class JsonMethod {
  public name: string = '';
  public label: string = '';
  public requiresParam: boolean = false;
  public paramPlaceholder: string = '';
  public supportedTypes: JsonNodeType[] = [];
}

// JSON类型选项
interface JsonTypeOption {
  name: string;
  label: string;
  value: string;
  type: JsonNodeType;
}

@HMRouter({ pageUrl: PageRouteConstants.LAZY_LOAD_JSONNODE_PAGE })
@Component
export default struct LazyLoadJsonnodePage {
  private desc: ResourceStr = $r('app.string.lazy_load_jsonnode_desc');
  @State private jsonObjectStr: string = '';
  @State private jsonArrayStr: string = '';
  @State private jsonPrimitiveStr: string = '';
  @State private jsonNullStr: string = '';
  @State private currentJsonStr: string = '';
  @State private currentJsonType: string = 'object';
  @State private jsonNode: JsonNode | null = null;
  @State private currentJsonNodeType: JsonNodeType = JsonNodeType.JSON_NULL;
  @State private selectedMethod: string = 'at';
  @State private methodParam: string = '';
  @State private executionResult: string = '执行结果将显示在这里';
  @State private showParamInput: boolean = true;
  // JSON类型选项
  private jsonTypeOptions: JsonTypeOption[] = [
    {
      name: 'object',
      label: 'JsonObject',
      value: 'object',
      type: JsonNodeType.JSON_OBJECT
    },
    {
      name: 'array',
      label: 'JsonArray',
      value: 'array',
      type: JsonNodeType.JSON_ARRAY
    },
    {
      name: 'primitive',
      label: 'JsonPrimitive',
      value: 'primitive',
      type: JsonNodeType.JSON_PRIMITIVE
    },
    {
      name: 'null',
      label: 'JsonNull',
      value: 'null',
      type: JsonNodeType.JSON_NULL
    }
  ];
  private allMethods: Array<JsonMethod> = [
    {
      name: 'at',
      label: 'at #JsonPointer查询#',
      requiresParam: true,
      paramPlaceholder: '输入JsonPointer (如: /address/city)',
      supportedTypes: [JsonNodeType.JSON_OBJECT]
    },
    {
      name: 'at',
      label: 'at #JsonPointer查询#',
      requiresParam: true,
      paramPlaceholder: '输入JsonPointer (如: /2/color)',
      supportedTypes: [JsonNodeType.JSON_ARRAY]
    },
    {
      name: 'exists',
      label: 'exists #检查是否存在值#',
      requiresParam: false,
      paramPlaceholder: '',
      supportedTypes: [JsonNodeType.JSON_OBJECT, JsonNodeType.JSON_ARRAY, JsonNodeType.JSON_PRIMITIVE,
        JsonNodeType.JSON_NULL]
    },
    {
      name: 'jsonType',
      label: 'jsonType #获取类型#',
      requiresParam: false,
      paramPlaceholder: '',
      supportedTypes: [JsonNodeType.JSON_OBJECT, JsonNodeType.JSON_ARRAY, JsonNodeType.JSON_PRIMITIVE,
        JsonNodeType.JSON_NULL]
    },
    {
      name: 'toString',
      label: 'toString #转换为JSON字符串#',
      requiresParam: false,
      paramPlaceholder: '',
      supportedTypes: [JsonNodeType.JSON_OBJECT, JsonNodeType.JSON_ARRAY, JsonNodeType.JSON_PRIMITIVE,
        JsonNodeType.JSON_NULL]
    },
    {
      name: 'has',
      label: 'has #判断键存在#',
      requiresParam: true,
      paramPlaceholder: '输入键名',
      supportedTypes: [JsonNodeType.JSON_OBJECT]
    },
    {
      name: 'getCapacity',
      label: 'getCapacity #获取数组元素个数#',
      requiresParam: false,
      paramPlaceholder: '',
      supportedTypes: [JsonNodeType.JSON_ARRAY]
    },
    {
      name: 'get',
      label: 'get #获取键或索引对应的值#',
      requiresParam: true,
      paramPlaceholder: '输入键名或索引',
      supportedTypes: [JsonNodeType.JSON_OBJECT, JsonNodeType.JSON_ARRAY]
    },
    {
      name: 'keys',
      label: 'keys #获取所有键#',
      requiresParam: false,
      paramPlaceholder: '',
      supportedTypes: [JsonNodeType.JSON_OBJECT]
    },
    {
      name: 'values',
      label: 'values #获取所有值#',
      requiresParam: false,
      paramPlaceholder: '',
      supportedTypes: [JsonNodeType.JSON_OBJECT, JsonNodeType.JSON_ARRAY]
    },
    {
      name: 'entries',
      label: 'entries #获取所有键-值对#',
      requiresParam: false,
      paramPlaceholder: '',
      supportedTypes: [JsonNodeType.JSON_OBJECT, JsonNodeType.JSON_ARRAY]
    },
    {
      name: 'boolean',
      label: 'boolean #获取布尔值#',
      requiresParam: false,
      paramPlaceholder: '',
      supportedTypes: [JsonNodeType.JSON_PRIMITIVE]
    },
    {
      name: 'number',
      label: 'number #获取数值#',
      requiresParam: false,
      paramPlaceholder: '',
      supportedTypes: [JsonNodeType.JSON_PRIMITIVE]
    },
    {
      name: 'string',
      label: 'string #获取字符串#',
      requiresParam: false,
      paramPlaceholder: '',
      supportedTypes: [JsonNodeType.JSON_PRIMITIVE]
    },
    {
      name: 'bigint',
      label: 'bigint #获取大数#',
      requiresParam: false,
      paramPlaceholder: '',
      supportedTypes: [JsonNodeType.JSON_PRIMITIVE]
    },
  ];

  // 根据当前JsonNode类型过滤后的方法列表
  private filteredMethods(): Array<JsonMethod> {
    if (!this.jsonNode) {
      return [];
    }
    return this.allMethods.filter(method => method.supportedTypes.includes(this.currentJsonNodeType));
  }

  aboutToAppear(): void {
    // 初始化各种JSON类型示例
    this.jsonObjectStr = '{\n' +
      '\t\t"name": "kennen",\n' +
      '\t\t"age": 25,\n' +
      '\t\t"address": {\n' +
      '\t\t\t"city": "Wuhan"\n' +
      '\t\t}\n' +
      '}';

    this.jsonArrayStr = '[\n' +
      '\t\t"apple",\n' +
      '\t\t1234,\n' +
      '\t\t{\n' +
      '\t\t\t"color": "orange"\n' +
      '\t\t}\n' +
      ']';

    this.jsonPrimitiveStr = '"Hello, World!"';
    this.jsonNullStr = 'null';

    // 默认使用JSON对象
    this.currentJsonStr = this.jsonObjectStr;
    this.jsonNode = TJSON.toJsonNodeFromBuffer(buffer.from(this.currentJsonStr).buffer);

    if (this.jsonNode) {
      this.currentJsonNodeType = this.jsonNode.jsonType();
    }

    // 设置默认选中的方法为当前可用的第一个方法
    if (this.filteredMethods().length > 0) {
      this.selectedMethod = this.filteredMethods()[0].name;
      this.showParamInput = this.filteredMethods()[0].requiresParam;
    }
  }

  // 切换JSON类型
  private changeJsonType(index: number) {
    const selectedType = this.jsonTypeOptions[index];
    this.currentJsonType = selectedType.value;

    switch (this.currentJsonType) {
      case 'object':
        this.currentJsonStr = this.jsonObjectStr;
        break;
      case 'array':
        this.currentJsonStr = this.jsonArrayStr;
        break;
      case 'primitive':
        this.currentJsonStr = this.jsonPrimitiveStr;
        break;
      case 'null':
        this.currentJsonStr = this.jsonNullStr;
        break;
    }

    this.jsonNode = TJSON.toJsonNodeFromString(this.currentJsonStr);

    if (this.jsonNode) {
      this.currentJsonNodeType = this.jsonNode.jsonType();
    }

    // 重置执行结果
    this.executionResult = '执行结果将显示在这里';

    // 更新选中的方法
    if (this.filteredMethods().length > 0) {
      this.selectedMethod = this.filteredMethods()[0].name;
      this.showParamInput = this.filteredMethods()[0].requiresParam;
    }

    // 重置方法参数
    this.methodParam = '';

    promptAction.showToast({
      message: `已切换到${this.jsonTypeOptions[index].label}`,
      duration: 1000
    });
  }

  // 处理方法选择变化
  private handleMethodChange(idx: number) {
    const method = this.filteredMethods()[idx];
    this.selectedMethod = method.name;
    this.showParamInput = method.requiresParam;
    this.methodParam = '';
  }

  // 执行选择的方法
  private executeMethod() {
    if (!this.jsonNode) {
      return;
    }

    try {
      switch (this.selectedMethod) {
        case 'at':
          this.executeAtMethod(this.jsonNode);
          break;
        case 'exists':
          this.executeExistsMethod(this.jsonNode);
          break;
        case 'jsonPrimitive':
          this.executeJsonPrimitiveMethod(this.jsonNode);
          break;
        case 'jsonObject':
          this.executeJsonObjectMethod(this.jsonNode);
          break;
        case 'jsonArray':
          this.executeJsonArrayMethod(this.jsonNode);
          break;
        case 'jsonNull':
          this.executeJsonNullMethod(this.jsonNode);
          break;
        case 'jsonType':
          this.executeJsonTypeMethod(this.jsonNode);
          break;
        case 'toString':
          this.executeToStringMethod(this.jsonNode);
          break;
        case 'has':
          this.executeHasMethod(this.jsonNode);
          break;
        case 'getCapacity':
          this.executeGetCapacityMethod(this.jsonNode);
          break;
        case 'get':
          this.executeGetMethod(this.jsonNode);
          break;
        case 'keys':
          this.executeKeysMethod(this.jsonNode);
          break;
        case 'values':
          this.executeValuesMethod(this.jsonNode);
          break;
        case 'entries':
          this.executeEntriesMethod(this.jsonNode);
          break;
        case 'boolean':
          this.executeBooleanMethod(this.jsonNode);
          break;
        case 'number':
          this.executeNumberMethod(this.jsonNode);
          break;
        case 'string':
          this.executeStringMethod(this.jsonNode);
          break;
        case 'bigint':
          this.executeBigintMethod(this.jsonNode);
          break;
        default:
          this.executionResult = '未知方法';
          break;
      }

      promptAction.showToast({
        message: '方法执行成功',
        duration: 1000
      });
    } catch (error) {
      this.executionResult = `执行错误: ${error.message}`;
      promptAction.showToast({
        message: '方法执行失败',
        duration: 2000
      });
    }
  }

  private executeAtMethod(jsonNode: JsonNode): void {
    const result = jsonNode.at(this.methodParam);
    this.executionResult = this.formatResult(result);
  }

  private executeExistsMethod(jsonNode: JsonNode): void {
    const result = jsonNode.exists();
    this.executionResult = `${result}`;
  }

  private executeJsonPrimitiveMethod(jsonNode: JsonNode): void {
    const result = jsonNode.jsonPrimitive();
    this.executionResult = this.formatResult(result);
  }

  private executeJsonObjectMethod(jsonNode: JsonNode): void {
    const result = jsonNode.jsonObject();
    this.executionResult = this.formatResult(result);
  }

  private executeJsonArrayMethod(jsonNode: JsonNode): void {
    const result = jsonNode.jsonArray();
    this.executionResult = this.formatResult(result);
  }

  private executeJsonNullMethod(jsonNode: JsonNode): void {
    const result = jsonNode.jsonNull();
    this.executionResult = this.formatResult(result);
  }

  private executeJsonTypeMethod(jsonNode: JsonNode): void {
    const result = jsonNode.jsonType();
    this.executionResult = `${this.getJsonNodeTypeName(result)}`;
  }

  private executeToStringMethod(jsonNode: JsonNode): void {
    const result = jsonNode.toString();
    this.executionResult = `${result}`;
  }

  private executeHasMethod(jsonNode: JsonNode): void {
    if (jsonNode.jsonType() === JsonNodeType.JSON_OBJECT) {
      const obj = jsonNode.jsonObject();
      const result = obj.has(this.methodParam);
      this.executionResult = `has("${this.methodParam}"): ${result}`;
    } else {
      this.executionResult = 'has方法只能在JsonObject上使用';
    }
  }

  private executeGetCapacityMethod(jsonNode: JsonNode): void {
    if (jsonNode.jsonType() === JsonNodeType.JSON_ARRAY) {
      const obj = jsonNode.jsonArray();
      const result = obj.getCapacity();
      this.executionResult = `${result}`;
    } else {
      this.executionResult = 'getCapacity方法只能在JsonArray上使用';
    }
  }

  private executeGetMethod(jsonNode: JsonNode): void {
    if (jsonNode.jsonType() === JsonNodeType.JSON_OBJECT) {
      const obj = jsonNode.jsonObject();
      const result = obj.get(this.methodParam);
      this.executionResult = this.formatResult(result);
    } else if (jsonNode.jsonType() === JsonNodeType.JSON_ARRAY) {
      const arr = jsonNode.jsonArray();
      const index = parseInt(this.methodParam);
      if (isNaN(index)) {
        this.executionResult = '参数必须是数字索引';
      } else {
        const result = arr.get(index);
        this.executionResult = this.formatResult(result);
      }
    } else {
      this.executionResult = 'get方法只能在JsonObject或JsonArray上使用';
    }
  }

  private executeKeysMethod(jsonNode: JsonNode): void {
    if (jsonNode.jsonType() === JsonNodeType.JSON_OBJECT) {
      const obj = jsonNode.jsonObject();
      const result = obj.keys();
      this.executionResult = `${Array.from(result).join('\n')}`;
    } else {
      this.executionResult = 'keys方法只能在JsonObject上使用';
    }
  }

  private executeValuesMethod(jsonNode: JsonNode): void {
    if (jsonNode.jsonType() === JsonNodeType.JSON_OBJECT) {
      const obj = jsonNode.jsonObject();
      const result = obj.values();
      this.executionResult = `${Array.from(result).map(v => this.formatResult(v)).join('\n')}`;
    } else if (jsonNode.jsonType() === JsonNodeType.JSON_ARRAY) {
      const obj = jsonNode.jsonArray();
      const result = obj.values();
      this.executionResult = `${Array.from(result).map(v => this.formatResult(v)).join('\n')}`;
    } else {
      this.executionResult = 'values方法只能在JsonObject和JsonArray上使用';
    }
  }

  private executeEntriesMethod(jsonNode: JsonNode): void {
    if (jsonNode.jsonType() === JsonNodeType.JSON_OBJECT) {
      const obj = jsonNode.jsonObject();
      const result = Array.from(obj.entries());
      this.executionResult = result.map((entry) => `${entry[0]}: ${this.formatResult(entry[1])}`).join('\n');
    } else if (jsonNode.jsonType() === JsonNodeType.JSON_ARRAY) {
      const arr = jsonNode.jsonArray();
      const result = Array.from(arr.entries());
      this.executionResult = result.map((entry) => `${entry[0]}: ${this.formatResult(entry[1])}`).join('\n');
    } else {
      this.executionResult = 'entries方法只能在JsonObject和JsonArray上使用';
    }
  }

  private executeBooleanMethod(jsonNode: JsonNode): void {
    if (jsonNode.jsonType() === JsonNodeType.JSON_PRIMITIVE) {
      const primitive = jsonNode.jsonPrimitive();
      const result = primitive.booleanOrThrow();
      this.executionResult = `${result}`;
    } else {
      this.executionResult = 'boolean方法只能在布尔类型的JsonPrimitive上使用';
    }
  }

  private executeNumberMethod(jsonNode: JsonNode): void {
    if (jsonNode.jsonType() === JsonNodeType.JSON_PRIMITIVE) {
      const primitive = jsonNode.jsonPrimitive();
      const result = primitive.numberOrThrow();
      this.executionResult = `${result}`;
    } else {
      this.executionResult = 'number方法只能在数字类型的JsonPrimitive上使用';
    }
  }

  private executeStringMethod(jsonNode: JsonNode): void {
    if (jsonNode.jsonType() === JsonNodeType.JSON_PRIMITIVE) {
      const primitive = jsonNode.jsonPrimitive();
      const result = primitive.stringOrThrow();
      this.executionResult = `${result}`;
    } else {
      this.executionResult = 'string方法只能在字符串类型的JsonPrimitive上使用';
    }
  }

  private executeBigintMethod(jsonNode: JsonNode): void {
    if (jsonNode.jsonType() === JsonNodeType.JSON_PRIMITIVE) {
      const primitive = jsonNode.jsonPrimitive();
      const result = primitive.bigintOrThrow();
      this.executionResult = `${result}`;
    } else {
      this.executionResult = 'bigint方法只能在字符串类型的JsonPrimitive上使用';
    }
  }

  // 格式化结果显示
  private formatResult(result: JsonNode): string {
    if (result === null || result === undefined) {
      return 'null';
    }
    return result.toString();
  }

  // 获取JsonNode类型名称
  private getJsonNodeTypeName(type: JsonNodeType): string {
    switch (type) {
      case JsonNodeType.JSON_OBJECT:
        return '对象（JsonObject）';
      case JsonNodeType.JSON_ARRAY:
        return '数组（JsonArray）';
      case JsonNodeType.JSON_PRIMITIVE:
        return '原始类型（JsonPrimitive）';
      case JsonNodeType.JSON_NULL:
        return '空值（JsonNull）';
      default:
        return '未知类型';
    }
  }

  build() {
    Scroll() { // 外层加 Scroll，防止超出页面显示不完整
      Column() {
        // 1：标题 + 介绍部分
        CaseDescriptor({ desc: this.desc });

        // 2：类型选择和展示区
        Column() {
          Text() {
            Span('JsonObject')
              .fontColor($r('app.color.text_blue'))
              .onClick(() => this.changeJsonType(0));

            Span('|')
              .fontColor($r('app.color.text_secondary'));

            Span('JsonArray')
              .fontColor($r('app.color.text_blue'))
              .onClick(() => this.changeJsonType(1));

            Span('|')
              .fontColor($r('app.color.text_secondary'));

            Span('JsonPrimitive')
              .fontColor($r('app.color.text_blue'))
              .onClick(() => this.changeJsonType(2));

            Span('|')
              .fontColor($r('app.color.text_secondary'));

            Span('JsonNull')
              .fontColor($r('app.color.text_blue'))
              .onClick(() => this.changeJsonType(3));
          }
          .lineHeight($r('app.float.desc_line_height'))
          .wordBreak(WordBreak.BREAK_ALL)
          .textAlign(TextAlign.JUSTIFY)
          .fontSize($r('app.float.font_md'))
          .fontColor($r('app.color.text_secondary'));

          Scroll() {
            TextArea({
              text: this.currentJsonStr,
              placeholder: $r('app.string.log_display_placeholder'),
            })
              .enabled(PageConstants.TEXTAREA_DISABLED)
              .borderRadius($r('app.float.vp_16'))
              .lineHeight($r('app.float.log_display_area_line_height'))
              .constraintSize({
                minHeight: $r('app.float.log_display_area_min_height')
              });
          }.constraintSize({
            maxHeight: $r('app.float.log_display_area_max_height')
          }).borderRadius($r('app.float.vp_16'));
        }
        .margin({
          left: $r('app.float.vp_16'),
          right: $r('app.float.vp_16'),
        })
        .alignItems(HorizontalAlign.Start);

        // 3：日志展示区
        LogContainer({ logString: this.executionResult });

        // 4：方法执行区
        Column() {
          Flex({ justifyContent: FlexAlign.Start, alignItems: ItemAlign.Center }) {
            Text('选择方法:')
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
              .textAlign(TextAlign.Start)
              .margin({ right: 12 })
              .flexShrink(0);

            Select(this.filteredMethods().map(m => {
              return { value: m.label } as SelectOption;
            }))
              .value(this.selectedMethod)
              .onSelect((index: number) => {
                this.handleMethodChange(index);
              })
              .flexGrow(1);
          }
          .width('95%')
          .margin({ bottom: 10 });

          if (this.showParamInput) {
            TextInput({
              text: this.methodParam,
              placeholder: this.filteredMethods().find(m => m.name === this.selectedMethod)?.paramPlaceholder || '输入参数'
            })
              .placeholderColor(0x999999)
              .width('95%')
              .height(40)
              .margin({ bottom: 10 })
              .onChange((value) => {
                this.methodParam = value;
              });
          }

          Button('执行方法', { type: ButtonType.Capsule })
            .width('95%')
            .height($r('app.float.cell_min_height'))
            .fontColor($r('app.color.color_white'))
            .backgroundColor($r('app.color.text_blue'))
            .margin({ bottom: 15 })
            .onClick(() => this.executeMethod());
        }
        .margin({
          left: $r('app.float.vp_16'),
          right: $r('app.float.vp_16'),
          bottom: $r('app.float.vp_8')
        })
        .alignItems(HorizontalAlign.Start);
      }
      .margin({
        left: $r('app.float.vp_16'),
        right: $r('app.float.vp_16'),
        bottom: $r('app.float.vp_8')
      });
    }
    .edgeEffect(EdgeEffect.Spring);
  }
}