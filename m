Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.193.102
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796394797;
	b=gOoRdrBeBsAmWi/BrxnSC2OE8oDJKfnXMWjfbN66y4+25Fex+PE1+IqgPjDcc+XjW+qX
	 Gp7DnPHJEGnSJrLOS5xq1IwwfOvFsn5CHnnSedJIwmh2JRzNgKopX7/FLYDZ+btShqAu3
	 QkL1MBSlj8otMfU2lgQKl5ZbeWDyh2iXWE6x2LOBBvdF7QSoy7sndJXf9958726Ecp9lX
	 ee76gX204W68VTLFcjLqo8kZBFmAl7bcDjCzAlsIqX41glBv0PD7FbdethLPYp5CQjEDQ
	 6mjVuGRjnX7mBCmGWtMIvF1R1GsCi3umU6fcmofTJCry/vA8qKNBUPbf1DhJrghnjog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394797;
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
	bh=XAUlEUFwo3ych0RwZTpoyN9oIlctQg1p2+NIX3sWRqk=;
	b=f3jknYbG3MNSMHSXxKlB+yXZngqBNc64c+OsGkEQbKPjurUBEGMFxyceg9x9jHViyDXY
	 lS6MVyAhFGbkOmEUtUs8BXA1KIvN+Hcz19FZEq90AUybW0F3HK6Yr40sG8YyKfLwk2U1I
	 yJGgBatD3kLsRUjr6Pp8/zHv8u0kBYKQ8q4iUC3J5pioL/b3ZB/KVFsmtPSyQo6gG71bY
	 6bFwOctm4mb81oNWNTrprQklhpqKWXL3WBKJeWaGyC8RlvMkw79pAZKn196HxZUI6M+Jx
	 HSsEcWc5zDhlvHo+QRmVfDMyygGzHkKhLrrPG9nzW5BmhQUPf4jGvU7UQs4tH7nGPsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=AnTvHmJy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.193.102
