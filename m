Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798462754;
	b=ot5oRbRl/Hm5YNqnUZY1jthw2GvLptHB40MrIbPZshnOy0bBQVZgrnATa/paEO9oN00w
	 BbLhRKIu5NRHvrLMCMl8V4yhmYcZma1vVr5sogh/va36ZRAUamGhMtvwOD7es1k3SCb3e
	 2sJ0zMR9f2ZXrBb7rbOn0jX0BGkEcmCfzTsDXt8q2zZBgur8DhbCppVjmQ/L4izpXq7JV
	 gjFeiLtCisY6m1vBWTitL3Xo3iCb0AVr8xZPZa3ji2ZOCWb7dc11NtdJ6l8g+f6ysJP3a
	 IIu3fG00VS9LcmUuXhrhiMx4b1oudWLKv2hMiQkdqKWEoiehMSd3nodqCGzmEaZnm/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462754;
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
	bh=tThx9NqDIfc4LrtfkgKRE8vRS2+aHtEAaSBQT96eNc4=;
	b=XAAtbXkjKzFTXPpf9mehQbInaqyhF0wLjiR4wMFQG3O0zM55o7udJGTFCom98g707cIT
	 WnZMlwFAUQ/ZdlBGEtsL0uSYTZetI0MVgTKBzyv+aWcUPYnGwJ60mTNiR0aSyystIbFW7
	 owoXWevMt92LnlYVnPDdfZHs/79RDXia5nPpOc3TTNll5amTIIhgNjlFBPO1fPsvzV0+K
	 tNcWa2rayLftIo2cAP5csbs7w43Y7yi9VIuEGsAPSrJXYmPPgPGAsP4aIuoZ6xI2W+bpF
	 77NdDG+FQsWtp1LxnTWmxWk2oQl3CrSFiOY0E+uxXAvp7C9D9aYPU9d6oVCbMySGlPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=orqz9EHL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.17
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazolkn19010017.outbound.protection.outlook.com [52.103.13.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CD0606A68C;
	Mon, 28 Dec 2026 12:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26CD0606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=orqz9EHL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dWMv6zcXUnOnIbVL8Yx26xlpSowYtkEpboIP8uiaqPobURGl/+Mc0UvZDlfoKGTOReO67fC8mUuGctB/K+/2hvG4l7g4N7Gq+0BUrnen79vEIadJvO/59XlyODnPO7cC7FWLWNY64gMz1NFz6KjNNFiURVKFvkedPC3N59xnUY9jQ+enOqbs0/Z0qJEG0Tyu/k4n4K7iGRLLcvPcvRJhNTa5I68IXozWwessYobsbGEd3tkcyBoxIt2PAv9zDjX3QWLLeMAyFFsFnA4RPIxKKr3evLxfY0iH+BDq48byhjE75TU26mWjBpD8UnlvMB6ppHbhZGm9ax1/Yb83BNSjLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tThx9NqDIfc4LrtfkgKRE8vRS2+aHtEAaSBQT96eNc4=;
 b=BimZu1e2Wl1drP4dDWUy4TVvbiEBqPB52Qob44fR7/tFTLgM0y5GlwA7v96P3GmniQyFccu0gkviAP7W96YZKn0C8HIyJulICQbIzOUsoDQ+JWtqLgRojswLbhwrgeMzZjFZWQC5wt8RvFrn09GokREET/2uSiYsjzVIvZsFVCE4eL2FBdTPZFD/FpEr/c8K88uE7XAYeQgX4DfNn8gfNWabAToHvJF7aD1TShiGaZsDtXul30w/DHOIef7JdywtjWtarQ7YN4orTcaQVw/i/+qVcQbL2dgZ6t7kM8mhhg6/Tx4nWm4E5blHPXJ9Ge0gQrsMxw8hObjo9hYuEjHZ9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tThx9NqDIfc4LrtfkgKRE8vRS2+aHtEAaSBQT96eNc4=;
 b=orqz9EHLAxbTQ7OduMNbz5jDhF01v6wy/a07k8QWowC0BQZr+h0VsU7lh7i3IxK0r02Flf0pUNdC0AFOXb8GJupP0bceMhff3e31sZvFXyq/UMSdLIpTvY3PnxgF2adFEB2D1kCaT/84qAKgSHI7m+a7ZtaT2GV+9u6remjOeGLmjmlpcsvimTathsYtpL1qdvDkMYdH5GM7PUyiTGc7TFKr0SBxEr8nKHYDq57IFH3gt07TSJnldhEYzct4iFSUSPd5M620J1/qsBNl/XiBo4Q3iz0jc2zuzfx+TY+x3oasah1D6lpidokOQYx69mCp2fqAnkwucIe8KRkvJmc3jw==
Received: from CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
 by FT1PR19MB867036.namprd19.prod.outlook.com (2603:10b6:170:55::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 12:59:11 +0000
Received: from CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb]) by CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 12:59:11 +0000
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
Subject: [PATCH v3 5/6] tools/rv: Parse the mixed enable state of containers
Date: Mon, 28 Dec 2026 20:58:24 +0800
Message-ID:
 <CY8PR19MB7009FD4466430C0379A32E2BB722A@CY8PR19MB7009.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CY8PR19MB70093315D7763568F917867BB722A@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093315D7763568F917867BB722A@CY8PR19MB7009.namprd19.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SEWP216CA0136.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c0::11) To CY8PR19MB7009.namprd19.prod.outlook.com
 (2603:10b6:930:5b::17)
