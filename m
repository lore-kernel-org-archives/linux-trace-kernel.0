Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796398879;
	b=IYAvRTWxTVYnBxW1hVUvfy1cjebBSnEsPz695IQK8OQEAEN6MGxz1CEGXNgpJejrZumO
	 8eBhafdBNUiO1iDO1NsqdenbR3HAG8j811204CAhXauaVMwzMVwQN+Lxeeik6ww+ozPTM
	 V5MGmDrDdfhDG5EFrjpgRZh0Xg5qI9NTkHIdVk2SUOHwA3saAvPD7pV8xCY5qzXoPxnit
	 4vYWaDWrJBpexRdj10dut4iXwaq2Waz9eWr+PktOBwpG/JDlHIK1ZtlqPoh09I3L9QfX5
	 CGyJm/CydsTmqqatlPHBKoQZviWGb+mXPyPsr84AUXyFYmKK8DIfHzJ5vIPElPowE/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398879;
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
	bh=LTLkDTRVJDeMXgibGbyMfW2qrGTw8k33WpRiUla8/yg=;
	b=l7pqpsDL/ODqWwrx2jQCKzAz68hdK5EyrYyMPgC+H4zpcvIdI5/s1JA4uY1walorCcPq
	 aXS4NzXcd54xQhwhvnzPBRu+0SNStqyxRIAAAM+T8XExWpCa1SwfW83j3QTRS0xRo3nK0
	 aQE7AcU9jdBm/4ZJ8gtpXpLRzfKzidp4YE94jH2dBr6QWL3rujYlqKlyztlcTzF2Wn+8b
	 hEuamtIhXpsCbNO55QAMQGynlYtDo1B0JeEeYWP3DmbnzsIrcb4SUgv3mz7SDWEm6KzdZ
	 +u90CrinuNOU4vzCBBfwXOQ6w5uds5270usHKflB+ttnr5HB78g2TCS19jbE31cMy+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=aJKagjoH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.73
