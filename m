Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216650;
	b=ajlVldGEylf9+RYVjAdcEmF1ag1B31/PRnHN1HZDoOmRI8sMwIY0mhM99okXd3a295VJ
	 0UzLzhGw1v+r4OhwLoXC5ifUoX9v7iQmiWhx1ARzVDD3pFK8nSXqvhr1OrxYQ2//u1/7B
	 e5E86NM/nCijEL7A8xwApERnOgElCpHpN92axrp0hIRoGhiklKW/KUHhVdv+5uXCTqTgE
	 nWj7by4svPNicvqZGuU18mKGwaAYQPvt1Hl8Cs+IJCMZae6U05v+c7M7MUY7l40cx6RFJ
	 JJdYnBva1xNjo3mgrBnfUAMDc4nH/gaHm6fSHUHj3AR1h+Qz5z+VMQhkFVwpfW1O0IQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216650;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=k7Gh9mnd9EEKlU3VM+xk1KEqzId2Pqrq4cC3VwwegO0=;
	b=Wa10eT9uKwK78gi9MNTt7wquSo81y69DIE3P4veFPfLhva7FW8Nwy2/ZaPTQi9v+dE5T
	 BT7zI81+F4m3cHFbx7iZzonNOZXKUc0BddrY5y8VBsdLKBX0vZxpXGS2NjWj2sObApXMu
	 OaXuyd1tzXx/NGFICwMxYFOlABjPDt+Bc08LrwitRoas9GKDMEaGQ/fCsZppxU+Ijg9CW
	 HGCZ2hXIQqxnZK+Y0uSSyOr6rm9PlQeArIBvsBHjZs6bio1kPYfmUG2krF2YIAsHRta5O
	 XlPv6EoOHAYx289hgpf7natTPJHPDaCz6+7RUkpRHr7aqM7qb3J90KYM0kVPdsOJLig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=IMoAR4Zw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.82
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazolkn19012082.outbound.protection.outlook.com [52.103.20.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF76C606A31D;
	Mon, 14 Dec 2026 02:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF76C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=IMoAR4Zw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cqwUnoA37lzas9BI67G/n6WDTAj1u8oAV/bdeaNf1Iw4cdXihjMJ4DCTDXAe7RQB6lrlaFm2Rvh6xyhjB4rMhFgK767k0TPlrjE23rnPMRHM+60G5zKuMY9S1KpOlsZWwPVrf2usGST8atwFtb//GArag4abPUscdo7WYfYSdliK59kRR9zHqt9F7pX26cL8kqZJkoncSiOU1U+w5i1SDN/sOvgxQ9DOiZSeviPwzCk/ssK7rlLIZmrthDs403pOdOqD3tML96HRdzlZ7Rvelrq4CTctmPmI2AJ4IFpGxR6uK7zBo6WE+nUsW0wZnVPeiBegl9gD4a9KoEFygjKDfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k7Gh9mnd9EEKlU3VM+xk1KEqzId2Pqrq4cC3VwwegO0=;
 b=k6rRsSSN/+eU/Oz/Gvn3gQ+iHzkm7zpoOXlLUzZYAHYh5YnqYq3Uuu2RCb9hVI2HKghNBIhQLFX/gYgb+c8x14He3FqxgDkOjw85yAk3JdUmdOFcC4+6Wca5pvneZu2BYwfmEx73GPprw0ea2S5o7EX4wAmOxBJjPpglmpGp73Vd9DxKW2dMpCN3UDqJws/29JYixt5rrfgB8vofAWLbS2EoGtDOTSNzrVLHkw0ODk9aWTJDGe4XU5nUoauXVz6jhdJdntXP3TfbN6YOiNyLCIYahf6UsuELL78lWB//551+BOQmIKB9LDCOV3KEtHcl08t8TXG9HlXbivkFrddjFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k7Gh9mnd9EEKlU3VM+xk1KEqzId2Pqrq4cC3VwwegO0=;
 b=IMoAR4ZwOsGBwVEvh5ib/f46dKRDZECXdS/NpzYfzebAjZ/LqFYcuwPIxYs9UIoWi+T4D/JQdbH0dm5cVYqqFjAUjcp9hozX8sLmrGmtypZGNVR3xAPemYHpJusW4lFHExLui1Ktreijo0H0xVqK+MJMYH9o4zlh3iSMaBkik+peIPSp/ApgbVMQIqZZrpCbhO/xC30tUR6+CZNfi6okMFM+0+dd4r2FfNm98RfBGdYTyk6E8Idk0pwtuun0Ci2MVe5fbg7fwgDwNPuMhFVFVNZb40Q0I8TOOppYVkkiGS41bsvTidsYxGvdHKOCqA0pauyBkTwkm0Du9QHuHdXFTw==
Received: from CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
 by LV9PR19MB9157.namprd19.prod.outlook.com (2603:10b6:408:2f4::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 02:50:46 +0000
Received: from CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb]) by CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb%6]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 02:50:46 +0000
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
Subject: [PATCH v2 0/6] rv: Expose and preserve nested monitor states
Date: Mon, 14 Dec 2026 10:49:51 +0800
Message-ID:
 <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.55.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TP0P295CA0044.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:4::6)
 To CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
