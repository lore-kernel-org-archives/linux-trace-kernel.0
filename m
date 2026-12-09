Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796786831;
	b=zK0+vBYvtDvWRFJ4fMSlfphaRjVuej1E3k4vVzRAXkphyjJ3UbZpDoD3oam7XX5LLygJ
	 +cpASnR2uB9ASpl1FOUuj4FlH41vOYJKn4pLanLkg3IeoUBVC+PFf1RYfQG9La21W8upb
	 unlI70Q9JnnoVYTp5qq2Xd9tENGHSQzq+h1uAohdqq22pO+v+G6E4gw8H5bXOKc2Had7i
	 ns7iFDxkintnCMlUHZ9GOfSFZmphLBm89B28LroD/T0BXr/2q0h5rOjbmCWVst3Gnd/3z
	 ses/uHq501gfjKyY1dnRbWHLCuKHIWUwgTpKjwxic0ru165ffk1+r8fQpw8SnJTAhoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786831;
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
	bh=pVMp92FozdL6X+rDt9f5sNohNhnNAqPXINZ8SpybhX0=;
	b=BaJ4AtnOm4PdonKFwH86ray+Uy75GaluuI4K/byTTYH34RcqbGu9HQByxHU/WZamHjxn
	 1WuKPvEfyRVYliyOXDt/W4xmZJHNvTwmkqgge5M/guagC+oyAoF6XMfJxxiIlvsj6x4zY
	 6DoIHOITGuFgPn0t/PC6+OCjJB5t/7QYr04zGS35y6VTcdzxcmTHLCVXNxkMsimZyHsMJ
	 oO1/xX+dUbjqzYkgRfrYgh0ao3W17WN9+vVAv5IfsudlWrztl39jw7B9fGtvkbbOPeRID
	 9LK56seWibmPWRcBxRIcewqzYhA1QX2yya6WgIC7QhCJtAA4R+/gNsQihntQDXRFaxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=I4bQREef;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.119
