Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796316291;
	b=sahEA4dwgcuL+4+2NayGI0vCESApCik12T2N7fZnynWjYwqlUmYxNCWfmhNEbdBTlEBt
	 tqYO+psQIhgCp5UMJfprA/aI4xR2enOT+fAcvziRAtOtssggh36KRZk25j126Sfw2c0VU
	 gNL4Z4FfoUef39QDxN9Vl7cFguYEUyHhoOMqH7LqU4imNZAafBFVixqFERg8kDKUCGPvF
	 /75tdkyyxhv1yZCgGixnKJ+5tQgTIuz5i8CCCYTe2ztq3R7MuvefI3DmbrvlrFepk8siv
	 BbrhGRhZJIaXwMtl5PwdoaIHoHoho1WWXy+2RlyPqPIUW/4hdQ7159gwDNpUuSiJj8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316291;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=56FtuYFlx4o8JH6H8HZlLg8c+DT78d7zE0tSs3aQJXA=;
	b=Yag5neo2ypsjD0B6G2sSpNQ9rFhns5mseHpnHhJ5kQ8/TIpmhOLLLjQfxiAlLL55mQns
	 l/eTvwcl/lEtWG4TGDKuaUqX6uHwStF+CO3KVLd1UvDgklweoG2ra2BPz7TY5xo9S+Ona
	 cHdtjr9sFKIBFxZBSlCEGrgEttZNS2u4LpTP7LCUhqOcA9IKaC1CUg50Vc1QUS80gopsJ
	 XnxPh+S8C9ZFs3JjxGFIvdxH6jARkTBmEqLwVui4QsHbsxs9lxFlRMSJsiCE1/6ZGxBQI
	 PJeFyGF9ZkWNjz/4YlGb267EBEPFUuKCMIvlYcwkM0eORCz/U2r/2vlSyPko7m/ZkpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=PiTzvJ3V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.84
Received: from YQZPR01CU011.outbound.protection.outlook.com (mail-canadaeastazon11020084.outbound.protection.outlook.com [52.101.191.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB9F606A32D;
	Thu,  3 Dec 2026 16:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FB9F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=PiTzvJ3V
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tZD/aTFV6OZnlY1amThbAJ6LPvUOMiolPejQvxk2KwvkI33404WsVXjUtC4BXXQRD0Vq0at/NnA5UQRb+E5mtHubsNb6deJOkEh0IWGvPA0TDa1AE4BAysj1Bzj/eLQYDhHSMUV4DuuHrQxNGiQ8NPKoKP+W2ODdNzoZlrKEMpsO3dhK2QJv0OG4lLyOXMU28pEV84QhIP4Fj1j+70j1KYHe1tAceeZ2ebywOZ6/L9aVxaiKUvhisJd35gGA/ASNB2QbSHyZOey/lQzRZPiMHzfRs67mOnGoCsjf+m0fAwoqHyJJ/1eQ6qbPl9ZOVD5mSbcTesFv/aU3Qa+WX0vNoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=56FtuYFlx4o8JH6H8HZlLg8c+DT78d7zE0tSs3aQJXA=;
 b=tDG98vxMm0nkNjsccTT1hVoIAOCosfPcmo7xQI4HRfk1zxbiOY6RYvRzDba6y0V5QC4aHzuju4jw/ltEj8PT02WEQhgLS6jzFmVvBP7AA8KwJqf/KgW9mUzCwtTZHcFu/r9qVBliTGrWCdCVgphGTZPz4IuDKiQKYjURKgB5JrFjkA6HzyjmYMDcMF5LftLc98w4ayDNmofXCeSOuWzwu9nHBuh3crJSCHBV3DEnaVWxQYirXoummiLWGDvtg2dReJWV5MynOlT/GNTBX/EPcVDjvQVeUTtlQvM6cuya1N93MgxhA3jPjikcyv9TSsRcBFkduIK92NsEcRltwPTKCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=56FtuYFlx4o8JH6H8HZlLg8c+DT78d7zE0tSs3aQJXA=;
 b=PiTzvJ3VSUv5PE2f3pxfF5cdB/4zUo/xRdDJw/JBUs//PA88GJ7ie0VEdwB6lSdgcqRfXtf3Znd4OoOLO1ak12WezuAWeA0/VvhZ141o0G1Pv79gEOZpRSAXg4kgF7c+VBKDJnzoRu6mM/yDRpiUBKEGR3ghFJryi6VzaRyP6mIo99z3SV53f+X2W7iTgLVTwARZaEBf5lDX2p3y6Vb9aTV7+snNW1w5+LOjC6eeIghIdfOClvAStHZdGBqZYKuCp56cj12RG3v4kiyKPncqdp5w/7xAwGFWFIRDXDt+8TQELWewOvzwR6AcLJpSBj3Qo0Rm137VsawGDAh24YXyPQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT2PR01MB144618.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1cc::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 16:44:47 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 16:44:47 +0000
Message-ID: <c2c22a4d-c254-4247-9822-0773d03270dd@efficios.com>
Date: Thu, 3 Dec 2026 11:44:46 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 15/16] selftests/membarrier: Check the memory barriers
 of each thread
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>, Aniket Gattani <aniketgattani@google.com>,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 "Paul E. McKenney" <paulmck@kernel.org>, bpf@vger.kernel.org,
 Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Masami Hiramatsu <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
References: <20261127185822.158216-1-mathieu.desnoyers@efficios.com>
 <20261127185822.158216-16-mathieu.desnoyers@efficios.com>
 <DN6E6AI3KW0Y.GIGIAPTDZFS@gmail.com>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <DN6E6AI3KW0Y.GIGIAPTDZFS@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQZPR01CA0107.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:83::19) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT2PR01MB144618:EE_
