Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798462757;
	b=qNOWn4DRNCHFJmEyACTrueVGse5wYb4GAfUbb/BkGqn4v51WrvcVn7AFvIzxpmudfcCY
	 6G8Oj2vAstcKXYDMzoWj0RQjdThq5+zHgyMw+tE3tawqN6QM97fp3ppYD3mpN6od/DlM1
	 X1PWeHQP2GY53HMS95iHgPhU19Jog0deOFTWA3hMWUkGpjWYbZkPCeeicFAx8EFHJqnOA
	 YscMKw2Q6REW5pvWYhl9PFMi3wSEyKUcPkSC03F7FgW9grEzCeYpe9bZdyEBmQAZ4fbmp
	 PHN3NzW93bNyRwbFxt99q44vHqmLsR4w5P/8GUwqqGCaSy7K8yxHEmw1VAOqpLGU52w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462757;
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
	bh=OWNTUrVDfUK8x7z0a6WDItjtja3ijvNyTy6wMTRJjJ8=;
	b=niQu+i5BeYuEilIWY4IcBKbIEFhx/BTuQkoDWVb1aRTBot9/Sr+UPWIz8Jnc+J8IFeq7
	 2RPOSjj9W65hFS3KX1X+LRUOCdLFFyX1E6jY3hX/6aj5bHfwr19J9ZwAPm/1pD+/3Lmqq
	 M6EBMqgokIwL+MluXaq1QTnEGTd/si8nlsGRX6BJUJ8gKvBUlS/Dy256kMkti+D0uppHn
	 jT/KW/uI0KzBIzj2XJ47GWwRCN8JeoPn3GI7VpHuEWvAyPuNZNOLIEXEc4nPdnijCW3/l
	 OBQz/ohdZ+T2vzkAKnKYM2tLOcLeciDfEeHed0U8p8tVopOYtvBUQgTmwVHyu6CbM/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=YYEJDNSY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.83
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazolkn19013083.outbound.protection.outlook.com [52.103.7.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20AD4606A685;
	Mon, 28 Dec 2026 12:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20AD4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=YYEJDNSY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JcInEGRTIAFLcBUBa53wPjV1Sa6bp6TR793z/gX1Yj8/ClQSq4vkTawNVc25JYKS/yYfEplzBZMEU77EfWJW8fiF7Bt1B1974uJE7UzTjIe01PvqukH63h7Wpm/Tenq4RFJzHzbFMoSNWHQbS6w4i4G5nKWE5YyEBs+GthVV6VKwyN2IBmU5u1WujPXKJzXGNtxhx7Rk39jSTEu7T7cPrilJ8W0OFJy0mqPhkWulvAM+3okY70jVHbq7YiqMOY5yhuJz8ECrXAtmTWmQ/88hqhAADJefASuWOGSfPUW09ieeSqzceCCua06xuz3fNfeJWZSHpjwdFURdwm4+2XYC6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OWNTUrVDfUK8x7z0a6WDItjtja3ijvNyTy6wMTRJjJ8=;
 b=YYz6A728Whp1THL7En7cXC1gR+wlvq9ZPtkROfX9gm23dR/uwsPnTzPndsEebfG9fJUJWJfoIXL0OI17ZDWzxOe9FPfleUpkHBFBz2QVMLbKpc83DTLJO7rPx7IgJi2fqikiuET/gRILmBGVlVQAzPHRuIsMLTM/aJ5hbeKijEAcRnKnx/z/aWK/a9phDShKo322Hy3g2Vf1TlEB2LB/3ny2JkxJJqidMQUPvzvJXyrrky2AU0oyCFBPnByQztoZd770/8r5mE0VzlQO0oLCu88kjp8GMmf+KKTSrnjZ/SHVO8vbPvJW3wL/6cmYb6UQiNZ0J1484DkDlJZzzM921w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OWNTUrVDfUK8x7z0a6WDItjtja3ijvNyTy6wMTRJjJ8=;
 b=YYEJDNSYXOK5mXGiAd25jaOaQnhztmGefRheme2nduPBgk+huTOrLJk4oh7Bm3eTh5w4E9jmD/taUCOhvTGuTBiYhzJfzxOEEeCWCGCrmAgZSBXbjEOZSdyLzpx0U9Thx+9eK0B4ULmN7ysOlKBPvz13+nfxUdkK9166cFG8/zow2ydf/fn1LcGRxqLDsGy88mQe/V2V/E+ZRMQxsdjIHwpJ6bfoMLuYy4ph2HLNJnl8oN2zkG8k9gwMYlEclQuVM5CVuuGvaHFYeSJT3IU0dc1U00Gpse3C89HcYdXyl4WzBpg16dYBaw+TJxGkb9IXzT7pZepUnQH7J5k2oHhqBw==
Received: from CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
 by FT1PR19MB867036.namprd19.prod.outlook.com (2603:10b6:170:55::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 12:59:15 +0000
Received: from CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb]) by CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 12:59:15 +0000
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
Subject: [PATCH v3 6/6] rv: Do not send the trailing NUL to userspace
Date: Mon, 28 Dec 2026 20:58:25 +0800
Message-ID:
 <CY8PR19MB7009FAC441E7514C0107DA1FB722A@CY8PR19MB7009.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CY8PR19MB70093315D7763568F917867BB722A@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093315D7763568F917867BB722A@CY8PR19MB7009.namprd19.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SEWP216CA0136.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c0::11) To CY8PR19MB7009.namprd19.prod.outlook.com
 (2603:10b6:930:5b::17)
