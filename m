Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.89
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216675;
	b=IL4Ce2Stc3v9Sey1EsPQ12VE7/EuhngaRiC55YGG2XLzAan1iTgRikF4wNHw2C8yvMNe
	 Det0ZlfWElCX0sRDIbSAgNR4glU91o3iQQFsLs3dlIkFBcSHsyoJgV0PgB3RO7jYKTdWT
	 JUgR339Wdvac5JVeRnfLUREqr/im+e8GhwxwdS4UWJpLRH0LEEkMXmQmNIYkEAwPrM31+
	 GZ9IFAGKXK0RxXMmhKzXr6sFj7DmAfWWg+aReyrhoSYemxI28JiDM6k+oHa2r9I/ouBGR
	 JMGYQRfihw6FV/m1TuHahTmhYfSXMUBiw38wJ2Tbm3o8XMEeS4NYLv1HZ0HwT3uFlww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216675;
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
	bh=YiiPdWlpD4UDW/IBoBih+oSvCMsMNOgvyNLbwU1jLB4=;
	b=UaXd8IWUZyW7QeYVWEUfsDyzzABQxre1DH1PQLpBL/V8e0E3cc3DoiOuz7+/rHlOp1BA
	 vNiQpACl/j4AKFh+3YNWZIbIxsA07pHSACGvXMQkDUZ4TrR1KFxY8fo/yZmSlY9aJDA0d
	 mA7c1UaZLsUSD1bi1BWn/7Nhzlw9QAOgUVCK7cTARj9dGHNwath14LvtFkuviExSa9gvs
	 KZJyZIkHC6egQrI4M4Qzsq3la+cBe87PesRIaPQ2fdHwIKGco5Z9NNTMttNyPM9lDv9MA
	 PSFkW84Gxd9y5uiyma7SumncLUEFKGqMyCqaK9HJt4XV/ZlEOFUuZlYpQUsdZeNcQ+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=KIULn+Qg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.89
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010089.outbound.protection.outlook.com [52.103.10.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BAA0606A31D;
	Mon, 14 Dec 2026 02:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BAA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=KIULn+Qg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nW0VXMSUYPB43vjg2heGo5/4Vs2KYYC64/qTrF824leNDzWg/jCyDuJBInknlXiXxHBVAXztDnJV+rUxyfZmMYkfxhdekmQCWs4OhXouOYjFIxhdb8uM6LWLDh7+6iBKzJ59FGVb0mq3XzJKTylO+M9KNHlVayoKfviZjWLobJ4Ftg2zamIkkjLAm6BmEArHU4hYaXhRD6Ij3wUJIXJ8TNLWqhjO5YOL/4aPJMqLxO00Rc0oKD1efgvp5T4mudfkU1Rc/bDImrfrbggI1ZG+tHVkcRrsPlFJDiSQu9+jeq5vjM66j13wkfbrUguqLpMN3RPdeue7b6xaIesigxBTZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YiiPdWlpD4UDW/IBoBih+oSvCMsMNOgvyNLbwU1jLB4=;
 b=jWBavZIRwBaDiNwC8rtyQu5iIg8GTzMopdKDiIsPCVHCWcb09eBQDR61iy9QN9M+HoXAmGciW17837d5rCEHDMwaX/rVN9HulHKQlQoL3XqirQNhDq0Yif8pK6aV9z7wjiS/MtOj+iB/bT0KIuM31LGKlAJPQ6HLqivhp2dulHXy+xsn28Kj1uhu4Mo6yVSP50BnpRJGBqpfOUxYofYtrkk2GVJ4i8dMlt/hDHZGihAl5Xr3RwWlv8XYZAMB4sbwQU5jZDa01dXHJYXU1WLgSb0IaeC6YbRy49eAVqnRzFqibBLvmRnY4ONY84vwv/KcYLh835vrD9w3/e40IhW9kw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YiiPdWlpD4UDW/IBoBih+oSvCMsMNOgvyNLbwU1jLB4=;
 b=KIULn+Qg5kr2JxS1W6RrQQpl318/Lm9kvt4mMljJBoNJQhekH4akd6zsYF1nV0mWyVPk2XkT0uu9MWZjjknBPOvwyCc2nykh7wTKUSd1l60ZrwDvOnGC+hpK0m808CBBkHVquP7/12xAX6LHuvssnc20cBMg+xzSCrWXet/BMtzjcRkgFVa4SyZkA1IHdaOSCBmwMQHEmVHgAfSLF6lCgYimduk4YLBRWYy/M1oPGQjE+HkLK41eTtosY3eb44mThj3TwPrBXRqPA4IVIh7BdNs5pJCmn57idlF9jExIobgKyrW9HjHNeOKDb/oScX7cGNLNlM6sCaao7fuZIIf7lQ==
Received: from CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
 by DS2PR19MB059743.namprd19.prod.outlook.com (2603:10b6:8:401::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 02:51:13 +0000
Received: from CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb]) by CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb%6]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 02:51:13 +0000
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
Subject: [PATCH v2 5/6] tools/rv: Parse the mixed enable state of containers
Date: Mon, 14 Dec 2026 10:49:56 +0800
Message-ID:
 <CY8PR19MB7009CD286453BD7F1660DAA1B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TP0P295CA0044.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:4::6)
 To CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
