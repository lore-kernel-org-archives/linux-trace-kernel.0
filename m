Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043583;
	b=GWne9T8kiZ4wkPhIUH/bTwgn4WQtd5UMmOi/SdhRx6r/uhsVRAS/POHQlvJWRXDlKvGE
	 PmwZueykRwKMXYXpgyflv72QzoPT3m7xJ2VC1kKlz0OwJHSJ3/mTOWiLO8Qiy6L4SJtEA
	 VNIg+ELvaZJY34eURFi4ZyoJA70/0eV3rsrLnv/jYt3KJtjwEKYMhLkx0lu0c4J9j0n+i
	 TQm+gEzjFP3JPW8nUdBYUc3H3tprLEHT6m37HAdEri3Op/6NNwosLqo4KDCfbl8WUNC/9
	 bS1Je/HSNm8/tMCx5IuT62cHwesDnPdrG8Bk6pd4Snmr+F5/vs4a/skq0ebTLIsMfkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043583;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=0kDID9k4862790DTSbv48G0fRFSZ+CsBXf6lIaWbpgk=;
	b=b5U4Oadir7vfZ8f70+LWv4I4rylOH/XmN7bYb1mHHPN+CFe92xuFbNHOR/oSzqzCgppT
	 P/6CJJmFsuIgD5DAirno0POdQj8YjBb5yEkcN8ALXPgFX5wciOPTodNd+p+AYmCGsVIKr
	 1TSjSFzyC+XH+3757JJj/k4lWR2nN7JpRLZxZJG3L6AEejdqLS7YVgwBiYFK/KC9jFJ5+
	 aT+kp7dCvfvMhtzmawYKYSyI9Cr68hu0Fb9zNRrjn7sMFSiTxFwu7gYYKf5BRQQYMiSXm
	 Whkm7Cs60ZSjQASmauCPPcxVPlA9/k2mKwSywGs13qR3Aki8XwZe2J3DesCw5pHXIJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mobileye.com;
	spf=pass smtp.mailfrom=mobileye.com;
	dkim=pass header.d=mobileye.com header.i=@mobileye.com header.a=rsa-sha256 header.s=selector1 header.b=ip2eEcfC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.15
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012015.outbound.protection.outlook.com [52.101.66.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1B3606A329
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE1B3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mobileye.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mobileye.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mobileye.com header.i=@mobileye.com header.a=rsa-sha256 header.s=selector1 header.b=ip2eEcfC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dq1iIjd8wLTl+yd0C8sM5EYfH1QIXe7uXAq1guo9cEwEe2/K+BoF4ZkVgIyC9fXZu04FfPho6uTR7En288fgSSSJAb4FdUlcKYm4c1vs4SFbljxdRb6J/4M5vDw13F3PyKtb/J4QBZRRuijZN//0jKSBXM7GAp4PZ+jyZuS+fpfvOMtGcKj5jW0JDfllI2LD9jFQ2U0kIkd+0NjQbc/H46ZK9lqnCDB1axUK3ZJb9nT6Ekfe0vi4fkrxCPGD01wrL+lrgH1w5A4Tj9O+C8xUz7wRdwWozC3nL9Wh+PTWYEyW5lWEQL3WkHPFPrdQC5rLUIi0rb4Js2f/buWrqxem1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0kDID9k4862790DTSbv48G0fRFSZ+CsBXf6lIaWbpgk=;
 b=Wtb8D5PcsnRiPOS2SjXIS5mWMsLNNGVV1CECl3yXwYhrXsg7M0/1u65lEZIP+Agt091Gy42P5xkc4rtSzs5VeudPrJbx6wROJ3w6QehNGoNVqjFDNQrnE0Yn/dbiXLdEMe3Lk0RyyA2Xfu1hGPkcn1I34NbBoxE6exB6b54c0dD42YCFqWpVv3MyFDIysDwdN+CXG2vfEBsb4FlwC4qVKolqjZV9EnxMtb63pCVlY3G2K9zV+Bsm3KX6iUymf8nUX35hwJOCZluq55Jmn3cOO9z31XdvvUKPck7t9C2l9EGwkRIrfNeLR330/y9zdO4ho6JbwgX5IYm4wShS6Afrkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mobileye.com; dmarc=pass action=none header.from=mobileye.com;
 dkim=pass header.d=mobileye.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mobileye.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0kDID9k4862790DTSbv48G0fRFSZ+CsBXf6lIaWbpgk=;
 b=ip2eEcfCgWBq3V+CYp4RTlZq0U+PUQqyPJmiCVnfMf9IkQgqFELdf3Ldm5KD4h4bAXdeSzV8ndD3iufPU2T/GXyujR9xpYeo6lKb9ZNOs3AQqxWKEUqgNK4bvCbVqKV/QpaPo5A+XTcmapiE+VBti2CtgKN+emmsk3w/WXvOMyU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mobileye.com;
Received: from ZR6PR09MB889505.eurprd09.prod.outlook.com
 (2603:10a6:910:e0::22) by AM0PR09MB3810.eurprd09.prod.outlook.com
 (2603:10a6:208:186::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 12:59:39 +0000
Received: from ZR6PR09MB889505.eurprd09.prod.outlook.com
 ([fe80::9006:1164:b51f:23a2]) by ZR6PR09MB889505.eurprd09.prod.outlook.com
 ([fe80::9006:1164:b51f:23a2%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 12:59:39 +0000
Message-ID: <ef008812-7fb0-489a-8d4f-c5a056ac1efe@mobileye.com>
Date: Mon, 30 Nov 2026 14:59:36 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 2/3] riscv: probes: reject probes inside an LR/SC
 sequence
To: sashiko-reviews@lists.linux.dev
Cc: linux-trace-kernel@vger.kernel.org
References: <20261129-probes-in-lrsc-v6-0-f97e90cf07cf@mobileye.com>
 <20261129-probes-in-lrsc-v6-2-f97e90cf07cf@mobileye.com>
 <sashiko-outbox-239541@kernel.org>
Content-Language: en-US
From: Vladimir Kondratiev <Vladimir.Kondratiev@mobileye.com>
In-Reply-To: <sashiko-outbox-239541@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TLZP290CA0015.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::11) To ZR6PR09MB889505.eurprd09.prod.outlook.com
 (2603:10a6:910:e0::22)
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
X-MS-TrafficTypeDiagnostic: ZR6PR09MB889505:EE_|AM0PR09MB3810:EE_
X-MS-Office365-Filtering-Correlation-Id: 99bfc462-bbaa-405c-b58b-08df4ee1cb03
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|4143699003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|11063799006|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	qEXJcXdBD6at7va7CTF3srFPR68GsbF/ck8h3i36TWRwZnyoHAoJMDJRkk16rxzvMc+jHs2eWSKrMBjugVmj+0IoVd2uPoDheagbCh07bSh47qxuNQ6XP5i38YD4rCNzr8VTSpBLKiZ9Qr1ntZ6E608h3gPvm6lc/t1ozqA1sD62jsOi0yUE2L1vRM1Vboxjn/e24wP5moPii9eRz7WFEvkr8kAfZi82FJV3K0mOnP8nVfCTo5zUizRz9RQaDic0mYKwiQ2w5u1dXGo74IJUEVMxiWHdGi9QW2vZr44yuZMRKUa44tgTDc76P+1Vdh3nXD9JeoYlNq3+/IQ1QraY4XezpNerN/RnBbqcDuGTb7Mli6MMYZmFN5R6PBsgu7v6D3J+iasMcHT/G/1WPw0pXroKdL4ZERzWg428Jsj8YOSPNS/8fCBYY4Y23Sv0hf0eBz8GcKSwLbcWPBPV+jLMd/kQdpirUrEQgp/qgtOPYWOWEuZukWchZNLNsRUM3ufltiw7OXbHobh3Jq+7yj1oqadgYEZC9zkj3Uv0KJUr1h8JruBzCeYNqgoywvhIZhOC1B4X5ksiqfiWLU36fJijhBG3L9mqMRDtfD+ZDjGBk9+wb/pWHKbA5tnnkDuZfvAfYqpztG+sv/NJQJKgQ+osXJGNkrXCilxIWfqkBvOXCtE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZR6PR09MB889505.eurprd09.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(4143699003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(11063799006)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261026140227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QkNHcDNUTjNTSklHcFloSmxLNGRuV2czL3dMK1BSZ1RhdU5jWkozVVpqc2g4?=
 =?utf-8?B?cWd0VlhEbERCbVN0ZEVaMXljSU13N21JY0ZEMldXcVNBblIvTnc2QU1wdzQ2?=
 =?utf-8?B?UzU5VnErZTU1bEhGcThQMlZPN3RGcGp5VmwzeXdFdk9MbkxUcmdYWUFYZEFj?=
 =?utf-8?B?REFBbXVBczRVZGR0bnkxTlRlcnNqOUYzT3Z1eHNiczl0T3NQR1RxbnhGckFQ?=
 =?utf-8?B?MmFOS2d5cXhGMmEwS1EwYXRkK3ZWelYvQUU0eFZlYWk2Z3NkTHFJMG00dXh2?=
 =?utf-8?B?emQzdzZ5a0ptZk8xVUJsWGNYQVhJaTlIVjVubFVyS1Fodm1xWm56MmVIQkdX?=
 =?utf-8?B?ZCtiM1pjTm9VdEtsdFZ1Sk5xYWpNYVAycDlxc0ZwQ2VkUVdGZUM3VDZhbVM2?=
 =?utf-8?B?cnkzdWJ0QVdjR0kxamFrbkVBYTlhcGFieE1VQ0Fyc0I4cTRjU1YrQkwvYjd4?=
 =?utf-8?B?cFZKYi96a2FDQnJqSjlqWkd0QkpHalA0Y0J5dWlOVmx0WVVFY21rTEk4RnVx?=
 =?utf-8?B?bUxIMmhCU3NGWjlPSXVLN29QdzMyMlZUUWtRRWdaZFIzZDY4WXhacmNua3dM?=
 =?utf-8?B?UFpTMnlvUnczVU1xaGI4bUltSVJCR1lqUTkyVklKbXM2VkRmZUI0NDVWMzJz?=
 =?utf-8?B?Z3lyeHF4c2MxdGwvT0ZZYlZDVEwxOHMwUG9xVUllbzhvM3o1ZndreHJ4ZVJk?=
 =?utf-8?B?ck9sZGtCM0hxWklNckNZbGVCSC9MS29USndkYkY3cEhyMHRFRVN5azFnaXFa?=
 =?utf-8?B?QThCRGx0TmVhUWh2blJ2QWkrdEE3WGFLS1U5eitGTEhGcDM5WVRyMGZsclYr?=
 =?utf-8?B?MzZBUHlkU3pQdEVrVllqSzBCNGRoT2Voc05xeVZVaXZTMXMrL0thcE82K09M?=
 =?utf-8?B?ZTR2c3hxOTUwYzlCRkN1NWhOSmYwbk1vVmtLYzlVUy9kSDVRNUVjRGlQSUdo?=
 =?utf-8?B?ZjZxSUNOK2F4eTVlcUdZVXBSU3BPRklSRWVmcWRtWWF3SkpnRFlJS0crK2U4?=
 =?utf-8?B?ZE9kMThzaFZMRVRJMUtOSEJhK0Vvb3RrV2Vwb0daRUx2b0MydXZqdjhwQ3dR?=
 =?utf-8?B?Q0VjTzZTME8wSXJsZy83VlAvSHdtc2YybnVESEpHQTZWYTJhSlRodW5vcGwx?=
 =?utf-8?B?NDhZUzhnUGxoQnhhaGpMbnhUOUcxcnBqMEhvMWo4VC9EU0d6b2tmc1JHVmk5?=
 =?utf-8?B?em0zbERrTXN2aGdQTXppdmJWNlhIbjlMMjBGMUxEZTZpQStTNmloUFlvYTJR?=
 =?utf-8?B?OTUvMllNaGNjSUMxTlhuRnRPdkphTnJHVGlVc2M1Q3diSEpMYXkxeElKWmpN?=
 =?utf-8?B?bktDYmt2ejk4L0FSb0Z4Y0p4RTY0aWREMmNRenhnNzg4Y1hVYWY1SmFwcUU3?=
 =?utf-8?B?Vk5KUDZidmovZmRISWptemlxSUQzVE1oQkgrUjVBcWtYRlIzQm5GTnUxNzRq?=
 =?utf-8?B?WkZteDVlblAyMnR5LzhFaDNYaktyNzRFU3ZnZnplNS94dFJMWnVrYlFxa3Zv?=
 =?utf-8?B?ajN0Y0Z3QWoyUE5qRm5Wajd1WFNzSklybHBzMlNQS0pKcm9CVlpZN3JObDdG?=
 =?utf-8?B?QVZteE9DUFNLemZXK3BjR3J2NnBJSFBFU2I1RTF1MEl5MnRueGRqdG5BaWNw?=
 =?utf-8?B?aWhXMUVsbWFMSm1BWXJYQ0cwc0FLUWRYbFZYRW90S2xWU1E0dlZyUzRPVWpq?=
 =?utf-8?B?aU5lckp3Y2t1Y0RKT0tzZlh4R0Z4N25KaFp2SG50REpyeXVtS2JxQ0QxSVJ0?=
 =?utf-8?B?Y3FIWWI0MWFIdkcwdXhadWRBdjZkR2Rjdm9nZzJGNFJHS1IvME42bkRtbmtS?=
 =?utf-8?B?cGs3bWlWa0ZKMWV6WnBFQndZSXkrNHlQS0NuMXZ0ZThtbnBvbEhEdDJVcjho?=
 =?utf-8?B?TW55Z0xtWjhaeHRQdnBBTlMyVW9Xa0VBQWdoODM2WWMxQllFb0ZyUzVJMVZq?=
 =?utf-8?B?UzVHeHhMYVFleTFhbE5xREZtNm9YQjNJYnRRT2JMMXhGWloycXNzalBMcWZI?=
 =?utf-8?B?U1hjUDg0bFAvM1NKcmxEZ1V0Z2tJWDEza1RnNmZ2VU5yZ1hxL3ZGbHd1QnU0?=
 =?utf-8?B?MSsvSzNKTlEzWEZVRUNxVnNyRVUraFV1Mm9zS1U2ZmttVWIyUnhtM3MvMHc4?=
 =?utf-8?B?bzJRMGxrcHdrbnU1YzdEZjNHSzZIbVM1ZGQ3MTBpNlpLa1NyeVNPWndWOFln?=
 =?utf-8?B?RjU2bEtlei9pQ2xwRTJkWkNIa1ptK29BVmhPVHBOZ1N6a2RnRGdvdCsxYkpi?=
 =?utf-8?B?NlRRSzBNdkEvV1hZcy9YQ0RHb3BlRFdPOFpzQllXNWZqQzg4WFVNVGdwZ293?=
 =?utf-8?B?ckVWSUVYd0ZtNksxQW11Qi9mRExPYUdOOFJSQ1ZFWnBiQURKSk5jZz09?=
X-OriginatorOrg: mobileye.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 99bfc462-bbaa-405c-b58b-08df4ee1cb03
X-MS-Exchange-CrossTenant-AuthSource: ZR6PR09MB889505.eurprd09.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:59:39.1871
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f85ba13-6953-46a6-9c5b-7599fd80e9aa
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eueR7RNeMxMER2ZDAvnnEM0hmwGfLUU0vQBvTUJJRnrP/Lc9JOKD3n+L0OjSEqjy1pvW4ZlE/UfFLK+bPzo2wQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR09MB3810

On 11/29/26 13:23, sashiko-bot@kernel.org wrote:
> EXTERNAL EMAIL: Do not click any links or open any attachments unless you trust the sender and know the content is safe.
> 
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] riscv: probes: uprobe_in_lrsc_body() accepts probe when first
>   page read fails
> --
> 
> commit f31772122cc1adbb7329eb88b2f9554c8eb7d103
> Author: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
> 
> riscv: probes: reject probes inside an LR/SC sequence
> 
> This commit adds forward control-flow analysis to reject kprobes and
> uprobes placed inside a constrained LR/SC atomic sequence.
> 
>> diff --git a/arch/riscv/kernel/probes/uprobes.c b/arch/riscv/kernel/probes/uprobes.c
>> index eb177d0ce8ab0..d97a102621665 100644
>> --- a/arch/riscv/kernel/probes/uprobes.c
>> +++ b/arch/riscv/kernel/probes/uprobes.c
>> @@ -28,6 +28,34 @@ unsigned long uprobe_get_swbp_addr(struct pt_regs *regs)
>>  	return instruction_pointer(regs);
>>  }
>>  
>> +/*
>> + * Is the instruction at addr inside a constrained LR/SC sequence? Only the
>> + * probed instruction was copied, so read the text that follows it from the
>> + * task. The caller holds mmap_lock, as uprobe_write_opcode() requires too.
>> + * Text that cannot be read ends the scan early, which accepts the probe.
>> + */
>> +static bool uprobe_in_lrsc_body(struct mm_struct *mm, unsigned long addr)
>> +{
>> +	u16 buf[RISCV_LRSC_SCAN_BYTES / sizeof(u16)];
>> +	struct vm_area_struct *vma;
>> +	struct page *page;
>> +	size_t got = 0;
>> +	int len;
>> +
>> +	while (got < sizeof(buf)) {
>> +		len = min_t(size_t, sizeof(buf) - got,
>> +			    PAGE_SIZE - offset_in_page(addr + got));
>> +		page = get_user_page_vma_remote(mm, addr + got, FOLL_FORCE, &vma);
>> +		if (IS_ERR(page))
>> +			break;
>> +		uprobe_copy_from_page(page, addr + got, (void *)buf + got, len);
>> +		put_page(page);
>> +		got += len;
>> +	}
>> +
>> +	return riscv_probe_in_lrsc_body(buf, got);
>> +}
>> +
>>  int arch_uprobe_analyze_insn(struct arch_uprobe *auprobe, struct mm_struct *mm,
>>  			     unsigned long addr)
>>  {
>> @@ -53,6 +81,9 @@ int arch_uprobe_analyze_insn(struct arch_uprobe *auprobe, struct mm_struct *mm,
>>  		return -EINVAL;
>>  	}
>>  
>> +	if (uprobe_in_lrsc_body(mm, addr))
>> +		return -EINVAL;
>> +
>>  	return 0;
>>  }
> 
> [Severity: Medium]
> Can uprobe_in_lrsc_body() accept a probe inside an LR/SC sequence when
> get_user_page_vma_remote() fails on the first page?
> 
> If the first page fault fails (for example with -EINTR when a fatal signal
> is pending during uprobe_mmap(), or -ENOMEM), the loop breaks with got == 0
> and riscv_probe_in_lrsc_body(buf, 0) returns false without inspecting even
> the instruction already copied into auprobe->insn.
> arch_uprobe_analyze_insn() then returns 0, causing prepare_uprobe() to set
> UPROBE_COPY_INSN on uprobe->flags permanently.  Later installs of the same
> uprobe in other tasks or VMAs see UPROBE_COPY_INSN set, skip
> prepare_uprobe(), and plant the breakpoint inside the LR/SC sequence or on
> an SC instruction, livelocking the traced process.


Memory location where probe being set has already been read, so first
get_user_page_vma_remote() should not fail. Even if it is failing for
some reason, I can't reject probe, so this is the design, not a bug

Thanks, Vladimir
