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

import { afterAll, afterEach, beforeAll, beforeEach, describe, expect, it, TestType } from '@ohos/hypium';
import { abilityDelegatorRegistry, PerfMetric, PerfTest, PerfTestStrategy } from '@kit.TestKit';
import util from '@ohos.util';
import { HMJSON, parse, parseInc, stringify } from '@hadss/hmserialization-json';
import { Small } from '../../../main/ets/model/JsonFileModel/Small';
import { MediumItem } from '../../../main/ets/model/JsonFileModel/medium/MediumItem';
import { LargeData } from '../../../main/ets/model/JsonFileModel/large/LargeData';
import { CustomGeo } from '../../../main/ets/model/JsonFileModel/china/CustomGeo';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();
const context = delegator.getAppContext();

declare class ArkTools {
  static hintGC(): void;
}

function loadData(filename: string): string {
  const rawFileData = context.resourceManager.getRawFileContentSync(filename);
  const decoder = util.TextDecoder.create('utf-8');
  return decoder.decodeToString(rawFileData);
}

async function measureBigFile(fn: () => void): Promise<number> {
  let metrics: Array<PerfMetric> = [PerfMetric.DURATION];

  let actionCode = async (finish: Callback<boolean>) => {
    try {
      fn();
    } catch (error) {
      throw new Error(`数据转换失败: ${error.stack}`);
    }
    finish(true);
  };

  let perfTestStrategy: PerfTestStrategy = {
    metrics: metrics,
    actionCode: actionCode,
    iterations: 1,
  };

  let perfTest: PerfTest = PerfTest.create(perfTestStrategy);

  await perfTest.run();

  return perfTest.getMeasureResult(PerfMetric.DURATION).average;
}

async function measureBatch(fn: () => void, rounds: number): Promise<number> {
  let warmUpRound = 5;
  if (rounds < warmUpRound) {
    warmUpRound = rounds;
  }

  // 预热阶段
  for (let i = 0; i < warmUpRound; i++) {
    try {
      fn();
    } catch (error) {
      throw new Error(`数据转换失败: ${error.stack}`);
    }
  }

  let metrics: Array<PerfMetric> = [PerfMetric.DURATION];

  let actionCode = async (finish: Callback<boolean>) => {
    // 正式测试阶段
    for (let i = 0; i < rounds; i++) {
      try {
        fn();
      } catch (error) {
        throw new Error(`数据转换失败: ${error.stack}`);
      }
    }
    finish(true);
  };

  let perfTestStrategy: PerfTestStrategy = {
    metrics: metrics,
    actionCode: actionCode,
    iterations: 1,
  };

  let perfTest: PerfTest = PerfTest.create(perfTestStrategy);

  await perfTest.run();

  return perfTest.getMeasureResult(PerfMetric.DURATION).average / rounds;
}

function PrintPerformanceResult(funcName: string, res: Map<string, Array<Number>>): void {
  console.log('------------Performance Result------------');
  console.log('\t\t\t\t\t\t' + funcName);
  for (let keyValue of res.entries()) {
    const key = keyValue[0].padEnd(8, ' ');
    const value = keyValue[1];
    console.log(`${key}反序列化\t\t\t${(value[1]).toFixed(3)}`);
    console.log(`${key}反序列化\t\t\t${(value[0]).toFixed(3)}`);
  }
  console.log('-------------------------------------------');
}

function PrintOnePerformanceResult(funcName: string, dataName: string, res: Array<Number>) {
  console.log('------------Performance Result------------');
  console.log('\t\t\t\t\t\t' + funcName);
  const key = dataName.padEnd(8, ' ');
  console.log(`${key}序列化\t\t\t${(res[1]).toFixed(3)}`);
  console.log(`${key}反序列化\t\t\t${(res[0]).toFixed(3)}`);
  console.log('-------------------------------------------');
}

