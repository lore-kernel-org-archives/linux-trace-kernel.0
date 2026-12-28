Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798462736;
	b=YIxDB7fJ2gWJj/cqykgrkvKkGFDOpn3YaRsppFoICqDSlvSxVZ1Q06fknj9pMM+YmprD
	 JKcv4v3mFUFAx3K5yycJSJQJ4zDBfAM3C45Shks21NeNSQiTMso57De2tFG3f34/M5KjZ
	 WjBy26tHD5tJJytaOZn3n5X/nZHaer4ItTQ8xNtpzuzJICrqkXZhQrbcTJrjeyszHSNDs
	 D7ByajrqtMRAJzg1lnprA0w6iAYR7SV7l0CzGrypBJpkXC3qurse8t4MhHkYN3wTSEL50
	 tjKO9ohPo+lsWm74+irgT2zU9p/u2+/o5hnPyxWBephr+SdZZ9j2qF49T8YhKaocNrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462736;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=5W4g+2QTc/DhFc/Td3ULO2dLZGwkq7xctwqE2L05TRw=;
	b=jOE4lmx62sYSk0RJsIUSYS8ZgNJOZGyfSWUmqQ4H5VLmKqLYMQqObVSicUCaagroQVNF
	 Yvj6dAI+WuFmgiCsoQzcgBaIE6ehcV7nqI6EPdOZWFv4nz+JiyJWlX7iKZGyB6HdJP7ss
	 gAMEZUVbQrAg62sr8qrBijg00pGBrlDhb068yW95cNHTGcvZ96P7O+PCGLUvMXOeatNf7
	 NmySP80fqOyvswr1ryo5ypJbmIvbc09xODW/IVdogquBQzsguUgyRSX4brlDzUdsqxX7d
	 YCTUmoIlODe8j3qwJBop1CGkAVxJ8Q4lEM8hYwMvw8e6h16wJzkU6n2yAWao0naIePA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=mkxjD9Uk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.57
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azolkn19012057.outbound.protection.outlook.com [52.103.10.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A508606A684;
	Mon, 28 Dec 2026 12:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A508606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=mkxjD9Uk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=en7RK7v/kPG3YYu02Sc8DiWuow+Jou3NqomfYIFF8gNmTM9qVhyk3OvGst0FL1QURSTdeSoru/wHhImUVqv3AqFThxvB8fZpm3zyVplDf47iGfvZqc6+lcK27rp9d7jFzuYGyUi8WMtOYm20x+ydcXY5jUJ864sp1HgBH47DQjwehzc2zft6dfs7aij7Ijt6QvhEaLJxZFb1EudebYN+46l+PKuwz7FypdGyjRbmhPdkQ8l6FLFvxzZ3pzLR7d4RgdhW0LEyiu48Ljt2mQUEuWysDSUK+Lc9+0BSzsjodJvNPun08IWFewAITSVkA1AOyClBnXyPS2jdkzlgliuwtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5W4g+2QTc/DhFc/Td3ULO2dLZGwkq7xctwqE2L05TRw=;
 b=XQNXgSwOG1P51OHiBRe7hdc9NqxW3jwiexf0VKxbJ8sjzyqbhNUhl8rQD00vRHyKovznOe1QbRmprUpGRZc0Dz+wqZCGM1DlY1L+pPBdTvjOz5Q7trDQAfDM91JmqtmLSzFCdCfuElcXsqEsiYZ5BAmOAkQbSdHVTsjtrzdeVftUzK+jq/NGN3LUomDjAlz7cy2jF3pBNMRH/erQt8Wh752hSB8R1hNIS7wqmk/Ni6hh+52yvOuoYnKKccS7S7NeAnSfyGSnMuzo9ct3LDg6qhHAfO4AIWv+JlstoX9wuzFIMGnkFQoGhtQs10dOsg7dS/DSJ6AGvC6bdAPP3j8KIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5W4g+2QTc/DhFc/Td3ULO2dLZGwkq7xctwqE2L05TRw=;
 b=mkxjD9Uk2PZUSUH5KzYhFglS1erNnxT7CkVIDvebTbBnBwzsNfOKI4j9H8g+fu1MAkuXPGBTYIGHuscsQPP9tvZCZ+5HBngQcK/fgYn7TiM+86TX8rT1eHYFHYN7qCtD4vIeHMvpRqNHSA5MtikjeCk0isVpJB6w6gpNtl5lVZs1iD48HNPb1Xribxgbp33+h8OvZDGxRwu6Waam09bbFZZUl3VKx0FIV0JVmuQLARkN73oKvlkUHWPzzM4xNY8aeaAXhh8bUlR4puECQi7m/th2t7c+h0h1TqT8ChYC/XPJMuiRRzQPIN7jDub1wNvJuuDT4DDyR7Br965+glCMTQ==
Received: from CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
 by EA3PR19MB9640.namprd19.prod.outlook.com (2603:10b6:303:2b0::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Mon, 28 Dec
 2026 12:58:54 +0000
Received: from CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb]) by CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 12:58:54 +0000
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
Subject: [PATCH v3 0/6] rv: Expose and preserve nested monitor states
Date: Mon, 28 Dec 2026 20:58:19 +0800
Message-ID:
 <CY8PR19MB70093315D7763568F917867BB722A@CY8PR19MB7009.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.55.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SEWP216CA0136.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c0::11) To CY8PR19MB7009.namprd19.prod.outlook.com
 (2603:10b6:930:5b::17)