Received: from YT6PR01CU002.outbound.protection.outlook.com (mail-canadacentralazon11022102.outbound.protection.outlook.com [40.107.193.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E9D606A32C;
	Fri,  4 Dec 2026 14:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3E9D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=AnTvHmJy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yrg09ll9LUc8dunRRkSAYiFS43+rYU0HZMG5s0z868sY1/EhmQaWt1/IOcX/HJNcJR19wHRujJZ+1tYH1Tz7Kq3R+2M5swC4kS98ibidO14GHIrHmULHwmlj+fWfAeG3P1YRNBu03rREt5unj4ZA7UnpKuxDWyhX4KvLv1iS4m4OhEpEQ4s7Lp/V08c9u43Cl6q8bzBcKk9gVlD2LzX7NRrjK0DiGhhMQPN6ePLLI1Y+C4Ue7+OcHjuG0aEk9BCMQ/jJnrQE+YLwcFF0cGzKcnancecJMpVpCTMfQCcfSQ6RcVHhOOKUhlQV4PBUX1q0HzrVv7ZdEuE8z7yEUOiCTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XAUlEUFwo3ych0RwZTpoyN9oIlctQg1p2+NIX3sWRqk=;
 b=mt/tJ3rYWDSqOSZg4R9ZWfVr033QWQnGG9Bf/LIgvjrEwtAxsginD4JQNItJ+sx1/ow0s3EtfZhR6z3RqVr4WIBZaQy/bU5v0uZmAEawwI9TPWCfEBF1N5jhHKewGPu6kBloyeBT1kXDJ+IJSZGl2kBgkEWDe+jbOMfiMqmUI9nvPokFY0sIkw38ms6/srLrQDjis1lB7L6TuKhyN8HZQUV31Z4ImkmLKBkhCreVrSR+J5aPI+ROW+CkUrWW3y2gVRAZcoEP3bD+9AJWMwvce1gDW4azBe43SjkNT0qhteSEp1MXx1LcxD+Kij2qybAWdhbKmXlYyvRWGYmaB6KjzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XAUlEUFwo3ych0RwZTpoyN9oIlctQg1p2+NIX3sWRqk=;
 b=AnTvHmJygPrlH5iTUIXdkrS2aaARnax47CJcMQohkaydtY7GCRNLwSG632bYJG9RW62qyISUjImuJRT61HuzCLDXMFP7Ha406v2uthBySIN5j7hSEep1vsBhoT6zmYXJ4Ip2OSXHDOkH8nyEqCoWIk4aLYQ0d4BWlw1SD0G3Wa9dJqVEgEo4o7wOKG4hMi8CMq5gyMuDNykn/3AvsU10CJt9HZ2CJCioYn2Xk9e0PlxMHzm1bzdZ2gX2lprpfXAbyPD/hdQ0xNlf4jgdrTLFDtzz6omiKKcSbrVyVH8C88LoVpxzgpJywKRjF46r8XoSfEVP5xf90ypjwWur7MzKtA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YQ1PR01MB217951.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:cc::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 14:33:13 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 14:33:12 +0000
Message-ID: <44dc1de4-8a13-454d-9317-e129b0268bec@efficios.com>
Date: Fri, 4 Dec 2026 09:33:09 -0500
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
 <c2c22a4d-c254-4247-9822-0773d03270dd@efficios.com>
 <DNBNMFYXZ875.S209ZT3GLW1J@gmail.com>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <DNBNMFYXZ875.S209ZT3GLW1J@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQZPR01CA0170.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:8b::9) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YQ1PR01MB217951:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b5f3adf-598e-4461-c3e9-08df5213868e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|10070799003|23010399003|366016|4143699003|6133799003|261009223027099003|3023799007|22082099003|18002099003|10067099003|56012099006|261022075727099003|261102123227099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	2z+JIJFMqXMni4qpwItOvfGO8eoj3B4degtvh7Elt4Ic+whJ1Rx6dTG8Fajf8s230t21/k/nqizP0lTKhFg8EdZzNCpQQ5OSinuK22i65v7k6AsM5eI6xmNzIVMZ+wR6j0Sa/HB8bMibp+Y6YeSTbiOp6HaSEZDLZOiYhRaegToa9smEGIF7wa9GTGCg+QsJhKmbpQw1GOpGiWApyYXu6GvpvSaY5ZFfeGxjWeJcTag0cIyt/Gr0FaoE9oy8Rq/3PqMzpCfWw6itGetI4FsVrqscCRB+FuEcj796KfUIY2KWSwaqSnz06Qh99W56/09a/bSmDEZOZ1YqB5O9MXCTaXI9zecgwWg5OthMAExx1b03fMGWUgO07uEu/Psf7AlcE6ADAMdDUsfuVG0mhKCk/QgB/4VOihaf+WpQJLhBLuUlfntKT3xsyc62f6V0B8egLUNqxLOHH8jhOF7UPmoJudjG3JKT+j9QUtF6Gi/G/s74EPDamd83SUxPXZCthuKtlsq9OonXpjiVCqRla8P09nik3KjV71LZbItfF6Fwp5IagykFtNGBzwA9baFmAWnzpT3GikZcm0JP4QB0uWXp+8h+njac5e5rXQ76zdcyDzo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(10070799003)(23010399003)(366016)(4143699003)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261102123227099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QnAzRWdOS3QrSi9yVXdvcVBmZ0FBTWgrOVlyRjRUd05pVjBscGliQzZxZElp?=
 =?utf-8?B?VVVzSEhWeXI3SEI4dTYvNmlwdmFvbTFRZHRRTHBPb2RHQTd1MGJGcDJPRmJR?=
 =?utf-8?B?Z3p2L3JaRU5ZelJCZEpVdm9wSHpITnc0blcxbFhOb0UzUXVwdTJSVjlGSFlM?=
 =?utf-8?B?Unk3bWUvNitpcnlWb2JXajk0MjJ2aWRjM2xKNkduMUVBdWZSYWxEMjc5a0NI?=
 =?utf-8?B?eHVxYkhRcnQwVjJxYitZRVhpZDFGVFlIcS9YWDJ4eUp3VmRHempDbXlhY0s1?=
 =?utf-8?B?SG5IUjRqUW03ZW15MTFNMHQ3ZDRCZFpKb3FWMGVTSXp1U2Q4L1Jib2psRnFv?=
 =?utf-8?B?L3c5QzkyNUFoZThtcGJERDhiSE1nK1MrUXEzTnZFRkM0cjY3aVRmSGlzNTdF?=
 =?utf-8?B?R3VRLzNrQjRqMEZJWVR2V1Q3M0tiVzgxU0tadkRIRmdLc2xJOE9tY05ZYVIr?=
 =?utf-8?B?ZEEvYy96ZUtaajZQa3I2cTQ2VEpoeTZ6R1dYUmhvT2R2NU1oNVp2VUlCMmt6?=
 =?utf-8?B?VWpnTU5CT2R3NmxkblFBK0UyS293bkd4bHZsZEwxTXZ3VGhtcElNMVBvcG5k?=
 =?utf-8?B?NFlkUDN1M3BuMEJpbVVvczE1Y014cFBadzZJdHdzY2VyTDNrWC90OVdyaHY5?=
 =?utf-8?B?Ujl5V3ZWTzhnNm8yVTdYSnhJancrSlpBeEszNmVWd0pEZTVjK2I0VnVmQTZK?=
 =?utf-8?B?VFI3c1k3N2xDdFBvQmM2V1pCT3BSNThTZVlnOGtnWlpyUlhrTlF3WkNaaDJ4?=
 =?utf-8?B?R3pCc1ZiYTRhYWg3WnBaMEFTOGFQRWp6dEtON1hpOUNjV1pTMG5HWWZwUXJ1?=
 =?utf-8?B?N0R2VnNjdFI0VVhYbHJQNHo3elZod0oxWFNlNmhlc0dYQWw1VmpFOFJaM1dW?=
 =?utf-8?B?VUV4K2Z6QkJGTzh5dGQ0SStlLzlub3dGMkFZcFU2U25HaGpvcUhraTQzRmcr?=
 =?utf-8?B?YXY1dWM5cU02L1IyUzhCQ01hVlVVU2NHTHdQQzY1R3FHRXlZTnZXZjF1Q3pu?=
 =?utf-8?B?UUxRMGVKbVMzc2xOUDRIY0RvQ2ZPOVN3M25BcjlHVWZ2REJhY01ReURwN1E4?=
 =?utf-8?B?dFk0L2xyVjVzRzdCejI0RUlmNnN6VDhlNlFLc2hCK0h0eXU4R3hyWFA2dDYr?=
 =?utf-8?B?UVc4UWRiUlIrNUZ5ZTlZRHhtOEhjb014WjJZM3dmOS9qN0dFLzUzcDdpUHg2?=
 =?utf-8?B?Vjc0MlNzNkNJRnNub1R0VHpNeTRmbWlTVURxeFJLQ29nMkhNV29LSElGY0ZW?=
 =?utf-8?B?WHFuc2pKYUtUeGFnWFVIenRveTJqSzBVbEhYRHovVU4vbmxLdUlRTmhzR29P?=
 =?utf-8?B?UTQyVVR6emdHMHJsWjRkeU9yWVZrd05TQWNlQTVvRHJzNk8yKzBIdzZJRzVY?=
 =?utf-8?B?K01TN3RpTGtaVTEvVTFmU01CV2xnNGVaclJMTi8rcEsvUkRzYzkrcGVCZUZI?=
 =?utf-8?B?TlF4aHJXU2U2UlJodzJCUzZOb0cwUzRTOHVDc1Y1WjFoVDFxZW1uRnUrUDc1?=
 =?utf-8?B?bjFrL3cxWlNiWnp2Rk04SUFrd1BDQURtQm5LODBYZEpKWGlPL2lmQWFWZi92?=
 =?utf-8?B?QlQ1clR0MWRlVEo1RStkR2xGM0I1NEQ2Uk4wUmppQmhRUUhiV2pEUHRObWJx?=
 =?utf-8?B?T0RDYnFzTW5DTDY2dzY3OEdHYVFuOE5UMk56TExIcUx0ZmhLQU1pSzRRbmpu?=
 =?utf-8?B?OUc2QitWTkIxSXpqdFpWU005Y2xubkJwc0dTTm1oS2RPTThGeU4zSHlOSnAw?=
 =?utf-8?B?RzE4eGU2UXVqeUR6TEQrWEM4aXBYQVBDOGhZbmpOb0VtSDQ4UjVvdkREbUtu?=
 =?utf-8?B?YmxjYWMxMDlaemVyUW9CakxXNlF2RUZGTGU0VStrSUtZN2lOclNoR3JJWFQ1?=
 =?utf-8?B?WHR2Tm9qdmlQdnFtZ1h0UVBNWmlzeitPVjdoQ1JFL21JWHV3aEhoRjltVldm?=
 =?utf-8?B?OXYwUW9lLzE2N1VJT25McFgwM1V4eW1vakQvZE1VSTRnMEk0V1l0MFhRT3VU?=
 =?utf-8?B?RXF3ZGpTQXhXM0hLamN2WS94ZHBDaFhPejkxYzJsR0pRYnpPYThwaExqWjV4?=
 =?utf-8?B?YmVDYVIvVWtmd0hleUFKS2kzRVVOa2pQYmY4Z1huZnBCc3l0ODcyOTlFb0ll?=
 =?utf-8?B?Q1pVVFFuWDd0dWlnM2lBWDRkM2IwSCs4a2liZDB2amNBVHQ4bDJ1eFpyUVc5?=
 =?utf-8?B?bG9Sb2p4d1N6V1dRSHc3SHE3aWxOWVQybjYwS0packdZQ05tZWdCWlpPYkhp?=
 =?utf-8?B?Slc2UHcyeVlIaUdOdHRyVXBrTWpta1NYakIraTM3QXRxYzNZLzBndHpsQWNq?=
 =?utf-8?B?Ni9qVk5FQVdLK2EwYXZHRVJMdEljbSsyem9vUHdOWHY5UTY4aE1oSzFRcUJz?=
 =?utf-8?Q?sx5WIz+XD2cLOd8+3a4vJ6H/+TqV5j/vgw00RlJQT5+rZ?=
X-MS-Exchange-AntiSpam-MessageData-1: I/oYSFeI7PUj/QOCslG6kFKCOoIf6Hxm4dk=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b5f3adf-598e-4461-c3e9-08df5213868e
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:33:12.6580
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yz/QiSbzsMy83Gp6eI+UQUyABQFJEo6vjf7ID5tqIJnohG8vRw/CHKStTTV7oexVS2hkM4lWit+YyYfz1HRWhYdTVOF7qtWAPpIovj0Yb/c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQ1PR01MB217951

Hi Alexei,

On 2026-12-03, Alexei Starovoitov wrote:
>   prev->mm    barrier after the store to rq->curr    hook
>   ----------  -------------------------------------  ----------------
>   another mm  write_cr3() in switch_mm_irqs_off()    tp_btf/tlb_flush
>   NULL        mmdrop_lazy_tlb_sched() in             none
>               finish_task_switch()

Thank you, tlb_flush works for the first row. switch_mm_irqs_off()
emits it with TLB_FLUSH_ON_TASK_SWITCH right after each CR3 write.

Planned for the next round:

- Clear the owed barrier in your tlb_flush program, loaded only on
  x86. This replaces the kprobes on the CR3 writes.

- Remove the kprobe on the smp_mb() of switch_mm_irqs_off(). This
  smp_mb() runs only when the CPU was in lazy TLB mode, so after a
  task without mm. That is your second row.

> NULL: I don't see a hook, but it's one branch.

I would rather keep a kprobe for this row. It is the most intricate
part of the check, for two reasons:

- When a kernel thread borrowed the mm of the next task, the switch
  writes CR3 only if the TLB went out of date meanwhile. The barrier
  it always executes is the drop of the lazy mm reference in
  finish_task_switch(). It is an atomic_dec_and_test(), or an
  smp_mb() when CONFIG_MMU_LAZY_TLB_REFCOUNT is off. Only comments tie
  it to membarrier, in mmdrop(), mmdrop_lazy_tlb() and
  finish_task_switch().

- The core serialization after a kernel thread is there too:
  membarrier_mm_sync_core_before_usermode(). Patch 16 checks it.

Without a hook there, the check of this switch must be dropped.
global_expedited_lazy_tlb would then check only the IPIs.

So the plan for the next round is to probe only finish_task_switch(),
on x86-64. Patch 15 probes its locked instructions. Patch 16 also
probes its sync_core(). sites[] then has one entry in patch 15, and
two in patch 16. read_kernel(), scan_function(), probe_sites(), the
cookies and the "probe hits were lost" warning stay.

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