X-Microsoft-Original-Message-ID:
 <20261214024957.538737-1-liwei1412@hotmail.com>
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
X-MS-TrafficTypeDiagnostic: CY8PR19MB7009:EE_|LV9PR19MB9157:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a991838-bb61-4a0b-4d8f-08df598d0d02
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|19110799012|8060799015|15080799012|51005399006|25010399006|55001999006|260925184616899003|24021099003|5072599009|5062599005|25031999004|23021999003|40105399003|26104999009|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?ggLVmq3kWNC+9jOiDcc9BL+93KPVUelRRbbCPoIymdEP5PiSLZ7LEppwgr9W?=
 =?us-ascii?Q?3U9XytHBqtyU2Xd1WQFx9dzkfqOKPP1CdLQ3iWLRJQx7CQPvsFijonmG3MLM?=
 =?us-ascii?Q?kHkr7PjKi5jiVHW4yjMlgkvbMoaWI2vTmGzGW4W/eO9o3qIPABcAkNKRHkrS?=
 =?us-ascii?Q?ooFqpANu1A6Y1GArw/kizi1BoZjIH6/zSURGJCSl/X325GmWvcKGyJUr/vD5?=
 =?us-ascii?Q?OWoipLSAcuWDTetqbax6VHFXwdLHSneQ+DKPS9cAfAuL5i38gS4DDAkTlGUJ?=
 =?us-ascii?Q?u2zavpZQMrdHgruiFf9T8NFrdhIhV1uwbD+sxWcI6iEIZhcUm9859OiAENBO?=
 =?us-ascii?Q?MMnt3RNiT3cIO6UX3QdAtMKQlAST0o+14sgdkz339W4rkCRnUeKilfj6KTiA?=
 =?us-ascii?Q?Yxa5B7vU8Qnl5VZ11e7E2pPlq0BYuNWIH70w4UA+WkoptEapb/jk8bk9YAYd?=
 =?us-ascii?Q?afs0gGJ1asuzphs8A9dFd5nlztRzU/zoa3cTXtrZ6tGHRNrbFlZgK3p1QtC7?=
 =?us-ascii?Q?h3u6uIEiishQgEvwYj8nAF9+yHARrQD5iii/arJKLxZFT9OFaHlr/an6o4Dw?=
 =?us-ascii?Q?YuNRrbjkgCiBNrNUwsQokKl2ugSqbwNJJGD0+j07Ql86ZIs2wkzgNbYHpsFk?=
 =?us-ascii?Q?or3B4NRriV9jYPyafZX28Vh+tV1h7uDEuFkc3n96ETGsq446XHBZ2u0UuEvI?=
 =?us-ascii?Q?iQnxaeKabp8lj66jhpT/2wzmjaMcCf+TppLtnLMqP3kDc1KVQSeIZ0hwFNT4?=
 =?us-ascii?Q?4i3utN/GsEvr5ZM/nnazwzH5iEcLr5JgqrWUyJUFcdhE6tWgb/VedUoLAhEk?=
 =?us-ascii?Q?vY6K75KJAAPM9jywE6BgEfB8jMoq71L7wqZLtE7vVWeRfM/3Rajwnc4gVDu+?=
 =?us-ascii?Q?d4b24O1HyZn3tah27KvNTHi0dp1FNWhoRGr1xS16bX8CwX0Tiw/laPHVFJBJ?=
 =?us-ascii?Q?DPS01M/FW7RWKC9eZdQUccakXA8M4xY7w2aEM/KCvOfe/vCooT86jnwqfwio?=
 =?us-ascii?Q?zCipjr6ofR9LGrYZ4KDswI+7tg=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?EJiDX4GkJa/mOKK/+j9FXP/HMgTYMGnSVTUFFDbqqXa+YHFxMVeLiyKpSL9+?=
 =?us-ascii?Q?5+qOps49NRQ3H4YcegiVL3ChCoOTEpOtn14Ru7DKIjvIVlyEeBxz+W37XyfY?=
 =?us-ascii?Q?H0SVh0DUNohUrHYPAcA6jf/NOeaUvJK3ISBq5bR7OL9BSVxAdDHHQfuJQche?=
 =?us-ascii?Q?dItKto3ZW3WR9f+wPuzkAeVsFyAF012k903MgsrPHxY6sZRbAQiHu5JBBINf?=
 =?us-ascii?Q?Rp7iLaehUn+w4koRJZ5Cb8cetSHDPWMrd6suIS4wLssz1/bY6acGjnDf6w5b?=
 =?us-ascii?Q?ExZu4a2OK2XR31FJLsEM4J2P4iz8X/6U9LENm/ypiC9kh22n/h6E8IJs652w?=
 =?us-ascii?Q?sBD4WvpUvLiPZc4g4++DgQNL7EtpXlPLIhzA7YoIWKbiK7eznZYIJWq0Uy0x?=
 =?us-ascii?Q?wCAPBqFo6JZiIiTcfGD/I6DtOHyGoUG1N6I6FRmJtEXmeIvlLD48PnS+dyeT?=
 =?us-ascii?Q?8nL7vWULTJ1lorTzWvmZ1cE8JYIQEHLfxGrj4YimqA+SM7pGPgAjEzIF9c5b?=
 =?us-ascii?Q?vEp5OGc2Nukp0BZ0KaMjg8JGpov3VikXdf0GvYkbvvzQVe88KUucWfzXVNBo?=
 =?us-ascii?Q?bQW2j/vO2PKO+Aq75uDtm7Yo/+P3jyqZ2UDYBvXCXjkD08jifBgNgwM6WztT?=
 =?us-ascii?Q?Chne/hd28ZTWX6Vr+EguskH8IjBhp2kpuBl+eshJCRGcGw0aX/GS03VbphHk?=
 =?us-ascii?Q?eDGOHK6xSGKhPBoMOV6xHYhMWKTZtozy49eJM6i5GTJmcajVHT2mKwlT2kNC?=
 =?us-ascii?Q?cZeF4uddixnnc9i2ZrA6zhfUXZKUeCpmLvYFAsro08lWVbO9vCkkRmBDj5Kp?=
 =?us-ascii?Q?WJMVJmuzFaBYovgltXlgPj5V/+9e30LGUgHlk1ZDKKaYQF0iNIQ7/XxPsSTB?=
 =?us-ascii?Q?FIRXR3wCz2fxM3Ke7GVkTivKJYw3HGw9JS59DQuTuYtBVcVB7kOvItTOfbPp?=
 =?us-ascii?Q?GfH/GXxJxePfo1qdVfSRT0LLwMJ0uFEpSMBEzdmZGaZcYeY/qHjM+A2ZrAPl?=
 =?us-ascii?Q?UuIMB4wAkTCCbN7KZog2sT0Gy1mW4ipfoEkE6Wh2rhIry5uiZReto8plGZ52?=
 =?us-ascii?Q?gOC5Bo8TaoW48MnnugHmN7+NbpC9nilSK4VmxU1RzLGNYG3e+olD0i9uqiTM?=
 =?us-ascii?Q?/9EelqXswjBvCDkmTzCscODSXa/K3/zJqYQV53oOZrvHxnX/JbEsdguvSVVe?=
 =?us-ascii?Q?voWcUrNRloU+9e4veu9gzuq+aUNIJZOynUpyEVYYmMjLW0sslKR6k7HAvuwv?=
 =?us-ascii?Q?FQlyIXj/2TnRTdJEJFYCjDK9GJXEaBL8SdXKtQV5bsSVTH9AUgiW5tH7bCbM?=
 =?us-ascii?Q?8n4ogbwHj/2vxvHL1UhTnkFr20ztZyEwUOi1eEWPqqwVwlFdzdFqLS0EPJmM?=
 =?us-ascii?Q?0OxsyusQfWPiquQvov3lSVvN3Mee?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a991838-bb61-4a0b-4d8f-08df598d0d02