X-Microsoft-Original-Message-ID:
 <20261214024957.538737-6-liwei1412@hotmail.com>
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
X-MS-TrafficTypeDiagnostic: CY8PR19MB7009:EE_|DS2PR19MB059743:EE_
X-MS-Office365-Filtering-Correlation-Id: eadb1f18-d8e6-4bbb-0d36-08df598d1da7
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|51005399006|16051099003|25010399006|260925184616899003|55001999006|24021099003|19110799012|15080799012|12121999013|5072599009|25031999004|23021999003|41001999006|12091999003|40105399003|440099028|3412199025|26104999009;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?31O1V8dsAQJcrHKtYQXu8IvAGzlxzbxrZ5tclBYNEHvVqY6KNZ5zrwZtmfX2?=
 =?us-ascii?Q?0+ljkV3GtPDbSma6qix9cFXqU+1ZWhnkam2/MGZuOul7DzS3wXo+7VcpZS5O?=
 =?us-ascii?Q?fsv6WvnmTbb4WmeBjOQzMO5itOthUJcmIeHv4U7uPpznCUbYJSWsJoSaOVCf?=
 =?us-ascii?Q?MjeTNNABzNHm3bI79isUeE1Ltb9HXXt7RJNbL3mnXyDagwvkNTNhiKSnRQ8I?=
 =?us-ascii?Q?PspMi54BaGc7ZoeqXUIOT/XKBY43kgea6d+y5HlhmozKdZCyb3aoyeUOyFMN?=
 =?us-ascii?Q?/1cOWkOf1ALPqY1f2L4BD2QaVEZUehXYNQ2CQAtsvTVfkS0Wkow19Jdkbyqb?=
 =?us-ascii?Q?ggBpvxzW+XZYsPMik9dNsO1m8CawYaNkC5hukesayKIDq2RUBQ4VIXKdMnKV?=
 =?us-ascii?Q?xiBq9x2qqtZ/WVBstW9XlVfPM/UAZ0rzDuBEtHWb0bXVUEU55dS4Xd6YLGNW?=
 =?us-ascii?Q?S1jcJ8/BwNuUboTVztl2ruQpe7AjNijmc/c1tEuhDSH0gH9BZ40bzJj4o5It?=
 =?us-ascii?Q?iVI+3Y/KGjlOH6T0LZIXbt37nV60u3G6lVAENFz66NOg8U7CfJ/djPDMqEiw?=
 =?us-ascii?Q?jgx0W1PCzj4v90VurMDl++XM2RwBggN82IljEGNiTbkbynY0vvfeoqiqxqrt?=
 =?us-ascii?Q?CTdMyOmhjv1ZHzT27L7Q/0hn5xD7uXhJYQyhtGZA3eZiw/JxCaEHNEak1qJl?=
 =?us-ascii?Q?hkawpAp1uyJSYRFavakdqzXytZ4que9gaZ+Z7EhA/Yh1TzFJ+e8HH1rJow8T?=
 =?us-ascii?Q?tjkPBh7tzPo5PpelltJxKDLWS+730rgW7STLDpeoTtplbNC3omqVvMcG6SW0?=
 =?us-ascii?Q?YqZsYPKdi0gopYLawl/soa/97GDf8s1zE0DTPUR1tcPOO0BaB4KRuKsgfq+P?=
 =?us-ascii?Q?0J13xpk8v1N19Qs7Jo5hZ2M9S1GMf78nhzuGLD1B2fXCjTh7/OKHKi3tJYcQ?=
 =?us-ascii?Q?WsNgDvM7shYlqh7I7RpmYOi88RHl3lmzN3SpVX9/vZ2ZFdDW9j4fMjQbs4SJ?=
 =?us-ascii?Q?JmZhZ7EBbDi5YyhjB/Mpx79S8Mr+hXcimHqdJhTMMqWSvPS6r46pJnMQL24F?=
 =?us-ascii?Q?jEUlMgv4Ql/LBaOoN/i9jayB6gbhb3OWkCyyOUwskLEl+FpP2jngBWrIzMc7?=
 =?us-ascii?Q?/MeBM1tE2504?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?XNrhgVWou2AtfgQrKcnlUO1EhnHciFiJtRVxGmLSjRkirQfAt/X0JBDMSnAr?=
 =?us-ascii?Q?UzfWLWzXZZQ0zTmKz+UJewytNeopzjJrPS9dgn78TRyx7LzLJ07SO+ikPAXy?=
 =?us-ascii?Q?8rO43qZ4/JVyW5dv7elo33yjgFKAacnKZLN3ysUNh8nb01Wm4aEQY/VnWh01?=
 =?us-ascii?Q?+f0vko3Q5c2j9zzEreog2oANZZavsoQwI1+vpzlIkyk19tTtNKchU6+4dHEc?=
 =?us-ascii?Q?2hOHM5sYlBCeC47oR8InuMkDF8GOPK8XkyhyOOoL05J4FIE2DmOJeR/uUbsb?=
 =?us-ascii?Q?mX74uXM+RG0YFfYnxHLCHDqWgyBGtlQppaGEFBdRvW1dyTMKmUrv+tFWLiyH?=
 =?us-ascii?Q?q2vxKItuJ6F6xE4PGbqkplhhcESuqSN+eWtm37j1EDBJPPpbPNWPwqdk4GDP?=
 =?us-ascii?Q?/pVxe8FO/p9AyF8FQLocPLvomOLe1kvtPB03LFJ3fVAeqiC8bySXSti9tFGC?=
 =?us-ascii?Q?2eogl7jU0aF7VnHMyFT5l5B5DPr/ZCAfBFrg6SC18GZdk54pHqTtjrPe5hv0?=
 =?us-ascii?Q?GAJqcVhVw0I+w7LFnq8+goFIBB0Jx1GjfqK0OflqooFJVuV/oNxpvPdewdOi?=
 =?us-ascii?Q?/CgK+NE+9yxUiGpbfVV4MK8lIzXk5UOf2dEtouryWeFAaIMd7SL/WYJKu9ih?=
 =?us-ascii?Q?1OV0v2RZ/oFTC5f7rD7j2GPgHtoxXHJBTI2cSZQzdRHhef3q1tSxcFBBmIN4?=
 =?us-ascii?Q?ZonbrfQmMcNALwngdi6nKwyQw0BcA+nfkkrArCJx8D2gd5pafdU0lk9L8Slb?=
 =?us-ascii?Q?BZS48wUD+/Srz6EAZ4euito0jsc1CKwcxEFiaQwby261nXDwYbBrFm1Tb1lF?=
 =?us-ascii?Q?94TQI0+0XkXEInF6hT9TAjWPGR9b4oEUq4RZUGU5RCmZUVnC1tkNC3S/6eD6?=
 =?us-ascii?Q?7yBy3zYJEE7AOId+f9hNv/DGrZoRcxkgSRQNqMQ5FCT1EnNdX1i9boqV40jq?=
 =?us-ascii?Q?7QIq7Xvb753pq/k45lGMyI+idJUWAFBfdVaE2UFXYcIXTwy8ybPtxqUosire?=
 =?us-ascii?Q?IIqWzC8uOaayV/7ab8Tl1fkfasbwl4DhWKIGryBXZR3G+jhCQ3Jjtvb4+BnX?=
 =?us-ascii?Q?MhfwUTPPYnf+TKDpB6EpaG07LEPy1aGqGmUuTaWz9jsc6yW6aGK2wWB7DhU3?=
 =?us-ascii?Q?JUG7nWO2Yctm8rkFHvPZtjoPrqrd7YFKNxRn+9BPCbmrkiNzmLsc+RpSBxV1?=
 =?us-ascii?Q?kiZFXeoOtOG3kMN2sEAqu1ksC1/wJYsG/UT+uk57JcLJCpyE60D1MzOSksjq?=
 =?us-ascii?Q?TGUK2ZIbaaHvRUIPyKn5vUJiRhOGcxaK0ofIQi0hIiRInptBzXNWxKdx7dKI?=
 =?us-ascii?Q?5X4ASPxdv+ruCP3ADt4vEYGZZn8jxb7Kd/sJ6JKJ1vCscfBVDIV2EU5vCB8q?=
 =?us-ascii?Q?1ruRUpfSbOJreoX7KKtq3zArKMRA?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: eadb1f18-d8e6-4bbb-0d36-08df598d1da7