Received: from YT3PR01CU008.outbound.protection.outlook.com (mail-canadacentralazon11020073.outbound.protection.outlook.com [52.101.189.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C8A606A322;
	Fri,  4 Dec 2026 15:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C8A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=aJKagjoH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qdfz3+SxqmWy2GfGI3Ldcn9tIRp02uJU+jP6QZvn7mKMdMpJQFjKIrYdQ9RYG8PDyWoQxj8+naJx4CedyUsZIdOL1ry05SUui1HpQs8jVoRatgplXfOSh0oDM2WskkohZNybwlx3YWtv6pvhv6uur9/MtBkkI+woXQkRBydLCiFXk7qD7Hxm/iKEEQIHmsaRAvFbQUvQFXeDTVveAjGOgjnYZ8qihir7/0brKuM54WztmCgJsP4L1hrZGvEndaMLdj98reejNPZBkK9BR/M4WC+1mmGu0OFiCLNn+yQNcTgr7MhvEj4frzOYOKqomutf4NJT6If35Q2kIltFqKC1JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LTLkDTRVJDeMXgibGbyMfW2qrGTw8k33WpRiUla8/yg=;
 b=Y/V4D2jpiySEKO+VUthWFxN376E3rEbKoppnBfNKnmsS3AuU79PIwoUYQ1SkBUwqLAWzR/ncw2pgeWxIESwruxoGi0DQQ9dYYCN6fI/C4WMkVa53g+zamGJUxAdo/HCb7t68dvHADLb9gP2zkjqAIxD90hoadjIcB9d54g5YGR2P/ZRcmQ5a5VkN2B+Jim/qQX96X7L+VS7D1JCZ1H44HmZkuULfxk6sVaN/h6tDgEvXv/jzn65nTM5IBIZ6lNxjPafy3F+O2u6rjrGz3Mta1h8s/C5uANcfx6Tzt2bqle3hY46EFqEbS14/kpiBeODkX75PTJWi445d9ljLj9uw6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LTLkDTRVJDeMXgibGbyMfW2qrGTw8k33WpRiUla8/yg=;
 b=aJKagjoHc+V1TU/jiY8DX7ul0w+B8Q77iWCab4XFuBZV4mCBH2VJy8Y1c0d7T5Zlih680M3DIckZmwkqPwtcE4WWxvTy258VCzta1hyog4nsJDnRMOIxjX90P0JKVUC9lwLyBz0JWIY+zuLXdkEc653HWTKLMV8bBQAhdyNgpkBHUq3sXK6YWsu+IkgbPgWY6bAh6YmzBCATRkgZFvHtNBldIiPKQVR/mW8A4+YBT3ivliF0C9vHsdoXJJNz7BhazIByJ25IivDTaSjxMar7kz5Ab1DuEtwgx+flzgWT/DqaqiboRyhzApzVxjv5A4vo43MQL+NXiLDKRE81/AZZWA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT5PR01MB477683.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1b7::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 15:41:15 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 15:41:14 +0000
Message-ID: <e9de6675-b1b6-438d-81ca-d4310380f80a@efficios.com>
Date: Fri, 4 Dec 2026 10:41:13 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] tracepoint: Fix stale probe data in system call
 tracepoints
To: Andrea Parri <parri.andrea@gmail.com>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 bpf@vger.kernel.org
References: <20261204153452.17096-1-parri.andrea@gmail.com>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <20261204153452.17096-1-parri.andrea@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQZPR01CA0083.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:84::24) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT5PR01MB477683:EE_
X-MS-Office365-Filtering-Correlation-Id: 3cad632e-3b26-4524-c4e3-08df521d07be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|1800799024|376014|23010399003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	t5HUqEQVzm2SkTwyM60evho/h9hD9VVvrHzzk1Jj+D5a6KUno/tI26LlmClvGDUblwd6WGNIhf+vM369eID0vtnBceVZqhxfaZLESVRvivJYMq/tOQtYRxcoCays1Y4Xk6fgtJsvpQsdJSNUvLZ1kY/X28iQzQYlyojlfTW/R5dLk9zHkzEUyxFFpS/WPeCbCpr+rkVxu42a7oR83RL5COgEvXV16/02gPe2m+d7prXpOJlCJG5lt5BIMrMd4LvTrPTBaGg10/QQhQeMywBv+Z1jitP0xp5/u9yiRWhyVbQ/U9ced40+4EnRy50XCeO5AW0oiSCkFFumghBczrLwQOaq6GduRoEwlSK4CoJWIHGqezbsGXiW1yqlhrGyI0EIYBp87+gGLtL0BI59eJD7GJZOlJ4siZyKmKrw5uCmSmciglfVxn5HH6FoiKo72lhfmp4UTmcv6Pl1SAMnXLnpMZ+njArYwI0NoxMSu/IZOTMh8NZtSzw33bEe/bawUcFiOm4+66/nFd/i3R1rTv+2UFsOysVB7wGrN+QnTUntQxH/kAAFX3VX40rBVTh3zU4fvtQvexlc8c+yFau17yHyNkqVtafR1xG6lT9NrQiL3zU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(1800799024)(376014)(23010399003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TThQR0VONkZHWHIzQnl0Yk9KVWI1R0JZNTFoNENjd1pkMUVrcUlKR3BiTlhK?=
 =?utf-8?B?c0F0M2tESTJXNUU5R0FLV2JNc0E0NFpPTXVML2U1Znh0QTFsQVNnR0ZTMUtw?=
 =?utf-8?B?eGZ6d1VaTFZJYjVnbTdJbElISW16SVBMMmJPeTg4WGVFVEdXbmZKaEZHOW9L?=
 =?utf-8?B?NE1wQmh5WHJEc2NHekVOSDJjTWg3anVXOHV2Q3dONG1OMXJaMHRwQjllSFlj?=
 =?utf-8?B?WGc3RzYzdDBWUW4vZUFxNGxFT1VQU2x6d1FLdVhCS0FKOFJSSzcxZVM4djY5?=
 =?utf-8?B?QW1XejRXOC9YRFRWaTRjV0pHMGQ5TC9EcS9NVHRYMDkvVkdOWldCVlZOcnJ1?=
 =?utf-8?B?S3RlSTlNUjNqcDlsNVBFRHJDdXBNQW1OT1ZZQ0RGdnJrMHdPOUlIZ3BvWXgz?=
 =?utf-8?B?YmNaWjN1UkxWcHJ1b1lBcldQMis3eCtNUXZucU9vMVE2bXpFZUhHZGZPcVBV?=
 =?utf-8?B?M3hxSm1haDJZNjg2Mkdxamdza01rcFVJTnlxNXdGOS9TRForT0U1M0ZrNG5J?=
 =?utf-8?B?Wkw0eTFLRzBJZXBHU2dCQU1wUnp2bmpHNXNtTkE1ZUJPbEJTeEtWVk4xWmds?=
 =?utf-8?B?RWtscTBWUVUzL0I2UDU3M3dFWjAxamZiUk1mTENCNms5Yk9lRDF3djMwOFJJ?=
 =?utf-8?B?ano5UmxhZzFvaDRrS09vNzdzMTBDdzNMMXluNE85N0JjdTB1dU9INVNuYVNu?=
 =?utf-8?B?N1hjNitrbUVYMWk5Vmg2VzFMQW9uQWhvWjBuWmxxK2JwTXVrZG5ERytsWVEz?=
 =?utf-8?B?R0xDaTQvVllDUG5BeUlHNzM4OWlZRndqRjN6RkgwZDJJYVdkRTZ5QXhBdTZS?=
 =?utf-8?B?b3lFYlkyQ3haZlBabWxQdStpWHBIZHlTTlNmaXg3ejBYYldudEVCUmUxdU9q?=
 =?utf-8?B?d2VzamtxMm9obXBIemk4d2JHVkJZRVBHV2RiYjRXaWc3L0tkSTlHa0o3WmJq?=
 =?utf-8?B?K05xTGZYcDd6ck9IM0lubktTaVF2ZW1kSThSVW5MN0F2S0RlVS9EV0RqVDU4?=
 =?utf-8?B?b0JWOVh4RkNQZVRjNjZyYTB6aHhRZloyUE9MSmRuTzFKdnFMZHpDNkU2dUsy?=
 =?utf-8?B?ZDhGalBIbWxNUmV0WjlPUXR4ODRQeUpFNDBWWnpkVDg2NXd0QldZZkFIUlBs?=
 =?utf-8?B?elIvUUFJWFUxUzBHT0hUU0kxbFRWY2xQMGp4cjhIblVMQXRBZk8waVlQNHdm?=
 =?utf-8?B?MzZvU0RLdlVPWkZTeDZJaHdUeXlFY0JTSG1wcUhLenZRbTJQYTFyRTQrbDlO?=
 =?utf-8?B?R090dGZ0T3lCUkdndWpUOXhjNXpNS1JBb3Z1WU92bkNZaE1KR0VMd3RZdEts?=
 =?utf-8?B?WUpxSHJyelZaa2ZENUpaNTRzWGh0elFYSmhCdUdoQUhQQkJQNDc3SUozVXIz?=
 =?utf-8?B?ZmpJMFJtTEtQZ1Z4NXhGVlp1M2dyRGhQY3pHNUp3UDMwTjgwRDZkUElLS2Fs?=
 =?utf-8?B?dk01UmNwU3NpOCtLdGNMZ3lTdmw4YS94UVVKT3VJN214ZWRSQW1TQmdDVlFo?=
 =?utf-8?B?cEVJaUhZNEcySjZBbC9ka2VERWRZaUlvS2w4MmRxZ1NZWCtSbzgwRzNpM0xK?=
 =?utf-8?B?VkY5c2MrNzlaaW1NYUhsTkpaNkxHRDgwUDl2azZ0QUxhUitqNVpIZTlYcDU3?=
 =?utf-8?B?K05HY3dMTHcxdkkwd0tIcWRCN0hDemVlYUFRTmdybjRqV1lIRmk3UHVZcjcr?=
 =?utf-8?B?L0Q2NGZueXl6cGZwdmVwaU5JZmFtS3oyaHpramllZ2lHaGhONDA5dFhlMWRV?=
 =?utf-8?B?SHhNR0tLd09oZTlPZmlLWkphbTVFZWZLVHZ0V1g2dkFGWlUxSUtwU1RmeHpL?=
 =?utf-8?B?cDZKSys2VmltTWs0QVlTYnIzOGpNTkROa1MycVQrMmphTXpWcCtqMkxkckJx?=
 =?utf-8?B?THZ4cFhLUmlkcHBteGErQkZkYjNORElScVRWVWFKYkVxMGYvUm5HemdTUDE2?=
 =?utf-8?B?b3M3N2NiRG12TXNiV0lOS1QyaWZkMHd0YXBFZzlQWWZ5QTFEc0p4SW5WY1Qx?=
 =?utf-8?B?bWZ5c2RPMENyM1VhRW9ZOTA4aVB0ZFNpb1FaN1ZqdDJONlNVbno5TXpSRGJj?=
 =?utf-8?B?S3A2akdGOURmNkZ6SkpPZFRrUVFqODJ0TGlRWkIvZjI3ZjB5Wi9sVHRKQzNp?=
 =?utf-8?B?YURrNjdEUGx4QVV5YUxjR2N4SFFBb3E0M25Kc0hhRnJNL1NMUmVDNHNzdmVk?=
 =?utf-8?B?NGdraGlMOEkvMENGdlJSQVRBdDVBdFRMYThuTTUvaHg5WEVRTTl1aEtIdklo?=
 =?utf-8?B?UCtNbHVkRFpucEszeUYvYTh0cERhckIrdjRlQk8vaXJxSmJjWjluK3BHS0py?=
 =?utf-8?B?QVp1RDBvUjZLQXJZM2E4TVNWM2s1N3VOOFBjc1dVZUhrZVpBUEo1U2ljQWht?=
 =?utf-8?Q?AMEZyqkfLl5WSBIkH66iwPtqMPKxmurFSyaeV07diTnGZ?=
X-MS-Exchange-AntiSpam-MessageData-1: Z9MtjjQwODoYpzUvkJMHkBYbQEFATU4jCcg=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3cad632e-3b26-4524-c4e3-08df521d07be
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 15:41:14.8345
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: j8dKv1KFaL2GMChp3PDCxsK8W7xv5mel2Sxg/eOkDpGQHDvz65XmvNKFuT8BGhMbyiu7lckI4w6XjqMaDFMeXzD1Sab+s720rwlo/izbMnk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT5PR01MB477683

On 2026-12-04 10:34, Andrea Parri wrote:
> System call tracepoints protect their probes with RCU Tasks Trace
> only, but switching a static call to a single probe waits only for RCU
> and tracepoint_srcu readers.  A preempted reader can then call the new
> probe with the old probe's data, and crash in ftrace_syscall_enter() or
> bpf_trace_run2().
> 
> Patch 1 fixes this by keeping the static call of faultable tracepoints
> on __traceiter_*(), which loads each probe together with its data.
> 
> Patch 2 drops what faultable tracepoints no longer need: the static
> call update and the grace period snapshots and waits.  Patch 1 alone
> fixes the bug, so patch 2 can wait for the next merge window, or be
> squashed into patch 1 if that is preferred.
> 
> Tested on v7.4-rc5 in x86-64 KVM guests, with the test-only hook below
> the --- of patch 1, which also has the reproducer for 2 -> 1.  Both
> race sequences oops in 3 of 3 runs without the series, and in none
> with patch 1 alone or with both patches.  ftracetest: 164 passed,
> 0 failed in all three cases.
> 
> With perf_syscall_enter() as the only sys_enter probe, getppid() takes
> 153.6 ns with the series and 153.2 ns without it.  With patch 1 alone,
> whose reader path is the same, another pair of builds measured 155.9
> and 153.7 ns: a difference of 2.2 ns, against 0.4 ns for the series.
> 
> The bug was found with the help of an LLM, which was also used to write
> both patches, their changelogs and the tests.

Why not just fix tp_rcu_cond_sync() to handle the rcu tasks trace
sychronization which seems to be missing ?

Thanks,

Mathieu


> 
> Andrea Parri (2):
>   tracepoint: Always use the iterator for faultable tracepoints
>   tracepoint: Drop static call switching for faultable tracepoints
> 
>  kernel/tracepoint.c | 34 ++++++++++++++++++++++++----------
>  1 file changed, 24 insertions(+), 10 deletions(-)
> 


-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