X-MS-Exchange-CrossTenant-AuthSource: CY8PR19MB7009.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 02:50:46.3953
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR19MB9157

From: Wei Li <liwei391@huawei.com>

A container groups nested monitors. The user could not see their
divergences: the reactors file did not show which reactors the nested
monitors use, and the enable file reported only 0 or 1 even when just
some nested monitors were on. Switching the reactor of a container
also re-enabled every nested monitor, including the ones the user
left off.

This series makes the states visible and the updates consistent:

- mark every reactor used by the nested monitors of a container
- show "X" in the enable file of a partially enabled container
- update the reactor with the monitor quiesced, so every monitor
  keeps its enabled state across the swap

v1 -> v2:
- Mark every reactor used by the nested monitors of a container
  instead of adding a "*" to a diverged one. Non-container monitors
  and empty containers still show their own reactor. Update the
  documentation accordingly.
- tools/rv: use enum rv_monitor_state and a lookup table for the
  state strings, replacing the ternary operator.
- Minor cleanups: purge magic numbers and use designated initializers
  in set_to_char[].

Wei Li (6):
  rv: Mark all reactors used by nested monitors
  rv: Update monitors through a quiesce helper
  rv: Show the mixed enable state of containers
  Documentation/rv: Document the enable and reactor states
  tools/rv: Parse the mixed enable state of containers
  rv: Do not send the trailing NUL to userspace

 .../trace/rv/runtime-verification.rst         |   5 +-
 include/linux/rv.h                            |  12 +-
 kernel/trace/rv/rv.c                          | 110 ++++++++++++++++--
 kernel/trace/rv/rv.h                          |   2 +
 kernel/trace/rv/rv_reactors.c                 |  57 ++++-----
 tools/verification/rv/src/in_kernel.c         |  40 ++++++-
 tools/verification/rv/tests/rv_list.t         |   2 +-
 7 files changed, 179 insertions(+), 49 deletions(-)

-- 
2.55.0