X-MS-Exchange-CrossTenant-AuthSource: CY8PR19MB7009.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 02:51:13.4925
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR19MB059743

From: Wei Li <liwei391@huawei.com>

A container reports "X" in its enable file when its children have mixed
states. The rv tool fails to list or start such a container.

__ikm_read_enable() cannot parse "X" now and returns -1. 'rv list'
skips the container line and reports "error reading". 'rv mon' takes -1
as a true value and reports a spurious "already enabled" info.

Add support of parsing the mixed enable state of containers. Show a
mixed container as [MIX] in 'rv list'.

Signed-off-by: Wei Li <liwei391@huawei.com>
---
 tools/verification/rv/src/in_kernel.c | 40 +++++++++++++++++++++++----
 tools/verification/rv/tests/rv_list.t |  2 +-
 2 files changed, 35 insertions(+), 7 deletions(-)

diff --git a/tools/verification/rv/src/in_kernel.c b/tools/verification/rv/src/in_kernel.c
index e6dea4040f8f..2c54a9a5c03b 100644
--- a/tools/verification/rv/src/in_kernel.c
+++ b/tools/verification/rv/src/in_kernel.c
@@ -24,26 +24,52 @@ static int config_trace;
 static char *config_initial_reactor;
 static char *config_reactor;
 
