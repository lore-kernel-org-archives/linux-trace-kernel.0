Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798462750;
	b=nbyGZY+x1F8gUOtqa7Lsql+CbPYirQfPsoEUFfZFGX4atJoAPiY+HPqcZTEvVMSUQbAI
	 r0oK0RT/7CECJPy8yUSZl2MITufpqCCdth6/HlIvpIqvhpEFuKluXdFrBNyMovTnXRpCY
	 Svs7d/rOGPwOnkFSoWKrCzgVfmnE4UwxcjTUtArHij4OJHJzaMGenPOEjapmrKdzIl2xR
	 oB90G1MN1bMMXFJbtfeYI296Kt2shL+YNTG1mutR3tABy30Zer3gGP+uSxYIjl2e9Jqda
	 BuuUZ0svSIU5ZIoZRVCE2WP/jpnX2IERbpIphTmsMMwdLMCTyZDTgITTj6kRD6ATVKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462750;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=iVoqNvRDvPUHcq0OrgZ2KyDRwjt7My6e07Yn7q3xaqg=;
	b=IxTDpNu502OeIx/vU1Math+MQfxIH8FOz54mFjrC/loUGz8hXWHD8yrQL5Prg0ConWqA
	 nZT1rZCRHwXASWEsqmdMGVzWNIS5wdUbQmSDHhYUVxLX6t6GhElRf4k3E4A6fvKPaE391
	 Ih4+i/DszIlZShLnW2d1rr3GIyhZ5eyH5Fh0hKIXoPYfXUgRzuz8/IWRoiuKicJVQFJhW
	 yXzf/DAJv2NRWgCO6F6HuE/dQQio33E6hEmQ/BAYAqdPUOePKNbwKbmnEZFOQkBNip8Oe
	 Bfyd+ILBQz8Jp9pqkF9bxIl6NeGu7SoXd4jtDx9ErS5UJsrdOUgqirRwioIVS8vuhag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=HYXbbTGR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.66
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19011066.outbound.protection.outlook.com [52.103.23.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B0C606A687;
	Mon, 28 Dec 2026 12:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B0C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=HYXbbTGR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dvYWYhUR/ZT8PI3hleJEj/F9Yc3lAfSQJ1CnuKspwhg+ownQU9qXKhHa5jAbPv+c7kkqGHJrM33aqSaOSYd+oV9Gfc6xMKleoJlZv1rjLzYcNsX3ldnqzLCvr2bBVW3smdvUGLsN9Lk+foQeMC75BmcxElEf4TMoBCxBs1EOngsFgQw5r5CpJ8zv9RdMpFJkBDhyRXJEemdJQh669FeshVP2Avbwm1QLveoneb8zpC2SqgTUgUt6RUNC88d/0avF37b1qBo6rGDX/AO39bNQvD5q1Yt2iu/aapDJ5N32cvWsBfxKOkQcftRoaZecmjsQy/nICZiwVvT/R9k/WKeVHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iVoqNvRDvPUHcq0OrgZ2KyDRwjt7My6e07Yn7q3xaqg=;
 b=QIJgxiZgRFI4dDQoysFnmv2gyeomj2KjVOWQbIOgGC1xr9W4+w74uAzdKMUBYiBbtDptAaKddW5lDf4SQ+Pqp57t59iclwKeYTA7/F0u68KSk5q2Ss06yMuSia8yGHnJY80TejPYV9ScswEhg0hYexuBRm6qNBN6sz8zqHtktkl1r1aaj2OvqMgQZYXV8AHy0ya9djP19kD/c24g3O1FCBT9HWlye2nBiDmpnGskW4TTZqICOM7gBvFdZW/1fpFQOA+kH6fId7REuFpdjNeUQtgY1VZQd8a9vkIBDmMAKG0x4SHA8zFMOeCryYUkE1cQVfznDbdcDevxa9zufArMcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iVoqNvRDvPUHcq0OrgZ2KyDRwjt7My6e07Yn7q3xaqg=;
 b=HYXbbTGRiQBxMuHksx40IfvAPFjwuIb3AFpBy9Rkl4VPexNnYmODShAxgX/CXwWnN+HmKClOieDiIPymLAgWnVHBy8rVESggT5NqkujMrb8XvaDxnUgLvnOlUU1rdEULdz1vDaLb84jttfJ20TysSwrFRd8fvlpXhJT4MAG3t9uE8lajF7hCBQFPhcE3bGCHGyzdPQ2qhIxBtnDZRfb6MQgN31gdZgBkk7H5dt+ChVYrOkAh4ubg41i643UyH5y6wr8I+vQSMzJIBSP2Xby82z07l4AWcOjcq3Uu1srFbAAdd7h5cKAF8cZd98+dqodLB0/z4YkMjp0oEs0Hgkof2A==
Received: from CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
 by FT1PR19MB867036.namprd19.prod.outlook.com (2603:10b6:170:55::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 12:59:08 +0000
Received: from CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb]) by CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 12:59:08 +0000
From: Wei Li <liwei1412@hotmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Gabriele Monaco <gmonaco@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Nam Cao <namcao@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	liwei391@huawei.com
Subject: [PATCH v3 4/6] Documentation/rv: Document the enable and reactor states
Date: Mon, 28 Dec 2026 20:58:23 +0800
Message-ID:
 <CY8PR19MB7009047920937ADDCC3F8376B722A@CY8PR19MB7009.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CY8PR19MB70093315D7763568F917867BB722A@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093315D7763568F917867BB722A@CY8PR19MB7009.namprd19.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SEWP216CA0136.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c0::11) To CY8PR19MB7009.namprd19.prod.outlook.com
 (2603:10b6:930:5b::17)
