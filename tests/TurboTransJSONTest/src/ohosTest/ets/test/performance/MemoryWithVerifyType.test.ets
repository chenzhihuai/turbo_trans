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

import { waitForGC } from '../../utils/SleepUtil';
import { loadDataToString } from '../../utils/DataLoaderUtil';
import { measureMem } from '../../utils/PerformanceUtil';
import { describe, expect, it, TestType } from '@ohos/hypium';
import { json } from '@hadss/turbo-trans-json';
import { Small } from 'turbotransjsontest/ets/model/JsonFileModel/Small';
import { MediumItem } from 'turbotransjsontest/ets/model/JsonFileModel/medium/MediumItem';
import { LargeData } from 'turbotransjsontest/ets/model/JsonFileModel/large/LargeData';
import { X0 } from 'turbotransjsontest/ets/model/JsonFileModel/huge/X0';
import { CustomGeo } from 'turbotransjsontest/ets/model/JsonFileModel/china/CustomGeo';

type DataSetName = 'small' | 'medium' | 'large' | 'huge' | 'china' | 'russia' | 'big json';
type SerializationToolName = 'TurboTrans';

export default function MemoryTestWithVerifyDecodingType() {
  describe('MemoryTestWithVerifyDecodingType', () => {

    const hmjson = json({ verifyDecodingType: true });

    it('checkVerifyDecodingType', TestType.PERFORMANCE, () => {
      expect(hmjson.options.verifyDecodingType).assertEqual(true);
    });

    it('small', TestType.PERFORMANCE, async () => {
      await memoryTestScaffold<Small>(
        'small',
        'TurboTrans',
        'small.json',
        jsonString => hmjson.decodeFromString<Small>(jsonString, Small),
        decoded => hmjson.encodeToString<Small>(decoded, Small),
        (decoded, _encoded) => {
          expect(decoded.v0000).assertEqual("2001-07-01 01:02:03");
          expect(decoded.v0001).assertEqual(420910.191);
          expect(decoded.v0002).assertEqual(0.10520);
          expect(decoded.v0003).assertEqual(2108488986);
          expect(decoded.v0004).assertEqual("Sayings of the Century");
          expect(decoded.v0005).assertEqual(1033923723001);
          expect(decoded.v0006).assertEqual(112233445566778899);
          expect(decoded.v0007).assertEqual(112233445566778898);
          expect(decoded.v0008)
            .assertEqual("Sayings of the Century The Lord of the Rings Javaone Keynote ephemeral_idephemeral_idephemeral_idephemeral_id1");
          expect(decoded.v0009).assertEqual("2001-07-02 01:02:03");
          expect(decoded.v0010).assertEqual(420910.192);
          expect(decoded.v0011).assertEqual(0.10522);
          expect(decoded.v0012).assertEqual(2108488983);
          expect(decoded.v0013).assertEqual("Sayings of the Century");
          expect(decoded.v0014).assertEqual(9007199254740995);
          expect(decoded.v0015).assertEqual(9007199254740996);
          expect(decoded.v0016).assertEqual(9007199254740997);
          expect(decoded.v0017)
            .assertEqual("Sayings of the Century The Lord of the Rings Javaone Keynote ephemeral_idephemeral_idephemeral_idephemeral_id2");
        }
      );
    });

    it('medium', TestType.PERFORMANCE, async () => {
      await memoryTestScaffold<MediumItem[]>(
        'medium',
        'TurboTrans',
        'github_events.json',
        jsonString => hmjson.decodeFromString<MediumItem[]>(
          jsonString, { classKey: 'Array', genericTypes: [MediumItem] }),
        decoded => hmjson.encodeToString<MediumItem[]>(
          decoded, { classKey: 'Array', genericTypes: [MediumItem] }),
        (decoded, _encoded) => {
          const item = decoded[6];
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
        }
      );
    });

    it('large', TestType.PERFORMANCE, async () => {
      await memoryTestScaffold<LargeData>(
        'large',
        'TurboTrans',
        'twitter.json',
        jsonString => hmjson.decodeFromString<LargeData>(jsonString, LargeData),
        decoded => hmjson.encodeToString<LargeData>(decoded, LargeData),
        (decoded, _encoded) => {
          const metadata = decoded.search_metadata;
          expect(metadata.completed_in).assertEqual(0.087);
          expect(metadata.count).assertEqual(100);
          expect(metadata.max_id).assertLarger(500000000000000000); // 505874924095815700
          expect(metadata.max_id_str).assertEqual("505874924095815681");
          expect(metadata.next_results)
            .assertEqual("?max_id=505874847260352512&q=%E4%B8%80&count=100&include_entities=1");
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
          expect(user.profile_background_image_url_https)
            .assertEqual("https://abs.twimg.com/images/themes/theme1/bg.png");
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
        }
      );
    });

    it('huge', TestType.PERFORMANCE, async () => {
      await memoryTestScaffold<X0[]>(
        'huge',
        'TurboTrans',
        'huge.json',
        jsonString => hmjson.decodeFromString<X0[]>(jsonString, { classKey: 'Array', genericTypes: [X0] }),
        decoded => hmjson.encodeToString<X0[]>(decoded, { classKey: 'Array', genericTypes: [X0] }),
        (decoded, _encoded) => {
          expect(decoded.length).assertEqual(1264);
          expect(decoded[3].name).assertEqual('GeneralImprovements');
          expect(decoded[3].sponsor!.name).assertEqual('phpMyAdmin');
          expect(decoded[3].author.name).assertEqual('lakshya.arora');
        }
      );
    });

    it('china', TestType.PERFORMANCE, async () => {
      await memoryTestScaffold<CustomGeo>(
        'china',
        'TurboTrans',
        'china.json',
        jsonString => hmjson.decodeFromString<CustomGeo>(jsonString, CustomGeo),
        decoded => hmjson.encodeToString<CustomGeo>(decoded, CustomGeo),
        (decoded, _encoded) => {
          const data = decoded;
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
        }
      );
    });

    it('russia', TestType.PERFORMANCE, async () => {
      await memoryTestScaffold<CustomGeo>(
        'russia',
        'TurboTrans',
        'russia.json',
        jsonString => hmjson.decodeFromString<CustomGeo>(jsonString, CustomGeo),
        decoded => hmjson.encodeToString<CustomGeo>(decoded, CustomGeo),
        (decoded, _encoded) => {
          const data = decoded;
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
        }
      );
    });
  });
}

