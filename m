Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797169231;
	b=amwIl8Xulb1e8wX2Ji1y9Q9HX1s7hmoTZ6zYOPxWlKjB5zTu2Ows79ZlVIwhDzCu3fKB
	 gI9MNjsovYGHeB7PIetjDI+IvgcXvieU7qZiUXaHpk2zNZbJon9QPtiL3Pymjsb70kqxb
	 EUo2HTTh6xfvGUCSGIiiNBw8kbLtOp41CA4Xo1CYIYJcKtHPmw+0UbO5nsizfp7ImhkvV
	 xkH0rL2qlgWaOrpDpXTGFlbCWOkqIWvaZzDkLdmT+NFzBEHmJfqSPoRWiYx/rq0lu+hno
	 024ifeNlAalIk1g94e7FngHFdO4Pq11WFAVby8nevrruC82eyM/4R4B+m9/MxwCBgRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169231;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=jUQLU4Pu9kf+Fem+1WV0objjcPrlmufI+AAomxkLIHc=;
	b=bIXZHVEQ5AExVEGhO4nJD1jD22QF3gq6UhaQ61KA60xcV6K8w3fFPv2NGQHrf22GduCv
	 uDP7s1nv55Q9ZTPe88PYAbbKWDOwUTWRO8HLU0zFH6FjR8R6kHtu93XJ38ZpA6qekMELX
	 pqGCXbw+b0EtYlLkkUInVRs6lBlYSeXd92V4jI4haoZROBOFDb5AmBPA+JHE5dKwGUb96
	 WDBIYZZ321D1waKs7iFEe+mtrk9JxrhYDCsf+OuZLakeK9HvCN6iV8HuIZrHmFcHI3JFc
	 /nY8IimakfzBgTikugVOCAdYq9U0BecjEe7ZlPJw+/y98cvI/oiTud6SM6j6dvgoKmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=s.mail.nagoya-u.ac.jp;
	spf=pass smtp.mailfrom=s.mail.nagoya-u.ac.jp;
	dkim=pass header.d=s.mail.nagoya-u.ac.jp header.i=@s.mail.nagoya-u.ac.jp header.a=rsa-sha256 header.s=selector1 header.b=amEGPcTf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.139
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021139.outbound.protection.outlook.com [40.107.74.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A83606A327;
	Sun, 13 Dec 2026 13:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24A83606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=s.mail.nagoya-u.ac.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=s.mail.nagoya-u.ac.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=s.mail.nagoya-u.ac.jp header.i=@s.mail.nagoya-u.ac.jp header.a=rsa-sha256 header.s=selector1 header.b=amEGPcTf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sSlEuFk4kLjr1N3Tp6z6Ck6Z6VaXuKWnhle9Wctb/ifI1xFxoq3y6/8RZ231x3SIhr0rD+jd8VEMAxfj+9h727oDw6f+JyKD7sHMaVLt+qa6VPK0lZfKfLRORjxRsEGK2qf+haEPi9kcC5SbhLzSlLE11a4PIi7SKTgtxtZzlhJNiTQ4lkqa2E5oeth2qG9S3B2gNiGVaYYfAVSDsdTEeLervs3ZR0tI4byoP3ql9+k1XjfKNGSDirOG0VTte32p4LMk+9Hfv+OoXDQXMk7UAlSU1z7ugRoFug0Qk8ZBto77W/uiAATEcWyKDlogoSTlfIbeSmdVWJVmCT3ulXo8sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jUQLU4Pu9kf+Fem+1WV0objjcPrlmufI+AAomxkLIHc=;
 b=tlm+Tw5jRTJ61phmUwF47RbgRKpN9afDs2WpGmJl4lc6f9f+qfX7/C7ToQMG0CeVK7bH4plIR2jKnwUB8pL8ieomQ283Lih3iTnVtYo5QF8z0WjJMbWy/RW05xgH8MTdsFO4ylqgUVYStBfDtc3odS0OYvbIE0FYXQ3f0s8oc3+b3TiQnpIyTDE6mRFdI/22KCl+NQJ78rh3z55FNcgc0wRimoFrwedaaqErAKAqcfbjwqp6ZbdRtg51pc2BP2WNnNsKhzzsOSlI9iJw1Ver8/HwmMFOqcG6oliq6jLj+tLs007YyCrN2ZpvaFoRdSMCRWYiJtgZh2iP9U/jle3XiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=s.mail.nagoya-u.ac.jp; dmarc=pass action=none
 header.from=s.mail.nagoya-u.ac.jp; dkim=pass header.d=s.mail.nagoya-u.ac.jp;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=s.mail.nagoya-u.ac.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jUQLU4Pu9kf+Fem+1WV0objjcPrlmufI+AAomxkLIHc=;
 b=amEGPcTfsMVgt6sLBn4LIzuWHeDlFzwFJdtR7e64a/hIxa3Ed8c8vEUCe2A+dZjwCp8Tyx5UAJZmSzdGePJWRaInwLfWaR7huZfK7oeeNZ6e+ISsCGJlF9yeYEYc3LBibTeXDhTe9piXQvWq18lzrnyy29TGrSLv/yke03EsIKevgxosoKuD4zGty0Z343sXLER4eW39rT7Qiin0KoC1b9ErDiD+MSH1FvZjWTVEYfQOhBAGi2PSWc3yOratXEFZiJLv2lyUYLoUVi6P3AsaNYbWI4P6BSBuhQDp0NOG3FGuTrzKLIve1Xdox6qEy0oMf+uvcCRKwFFWzfrY8AYscw==
Received: from OS7P286MB7762.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:463::5)
 by OS7P286MB6538.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:42b::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Sun, 13 Dec
 2026 13:40:27 +0000
