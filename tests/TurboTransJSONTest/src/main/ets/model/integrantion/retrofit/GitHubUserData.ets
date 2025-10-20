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
import { Serializable, SerialName } from '@hadss/turbo-trans-core';

/**
 * @brief A model representing a GitHub user data.
 */
@Serializable()
export class GitHubUserData {
  @SerialName({ name: 'login' })
  public login: string;
  @SerialName({ name: 'id' })
  public id: number;
  @SerialName({ name: 'node_id' })
  public nodeId: string;
  @SerialName({ name: 'avatar_url' })
  public avatarUrl: string;
  @SerialName({ name: 'gravatar_id' })
  public gravatarId: string;
  @SerialName({ name: 'url' })
  public url: string;
  @SerialName({ name: 'html_url' })
  public htmlUrl: string;
  @SerialName({ name: 'followers_url' })
  public followersUrl: string;
  @SerialName({ name: 'following_url' })
  public followingUrl: string;
  @SerialName({ name: 'gists_url' })
  public gistsUrl: string;
  @SerialName({ name: 'starred_url' })
  public starredUrl: string;
  @SerialName({ name: 'subscriptions_url' })
  public subscriptionsUrl: string;
  @SerialName({ name: 'organizations_url' })
  public organizationsUrl: string;
  @SerialName({ name: 'repos_url' })
  public reposUrl: string;
  @SerialName({ name: 'events_url' })
  public eventsUrl: string;
  @SerialName({ name: 'received_events_url' })
  public receivedEventsUrl: string;
  @SerialName({ name: 'type' })
  public type: string;
  @SerialName({ name: 'user_view_type' })
  public userViewType: string;
  @SerialName({ name: 'site_admin' })
  public siteAdmin: boolean;
  @SerialName({ name: 'name' })
  public name: string;
  @SerialName({ name: 'company' })
  public company: string;
  @SerialName({ name: 'blog' })
  public blog: string;
  @SerialName({ name: 'location' })
  public location: string;
  @SerialName({ name: 'email' })
  public email: null;
  @SerialName({ name: 'hireable' })
  public hireable: null;
  @SerialName({ name: 'bio' })
  public bio: null;
  @SerialName({ name: 'twitter_username' })
  public twitterUsername: null;
  @SerialName({ name: 'public_repos' })
  public publicRepos: number;
  @SerialName({ name: 'public_gists' })
  public publicGists: number;
  @SerialName({ name: 'followers' })
  public followers: number;
  @SerialName({ name: 'following' })
  public following: number;
  @SerialName({ name: 'created_at' })
  public createdAt: string;
  @SerialName({ name: 'updated_at' })
  public updatedAt: string;

  constructor(
    login: string,
    id: number,
    nodeId: string,
    avatarUrl: string,
    gravatarId: string,
    url: string,
    htmlUrl: string,
    followersUrl: string,
    followingUrl: string,
    gistsUrl: string,
    starredUrl: string,
    subscriptionsUrl: string,
    organizationsUrl: string,
    reposUrl: string,
    eventsUrl: string,
    receivedEventsUrl: string,
    type: string,
    userViewType: string,
    siteAdmin: boolean,
    name: string,
    company: string,
    blog: string,
    location: string,
    email: null,
    hireable: null,
    bio: null,
    twitterUsername: null,
    publicRepos: number,
    publicGists: number,
    followers: number,
    following: number,
    createdAt: string,
    updatedAt: string
  ) {
    this.login = login;
    this.id = id;
    this.nodeId = nodeId;
    this.avatarUrl = avatarUrl;
    this.gravatarId = gravatarId;
    this.url = url;
    this.htmlUrl = htmlUrl;
    this.followersUrl = followersUrl;
    this.followingUrl = followingUrl;
    this.gistsUrl = gistsUrl;
    this.starredUrl = starredUrl;
    this.subscriptionsUrl = subscriptionsUrl;
    this.organizationsUrl = organizationsUrl;
    this.reposUrl = reposUrl;
    this.eventsUrl = eventsUrl;
    this.receivedEventsUrl = receivedEventsUrl;
    this.type = type;
    this.userViewType = userViewType;
    this.siteAdmin = siteAdmin;
    this.name = name;
    this.company = company;
    this.blog = blog;
    this.location = location;
    this.email = email;
    this.hireable = hireable;
    this.bio = bio;
    this.twitterUsername = twitterUsername;
    this.publicRepos = publicRepos;
    this.publicGists = publicGists;
    this.followers = followers;
    this.following = following;
    this.createdAt = createdAt;
    this.updatedAt = updatedAt;
  }
}