X-MS-Office365-Filtering-Correlation-Id: a3430350-de16-4583-5cae-08df515cbe09
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|1800799024|366016|376014|7416014|4143699003|6133799003|261009221727099003|261009223327099003|261009221227099003|261009223027099003|261009220027099003|3023799007|22082099003|18002099003|10067099003|56012099006|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	B7bhiE1+yJ5QKAUQd+NBMWt6bXC6Sz/HsX4oNj9MXol1CxIQsL/8ufOlv33RpP6Eh87Gk/LFTLkTpUj49fviR7ibcf0ry1r8zgtBqovPw+Z+R1UZcANvjqlb329teJstOTUJMyVzMoyCfg8G+1bAjTwWyoo4ACtm3JhqbV/0fDvAu1lC7QReikKClraQkKMFjfi3UsvheRuLscgU9c6brbM8vuUa4g74fsdgD4IuJX4Olerp7/0t1XCEjAia/Kmk4qBLCIzPoZTNqMVcTJPMkrgqz/kDQjLqyqgBJ/jcwd1eLUvXBfq3G1639RjwY/Ab4qcJmnav0ekfdNUmSRTZohp2Yzs1dFXiPxDUxSHCzj8v6KnVMMMkPE7WQmjxZLlxrgi5bUoHkyrzCpagM0vaMAWz+9kADr4YJY4Y83yxxOHaD5QuKkWmQlYtSVFgolsq3V0yNaaJGFifh3Hw/UTG43ikOGgW8wUxRXhotRppviQe5hnOxGiYWyKof5Ad9pO4sr0Qt0oEUg8RWjhNwJ5W02h8RvA8arXmxxG1L/F8Rf1etyfAp960oEgQHl/ZtR1AVyx3BISLkEb1KL9tiJ4aOv6kjnArci2bD9/NTWU0kbM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(1800799024)(366016)(376014)(7416014)(4143699003)(6133799003)(261009221727099003)(261009223327099003)(261009221227099003)(261009223027099003)(261009220027099003)(3023799007)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SHczSit5RTExazF0RzhVbWlGMTZVUnhPVFcvR3lXejdBMHd5WUJRZDNQZFhK?=
 =?utf-8?B?bTZFaHVzSDdaNnJRM1Y0U1JQUzNsK2cvcTZueVNnSE5CWTFZTVFydHAyYXY1?=
 =?utf-8?B?OTQ0a00yMkVHV0ltNDJseVJpSjN2bGJoaE1acytTNmxYK3d6anBENHhhMWxU?=
 =?utf-8?B?RXlCRG1hZkxBTEpSelZaYXE3K1Y3TWlPYmIvODcvNTVCRjFuMlhZWXFuZDJ0?=
 =?utf-8?B?ZVlGZjFpL1JYV2QvazRnaU9WVS9aU1BtMWtxMkZYL1JKOVM1M0tCbFF2UmRm?=
 =?utf-8?B?Vko2OU1Qc1lDM0JDRmIyNFB2YnJmZThzWVp1SjdWeHF5K2R4cnFSK2JhT0Zp?=
 =?utf-8?B?T25vcUN1Q01KanpNTExHY2pBVnBJcFR2NTViaFZGRHpDQUpRZzhNMGRoc3Fu?=
 =?utf-8?B?dzMxYWRRaEdhRzJ5Q1pWaExOUTNlN1h0aTVwVG9kTy9Pb3hqZU1XSlFkMVVG?=
 =?utf-8?B?WjR4SXBjUzVnOWN0aGQwZTlNZytjcWkvVXN0VHMvVW5uczY1VlRuVWlVNDJ1?=
 =?utf-8?B?LzdpV3ZqWkNiWmFFSDhXOGhpVXFtRkNoamVKR09aTEVVcC9SZHRnWE9wVldD?=
 =?utf-8?B?dFlmdEI2WGQ3Z3hKS1UrWllhUjlmL2UzQlUvTzNTbDhPTWQ5cW82ZEdOTXdl?=
 =?utf-8?B?eTM4QzZDcFdEV1JUK24xOWlWT3U5MFkydGxYTFRSZ0djQmJ3TzRZdkk3Zisy?=
 =?utf-8?B?cTYySjlyUHUrbXg4dEt3cjJ5VVp0Z0hUbWNiKzRlU2FndzI3Mlg3UGNpRU9p?=
 =?utf-8?B?TVVzcnEyOXdMdG1RZVpyc3l5RFV5VndyU1VvWEpGemY4YktZQzVmUm5nODFh?=
 =?utf-8?B?dEFQUEpXZlNHK3FMZEFJK1RLdHN2bTFheVc2RkR0MlhRVzdZb0VuUzN6a3hK?=
 =?utf-8?B?S0llNVdGcEdpQ2o2WkJhNG9iQVFlUUZETm5UMkJwalNlckZEM2ZWS2RucHE0?=
 =?utf-8?B?Z2g3dmpielFMVTFSNDk3MC9Sb2RZQjlMUWtOcUowZEprMWdsVzF5aWtldzRH?=
 =?utf-8?B?ZzREeUJ1Ni8yeC93aUNqNFk3VGFJdWJOeWFlR3VuY0o0R29aQWlwSUdFK3BR?=
 =?utf-8?B?cWxrUHVMOWRjMy9mOS9qQVNSTzN1MEpYM0VqWUxkTWpwM2FhYmJEejQ3d3Er?=
 =?utf-8?B?RklSVm5jSDJDWERCb1Z0ZUZuRnZFUUd4YnFjRXVua1lhWE9rRVZMS09LazV2?=
 =?utf-8?B?WFlSUDZzL0FFRTYyY2JlVm5RN3AxTG1aQ2ZKWDRsczBGMkp3a3lHSXJoL05k?=
 =?utf-8?B?VE9CZVdQcjRrN01pQUtyTHhpWFBHbTVhNzJ1c09yeXNJbVkwbm9tanpNYXc5?=
 =?utf-8?B?OUNpNjZOQTEwYlVtQi81anI4b0o4cTVKTkc5VDV5U05FM2FMSE9kR0VPd0dZ?=
 =?utf-8?B?QmxqNWYrRDNhZE51a1ZFREhGRittM20zQmFlSlAxRHBWTXg5OG9RSHpVOGtJ?=
 =?utf-8?B?dzNqa21zQVhTWkE0aTRveVNBb2xiSTRtNFFja3QwYUJIQnpYVS9aUWRKdkZH?=
 =?utf-8?B?SWxFNzI4TEliejl0aWZVb3c3blVNOUtKZWs5WGF3UWkyVllveHN3TlpxL3BE?=
 =?utf-8?B?Q1FjVzk4YS9UTmNpU2N3a2lneDdscVpCb1hzY1VaNldoWElqREo3dFJLeHBq?=
 =?utf-8?B?dGIxMHhvTlRkRjdHWXZnOVpCOXZqcitHdHZrSHdWMHM3c1NZVlJSTDA5TmpM?=
 =?utf-8?B?a1dOQWljbGRuR0dPWjRsT3ZzbEx6R2FCS3N1dUtIc0FMYVNjLzJMOXRHU0VD?=
 =?utf-8?B?alNhWHoxNDJ4WVVTWHZvZEZEWCtybXhzcEFuaklNK0tEUUdpakdFcmJnS2Iy?=
 =?utf-8?B?S3F2MVprK0ttbjhaMml6bkY5NHJSK2FRMVhza2t4WndZZU9qUHJZb3JYazZk?=
 =?utf-8?B?THBselVOR2UwN0M0dFhIeklvQThxWFJuRmZWV2xmSjRCVmVaeFpSWklVcXky?=
 =?utf-8?B?eUsvQW5SZ0dHUW5oODR5Q09SWk9Rd2I4WEJ4M1NYY09mN1c2RndRL09QeVVi?=
 =?utf-8?B?WHFRVVVsYmtiOUsxTDNvUXlUNTdGdDA5Q1F5eTlFcEZkYlludkUyMEtnc2My?=
 =?utf-8?B?OHhsbm9XalU1eDhnSVhTZ0NVUmFXQ0VXRGJtcEtmSmNlVS8yS3dRc3FZck1n?=
 =?utf-8?B?SnF0RnVCb2x4VHhISUFKeEhMT2x3OGdqK2dyd3JEYmYxNjI0VjFNTlQyaHZo?=
 =?utf-8?B?QnZjazNTZGFOcm9BMnhKalJrY21wcTBtNGlTWXhqZ2MrV2xKUExGTHA0Z1Er?=
 =?utf-8?B?OCtkUndBZ3BwTFpTYldvcHVoT3A2NThKbTkrZlVNM1ZWNm1Jb0tHN1NDYXR3?=
 =?utf-8?B?ODJlVG42cTZURnRUUVBQZ1VCNFduSU9QR2QyLzFJamVpTmp4QkZyUUFicmlO?=
 =?utf-8?Q?mRAamBwNeG4MN3NFhpdXQi2yEnCV4uwc3kKR9Nk4XatAU?=