X-Microsoft-Original-Message-ID:
 <20261228125825.324982-1-liwei1412@hotmail.com>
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
X-MS-TrafficTypeDiagnostic: CY8PR19MB7009:EE_|EA3PR19MB9640:EE_
X-MS-Office365-Filtering-Correlation-Id: 657f37ee-8d90-4cdc-65e3-08df64e25383
X-MS-Exchange-SLBlob-MailProps:
	WaIXnCbdHrO+2YmbT5jW+WUSUt4IT5vRtUIbwoW7nIkxGdbtT5FUp9s63eyGVbUAtRS7PUbuhR+6NewIYM+KGCedOAgiNplKAFW6Q6kxNWZD14Eztc3oeqIRw5T+EsPWvjra+M7tulQaj9LqLp07trMc/uCMazFiGUX+a1regOd/C6nFNYC5TDzjtriYenJH8fRsd/abeS5wVbIxjpNs5w2Pu4p5NyBXC1m6PdnoZsN2CT8wP6CjjpIroUcTqfnzerl6KgFW7I3qmeiyTME83d2wZO08ix+oS7jqMe0az9ax6kAG1Cgycv9VvTeZ03HbwRpIkRqS8lVVRumzhvy+BahKqCBM/rWs/eDZsPZY91kLzSMKa1YRggGvVfwdgEH18znqV53srW2ojcRK0FzUmO/ugWpuYACTZeDPYItoBt1B3gurle5xRz7zvVukg2TCeliDWvVdBLLNcgiw4Ka0ljvZWkHBqqx0Pxg+bdGLyjvTaUr3ELTnO/L6c1GdvYU93t5SXGRokK/SpwCCEyfAk36g3xr3DVLIO8dclbR/LMWXy9PX8K8OMZxD9Cd5onZasS1fCt0h06r7CiR738JS2SnM3djVlTbisjkqeYatS5yjv4d5baxi+hPy5NPyuc28MxojDl6TKSfkwC6NOfCiw8/iarcxZgbenXJv9mxQ8NkEDu9pqr2/V/XzcfLJ2WXlIBXcppxRvmVmkb53mGCKjhWmvQPpL9/hroZOUS1U9gvlP15CU8CX+isx/Hbo5Gb+Ks8bn2dJpIg=
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|25031999004|19110799012|23021999003|8060799015|5062599005|260925184616899003|24021099003|55001999006|25010399006|51005399006|15080799012|261223233016899003|440099028|3412199025|26104999009|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?qOKICCTSucsVnWmfT5q1XybT6h4TU4DZ5Ko9htJAnionw4UN0mTJVFVGEqlx?=
 =?us-ascii?Q?8nKmDNn6+eoB8z4nJDwjXUERATL5v0DucqM5Njd2vieIx3sALiprjjenoPKL?=
 =?us-ascii?Q?hT+hl+k3WE5a1vVQVdargpukWXKzLtcSCpoMi6Gylg/TI1ESQN5C0RlF6gHJ?=
 =?us-ascii?Q?eul7SiO6pwmlUo2/1fTF1bRkePyV6DMYzLmznqqaJIHZIdVKrlMLTD7qLtmW?=
 =?us-ascii?Q?OkamcYdWMVK2JCEKzlLnTeMSLcRvlGJQSgz7dPgZ+HG7nCKg6TfYmvLzNgBQ?=
 =?us-ascii?Q?ucGNsrPrXTfbN1n38sqZTZ7yJRFFsMmUN7/ljaCr8IXzB4yQskpS/uT6zuoB?=
 =?us-ascii?Q?nSkfeiyqKckrzbHHgi+fhzL2Z2I9FTyPEy9PT0SeeDKg0neYKZyx581Uy9Bp?=
 =?us-ascii?Q?jxDS1pZ+Xm1F8HtnYj4KpNtzQHLcz6/9EWVhiALhJG7qTLJ7ap5avrJMNtvH?=
 =?us-ascii?Q?/MRZZq0q/1K1H5xoaACt9tCVehzJWaJ8kLmohXTDBfHLa1rK9LaZ1YlRu9IE?=
 =?us-ascii?Q?SKAnMIdC83uNsRry0KLk0w6UhbIaMFKMCJyNe+iljDzYprMF6h3CktLpYb2V?=
 =?us-ascii?Q?IwtMKoKkoreA8ncikt1QSVnhHQMAs6F5dWZAKQm6beV1NHNs2lUaDzKEuLgK?=
 =?us-ascii?Q?l4fgUc5TfAyhMUIV3aiTie4I+OSvkbXN3gozB+B6JjJIPMrmXKfmJ95BTySE?=
 =?us-ascii?Q?SP1Up+zyz8aCpLgfMn+94+ps8QoJKob5TDHzwmVXwh57SYaV5IH+ERG7XBj8?=
 =?us-ascii?Q?481oAIdpC0p5wdovasBqCkpzxeTqyITwoCMLDtPi4zjpCoQ28hYGLoxjy87T?=
 =?us-ascii?Q?TdNV02IQbJPJNHR88ZLpC18Je8AiTDJPmzwKqq2QiF0Xg3iTdje8WOYCSX2o?=
 =?us-ascii?Q?cAQdnwCvZ2Gi6+4mz6VhYNVdOVpTriXMLERgWJ3aEMujoPSznIxrz41oIajn?=
 =?us-ascii?Q?sXzTp0sgMjjiboyJt0dLbQhxsfD+vywDbfCrLpTCCFg6Q1opATYHLqmh7ObH?=
 =?us-ascii?Q?yAmb3uLtJPCvmmzgD64X23m3qg=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?CFoNi5ypZ0ZIMkVhzYAzIK1UZjjqDHD5mY22kKRXHB/k5ZCt1Im1mygZSWPU?=
 =?us-ascii?Q?AGHRrDtf/MU3sPq3V9WSH8dV8iD+ndwcZQ4ElEQ/WTXltRRWpx4fpRq3ris5?=
 =?us-ascii?Q?vP4WTBEU4Re8DM684W8US6xoeq9HrPwWjRYyfksEitcLeTOewl9ne3ogcCht?=
 =?us-ascii?Q?QzVRJrKk0b6zRw9wjrt/yxUZYdosZcLrYwSrh3Wrx03WI7pRXJbQ2tc7wZBF?=
 =?us-ascii?Q?ZZ9rf5sXQJZHWxIN6t5icwGHrPLihlah6S3PbKnsFmvwyyNT3KjIy3yeXLar?=
 =?us-ascii?Q?IY3xlWAq4V3PTmiScvCFh5+vIwRgWF4ptBMJNdfhWPgAYMY91pH8GVM8ao12?=
 =?us-ascii?Q?Di8fji2HbhX6D+kZQwfoK9jDSAgo/tAX4CCsCiIR+E4Hb0eTB8KJGZJ/Sbrr?=
 =?us-ascii?Q?QOFvig0RDdaVykhUsL1u1sKcPyWgwPSRZpSKOnE3w0qAgrnkisTRo2hta38b?=
 =?us-ascii?Q?bdd1FMnmB1Fle4fznIllbaA0vPhpPZH/DYvJBrSq3smGXnnhZdAjDjQ+0Tj+?=
 =?us-ascii?Q?OwxPW//zDoZunCjK540BYHc2Cs98hsOUe1DFGURgWOVKRzEhcMGuVFfrc1SQ?=
 =?us-ascii?Q?luaj7XyCzaJuMXUmlg+Y/HnjE/H64xz00ngG1qeZqRThJLqu2y6KuiaXCReI?=
 =?us-ascii?Q?eUoe0q8S8YkS5b37dWoFo5hUVruoU4S7oPOOp5FbARQgVuMdxsrraKVSvR2C?=
 =?us-ascii?Q?AmzTiD9TzhY2ryQjSDOW7ACnev8mwNlaCyV150yPBvlSElHY3qT69Hwkp2Sh?=
 =?us-ascii?Q?GspGFf7qrYG9N4uYl054FBnFQ6650J/meN5977buGiuoOSoEqFICvTmG13Kr?=
 =?us-ascii?Q?pRUVK9L5sN6e3TjfbF3d2qT1vSNSJq5pstArYO38Y2o4glzI3EKsBkfx3ejU?=
 =?us-ascii?Q?sJQmFHFH9hFycB9z5rY8ndMtej9xN3rct330e6l/dSxSj49/pDCc079857fU?=
 =?us-ascii?Q?B1f0i3zv9Az1RygS6pdjW2haYfY2BnKpsM8RuCE2CZRPZtuN1ks6rSnwsbGT?=
 =?us-ascii?Q?5DPvzr/UTwTgRuydx61UlqPJ6GHMwHIEhyr4hl1L/T+n6+EEK8xUVCeIKGgv?=
 =?us-ascii?Q?WnmsMHUdAp4kzVclUx7GCFncvdu/UpcZdmejJpCYCM4FbT0IajTk8vCN2nb7?=
 =?us-ascii?Q?IfyIU0eepCtLhjX9kxNjWVA/aLk2hCsi3/F8eLjI0FtFs8mqpCAKMW9CZfti?=
 =?us-ascii?Q?zCkvX6rZhXHHqMsZxmfwaZ79guzLat+yzKRpKEhR9Fr428zN7zikm3VlhuMX?=
 =?us-ascii?Q?yRrXTT83LS+f8E8c+DnAVBxPvJj5Od9ZsDO+GoWESr8Cy452ADV/1T/KjbZO?=
 =?us-ascii?Q?WAL8dkvmJwL8+2KBOIsUxxSFRKo+NqP26hWBWJc93PslJYrUos6vuEPCM51I?=
 =?us-ascii?Q?+DzVuvRNDNPu6KDIOFXLI65Sngaa?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 657f37ee-8d90-4cdc-65e3-08df64e25383