async function memoryTestScaffold<Decoded>(
  dataSetName: DataSetName,
  serializationToolName: SerializationToolName,
  fileName: string,
  decodeBlock: (jsonString: string) => Decoded,
  encodeBlock: (decoded: Decoded) => string,
  verifyDataBlock: (decoded: Decoded, encoded: string) => void
) {
  waitForGC();

  const jsonString = loadDataToString(fileName);
  const memoryCostResults = new Array<number>();

  let decoded: Decoded;
  const decodingMemoryCost = await measureMem(() => {
    decoded = decodeBlock(jsonString);
  });
  memoryCostResults.push(decodingMemoryCost);

  let encoded: string;
  const encodingMemoryCost = await measureMem(() => {
    encoded = encodeBlock(decoded);
  });
  memoryCostResults.push(encodingMemoryCost);

  verifyDataBlock(decoded!, encoded!);

  printMemResult(serializationToolName, dataSetName, memoryCostResults);

  ArkTools.hintGC();
}

function printMemResult(funcName: string, dataName: string, res: Array<number>) {
  console.log('------------Memory Result------------');
  console.log('\t\t\t\t\t\t' + funcName);
  const name = dataName.padEnd(8, ' ');
  console.log(name + '序列化\t\t\t' +
    `${res[1] === undefined ? 'NA\t' : res[1].toFixed(1) + 'KB'}`);
  console.log(name + '反序列化\t\t\t' +
    `${res[0] === undefined ? 'NA\t' : res[0].toFixed(1) + 'KB'}`);
  console.log('-------------------------------------');
}

/**
 * 手动触发GC
 */
declare class ArkTools {
  static hintGC(): void;
}