X-Microsoft-Original-Message-ID:
 <20261228125825.324982-5-liwei1412@hotmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR19MB7009:EE_|FT1PR19MB867036:EE_
X-MS-Office365-Filtering-Correlation-Id: da1b9e60-5019-4e44-8605-08df64e25c1b
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|55001999006|15080799012|25031999004|23021999003|24021099003|5072599009|260925184616899003|25010399006|41001999006|8060799015|19110799012|51005399006|261223233016899003|40105399003|3412199025|26104999009|440099028;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?auKeEdsoEBPPE2owdzkeic8iUpEit1NW/m7ptwOE4icWcipMWXY1APO1CFfJ?=
 =?us-ascii?Q?PTXxhBP50TdXblVllemovY7PrAnZTB6ymse00VbAskIUYHz4TFRG9dRrb2tn?=
 =?us-ascii?Q?Y1JK4368h2kASwjtXQIQ58OuPj2WbyAauARrfpqmdNXbXj0mpDQsMLOHZlWH?=
 =?us-ascii?Q?jgzMcxGLqpoGspj9ptnBj5yv0erszOx0qNejCQJn0xXzjR4MCsa0ITsAUoGZ?=
 =?us-ascii?Q?yyf3Cqpaxngw3uo7suZmRwhemR97HW6pbAmwqMW+ZsnZfiWW3zHBqROdvgzZ?=
 =?us-ascii?Q?Piv6caNWDzIES1Btuh6yQQPGvaxnpcAIm2crj6nvt9DOPNnw5piCTe/GoZZv?=
 =?us-ascii?Q?E511xO0RdZqrIWcxl0tgYH4zaVQx1Ku0HnWPClCJF1z7jduZlmMTSUvHqDgO?=
 =?us-ascii?Q?Rsr1pnwdqPXJbxvFIfYMYSlSLdu74gJdX2Vg8aUO+Q3iwzmgh4FTGYdcecJu?=
 =?us-ascii?Q?yBoWwy5HgIb6RevtS4MlScVPmAJM+qTFV+gS39Y/nM0Qozzk+v/GG46rB53Y?=
 =?us-ascii?Q?FVrpgNkbnN58JZ3x9LMZTD2zyX2PnsoMyGX3cKRpasBhIo4fxomfEtPi4Uok?=
 =?us-ascii?Q?ka+r0W/nC1bpfB65rfOXa6Mv1rp0ILX/jG/ZC4Xb52WVfbXnLv/IE5ypFs1D?=
 =?us-ascii?Q?crj/iQ59ihZIQe2m3ZSBY8jrosGBvYsyFONd88ZNdK3IvWkiu3Aoks/zdm3f?=
 =?us-ascii?Q?N2V2FBv9kqAd8u8pdvSKMLcc7weNOF6NMovLfu9k4DxjPYCwS4hXf+P0mA4t?=
 =?us-ascii?Q?+YBCaJaq8GxtF4nc3+5wRSenarXgz5qDM9FDq2ur3XYuglb948vBq9inwLac?=
 =?us-ascii?Q?3VaxsXImgzrfAOWQXsa2flr9eom8VvubiB97L45tiN7ugMmnPtStr0/dlhBI?=
 =?us-ascii?Q?72cbd+aA5zYU1qS5KCpXRXMYWNmuNesUsdB0a4YJo/XIXzsTS49LYaZeJT/o?=
 =?us-ascii?Q?VZoHRNCX7mDx3QWVhnllTujqx826Z3+pLDABSg+ssGLvpzBnwBPrTb5pUKZ7?=
 =?us-ascii?Q?WboFsnnlj3lH22SZMzbKrGtUcw=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?l4tzxTS1ZmjyvBkn9yDo+mw/EAXnioXQNq10XrdA9V9P7DFze3O+xDquyDlu?=
 =?us-ascii?Q?L9FOF/4J2szLsCRQmUZ68cvoqmSniDMTZFn+OifSbP7igajPU5RLUaZZc9gR?=
 =?us-ascii?Q?CJ8K7YnUOd9LbFJECw1iiU16tOcAscGPOg2b1V7n2ccYVaueeQTpeNyDGtbS?=
 =?us-ascii?Q?DTrUKoAYhYY6q7xEvxTvBZB/1t2m8hYuzDup3nFRbu4FOJ+0FbR8pfr38X32?=
 =?us-ascii?Q?sZJfdSeALMhJ7mywfBBUUaYe9dJrC6dnsWlHs2cd5oYJ43iIie3MF5Ax/lQj?=
 =?us-ascii?Q?FgNgmTtp46l4DCBfKVFR5TALzFyVovnshtFLmUlnIQerrPAceYuU6aIxexnJ?=
 =?us-ascii?Q?Y7E82+oSi+l5GeeUYkjCZa8vOQPkVwSdXXa/Dys6WV/sF8NoAwJeEi/lqia5?=
 =?us-ascii?Q?nR8g7iXUEeTtWhQBFMwg5bTRF4SSpz0N2AnRQQZb97GXr+qVUd64CzjXJy08?=
 =?us-ascii?Q?CABPimOPF2zhQkP4YUcTE/0m9QlFaa1ZoEi0QVELaeqAemcHBv7Pz9U5TaNV?=
 =?us-ascii?Q?yF293qomwyv1x/a442JK1HyETtV1GFEgYMvj+6J9b6cUirS7W1IHj6jKC77o?=
 =?us-ascii?Q?xMgE/xkCKpv5MCXpqQ4Ov39kxd2qH5HGx7u8KkBe8uZ+6rz9IiFFNPJ+r0nz?=
 =?us-ascii?Q?czgyprevqTb7coWjdwYl8vd1UAz+vToH5rpMhlxAd8qq4VpElz27hhc3ByV3?=
 =?us-ascii?Q?8wPmv+oqdKwU2LMMvTpn/ZdF9H4yPoSjm6tmTV/8z00/NS19wLi30QwyfflZ?=
 =?us-ascii?Q?VtfAjktQzNPFRsJbEii0tkRWKfZ5DV79jm1E7zvHQPDyeht2p+3Pn9Y/h7BM?=
 =?us-ascii?Q?O9WB28MaxREJg3zA9VinPFwda85gw+adJzuHM/x4lF37gp+Yu/hInP++gXSa?=
 =?us-ascii?Q?x+6TK8nvx0ky8MyUXyJxPZ5Nz/WbmZB7UQIB/BL0Co2gtRY+aSTXO5He7SWv?=
 =?us-ascii?Q?rv0mm5oumsyFqIhE0qTN4jEULB9Usx/VVUQ2Z/FqAGLzZ09s23tWVXlM96N8?=
 =?us-ascii?Q?0zmImMagjOtlKK1/78GmQxP300ShadjB+Hs4OakaZPz6J409T6t8ffJQr28Q?=
 =?us-ascii?Q?F4HcV36AX2qXVloH0ab7pOUPLmvL7fvV/9OaPo+UUpIU0DUTIbiXFctUhFcF?=
 =?us-ascii?Q?m9gpDWXb0fprhyqKlC7/7pC/MzB4RSxsf6PZ4NzFfURS8RMgHNCDHjoPS+v4?=
 =?us-ascii?Q?aUr3rOmCTmzvhXgkKyo+82ZtEELy1wt0zHW0Dpp4Cc4zNDJBsbRis3i2RBmp?=
 =?us-ascii?Q?Z6nsSalCQ8ktbnarMjspolKzjfHzt7g0rzXdTvKXWyMKXhNSWLGW7eRVYKLi?=
 =?us-ascii?Q?2VqRQxjDSVd0oUIlWwJnlOKh88XBvlK5Bk8Ee7Uf/ta5GTnkCZ73WoO3buEn?=
 =?us-ascii?Q?5/wh55zbRZXqOWpzJPtehWGL73GT?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: da1b9e60-5019-4e44-8605-08df64e25c1b