Received: from YQZPR01CU011.outbound.protection.outlook.com (mail-canadaeastazon11020119.outbound.protection.outlook.com [52.101.191.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A942606A31D;
	Wed,  9 Dec 2026 03:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A942606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=I4bQREef
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=muil+bbyRTHO2i9igF7i/y1YBeYgulR7OqohtZtLCKJpE4AZ2f3SsOpQk9Se3Kk7Uuvqck5m0200JavxriDSdLw4mL8eAziVtNbIk/HcnSiz58LZPgMmNFdfy/vGWJo0CVMjQAiOiJW0tOqlXp/Uv7RfPDzy5PiPUcm4R2jL8Im7/shIzteX6CpkMAlDVF8L+D/FPP0Xoh0gey96oLBPnz2w9IgSgqo8IKUmGUjDoT/KsAF+PongNc9ryny2oE+DilM4j2umCV4ghLEBJdljvk2FrFhsce1bUBH/srgasq/8CO1Jo5Jul23zu4SHkNlB8T63wLjfHl8OYBb+DH0tQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pVMp92FozdL6X+rDt9f5sNohNhnNAqPXINZ8SpybhX0=;
 b=vwyN+DcYX5ILLvdZ9Spmiq3buygLsXLS8l6D9r74g6uKY923VlB5PeRr9tESqIVxzrc2Jqz66jM5THvB+8n83n1/7JzR2nPnTNPhW36vKaTYbvNTEM8tExP6i1qJ/NN3+gBve1go9fFuNJFNJjUte4r3g1OWBvQ9UmihilFLMASYpNPZhIbDVzsSMrvTssJ0x9hComcahxQKHrYKLfc5tdi1sUEUgjmV/zF/n+SEQ5y/DnP8M7DhGB93dnuM/JZ2oYFmejmUztD+5i7UEW3ZtZkjs3W2L9g9X3xv4OvpbWFy6cYFhQ+67OLDvL28VzDfIOhLQe/TYBlr1AcgPb9HLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pVMp92FozdL6X+rDt9f5sNohNhnNAqPXINZ8SpybhX0=;
 b=I4bQREefYdiOmo2RB3nwjM2zT/2Hf6seSi/7KthFDBY1v651e+R2VXnbsyVWmWNhszx1LjU0ZSMjaKZZ0eExKL7UueYl09OQ5BV6FRIh7LiiZ57f84c/BigaqhtBF/VU0xuYa/XZ1yjdSYGKcKqSsB4dPoI8iMWZd4RePgR4X4igvsUkZqc+UbV8ADPyTRW4bTc98UrxbbPkI97wp4gOuy2UL9b/ffDijVb2QsW3fxOvuhOq0JY8u/q5jSg89XzPGji5lr4wW0EaE3mSzbblqv6UNz+mbWXVsh82k49IhSjBT0J/Qs0aRZ4zn/qklaLy/jZLhRiMI5tdREJ566nOoA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YQ1PR01MB626177.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:cc::21) by YT2PR01MB6332.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:4d::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 03:27:07 +0000
Received: from YQ1PR01MB626177.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::8668:66a:37dd:4b17]) by YQ1PR01MB626177.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::8668:66a:37dd:4b17%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 03:27:07 +0000
Message-ID: <ceb2a93e-6c75-47a1-bc6c-84abd744185f@efficios.com>
Date: Tue, 8 Dec 2026 22:27:06 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/tracing: Flush persistent ring buffer cache on panic
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 Steven Rostedt <rostedt@goodmis.org>
Cc: "x86@kernel.org" <x86@kernel.org>, "H . Peter Anvin" <hpa@zytor.com>,
 Vincent Donnefort <vdonnefort@google.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Geert Uytterhoeven <geert@linux-m68k.org>,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261202053440.2609843-1-mhiramat@kernel.org>
 <20261202085057.5a08a448@gandalf.local.home>
 <undine-1796263658300348744-a6c3a632da02b14f@undined.local>
 <20261202211047.6c222287@robin>
 <undine-1796781421606786540-f1c561f2690c9853@undined.local>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <undine-1796781421606786540-f1c561f2690c9853@undined.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQBPR0101CA0249.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:66::7) To YQ1PR01MB626177.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:cc::21)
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
X-MS-TrafficTypeDiagnostic: YQ1PR01MB626177:EE_|YT2PR01MB6332:EE_
X-MS-Office365-Filtering-Correlation-Id: 3dd87517-37a0-44df-1947-08df55a44d8b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|10070799003|1800799024|366016|23010399003|4143699003|18002099003|22082099003|261022105027099003|10067099003|56012099006|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	vEFhDxhYG/lcD9pfooBadZkoo8UGGYAM0mYT3MapP6XXA5bs856bDJ/52+wYEQHdHURoQmJcH/qmsut0EdWfmzBpB/AeqiGVe6GinZ5LLqwUUVJOequzn3bAvb+YJ+VuxPN7Nw0pGTNxC/w/zIxxjgFpRZtbEGsNo5wgAw1cW73ES5XKsX6fVRG7R8MLQ7RhVXzanj9vGhb4PnpBv5vJRuJBn0esW4wiSXIttA7DVqE3C5Jj4k4HLX0/rd/r6WT/wPa4465PDOzWO+IhvEKW6VO2rL5MJgfDNtDWMg96AdP8emWBmoqFwbUSgZhH6jRh5oUtw3M+PhEn27BNkgXnlVztxB4fUOGQ+kqnzm4qTqI30eGPPthCq2j4YZcICcBkPa4EOCXP6LYs26s0lHQpUyaAtBMSfYPAlS4uJpqKrw9jORuKbJpDIpEd96zndhSlFkJyJ/1OV7FywU2bRjuLeGzfS7sJmyLThs2Ha1GROvVP0e88Z/8Y748QvADDfVH8ttzJGQHdz+swVPuxplLWmZ6reEvdXxL2Ye5hc2/ygkFx61kDc1TDxOkHp4i3RVOFSlzjWwwFl7pSwngN2YURP8RFipemK5jCc2srNWiRQRg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YQ1PR01MB626177.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(10070799003)(1800799024)(366016)(23010399003)(4143699003)(18002099003)(22082099003)(261022105027099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NzdnVVQrSkR3elA2NW1DOE50Tm9lY2xXWFNQSDVjQTJDOGM0eklJdnB0UjlR?=
 =?utf-8?B?Z0pwTnJBTitiTkNseDhVeEhjSDVCRFExSGpzRmh4alZLTXJDbWtWOVhxcHF4?=
 =?utf-8?B?MDZpeE5vbWZpcnJ1KzA5S3lNUld0YUNGY3R6ZUN6VEhzYjRUVllqUGlVR3RO?=
 =?utf-8?B?ZWFrSjVXUFNyemE3Y1NITlhQTmwxaEkwOFFTa1lvTnI1bWxaRkp4eUJyQ3lD?=
 =?utf-8?B?SjVKdEo0dG1uWXA1Mm10cE9UY3FQTXN1a2pDQ0tKd2pTTUw1MWJreVZEQXhr?=
 =?utf-8?B?MDNjSzYwWUwwRDNwMmtIdjB3cWlHNkdWaEQwd01QWUdkeEN3dDg3c3hjWkdX?=
 =?utf-8?B?QVJ0dXRaNi81OGdCdnNsbjl0dDJSRTFWNWhxN0I0WUU2RHVOZmlVSnFkbHRn?=
 =?utf-8?B?cWRHQ0xKWTgyUi93LzFnNVQ0WStHVlE3N1hOVXMra3JRdzRWM3pXYmxQNlBU?=
 =?utf-8?B?OEdqU1owbnJpZmEvL1BUZjZWTWlualFxZUVhTXNzODd3ZURBZTRtdUczOGY5?=
 =?utf-8?B?OFZLN2ZnemdjUGZ0YmxQZ3ZtRDgrNWVBMUp4eVk3UEJERG5VVDJmVUllN3Zk?=
 =?utf-8?B?dVpkWkM4V3ZlaDVvdjN2NWViN0gxemM0L1pPVlR6bCtHYVF1SjZnVXVESnBK?=
 =?utf-8?B?QUx3S0VkVWRFamZwYXBBbzRQQXYxSndjeHpTSlVZVUNLYUhxaGp5T2lpRmsr?=
 =?utf-8?B?c2VyK3gxYi9sV3ZnU0RuSEI4UG9DS3h3N29OaFpmSDZibDZSaVI3RENrcFdN?=
 =?utf-8?B?Zjl5NDEzWFRvUzlBa1lBTHhhUGtlUHlLWGRLRDZoSTMvU3E4WjIrckJiVmFn?=
 =?utf-8?B?SHNySnk2Uk5JbWdxblhsNUpwZTZLVktNWmtjQkFRSDZSbk9MTnc4S01rVDFU?=
 =?utf-8?B?OEJSNmFSaVpwcGZWbnlHZ0NGektKZmZZcUJSc2czYVYzM2NrTUZGZGJ0dXNq?=
 =?utf-8?B?SHZycjIwOGp3a0NkQ1Q4dGFkUmlaYnVXWmtvR0hsOFlkOGx0ZHNEWlN6U2ti?=
 =?utf-8?B?Tk5mVlQ2R21OZHVRRHVMY2RvQng1eHZldFY2dHE3M0s3UTVLU3JWdjY1VGI2?=
 =?utf-8?B?Yld2dG5IczNBQ3B3Qm5yMzJmd2swaUlQWEEwZ1lRTERFb1hMYmFmNEhEVTQr?=
 =?utf-8?B?aXRndkpuYjlMYkJtTEptb1F2SnY1Ulo1VXcwMkNoa1J4ZHFjUFgxZC9lMGdW?=
 =?utf-8?B?N29QT1lnVVFDcERROVdnaytwV0gvbjNWYWp5UzhzdW9nazh5Rlpva201VFM5?=
 =?utf-8?B?UGxzOTZYelpwbEhhZFpoaHdKK1p3Mm5OWW9uZ2JmazdQaUYrTElIb0pxMzk3?=
 =?utf-8?B?bTRFQklKZkpjdnIycUg5UzJRMDloam5CVU1KYTZyckJxNUVJNVV6bVdvVE03?=
 =?utf-8?B?c3ZRV01XRVZlUzhLYklXcVI5RmlvcFNUc2xEQWtWRW9ZVk01Y3MxV2FLVlJH?=
 =?utf-8?B?Q1JMRHJVdFdpYndvVER4R2FsMWtBV2J3Zko0aTVuZm5reG5WQ1p1d2ZOYUM3?=
 =?utf-8?B?WjZaZDFuRnYwN2R0Q0tsaDVXVXplcUM0RURFN0Jua0xNMVc5YkpWMjFmWlh3?=
 =?utf-8?B?THpNK0lOc2pZeGZXRDNmdDcvQWdMRGdBUnkrcW11QVlKb1NRNHdESUNVUnBV?=
 =?utf-8?B?c2hoYUtUUFo1aGdQSnpQWlREQ2FKY013SzlZVEtoVGNHWXRPUmdpSzBnbWpx?=
 =?utf-8?B?U01RVWxBdkI1WHk5WVB0aWxMZklLa1IrOXFLM1I0TGhqbFgyRzllZ0JsNm9o?=
 =?utf-8?B?aDM3UmlOeSsvNlgweWtNTTR4SXlNc2hLalU4NmRsMzNndlV2QVZSOGxwQkRO?=
 =?utf-8?B?bTFxSE5vWXdjOXZENXlORXRORTR3c1d0NUUyeXlpdGRrY1FoeUplNEZNZWpJ?=
 =?utf-8?B?UzYyWVdNUU1MR1p0SDgzdXVSQ0RhSllMWURKSGxpTkRTRmlWVWFSQzRzTWh2?=
 =?utf-8?B?MHJXZjN5eVhja3FkN3RJYitONmJZeUlxeml0K3A3eWNtbHJReU1DN2NqUmN1?=
 =?utf-8?B?ZWptUC9YbWpRcFlzdzJVNFB4REpLQU1peGtyNHV1U1RXR3VUVWw5UEFjbWRy?=
 =?utf-8?B?YUZ6YnU2Q2ZVUjkyNEdtTVd6VzVCbUhDeW1VZExtdkd3bzRJZVNOLzMzOFB0?=
 =?utf-8?B?WFJ6RjVlZm55a1l2T2xPZU4wcDRtUzFoTTdEMXlLQ0xDcmkrZGZLUDRCMDIw?=
 =?utf-8?B?VzFiVHMycFJVOFZnYUlzT0xBSnEzTEtIdTRJdjNKUzNWQzZ5Sm55MmJSWHpk?=
 =?utf-8?B?akJCaDFwdGxSZ0M3M28vQVdHc1UwWm42MHpiMk5zQnNYOEkvRWNaRGcwZTlG?=
 =?utf-8?B?TW1MZ3VrMmFwMnNOMExzcThKaE5JL1E0NWVHWFZra3ZaZXlQSCtiTGN5Sk5W?=
 =?utf-8?Q?G7XXC5jMarWjJBuLwVJHdWxZ8C7Ij+ChDcaJx+GWmkajW?=
X-MS-Exchange-AntiSpam-MessageData-1: aQt0LejkRLH0TPEZ8Z2AnqLGFc1neeyvxaI=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3dd87517-37a0-44df-1947-08df55a44d8b
X-MS-Exchange-CrossTenant-AuthSource: YQ1PR01MB626177.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 03:27:07.4753
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: glr/tusuv60K8060BxhvtJcFpZmAz1WQl0J5YoLb22Kyz2VWhjUxMOaQfyyhvOohKT8bK8YdHtrLMaw9i389g31gOaS1xtevkOTMueZsPTo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT2PR01MB6332

On 2026-12-08 20:57, Masami Hiramatsu (Google) wrote:
> Hi x87 maintainers,

Are we so specialized that we have maintainers for the
math co-processor now ?

Sorry, I couldn't resist. :-)

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