X-MS-Exchange-AntiSpam-MessageData-1: WPktJajeio9lbt4aMNv6P1dbnf1YSEBz/K4=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a3430350-de16-4583-5cae-08df515cbe09
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:44:47.7867
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QvmrHhcNORCtPx4RvQuNDBQRMR6TNsJmRGQvCKdrVOPmA9MaKHPzN5V8cCidfDjiAUmL0olNb0hucsz6znTYd3IT6easJf9X6BxeKcmnn34=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT2PR01MB144618

Hi Alexei,

On 2026-11-27 18:45, Alexei Starovoitov wrote:
> A bunch of x86 specific kprobes?
> Wow. I haven't seen such a heavy duty selftest before.
> I'm glad that it works, but I asked my bot for a simpler solution...
>
> ipi_mb(), ipi_sync_core() and ipi_rseq() are straight-line code.
> smp_mb() is their first statement. A call of the handler is an
> executed barrier.
> csd_do_func() has trace_csd_function_entry(func, csd) right before
> func(info).
>
> count the IPIs there instead:

Thank you for the review and for the code.

I agree about the IPIs. On an SMP kernel, every call of a membarrier
IPI handler goes through csd_do_func(), also on the local CPU.

Your argument also holds for other kprobes of the test:

- The two smp_mb() of the system call, from guard(mb) in
  membarrier_global_expedited() and membarrier_private_expedited().
  These functions return before the guard only on an error, with one
  online CPU, or when the mm has a single user. The test fails on an
  error, and its mm always has several users. With one online CPU, it
  already does not expect these barriers.