X-MS-Exchange-CrossTenant-AuthSource: CY8PR19MB7009.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:59:08.4287
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR19MB867036

From: Wei Li <liwei391@huawei.com>

The "X" value of the enable file and the way the reactors file marks
the reactors used by nested monitors are undocumented. Document both
in the monitors section.

Signed-off-by: Wei Li <liwei391@huawei.com>
---
 Documentation/trace/rv/runtime-verification.rst | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/trace/rv/runtime-verification.rst b/Documentation/trace/rv/runtime-verification.rst
index ac16b5532e86..21423b34a890 100644
--- a/Documentation/trace/rv/runtime-verification.rst
+++ b/Documentation/trace/rv/runtime-verification.rst
@@ -210,12 +210,16 @@ For example::
 
 - Writing "0" disables the *MONITOR*
 - Writing "1" enables the *MONITOR*
-- Reading return the current status of the *MONITOR*
+- Reading returns "0" if the *MONITOR* is disabled, and "1" if it is
+  enabled. For a container, "X" is returned when only some of its
+  nested monitors are enabled.
 
 **monitors/MONITOR/reactors**
 
 - List available reactors, with the select reaction for the given *MONITOR*
   inside "[]". The default one is the nop (no operation) reactor.
+- For a container, every reactor selected by at least one nested monitor is
+  inside "[]".
 - Writing the name of a reactor enables it to the given MONITOR.
 
 For example::
-- 
2.55.0