Received: from OS7P286MB7762.JPNP286.PROD.OUTLOOK.COM
 ([fe80::25b0:dd4b:173f:84ce]) by OS7P286MB7762.JPNP286.PROD.OUTLOOK.COM
 ([fe80::25b0:dd4b:173f:84ce%5]) with mapi id 15.21.0709.014; Sun, 13 Dec 2026
 13:40:26 +0000
From: ZHANG Zhengyi <zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp>
To: David Laight <david.laight.linux@gmail.com>
CC: Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, "x86@kernel.org" <x86@kernel.org>, "H. Peter
 Anvin" <hpa@zytor.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
	<daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman
	<eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai
 Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song
	<yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis
	<emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan
	<shuah@kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-trace-kernel@vger.kernel.org"
	<linux-trace-kernel@vger.kernel.org>, "bpf@vger.kernel.org"
	<bpf@vger.kernel.org>, "linux-kselftest@vger.kernel.org"
	<linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH 0/2] uprobes/x86: Emulate ENDBR as NOP
Thread-Topic: [PATCH 0/2] uprobes/x86: Emulate ENDBR as NOP
Thread-Index: AQHdiozeQkOuoxEOF0qTNNSXC6hI7LdawtOAgAA2hlI=
Date: Sun, 13 Dec 2026 13:40:26 +0000
Message-ID:
 <OS7P286MB7762220945023E9A2207F47D98512@OS7P286MB7762.JPNP286.PROD.OUTLOOK.COM>
References: <20261213-uprobe-endbr-v1-0-fc7927b91c41@s.mail.nagoya-u.ac.jp>
 <20261213102315.73cf36b3@pumpkin>