X-MS-Exchange-CrossTenant-AuthSource: CY8PR19MB7009.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:58:54.0387
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EA3PR19MB9640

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

v2 -> v3:
- Drop the generic rv_update_monitor() helper and handle the reactor
  swap directly in rv_reactors.c: each nested monitor keeps its enabled
  state, writing the reactor already in use is a no-op again, and a
  failed re-enable is returned to the writer. Rename the patch
  accordingly.
- Drop explicit enum values except RV_MON_DISABLED = 0, reword the
  enum comment, drop the size of set_to_char[] and format the arrays
  with clang-format. Hold the lock only while reading mon->enabled.
- Add braces in monitor_reactor_in_use() and clarify the reactor
  documentation wording.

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
  rv: Keep nested monitor states on reactor swap
  rv: Show the mixed enable state of containers
  Documentation/rv: Document the enable and reactor states
  tools/rv: Parse the mixed enable state of containers
  rv: Do not send the trailing NUL to userspace

 .../trace/rv/runtime-verification.rst         |  6 +-
 include/linux/rv.h                            | 12 ++-
 kernel/trace/rv/rv.c                          | 63 ++++++++++++---
 kernel/trace/rv/rv_reactors.c                 | 76 +++++++++++++------
 tools/verification/rv/src/in_kernel.c         | 41 ++++++++--
 tools/verification/rv/tests/rv_list.t         |  2 +-
 6 files changed, 156 insertions(+), 44 deletions(-)

-- 
2.55.0