export default function PerformanceTest() {
  let smallRes: Array<Number> = new Array();
  let mediumRes: Array<Number> = new Array();
  let largeRes: Array<Number> = new Array();
  let hugeRes: Array<Number> = new Array();
  let chinaRes: Array<Number> = new Array();
  let russiaRes: Array<Number> = new Array();
  let yyjsonPerformanceRes: Map<string, Array<Number>> = new Map([]);

  describe('PerformanceTest', () => {
    // Defines a test suite. Two parameters are supported: test suite name and test suite function.
    beforeAll(() => {
      // Presets an action, which is performed only once before all test cases of the test suite start.
      // This API supports only one parameter: preset action function.
    });
    beforeEach(() => {
      // Presets an action, which is performed before each unit test case starts.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: preset action function.
    });
    afterEach(() => {
      // Presets a clear action, which is performed after each unit test case ends.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: clear action function.
    });
    afterAll(() => {
      // Presets a clear action, which is performed after all test cases of the test suite end.
      // This API supports only one parameter: clear action function.
    });

    it('SmallPerformanceUsingYYJSON', 0, async () => {
      let SmallRound = 1000;
      const filename = 'small.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let average: number;
      yyjsonPerformanceRes.set('small', new Array<number>(2));

      data = loadData(filename);
      average = await measureBatch(() => {
        esObj = parse(data);
      }, SmallRound);
      smallRes.push(average);
      yyjsonPerformanceRes.get('small')![0] = average;

      average = await measureBatch(() => {
        jsonStr = stringify(esObj);
      }, SmallRound);
      smallRes.push(average);
      yyjsonPerformanceRes.get('small')![1] = average;

      expect(esObj['v0000']).assertEqual("2001-07-01 01:02:03");
      expect(esObj['v0010']).assertEqual(420910.192);
      expect(esObj['v0014']).assertEqual(9007199254740995n);

      PrintOnePerformanceResult('yyjson', 'small', smallRes);

      ArkTools.hintGC();
    });

    it('MediumPerformanceUsingYYJSON', 0, async () => {
      let MediumRound = 100;
      const filename = 'github_events.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let average: number;
      yyjsonPerformanceRes.set('medium', new Array<number>(2));

      data = loadData(filename);
      average = await measureBatch(() => {
        esObj = parse(data);
      }, MediumRound);
      mediumRes.push(average);
      yyjsonPerformanceRes.get('medium')![0] = average;

      average = await measureBatch(() => {
        jsonStr = stringify(esObj);
      }, MediumRound);
      mediumRes.push(average);
      yyjsonPerformanceRes.get('medium')![1] = average;

      expect(esObj[0]['actor']['gravatar_id']).assertEqual("a7cec1f75a06a5f8ab53139515da5d99");
      expect(esObj[1]['actor']['avatar_url']).assertEqual("https://secure.gravatar.com/avatar/51c8c8adbe8abff73c" +
        "622a734afae4b0?d=https://a248.e.akamai.net/assets.github.com%2Fimages%2Fgravatars%2Fgravatar-user-420.png");
      expect(esObj[esObj.length - 1]['payload']['forkee']['owner']['id']).assertEqual(1354081n);

      PrintOnePerformanceResult('yyjson', 'medium', mediumRes);

      ArkTools.hintGC();
    });

    it('LargePerformanceUsingYYJSON', 0, async () => {
      let LargeRound = 10;
      const filename = 'twitter.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let average: number;
      yyjsonPerformanceRes.set('large', new Array<number>(2));

      data = loadData(filename);
      average = await measureBatch(() => {
        esObj = parse(data);
      }, LargeRound);
      largeRes.push(average);
      yyjsonPerformanceRes.get('large')![0] = average;

      average = await measureBatch(() => {
        jsonStr = stringify(esObj);
      }, LargeRound);
      largeRes.push(average);
      yyjsonPerformanceRes.get('large')![1] = average;

      expect(esObj['statuses'][0]['source'])
        .assertEqual("<ahref=\"http://twitter.com/download/iphone\"rel=\"nofollow\">TwitterforiPhone</a>");
      expect(esObj['statuses'][esObj['statuses'].length - 1]['id']).assertEqual(505874847260352513n);
      expect(esObj['search_metadata']['max_id']).assertEqual(505874924095815700n);

      PrintOnePerformanceResult('yyjson', 'large', largeRes);

      ArkTools.hintGC();
    });

    it('HugePerformanceUsingYYJSON', 0, async () => {
      let HugeRound = 5;
      const filename = 'gsoc-2018.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let average: number;
      yyjsonPerformanceRes.set('huge', new Array<number>(2));

      data = loadData(filename);
      average = await measureBatch(() => {
        esObj = parse(data);
      }, HugeRound);
      hugeRes.push(average);
      yyjsonPerformanceRes.get('huge')![0] = average;

      average = await measureBatch(() => {
        jsonStr = stringify(esObj);
      }, HugeRound);
      hugeRes.push(average);
      yyjsonPerformanceRes.get('huge')![1] = average;

      expect(esObj['\u{1F005}0']['@context']).assertEqual("http://schema.org");
      expect(esObj['\u{1F005}1']['sponsor']['@type']).assertEqual("Organization");
      expect(esObj['\u{1F005}1263']['author']['name']).assertEqual("OlegSerikov");

      PrintOnePerformanceResult('yyjson', 'huge', hugeRes);

      ArkTools.hintGC();
    });

    it('ChinaPerformanceUsingYYJSON', 0, async () => {
      let ChinaRound = 5;
      const filename = 'china.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let average: number;
      let len: number;
      yyjsonPerformanceRes.set('china', new Array<number>(2));

      data = loadData(filename);
      average = await measureBatch(() => {
        esObj = parse(data);
      }, ChinaRound);
      chinaRes.push(average);
      yyjsonPerformanceRes.get('china')![0] = average;

      average = await measureBatch(() => {
        jsonStr = stringify(esObj);
      }, ChinaRound);
      chinaRes.push(average);
      yyjsonPerformanceRes.get('china')![1] = average;

      expect(esObj['features'][0]['geometry']['coordinates'][0][0][0]).assertEqual(123.31329345703125);
      len = esObj['features'][0]['geometry']['coordinates'][0].length;
      expect(esObj['features'][0]['geometry']['coordinates'][0][len - 1][1]).assertEqual(53.563151688426984);
      expect(esObj['features'][esObj['features'].length - 1]['geometry']['coordinates'][0][0][0])
        .assertEqual(112.42446899414062);

      PrintOnePerformanceResult('yyjson', 'china', chinaRes);

      ArkTools.hintGC();
    });

    it('RussiaPerformanceUsingYYJSON', 0, async () => {
      let RussiaRound = 5;
      const filename = 'russia.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let average: number;
      let len: number;
      yyjsonPerformanceRes.set('russia', new Array<number>(2));

      data = loadData(filename);
      average = await measureBatch(() => {
        esObj = parse(data);
      }, RussiaRound);
      russiaRes.push(average);
      yyjsonPerformanceRes.get('russia')![0] = average;

      average = await measureBatch(() => {
        jsonStr = stringify(esObj);
      }, RussiaRound);
      russiaRes.push(average);
      yyjsonPerformanceRes.get('russia')![1] = average;

      expect(esObj['features'][0]['geometry']['coordinates'][0][0][0]).assertEqual(104.24377441406244);
      len = esObj['features'][0]['geometry']['coordinates'][0].length;
      expect(esObj['features'][0]['geometry']['coordinates'][0][len - 1][1]).assertEqual(77.74894634700438);
      expect(esObj['features'][esObj['features'].length - 1]['geometry']['coordinates'][0][0][0])
        .assertEqual(36.749267578125);

      PrintOnePerformanceResult('yyjson', 'russia', russiaRes);

      ArkTools.hintGC();
    });

    it('PrintPerformance', 0, () => {
      expect(yyjsonPerformanceRes.size !== 0).assertEqual(true);
      PrintPerformanceResult('yyjson', yyjsonPerformanceRes);
    });

    it('CityLots', 0, async () => {
      const filename = 'citylots.json';
      let esObj: ESObject;
      let average: number;
      let len = 0;

      const rawFileData = context.resourceManager.getRawFileContentSync(filename);
      average = await measureBigFile(() => {
        esObj = parseInc(rawFileData.buffer as ArrayBuffer);
      });

      expect(esObj['features'][0]['geometry']['coordinates'][0][0][0]).assertEqual(-122.422003528252475);
      expect(esObj['features'][esObj['features'].length - 1]['geometry']['coordinates'][0][0][0])
        .assertEqual(-122.424075168366173);
      len = esObj['features'][esObj['features'].length - 1]['geometry']['coordinates'].length;
      expect(esObj['features'][esObj['features'].length - 1]['geometry']['coordinates'][len - 1][0][1])
        .assertEqual(37.782909438426415);

      console.log('CityLots反序列化\t\t\t' + (average).toFixed(3));
    });

    it('SmallPerformanceUsingTurboTrans', TestType.PERFORMANCE, async () => {
      const fileName = 'small.json';
      const round = 1000;
      const jsonString = loadData(fileName);

      let decoded: Small | undefined;
      const decodeAverage = await measureBatch(() => {
        decoded = HMJSON.decodeFromString<Small>(jsonString, Small);
      }, round);
      smallRes.push(decodeAverage);

      let encoded: string | undefined;
      const encodeAverage = await measureBatch(() => {
        encoded = HMJSON.encodeToString<Small>(decoded!, Small);
      }, round);
      smallRes.push(encodeAverage);

      expect(decoded!.v0000).assertEqual("2001-07-01 01:02:03");
      expect(decoded!.v0001).assertEqual(420910.191);
      expect(decoded!.v0002).assertEqual(0.10520);
      expect(decoded!.v0003).assertEqual(2108488986);
      expect(decoded!.v0004).assertEqual("Sayings of the Century");
      expect(decoded!.v0005).assertEqual(1033923723001);
      expect(decoded!.v0006).assertEqual(112233445566778899);
      expect(decoded!.v0007).assertEqual(112233445566778898);
      expect(decoded!.v0008)
        .assertEqual("Sayings of the Century The Lord of the Rings Javaone Keynote ephemeral_idephemeral_idephemeral_idephemeral_id1");
      expect(decoded!.v0009).assertEqual("2001-07-02 01:02:03");
      expect(decoded!.v0010).assertEqual(420910.192);
      expect(decoded!.v0011).assertEqual(0.10522);
      expect(decoded!.v0012).assertEqual(2108488983);
      expect(decoded!.v0013).assertEqual("Sayings of the Century");
      expect(decoded!.v0014).assertEqual(9007199254740995);
      expect(decoded!.v0015).assertEqual(9007199254740996);
      expect(decoded!.v0016).assertEqual(9007199254740997);
      expect(decoded!.v0017)
        .assertEqual("Sayings of the Century The Lord of the Rings Javaone Keynote ephemeral_idephemeral_idephemeral_idephemeral_id2");

      PrintOnePerformanceResult('TurboTrans', 'small', smallRes);

      ArkTools.hintGC();
    });
    it('MediumPerformanceUsingTurboTrans', TestType.PERFORMANCE, async () => {
      const fileName = 'github_events.json';
      const round = 100;
      const jsonString = loadData(fileName);

      let decoded: MediumItem[] | undefined;
      const decodeAverage = await measureBatch(() => {
        decoded = HMJSON.decodeFromString<MediumItem[]>(jsonString, { classKey: 'Array', genericTypes: [MediumItem] });
      }, round);
      mediumRes.push(decodeAverage);

      let encoded: string | undefined;
      const encodeAverage = await measureBatch(() => {
        encoded = HMJSON.encodeToString<MediumItem[]>(decoded!, { classKey: 'Array', genericTypes: [MediumItem] });
      }, round);
      mediumRes.push(encodeAverage);

      const item = decoded![6];
      expect(item.created_at).assertEqual('2013-01-10T07:58:27Z');
      expect(item.id).assertEqual('1652857705');
      expect(item.org).assertUndefined();
      expect(item._public).assertEqual(true);
      expect(item.type).assertEqual('WatchEvent');

      const actor = item.actor;
      expect(actor.avatar_url)
        .assertEqual("https://secure.gravatar.com/avatar/8001f021514ae09142731a7d00190512?d=https://a248.e.akamai.net/assets.github.com%2Fimages%2Fgravatars%2Fgravatar-user-420.png");
      expect(actor.gravatar_id).assertEqual('8001f021514ae09142731a7d00190512');
      expect(actor.id).assertEqual(546665);
      expect(actor.login).assertEqual("tmaybe");
      expect(actor.url).assertEqual("https://api.github.com/users/tmaybe");

      const payload = item.payload;
      expect(payload.action).assertEqual("started");
      expect(payload.before).assertUndefined();
      expect(payload.comment).assertUndefined();
      expect(payload.commits).assertUndefined();
      expect(payload.description).assertUndefined();
      expect(payload.distinct_size).assertUndefined();
      expect(payload.forkee).assertUndefined();
      expect(payload.head).assertUndefined();
      expect(payload.issue).assertUndefined();
      expect(payload.master_branch).assertUndefined();
      expect(payload.pages).assertUndefined();
      expect(payload.push_id).assertUndefined();
      expect(payload.ref).assertUndefined();
      expect(payload.ref_type).assertUndefined();
      expect(payload.size).assertUndefined();

      const repo = item.repo;
      expect(repo.id).assertEqual(3159966);
      expect(repo.name).assertEqual("ubuwaits/beautiful-web-type");
      expect(repo.url).assertEqual("https://api.github.com/repos/ubuwaits/beautiful-web-type");

      PrintOnePerformanceResult('TurboTrans', 'medium', mediumRes);

      ArkTools.hintGC();
    });
    it('LargePerformanceUsingTurboTrans', TestType.PERFORMANCE, async () => {
      const fileName = 'twitter.json';
      const round = 10;
      const jsonString = loadData(fileName);

      let decoded: LargeData | undefined;
      const decodeAverage = await measureBatch(() => {
        decoded = HMJSON.decodeFromString<LargeData>(jsonString, LargeData);
      }, round);
      largeRes.push(decodeAverage);

      let encoded: string | undefined;
      const encodeAverage = await measureBatch(() => {
        encoded = HMJSON.encodeToString<LargeData>(decoded!, LargeData);
      }, round);
      largeRes.push(encodeAverage);

      const metadata = decoded!.search_metadata;
      expect(metadata.completed_in).assertEqual(0.087);
      expect(metadata.count).assertEqual(100);
      expect(metadata.max_id).assertLarger(500000000000000000); // 505874924095815700
      expect(metadata.max_id_str).assertEqual("505874924095815681");
      expect(metadata.next_results).assertEqual("?max_id=505874847260352512&q=%E4%B8%80&count=100&include_entities=1");
      expect(metadata.query).assertEqual("%E4%B8%80");
      expect(metadata.refresh_url).assertEqual("?since_id=505874924095815681&q=%E4%B8%80&include_entities=1");
      expect(metadata.since_id).assertEqual(0);
      expect(metadata.since_id_str).assertEqual("0");

      const status = decoded!.statuses[5];
      expect(status.contributors).assertEqual(null);
      expect(status.coordinates).assertEqual(null);
      expect(status.created_at).assertEqual("SunAug3100:29:13+00002014");
      expect(status.favorite_count).assertEqual(0);
      expect(status.favorited).assertEqual(false);
      expect(status.geo).assertEqual(null);
      expect(status.id).assertLarger(500000000000000000); // 505874918039228416
      expect(status.id_str).assertEqual("505874918039228416");
      expect(status.in_reply_to_screen_name).assertUndefined();
      expect(status.in_reply_to_status_id).assertEqual(null);
      expect(status.in_reply_to_status_id_str).assertEqual(null);
      expect(status.in_reply_to_user_id).assertEqual(null);
      expect(status.in_reply_to_user_id_str).assertEqual(null);
      expect(status.lang).assertEqual("ja");
      expect(status.place).assertEqual(null);
      expect(status.possibly_sensitive).assertUndefined();
      expect(status.retweet_count).assertEqual(0);
      expect(status.retweeted).assertEqual(false);
      expect(status.retweeted_status).assertUndefined();
      expect(status.source).assertEqual("<ahref=\"http://twittbot.net/\"rel=\"nofollow\">twittbot.net</a>");
      expect(status.truncated).assertEqual(false);
      expect(status.text).assertEqual("【金一地区太鼓台】川関と小山の見分けがつかない");

      const entities = status.entities;
      expect(entities.hashtags.length).assertEqual(0);
      expect(entities.symbols.length).assertEqual(0);
      expect(entities.urls.length).assertEqual(0);
      expect(entities.user_mentions.length).assertEqual(0);

      const metaData = status.metadata;
      expect(metaData.iso_language_code).assertEqual("ja");
      expect(metaData.result_type).assertEqual("recent");

      const user = status.user;
      expect(user.id).assertEqual(2530194984);
      expect(user.id_str).assertEqual("2530194984");
      expect(user.name).assertEqual("川之江中高生あるある");
      expect(user.screen_name).assertEqual("kw_aru");
      expect(user.location).assertEqual("DMにてネタ提供待ってますよ");
      expect(user.description)
        .assertEqual("川之江中高生の川之江中高生による川之江中高生のためのあるあるアカウントです。タイムリーなネタはお気に入りにあります。");
      expect(user.url).assertEqual(null);
      expect(user._protected).assertEqual(false);
      expect(user.followers_count).assertEqual(113);
      expect(user.friends_count).assertEqual(157);
      expect(user.listed_count).assertEqual(0);
      expect(user.created_at).assertEqual("WedMay2815:01:43+00002014");
      expect(user.favourites_count).assertEqual(30);
      expect(user.utc_offset).assertEqual(null);
      expect(user.time_zone).assertEqual(null);
      expect(user.geo_enabled).assertEqual(false);
      expect(user.verified).assertEqual(false);
      expect(user.statuses_count).assertEqual(4472);
      expect(user.lang).assertEqual("ja");
      expect(user.contributors_enabled).assertEqual(false);
      expect(user.is_translator).assertEqual(false);
      expect(user.is_translation_enabled).assertEqual(false);
      expect(user.profile_background_color).assertEqual("C0DEED");
      expect(user.profile_background_image_url).assertEqual("http://abs.twimg.com/images/themes/theme1/bg.png");
      expect(user.profile_background_image_url_https).assertEqual("https://abs.twimg.com/images/themes/theme1/bg.png");
      expect(user.profile_background_tile).assertEqual(false);
      expect(user.profile_image_url)
        .assertEqual("http://pbs.twimg.com/profile_images/471668359314948097/XbIyXiZK_normal.jpeg");
      expect(user.profile_image_url_https)
        .assertEqual("https://pbs.twimg.com/profile_images/471668359314948097/XbIyXiZK_normal.jpeg");
      expect(user.profile_banner_url).assertEqual("https://pbs.twimg.com/profile_banners/2530194984/1401289473");
      expect(user.profile_link_color).assertEqual("0084B4");
      expect(user.profile_sidebar_border_color).assertEqual("C0DEED");
      expect(user.profile_sidebar_fill_color).assertEqual("DDEEF6");
      expect(user.profile_text_color).assertEqual("333333");
      expect(user.profile_use_background_image).assertEqual(true);
      expect(user.default_profile).assertEqual(true);
      expect(user.default_profile_image).assertEqual(false);
      expect(user.following).assertEqual(false);
      expect(user.follow_request_sent).assertEqual(false);
      expect(user.notifications).assertEqual(false);

      const userEntities = user.entities;
      expect(userEntities.description.urls.length).assertEqual(0);
      expect(userEntities.url).assertUndefined();

      PrintOnePerformanceResult('TurboTrans', 'large', largeRes);

      ArkTools.hintGC();
    });
    it('ChinaPerformanceUsingTurboTrans', TestType.PERFORMANCE, async () => {
      const fileName = 'china.json';
      const round = 5;
      const jsonString = loadData(fileName);

      let decoded: CustomGeo | undefined;
      const decodeAverage = await measureBatch(() => {
        decoded = HMJSON.decodeFromString<CustomGeo>(jsonString, CustomGeo);
      }, round);
      chinaRes.push(decodeAverage);

      let encoded: string | undefined;
      const encodeAverage = await measureBatch(() => {
        encoded = HMJSON.encodeToString<CustomGeo>(decoded!, CustomGeo);
      }, round);
      chinaRes.push(encodeAverage);

      const data = decoded!;
      expect(data.type).assertEqual('FeatureCollection');
      expect(data.features.length).assertEqual(208);

      const feature = data.features[9];
      expect(feature.type).assertEqual('Feature');
      expect(feature.properties.size).assertEqual(0);

      const geometry = feature.geometry;
      expect(geometry.type).assertEqual('Polygon');
      expect(geometry.coordinates.length).assertEqual(1);
      expect(geometry.coordinates[0].length).assertEqual(8);

      const coordinate = geometry.coordinates[0][3];
      expect(coordinate.length).assertEqual(2);
      expect(coordinate[0]).assertEqual(121.17782592773432);
      expect(coordinate[1]).assertEqual(39.08370518740625);

      PrintOnePerformanceResult('TurboTrans', 'china', chinaRes);

      ArkTools.hintGC();
    });
    it('RussiaPerformanceUsingTurboTrans', TestType.PERFORMANCE, async () => {
      const fileName = 'russia.json';
      const round = 5;
      const jsonString = loadData(fileName);

      let decoded: CustomGeo | undefined;
      const decodeAverage = await measureBatch(() => {
        decoded = HMJSON.decodeFromString<CustomGeo>(jsonString, CustomGeo);
      }, round);
      russiaRes.push(decodeAverage);

      let encoded: string | undefined;
      const encodeAverage = await measureBatch(() => {
        encoded = HMJSON.encodeToString<CustomGeo>(decoded!, CustomGeo);
      }, round);
      russiaRes.push(encodeAverage);

      const data = decoded!;
      expect(data.type).assertEqual('FeatureCollection');
      expect(data.features.length).assertEqual(320);

      const feature = data.features[9];
      expect(feature.type).assertEqual('Feature');
      expect(feature.properties.size).assertEqual(0);

      const geometry = feature.geometry;
      expect(geometry.type).assertEqual('Polygon');
      expect(geometry.coordinates.length).assertEqual(1);
      expect(geometry.coordinates[0].length).assertEqual(10);

      const coordinate = geometry.coordinates[0][3];
      expect(coordinate.length).assertEqual(2);

      expect(coordinate[0]).assertEqual(59.08550262451172);
      expect(coordinate[1]).assertEqual(76.06528910119347);

      PrintOnePerformanceResult('TurboTrans', 'russia', russiaRes);

      ArkTools.hintGC();
    });
  });
}