In-Reply-To: <20261213102315.73cf36b3@pumpkin>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=s.mail.nagoya-u.ac.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7P286MB7762:EE_|OS7P286MB6538:EE_
x-ms-office365-filtering-correlation-id: 66a8c397-9d9a-43d3-29a4-08df591ea55d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|786006|366016|23010399003|38070700021|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261026140227099003|18002099003|22082099003|4143699003|11063799006|3023799007;
x-microsoft-antispam-message-info:
 1w8026sUFQYzMEOWcd1MPaaeSFdqlYUWdFFFNn9GpLiCclQXrYoGfq67dfyO8ZAr1rahyCI/e/wjVAMGii9FPRhxivUZPOW32X2OYxZMhvZFq0C3u/RGyje68DawB/YV1q0W9sY9sDAOyhJajxzEaKvhY29IdO15FIv7Hx/NK4xYzcOlvHUpFaxGdv4FQs0Rv2NW/K9Sqq0YB/ksLi6DPf0uoC8LwLORR3cVyRxm4/4/NzqG8598/xw142iigPziBmrXuF2ewTHmjDbUh1B1o/OKgXsUmx9VQ17OZlfQ1x2BJ/gokI+eLKS8zzS4wjm1RAYvGV99jkSJWgr9ZbpXlkRiWoq89Et8O3KG4CpYJfzXFvUDKR9h+cYA/w/dfroXdak7qtkbWyYIm4NlkvJMXkQvGXBsmttd02yDJSN3dyNZThFb3RypkJVPfXSug+Ws1UxSlbS3dFl/S8R4M0RrJSd4sYENIRICWwCVpE9tRnqBnvmeQz66IOumy1yBLY6Q35Zf8iKSimnWM107dPzIQVVAPBSOS+Bs4Jc7ttFcCaikULyC3Muda4M15+YZbOjZ0W2VfEdABiV9VXjOwFRhgFPAQMAapszyYwP79V3T6koXlDNJE90rmrQ5080syLgGp9hNljf8O8x3vEMQY2IHK/4HJhdSJpzC5FR4X9DIrNQ3X2+i5W8TOYsFg8vc6RbuhMOHHj5i1qdcg7t4KtxM8Ceic4BlucXhSd+7NAIzywA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS7P286MB7762.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(786006)(366016)(23010399003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261026140227099003)(18002099003)(22082099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?dVlMcklWajkvUWZVVUVuSmZIc0Q3cFZ3Qk14WXMvR3FjS3Z0dXgzamZOYkMy?=
 =?gb2312?B?dGJQQldLRmVhcXBTek1EQTV3VVljRW9kNW9WenFLT1BRUEt0M2ZVMnl2QWp6?=
 =?gb2312?B?dHZNNU1QRHhyWksyamRnSGRwWWl1Z3NyVGQwRzdJMnVZNEsxeDAzQTRUYWRk?=
 =?gb2312?B?ak9KTzN6MFIwRGtiMXpWcUgvL0ZkUUJaVTZYbnpVZ05pNWhLSmUyOXo2MUdh?=
 =?gb2312?B?YTBWWkdEeG1wd0RBbUlEc3JpTVIyYllHM3NOb3hJVURuQUUxM2RBR1FrVlNM?=
 =?gb2312?B?a1V6N2xSVWFmaU5lUElCNWpRN25yTDZqVjVNMzZJOVBXVkNWdnJsdFZrVkZH?=
 =?gb2312?B?NEp5SGhFNmRIb0JrcHdrWVV1Q1o1SjJoOXYrdGxKNTVmR1k1NjZlWEpYUWhZ?=
 =?gb2312?B?Mm9zVkk5b05ZWE9iS0IxaXdwVlRYeTB2WGJ6STk1bGJCRlE2Vk82NkI1T1Na?=
 =?gb2312?B?UmtPYm5CUk1pNUlVb090dTFQZ2xiV1ducnBVazhScGt6eThjeWlGUGx6OUVC?=
 =?gb2312?B?ZzR5d01zSzlTVnRhbEZmSjUyTDc2REQ4UjAvMVBtN1pRSTBJZmw3dVA3ZWFw?=
 =?gb2312?B?ZDYxM2hKclVKVGVydnFCOHZtdkdiRkFwNitjTkR6RURCbWVJNi9iYzR3WWlw?=
 =?gb2312?B?VEJyOEtzU3ZweEVZVm1pdG00dE56QVBIem5NMjBMbDdFMGdzYkxITTFnOGtV?=
 =?gb2312?B?ZVRmV0paTEU2SGVOSFZVQkFyNThVdFlZdCt4VWpJbE92cFdob0NDamJNMFI4?=
 =?gb2312?B?T2JKbTJoY1NtMzJ5NE01ckx4ODYzdGNDM082UHZFZEk4TnVKRFRacUVlU1ZY?=
 =?gb2312?B?QkhkNW41MGZIaERxTkxTdVVNdng1SUNQM2xxMkgxbUU5QkFzVTJKMUV2OUV5?=
 =?gb2312?B?enpTUTF3U2w1ZU5iZEROS1AwSVV6cFZUcnMxOVdvUDA2ZTZHWGlDVzUzL0hO?=
 =?gb2312?B?ejA3RFZUNGh1dlZEcWNaNGNaNUVmMXp1eVAwbXNoN2xmOG91Qlgwek5EVWdL?=
 =?gb2312?B?Q1hxK0hWS2pnaXRkdGhZNUIvc3VQZmk3Z3lTZzFneFNDd3daZU1RaTVFb3pI?=
 =?gb2312?B?UjlrT1ZpUUhGRlNGYlltS3BEWWYxN2JXRzgxaTVoMm9NSVlDak1JZEw4a3Fv?=
 =?gb2312?B?VEcreDV4bVVOcW1UbnhEVElQVXljeE93cGdwTGFNcExkZERTZnRZTHFxb3Rv?=
 =?gb2312?B?ZDNHcTNQenFjRjNYd21Rb1FOSjFiQjB6cEw3ckZ0MDR1Z3dmTExON1lNUTEw?=
 =?gb2312?B?aDZTQ2c0ZFRpT1B5TjhUQkdkUmhLSHNoYVh2OU00UDVRdDM2WHJXaDZ6Z3Zl?=
 =?gb2312?B?bjcra1N3Vm82OXlrR3lPUFBNbDQwa1I3VUEzRzZocVVZVVo0bmVYbG5hQ3JF?=
 =?gb2312?B?S2dmWWdTbjUwMVR3VnB2bElRRFVqcWEzMEVFeUdkWjlTemhyR2M3Q3NxdDdu?=
 =?gb2312?B?ZTN3WlBJS3F0eXVpcjBQblN3ajR1YS81cVJjTThLcHhvMmlvaVJub2MwTDd3?=
 =?gb2312?B?dzF0T1J6WjdOSDlrZnV0OXpyK3BiUThnWDhXV0ppdUhKSG52KzNpNWtmdDcw?=
 =?gb2312?B?MFJsYzUwNEs0S1RqWm50aUlZazRtTnRydkVtb0N2WmZlUVRjQitNemE0L3M3?=
 =?gb2312?B?eG5EV1BCVjJGK0NyT1hUUGdkZEw4VDZ3bTY3UEwxZVpLNmhXREl2VWp4VUVF?=
 =?gb2312?B?WmRhaGw0eU5aUWJPUjlQV0FHY2thdHpyRXFmVUFFNDNCYkdSd2xZN0FZYjhn?=
 =?gb2312?B?azl5ZU5kQkR3Y2VtVnA4MHc0cklQQ3lmNW4rb0JUQjcyanZnYWxzTDJTeWlL?=
 =?gb2312?B?NFErRHYvMGU2Zm9nOHRTSmRxbUhEUjk2N2NmSGVHdWZyZFNlSEZUNXRJWXRN?=
 =?gb2312?B?VlUweThCTXkvRlEvZnlTNHZrR005bnZkMFBhcUdhRTczRS84WmsrdmVQY1hD?=
 =?gb2312?B?dDlxMG8ydmdyTmxCdXE3NW96V0dpU25DQXNLSkpOb0w2enhyNEU1aEF6UmNH?=
 =?gb2312?B?UlYwTm53SjUxV2lESEJ0aGFtM0NXYUNONWdLNFFkdVpETTVCTCtsNFVMUVNo?=
 =?gb2312?B?bTNsbGxxWGR2ZWtEN25XZzZodmtJaXAwUHJkQ3BBOXZxeXRxL1hQdVJOb3RX?=
 =?gb2312?B?eGJYbTZyUWlMTWdva0FRUjlpWDVJZ2pZK1pBcEtQZDF2MmxlOTlBTXJnMTZC?=
 =?gb2312?B?ZVR0Uldja0l0UGxDVXMwaGNLL0xRT3RoV285WjlSbDRJTzROWFpVZXNITzRs?=
 =?gb2312?B?TW5BN25jdjliRFJXb2FNcWRTc3dtL2FkQ29tbVhuSFJOMDRmRjFaejFlTFVC?=
 =?gb2312?B?L0ZmNDh1U3pvK2w4VmI0b3psdTVtR0syQVRkTCttS1FWYVo3UlMrZz09?=
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: s.mail.nagoya-u.ac.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS7P286MB7762.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 66a8c397-9d9a-43d3-29a4-08df591ea55d
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 13:40:26.7790
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7f54b283-22ed-4a3c-a944-75f755e58306
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: scrWf+uqAzys5aRt1eAmYK/TH37TuA2ENoSm4KzHBIEvndBkqI3a8V1s8ykgbQnMRUXStMT2yjixVF1SsS17eB3yKBs98T7w8M/L7PoSCMo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7P286MB6538

T24gMjAyNi8xMi8xMyA3OjIzIFBNLCBEYXZpZCBMYWlnaHQgd3JvdGU6Cgo+IERpZCB5b3UgY29u
c2lkZXIgZGV0ZWN0aW5nIHRoZSBFTkRCUiB3aGVuIGFkZGluZyB0aGUgdXByb2JlIGl0c2VsZj8K
PiBJZiB0aGVyZSBwdXQgdGhlIGFjdHVhbCB0cmFwIG9uIHRoZSBmb2xsb3dpbmcgaW5zdHJ1Y3Rp
b24uCj4gVGhhdCBvdWdodCB0byBiZSBhIGxvdCBzaW1wbGVyIGFuZCB3aWxsIHdvcmsgaWYvd2hl
biB0aGUga2VybmVsIHN1cHBvcnRzCj4gdXNlciBzcGFjZSBJQlQuCj4gCj4gSSBndWVzcyBGZWRv
cmEgd2FudHMgYW55dGhpbmcgaXQgYnVpbGRzIHRvIHN0aWxsIHdvcmsgaWYvd2hlbiB0aGUga2Vy
bmVsCj4gc3VwcG9ydHMgdXNlcnNwYWNlIElCVC4KClRoYW5rcywgdGhhdCBtYWtlcyBzZW5zZSwg
YW5kIGl0IGlzIHRoZSBkaXJlY3Rpb24gSSB3YXMgYXNraW5nIGFib3V0LgpJIGhhdmUgd2l0aGRy
YXduIHRoaXMgc2VyaWVzIGluIGFub3RoZXIgcmVwbHksIHdoaWNoIG1heSBub3Qgc2hvdyB1cApp
biB0aGlzIHRocmVhZDogcGxlYXNlIGNvbnNpZGVyIGl0IGRyb3BwZWQuCgpJdCB3b3VsZCBuZWVk
IHRvIGtlZXAgcmVwb3J0aW5nIHRoZSBvcmlnaW5hbCBhZGRyZXNzIHRvIHVzZXJzIG9mIHRoZQpw
cm9iZSwgY29wZSB3aXRoIGEgc2Vjb25kIHVwcm9iZSBwbGFjZWQgZGlyZWN0bHkgYWZ0ZXIgdGhl
IEVOREJSLCBhbmQKbWFrZSBpc191cHJvYmVfYXRfZnVuY19lbnRyeSgpIHRyZWF0IGEgbW92ZWQg
cHJvYmUgYXMgYSBmdW5jdGlvbiBlbnRyeSwKc2luY2UgaXQgd291bGQgdGhlbiBzZWUgdGhlIGZv
bGxvd2luZyBpbnN0cnVjdGlvbi4KCk9sZWcsIFBldGVyLCBNYXNhbWk6IHdvdWxkIHlvdSB0YWtl
IGEgcGF0Y2ggYWxvbmcgdGhvc2UgbGluZXM/IElmIHNvLCBJCm1heSBnaXZlIGl0IGEgdHJ5IHdo
ZW4gSSBoYXZlIHRpbWUuCgpaaGVuZ3lpCg==