+/*
+ * Monitor state. A plain monitor is either disabled or enabled. A container
+ * monitor tracks its children, may be mixed if only some are.
+ */
+enum rv_monitor_state {
+	RV_MON_DISABLED		= 0,
+	RV_MON_ENABLED		= 1,
+	RV_MON_MIXED		= 2,
+};
+
 /*
  * __ikm_read_enable - reads monitor's enable status
  *
  * __does not log errors.
  *
- * Returns the current status, or -1 if the monitor does not exist,
+ * Returns enum rv_monitor_state, or -1 if the monitor does not exist,
  * __hence not logging errors.
  */
 static int __ikm_read_enable(char *monitor_name)
 {
 	char path[MAX_PATH];
-	long long enabled;
-	int retval;
+	char *buffer;
+	int enabled;
 
 	snprintf(path, MAX_PATH, "rv/monitors/%s/enable", monitor_name);
 
-	retval = tracefs_instance_file_read_number(NULL, path, &enabled);
-	if (retval < 0)
+	buffer = tracefs_instance_file_read(NULL, path, NULL);
+	if (!buffer)
 		return -1;
 
+	switch (buffer[0]) {
+	case '0':
+		enabled = RV_MON_DISABLED;
+		break;
+	case '1':
+		enabled = RV_MON_ENABLED;
+		break;
+	case 'X':
+		enabled = RV_MON_MIXED;
+		break;
+	default:
+		enabled = -1;
+	}
+
+	free(buffer);
+
 	return enabled;
 }
 
@@ -343,6 +369,8 @@ static int ikm_has_id(char *monitor_name)
  */
 int ikm_list_monitors(char *container)
 {
+	const char *set_to_string[3] = {[RV_MON_DISABLED] = "[OFF]", [RV_MON_ENABLED] = "[ON]",
+		[RV_MON_MIXED] = "[MIX]"};
 	char *available_monitors;
 	struct monitor ikm = {0};
 	char *curr, *next;
@@ -370,7 +398,7 @@ int ikm_list_monitors(char *container)
 			list_monitor = 1;
 			printf("%s%-*s %s %s\n", indent ? " - " : "",
 			       indent ? MAX_DA_NAME_LEN - 3 : MAX_DA_NAME_LEN,
-			       ikm.name, ikm.desc, ikm.enabled ? "[ON]" : "[OFF]");
+			       ikm.name, ikm.desc, set_to_string[ikm.enabled]);
 		}
 		curr = ++next;
 
diff --git a/tools/verification/rv/tests/rv_list.t b/tools/verification/rv/tests/rv_list.t
index 201af33a52cc..f63697a903c1 100644
--- a/tools/verification/rv/tests/rv_list.t
+++ b/tools/verification/rv/tests/rv_list.t
@@ -17,7 +17,7 @@ check "verify list subcommand help" \
 all_nested=$(grep : $RVDIR/available_monitors | cut -d: -f2 | paste -s | sed 's/\t/\\|/g')
 all_non_nested=$(grep -v : $RVDIR/available_monitors | cut -d: -f2 | paste -s | sed 's/\t/\\|/g')
 sched_monitors=$(grep sched: $RVDIR/available_monitors | cut -d: -f2 | paste -s | sed 's/\t/\\|/g')
-description_state="[[:space:]]\+[[:print:]]\+\[\(OFF\|ON\)\]"
+description_state="[[:space:]]\+[[:print:]]\+\[\(OFF\|ON\|MIX\)\]"
 line_nested=" - \($all_nested\)${description_state}"
 line_non_nested="\($all_non_nested\)${description_state}"
 
-- 
2.55.0

