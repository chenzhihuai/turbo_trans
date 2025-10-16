/*
 * Copyright (c) 2025 Huawei Device Co., 
Ltd.
 * Licensed under the Apache License, 
Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, 
software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, 
either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
import {
  describe, expect, it
} from '@ohos/hypium';
import {
  BasePath, BaseService, GET, Response, ServiceBuilder, UrlPath
} from '@ohos/retrofit';
import { TJSON } from '@hadss/turbo-trans-json';
import { GitHubUserData } from 'turbotransjsontest/ets/model/integrantion/retrofit/GitHubUserData';

@BasePath("/")
class GithubPublicService1 extends BaseService {
  @GET("users/{userName}")
  async getUser(
    @UrlPath('userName') userName: string
  ): Promise<Response<string>> {
    return {} as Response<string>;
  }
}

@BasePath("/")
class GithubPublicService2 extends BaseService {
  @GET("users/{userName}")
  async getUser(
    @UrlPath('userName') userName: string
  ): Promise<Response<GitHubUserData>> {
    return {} as Response<GitHubUserData>;
  }
}

export default function WorkWithRetrofitTest() {
  describe('WorkWithRetrofitTest', () => {

    it('getUserOfJakeWharton_usingService1', 0, async () => {

      const service1 = new ServiceBuilder()
        .setEndpoint("https://api.github.com")
        .setTransformResponse([str => str])
        .build(GithubPublicService1);

      const response = await service1.getUser('JakeWharton');
      expect(typeof response.result).assertEqual('string');

      const userData = TJSON.decodeFromString<GitHubUserData>(response.result, GitHubUserData);
      expect(userData.login).assertEqual('JakeWharton');
      expect(userData.id).assertEqual(66577);
      expect(userData.node_id).assertEqual('MDQ6VXNlcjY2NTc3');
      expect(userData.avatar_url).assertEqual('https://avatars.githubusercontent.com/u/66577?v=4');
      expect(userData.gravatar_id).assertEqual("");
      expect(userData.url).assertEqual('https://api.github.com/users/JakeWharton');
      expect(userData.html_url).assertEqual('https://github.com/JakeWharton');
      expect(userData.followers_url).assertEqual('https://api.github.com/users/JakeWharton/followers');
      expect(userData.following_url).assertEqual('https://api.github.com/users/JakeWharton/following{/other_user}');
      expect(userData.gists_url).assertEqual('https://api.github.com/users/JakeWharton/gists{/gist_id}');
      expect(userData.starred_url).assertEqual('https://api.github.com/users/JakeWharton/starred{/owner}{/repo}');
      expect(userData.subscriptions_url).assertEqual('https://api.github.com/users/JakeWharton/subscriptions');
      expect(userData.organizations_url).assertEqual('https://api.github.com/users/JakeWharton/orgs');
      expect(userData.repos_url).assertEqual('https://api.github.com/users/JakeWharton/repos');
      expect(userData.events_url).assertEqual('https://api.github.com/users/JakeWharton/events{/privacy}');
      expect(userData.received_events_url).assertEqual('https://api.github.com/users/JakeWharton/received_events');
      expect(userData.type).assertEqual('User');
      expect(userData.user_view_type).assertEqual('public');
      expect(userData.site_admin).assertEqual(false);
      expect(userData.name).assertEqual('Jake Wharton');
      expect(userData.company).assertEqual('@cashapp / @square');
      expect(userData.blog).assertEqual('jakewharton.com');
      expect(userData.location).assertEqual('Pittsburgh, PA, USA');
      expect(userData.email).assertEqual(null);
      expect(userData.hireable).assertEqual(null);
      expect(userData.bio).assertEqual(null);
      expect(userData.twitter_username).assertEqual(null);
      expect(userData.public_repos).assertEqual(151);
      expect(userData.public_gists).assertEqual(54);
      expect(userData.followers).assertEqual(67929);
      expect(userData.following).assertEqual(9);
      expect(userData.created_at).assertEqual('2009-03-24T16:09:53Z');
      expect(userData.updated_at).assertEqual('2025-07-16T16:42:27Z');
    });

    it('getUserOfJakeWharton_usingService2', 0, async () => {

      const service2 = new ServiceBuilder()
        .setEndpoint("https://api.github.com")
        .setTransformResponse([str => TJSON.decodeFromString<GitHubUserData>(str, GitHubUserData)])
        .build(GithubPublicService2);

      const response = await service2.getUser('JakeWharton');
      expect(response.result.constructor).assertEqual(GitHubUserData);

      const userData = response.result;
      expect(userData.login).assertEqual('JakeWharton');
      expect(userData.id).assertEqual(66577);
      expect(userData.node_id).assertEqual('MDQ6VXNlcjY2NTc3');
      expect(userData.avatar_url).assertEqual('https://avatars.githubusercontent.com/u/66577?v=4');
      expect(userData.gravatar_id).assertEqual("");
      expect(userData.url).assertEqual('https://api.github.com/users/JakeWharton');
      expect(userData.html_url).assertEqual('https://github.com/JakeWharton');
      expect(userData.followers_url).assertEqual('https://api.github.com/users/JakeWharton/followers');
      expect(userData.following_url).assertEqual('https://api.github.com/users/JakeWharton/following{/other_user}');
      expect(userData.gists_url).assertEqual('https://api.github.com/users/JakeWharton/gists{/gist_id}');
      expect(userData.starred_url).assertEqual('https://api.github.com/users/JakeWharton/starred{/owner}{/repo}');
      expect(userData.subscriptions_url).assertEqual('https://api.github.com/users/JakeWharton/subscriptions');
      expect(userData.organizations_url).assertEqual('https://api.github.com/users/JakeWharton/orgs');
      expect(userData.repos_url).assertEqual('https://api.github.com/users/JakeWharton/repos');
      expect(userData.events_url).assertEqual('https://api.github.com/users/JakeWharton/events{/privacy}');
      expect(userData.received_events_url).assertEqual('https://api.github.com/users/JakeWharton/received_events');
      expect(userData.type).assertEqual('User');
      expect(userData.user_view_type).assertEqual('public');
      expect(userData.site_admin).assertEqual(false);
      expect(userData.name).assertEqual('Jake Wharton');
      expect(userData.company).assertEqual('@cashapp / @square');
      expect(userData.blog).assertEqual('jakewharton.com');
      expect(userData.location).assertEqual('Pittsburgh, PA, USA');
      expect(userData.email).assertEqual(null);
      expect(userData.hireable).assertEqual(null);
      expect(userData.bio).assertEqual(null);
      expect(userData.twitter_username).assertEqual(null);
      expect(userData.public_repos).assertEqual(151);
      expect(userData.public_gists).assertEqual(54);
      expect(userData.followers).assertEqual(67929);
      expect(userData.following).assertEqual(9);
      expect(userData.created_at).assertEqual('2009-03-24T16:09:53Z');
      expect(userData.updated_at).assertEqual('2025-07-16T16:42:27Z');
    });
  });
}