X-Microsoft-Original-Message-ID:
 <20261228125825.324982-7-liwei1412@hotmail.com>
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
X-MS-Office365-Filtering-Correlation-Id: 7742094b-d98b-4f5c-a1b3-08df64e26032
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|55001999006|16051099003|15080799012|25031999004|23021999003|24021099003|5072599009|260925184616899003|25010399006|41001999006|8060799015|19110799012|51005399006|261223233016899003|40105399003|3412199025|26104999009|440099028;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?CvWQPhUBMPYQAUsyfebtcSKlvJwDaeNXeI3rY3FbFssqyWG7e4p+05PTwdSV?=
 =?us-ascii?Q?sX8ksrvRBFGj9oTzwbgwKeZhvaivikkiyl2QNPZO/zfU5i4ztMPERTZrNWFU?=
 =?us-ascii?Q?tzINL5HtfSfINqU+NQjliQ4b1VajA5Sj4zTGhj5Y5Z3VCtEC9CBgxtF/zFNa?=
 =?us-ascii?Q?Br++vKDgNasXeygpSbkirqUl59CM1mjRKq/gT2d/dLf+bia1RpmdZy4OHlO4?=
 =?us-ascii?Q?peIT29Bo7KU55dHvqYawaNEwbu7TQ6gIOV32WYn7RgLf+WqoBYRDhJZwrZ69?=
 =?us-ascii?Q?qNEnKzm9Dkv0dUn4xTZrh4k+SzufMtbGRpWkyT2ZCof0N1fxL5e3qOPerjhu?=
 =?us-ascii?Q?wLyi52OsKnrzOgr583K7rxCuRxmyDve8qbx2LQeOmNzAz5psigzZgweA5ytA?=
 =?us-ascii?Q?d9Qn0KBpxcfkHPl3f4ArYanebFankdFt7U8JqPmI8oYY3+c/UPAFW3FEriJw?=
 =?us-ascii?Q?rjNNIOsZ7FfTFK7SAi1LldJEAdiHSEPKUVysrmL81YN6ihjbivg0qDbtRK67?=
 =?us-ascii?Q?GUyvFTe1MOBJBeSPO2QIIGOZxJArCvpiwKDOn3m1MPz5mJ/2TX5iKeht8fa+?=
 =?us-ascii?Q?JIgBacg/tDguYNq9x/Yf6nkLHalCZC+RV8FTyMGOCYqEncHHHv0hj2nORM9W?=
 =?us-ascii?Q?/doxeLdiPeufiHg5yCS0bqdkCESrpHwINNuctAVH31TWd+ESJbUiMNnODLlG?=
 =?us-ascii?Q?WWYixet99XAPc5KLYfOO4ehojGSjMHJD/6YMV4hf7CEtJ3xaic5C0pdRaX4N?=
 =?us-ascii?Q?f1bAAI8fCFFjRvgW2ha5TWwLrvtANkM+STszWowzaNXMGMXePxaOUq7XQUF+?=
 =?us-ascii?Q?IC8ZVfKEpPvMHGJKRnID/XNm26sRKpOKb8Ms+vHGivE2tyf4oGk8pkZ1KUib?=
 =?us-ascii?Q?xxL0qJymeJnk1MtH8IHHEhfiRvjwXMZnY3DRNnIMHAhD6Qyz00kvKD7qfrGF?=
 =?us-ascii?Q?i8R+/iUpZoWN5hL3jrNzuLlySDHmUUGvQj1KF7tgb9+OpBCI9gGPFbbKWJ50?=
 =?us-ascii?Q?V+XJlfc2Sf1SFRnyDHWDWylbQfoRkKUEL9VnCCbk4gDSct0dnsf6PgHGDfuX?=
 =?us-ascii?Q?E8CrcwMU?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?v0MupADnE3cyDj8NScwH4+JItN/XX8B+gH3tDUi6nRMm4nVPWYWHoAK0lLhC?=
 =?us-ascii?Q?wqSmAdd4jFn9RzrNt4IXP6vcoh3uqcDq5KKDcBJMCyPCAzmf7M3VWYTkaHPJ?=
 =?us-ascii?Q?C3YNCkrvmmld4cc+GVpviuEw69O45TMXv2M4f5Jg7x5vpeMMs4uYkgIB5/Yw?=
 =?us-ascii?Q?j51Dg0HzPDiS2xvYuu5QJqqELGvx6JZ3U7j9Za7zcvneXDMhCyKqZJ6/4AD7?=
 =?us-ascii?Q?YdkFVTnPD7HQpFg0KmV5VYenwDKpcSc1iybyJ5dLBzSCHlOe5IK5JH9+Mbkx?=
 =?us-ascii?Q?x9K1hUYz6t+7pId1Ns7wa4mLuzhVcPlQ4ZBEv42rXblzqu/6RiWi//GPtBz/?=
 =?us-ascii?Q?8KKffaTP7Q0B12Rrf1JP5fPCiP4GRSVTnyqQ0yJMfH3ga2LB5dsMVm2+SYrN?=
 =?us-ascii?Q?NuYRHV0HxHKJBFy4rxWP3UPfaZTpXX7Yg/m7T8JUIOY4nIXn/y88YrcGUVrG?=
 =?us-ascii?Q?jcjGYh7BmLXkSPtsX2Jl3p6Ga0j5qb9SOfvy0rb0gxExaOUqUMuDReir92ih?=
 =?us-ascii?Q?tEUtQLtxL9JaiKtYTt9Nf92tbg4Ya3rFppi4p0UOo1koDBiMAqth5gEVIRQ3?=
 =?us-ascii?Q?pXNOu+/13WbIE7CMPHsuEzlfRpjOHbWrRdQ9y12XFwqEnLpM3XVpNmwocaq8?=
 =?us-ascii?Q?0FPxEhn5qwUTfb3q0NaCa4qi6ajhTnEvAdpxcUabOTqA8Eibhhbb/oLZ1enE?=
 =?us-ascii?Q?CHL4rQd1011LoJNezC7roXK0MBa8zHzmRrAwuoU2Sv0Vp+eFNyBgJbwn/AjZ?=
 =?us-ascii?Q?ZPFMw7qhBWRSQVQ8quxxfrIU4c6Fvwdw34BoV65F5aEEW0qY3zcdCMusk0Rn?=
 =?us-ascii?Q?PFQ0UOYev1TVrKA8dMWFuVFn8wcPWEBRA/d9kiQkJJ67+zDtMR0TnELhjmvv?=
 =?us-ascii?Q?91cHhUUtbWQuNW73Z2tr4dtYvOVAYSK5PezSTbZL4CYQjGnKhJ1RxNaMUhZC?=
 =?us-ascii?Q?RPwE3oIe8yCeoizSQh7MPhsLuwHvDepaKoEzIHxo6+j8Ulu48vqWriT7mUof?=
 =?us-ascii?Q?iIqLnZgBZUiSLU+xuHQ6+FNqsAp1HUpt5LSoAccqiWm+MqcAGvOvhYzy1YN3?=
 =?us-ascii?Q?aByqfZxWwx+omenwneyxLxCgaboOrbPburtRxmOezBICBpAYdZBgpMZS2KF0?=
 =?us-ascii?Q?yOAP3U3ILRPhk4DHsOGhhKCehzrsWhzUgZOhyynH8dDGsROxxxNn4scpYn+s?=
 =?us-ascii?Q?/DKiDY7Lx8TWq6Vtg6HQ+wum41Pqk7tgddqnLQLCmyCu+g5DID6qJyvJhvrh?=
 =?us-ascii?Q?+H2wNix2WYSzHHPX+k2Y8Ka3/nV/cKXmjXN8+6mBPU37HbaqtM28clOQInBp?=
 =?us-ascii?Q?6PgU2tlWuEifC0xUacyNd5S3+suqIeX53fO3Bz95gEh0Wyx6THA49DKt7hPg?=
 =?us-ascii?Q?RvDh519S2V3KJ2hiteTQFXt2WhrE?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 7742094b-d98b-4f5c-a1b3-08df64e26032
