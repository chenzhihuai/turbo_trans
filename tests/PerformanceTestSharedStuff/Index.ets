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

export { DataSet } from './src/main/ets/model/DataSet';

export { SerializationTool } from './src/main/ets/model/SerializationTool';

export { loadSharedRawFileToString, loadSharedRawFileToArrayBuffer } from './src/main/ets/util/DataLoaderUtil';

export { PerfTestRounds } from './src/main/ets/model/PerfTestRounds';

/* ======== small@TurboTrans start ======== */

export { SmallData } from 'performancetestsharedstuff/ets/model/turbotrans/small/SmallData';

/* ======== small@TurboTrans start ======== */

/* ======== huge@TurboTrans start ======== */

export { HugeAuthor } from 'performancetestsharedstuff/ets/model/turbotrans/huge/HugeAuthor';

export { Sponsor } from 'performancetestsharedstuff/ets/model/turbotrans/huge/Sponsor';

export { X0 } from 'performancetestsharedstuff/ets/model/turbotrans/huge/X0';

/* ======== huge@TurboTrans end ======== */

/* ======== location@TurboTrans start ======== */

export { CustomGeo } from 'performancetestsharedstuff/ets/model/turbotrans/location/CustomGeo';

export { CustomGeoFeature } from 'performancetestsharedstuff/ets/model/turbotrans/location/CustomGeoFeature';

export { Geometry } from 'performancetestsharedstuff/ets/model/turbotrans/location/Geometry';

/* ======== location@TurboTrans end ======== */

/* ======== small@class-transformer start ======== */

export { SmallTransformer, ClassTransSmall } from './src/main/ets/model/classtransformer/Small';

/* ======== small@class-transformer end ======== */

/* ======== huge@class-transformer start ======== */

export { GSocSponsor, GSocAuthor, GSocProject, HugeTransformer } from './src/main/ets/model/classtransformer/Huge';

/* ======== huge@class-transformer end ======== */

/* ======== location@class-transformer start ======== */

export {
  ClassTransGeometry,
  ClassTransCustomGeoFeature,
  ClassTransCustomGeo,
  CustomGeoTransformer } from './src/main/ets/model/classtransformer/CustomGeo';

/* ======== location@class-transformer end ======== */