X-Microsoft-Original-Message-ID:
 <20261228125825.324982-6-liwei1412@hotmail.com>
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
X-MS-Office365-Filtering-Correlation-Id: bf7beecc-64f9-4eae-7dcf-08df64e25e23
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|12121999013|55001999006|16051099003|15080799012|25031999004|23021999003|24021099003|5072599009|260925184616899003|25010399006|41001999006|8060799015|19110799012|51005399006|261223233016899003|12091999003|40105399003|3412199025|26104999009|440099028;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?iSYZyq7eM0nMo6X9MCtXq47hgSV8gfCVkdnrUq+BW0OB1WgzRrWz4xpvVnPY?=
 =?us-ascii?Q?jU+qJ0bK7f3ka9WEq3f0NCUq2CWYVYBRkjLUkNCXi1/sY2V5dTpyXbiVuUtW?=
 =?us-ascii?Q?Yg07haJhB9Lq0+ml60kT9+oqe0/WDFPmpr2sIpCX1xEWlxOxugC4X9bJwT5H?=
 =?us-ascii?Q?34ElrRg7QgzRLXCEmQ37XnhVKhkyvl6c6udO9mm64Tl6/LoL/gb7TeTTr0no?=
 =?us-ascii?Q?fKg5Z1l2I9lEsluBSKY2faoVGkDxj0Qo0eS2agqUbsY6H6lDc3sJKEKodlB+?=
 =?us-ascii?Q?kujhJe4H8rgSN5HZA8vZVLthR0WAvPZpRlbPPrqScnJLbKUZqFJqqA3Lplc8?=
 =?us-ascii?Q?F9EkrCWvrI90ZNfvnZ8MYjHG1JADzy65ZPXriT3M3lkVF5JCGzXnH5Ru7+uE?=
 =?us-ascii?Q?S1M/9God8LZr/QIsrro+M5MuCQro1IY1b4aTAopjVnLAKAECEbt1iWZdWDTa?=
 =?us-ascii?Q?g/QaTcR/UVR9z6vg2vYFfxRww9HDzng54EDW6t5WDYpFwiV150DzFLb7A9xN?=
 =?us-ascii?Q?0oR0RFyCbQUkM7CXAN9CWfIBKldQgUaudr2Y6iou0v9mud9CsBXZsGPHLpJ8?=
 =?us-ascii?Q?gM+gSkm+yraeJzUjT/2bctgkF7g06phSE/EFzBZhSBVTcuWpjNuh7gN+AX46?=
 =?us-ascii?Q?IRTdEzesYeitCn4L61gqdDDlW1ulYhh0l77sKxmg/Y0PYrvJVIPc7HBymdlM?=
 =?us-ascii?Q?8prTMEzc2gL57j3sQTOFSJJGntakSRd8+N2NZ0QBlALhNEBpiKchh1/GA6mv?=
 =?us-ascii?Q?0c8Xd5TBpaDrtUWaESndKtdSmDtOJokGMENZ97+HAtvmXRo+kHYqQNyniBmh?=
 =?us-ascii?Q?6HLAAFOzP+sAACS3jzG8ZnLI8sDss6v01i0q0uEdC8AHA2YkmUc+SX2cS/1A?=
 =?us-ascii?Q?6d2Qy3KVaBrp0LLKt6LXi32hQnnJRb8shYPtQ8Oy3FXB8J2EtIXRlsQDbIpm?=
 =?us-ascii?Q?2qzIV3Vg/BfBwKGgjQ8Jsj3oqHrcxqbITpsI23J453r0siDcFU2qtAkK8tnT?=
 =?us-ascii?Q?GEzGKgi27en7c6d2mgrfd7Qb89tLXPREOZZ+Oo/LxPrI8/Q3+3VblkvPut1I?=
 =?us-ascii?Q?q7frCea2E7DUOg/l8YlOiHe9YiTdSUyIam2QLYdtH3q+7pMLZA716EJtaHwx?=
 =?us-ascii?Q?k6WM4F30D0bj?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zgJqp9bWaq4TbIyyQfwDWnokNN2T/kY/IZ8eqE4Ei6V25xsSN2dSnMhs5QBb?=
 =?us-ascii?Q?+lsu0Qk8lXLEfqTiO5JdeTjfog/KeTSP6l1Y/+x7zBYfWDEPa+lckpzOD36o?=
 =?us-ascii?Q?LO+G3ZSimCDqbukQvK7nceM6+Uhg3KihMhhXb2yKFuknssg4s99s6PV1oF1k?=
 =?us-ascii?Q?bcbKV2Pp8Z/SQFJoBukR9UYkdjEXltwwl5VxhZQwRPEstrf7EjR1ugZyMz2+?=
 =?us-ascii?Q?76ln4fC5Qw2+oFCWjGU5TbgzqlWMBLRbAfk5BDzG6w1CyEkHUc3bDyKzP1tE?=
 =?us-ascii?Q?HyrmWCy6xnbmHJwf4APWoV2/uTKx1lf8lZTwK2IT72EEUcTxriFbQYOvYQ6y?=
 =?us-ascii?Q?aOHjLyjiJ/xH9ZGU6rwAyOCk0fTTFKfff9Fl/88KqQq3CgNsBHVwFKWQV6nT?=
 =?us-ascii?Q?sIktiBWqpDlnQeaX91YLNAghHfQhHSY/iA/tj6bvTZQF9Teu5lgQqUKe9Bza?=
 =?us-ascii?Q?VBJjo+UK7BP/BMAzf8oP/F6rMUne/Pv4JOy+i54bsyC0uu7bCMT2L5gTu+XN?=
 =?us-ascii?Q?/kgfB/ihNvSmFCNS81nbpUMTY5cmGi/Ci7lSTHhQCcpNYiKmU2WJvxrlmMQY?=
 =?us-ascii?Q?k+xcHWLO6ahaDAVMY+Xo6m709BUg6QpcafAiypK0TvkJWOv6cIpQXwaYkanS?=
 =?us-ascii?Q?d6gzWuu0sY4KtHnXY/wSXHTNwSD4y1dR3FM+omOEs6bdaALt4+SwRzrlitYK?=
 =?us-ascii?Q?Ibcc/xZwGvsauEDfw3SgR0inAOgu5OAl4WLGf6gy+F/HrK4Xb//sbc2GslbH?=
 =?us-ascii?Q?LVgsrHwDdFDD/eOrTMNT86U04M6EkBidhpdZF6AaNWsBXyoZcEUjiKni95w9?=
 =?us-ascii?Q?bGVVo1NvWb0csxrqIaP4fhazksNT//hMijWtJPG1pOvYZG6u+Z8G4kyfIeE4?=
 =?us-ascii?Q?VRY1BRgkro2JjRr23uC29eXPnzXJsGKHVYRC8WAwZhbIsOT7GDYd4fHLfvE9?=
 =?us-ascii?Q?7cZiVcKY+FqN2v9SfDnFTillPRC25B7K54gYRUUBFSNW+uMmSz0wCmI35B5s?=
 =?us-ascii?Q?VWO2G8hM9CFYey6DH1FeSRgCTQJN7lKkz1KTXqAySuvgGGLn5uAKhdr8Svfx?=
 =?us-ascii?Q?DXefkb/+59jqqC2kZRIQppdvj4lcK2W8WYYRX2ZGN2wmTPt+ekgUVJRFLOFe?=
 =?us-ascii?Q?xPoUuE9GTgBe123MFmL+2eDbBm+DojFSse6rMY8VybWtg9BBdlqici1U4kcJ?=
 =?us-ascii?Q?8Ro9aRSe8jABDAAl795hX5ETo1NZL+k+2f1Ht2+RbHCUES3VZC4t2cyu3NvD?=
 =?us-ascii?Q?Wjt/1tRl+vRZWF5Q0VKXp6pBjzNjcQsTJK1gPWB8jrveiUoqaZd0/vxJaBEY?=
 =?us-ascii?Q?KWskGNJetn6tPPhwwTLwOlZSGFWJmhH+7t7C3hE/OObeFkGO/kX3R5fJPCZt?=
 =?us-ascii?Q?qHN+VxnNYAHMFSuwFI24A3N0sOp5?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: bf7beecc-64f9-4eae-7dcf-08df64e25e23