- The core serialization in ipi_sync_core() (patch 16). On x86,
  sync_core_before_usermode() skips it only with page table isolation.
  The test already skips this check then. The other architectures
  serialize the core when they return to user-space, as
  include/linux/sync_core.h says.

It does not hold for the scheduler barrier (scenario C in
kernel/sched/membarrier.c). This barrier comes after the store to
rq->curr, before the thread returns to user-space. membarrier sends no
IPI to a CPU which runs a kernel thread or a process it does not
target. A thread can be scheduled in on such a CPU just after
membarrier read rq->curr of that CPU. This barrier is then the only
one the thread gets.

This barrier is not at the entry of a function, nor at a tracepoint.
The comment after the store to rq->curr in __schedule() lists where
each architecture puts it. On x86-64 it is in switch_mm_irqs_off(), or
in finish_task_switch() after a kernel thread. Both functions reach it
only on some paths. sched_switch fires for every switch, with or
without the barrier. So your sched_switch program counts the
switches, not the barriers.

> read_kernel(), scan_function(), probe_sites(), sites[], the cookies,
> set_optprobes(), the signal handlers and the "probe hits were lost"
> warning go away.

Planned for the next round:

- Count the IPIs with your csd_function_entry program, on all
  architectures. A call of ipi_sync_core() also counts as a core
  serialization.

- Skip the IPI checks when the __ksym address of a handler is 0. This
  happens with kernel.kptr_restrict = 2, which hides the addresses in
  /proc/kallsyms even from root. Skip them on a !CONFIG_SMP kernel
  too: kernel/up.c calls the handler without the tracepoint.

- Remove the kprobes of the IPI handlers and of the system call. This
  also stops the whole test from skipping when the compiler inlines
  membarrier_global_expedited().

- Keep the kprobes of the scheduler barrier, on x86-64 only. Other
  architectures skip this check. So these stay, for x86-64:
  read_kernel(), scan_function(), probe_sites(), sites[], the cookies
  and the "probe hits were lost" warning.

- Skip only the scheduler checks when one of their sites cannot be
  probed. Today, any such site makes the whole test skip.

- Remove set_optprobes() and its signal handlers, if the tests show no
  lost IPI count with optimized kprobes. They exist because an
  optimized kprobe runs its BPF program with interrupts on. The kprobe
  of an IPI handler which interrupts that program is then missed. A
  tracepoint program still runs there.

Is this split acceptable to you? Or do you see a way to observe the
scheduler barrier without kprobes on instructions?

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