X-MS-Exchange-CrossTenant-AuthSource: CY8PR19MB7009.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:59:15.1616
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR19MB867036

From: Wei Li <liwei391@huawei.com>

In the rv module, there are three read handlers that pass
'strlen(buff) + 1' to simple_read_from_buffer(). The terminator byte is
not data, so the read returns one extra byte. Pass strlen(buff)
instead.

Acked-by: Gabriele Monaco <gmonaco@redhat.com>
Signed-off-by: Wei Li <liwei391@huawei.com>
---
 kernel/trace/rv/rv.c          | 4 ++--
 kernel/trace/rv/rv_reactors.c | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/rv/rv.c b/kernel/trace/rv/rv.c
index 0c41c4b4890d..1a76d3b2272f 100644
--- a/kernel/trace/rv/rv.c
+++ b/kernel/trace/rv/rv.c
@@ -438,7 +438,7 @@ static ssize_t monitor_desc_read_data(struct file *filp, char __user *user_buf,
 
 	snprintf(buff, sizeof(buff), "%s\n", mon->description);
 
-	return simple_read_from_buffer(user_buf, count, ppos, buff, strlen(buff) + 1);
+	return simple_read_from_buffer(user_buf, count, ppos, buff, strlen(buff));
 }
 
 static const struct file_operations interface_desc_fops = {
@@ -707,7 +707,7 @@ static ssize_t monitoring_on_read_data(struct file *filp, char __user *user_buf,
 
 	buff = rv_monitoring_on() ? "1\n" : "0\n";
 
-	return simple_read_from_buffer(user_buf, count, ppos, buff, strlen(buff) + 1);
+	return simple_read_from_buffer(user_buf, count, ppos, buff, strlen(buff));
 }
 
 static void turn_monitoring_off(void)
diff --git a/kernel/trace/rv/rv_reactors.c b/kernel/trace/rv/rv_reactors.c
index 7119dd07cb4c..01453d47dade 100644
--- a/kernel/trace/rv/rv_reactors.c
+++ b/kernel/trace/rv/rv_reactors.c
@@ -385,7 +385,7 @@ static ssize_t reacting_on_read_data(struct file *filp,
 
 	buff = rv_reacting_on() ? "1\n" : "0\n";
 
-	return simple_read_from_buffer(user_buf, count, ppos, buff, strlen(buff)+1);
+	return simple_read_from_buffer(user_buf, count, ppos, buff, strlen(buff));
 }
 
 static void turn_reacting_off(void)
-- 
2.55.0