X-MS-Exchange-CrossTenant-AuthSource: CY8PR19MB7009.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:59:11.6870
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR19MB867036

From: Wei Li <liwei391@huawei.com>

A container reports "X" in its enable file when its children have mixed
states. The rv tool fails to list or start such a container.

__ikm_read_enable() cannot parse "X" now and returns -1. 'rv list'
skips the container line and reports "error reading".

Add support of parsing the mixed enable state of containers. Show a
mixed container as [MIX] in 'rv list'. 'rv mon' interprets a mixed
state as a true value, so it prevents enabling containers in the
mixed state.

Signed-off-by: Wei Li <liwei391@huawei.com>
---
 tools/verification/rv/src/in_kernel.c | 41 +++++++++++++++++++++++----
 tools/verification/rv/tests/rv_list.t |  2 +-
 2 files changed, 36 insertions(+), 7 deletions(-)

diff --git a/tools/verification/rv/src/in_kernel.c b/tools/verification/rv/src/in_kernel.c
index e6dea4040f8f..19206c93c0c1 100644
--- a/tools/verification/rv/src/in_kernel.c
+++ b/tools/verification/rv/src/in_kernel.c
@@ -24,26 +24,52 @@ static int config_trace;
 static char *config_initial_reactor;
 static char *config_reactor;
 
+/*
+ * Monitor state. A plain monitor is either disabled or enabled. A container
+ * monitor tracks its children, may be mixed if they have different states.
+ */
+enum rv_monitor_state {
+	RV_MON_DISABLED = 0,
+	RV_MON_ENABLED,
+	RV_MON_MIXED,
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
 
@@ -343,6 +369,9 @@ static int ikm_has_id(char *monitor_name)
  */
 int ikm_list_monitors(char *container)
 {
+	const char *set_to_string[3] = { [RV_MON_DISABLED] = "[OFF]",
+					 [RV_MON_ENABLED] = "[ON]",
+					 [RV_MON_MIXED] = "[MIX]" };
 	char *available_monitors;
 	struct monitor ikm = {0};
 	char *curr, *next;
@@ -370,7 +399,7 @@ int ikm_list_monitors(char *container)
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

