Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216668;
	b=aEt6/JjrlkrAnwYsm7WTo7RjRtV44WpxH6rBddYbrwedsSWrE5lF0nONSdTep5ALx2Si
	 bMOXg5wiAxjcIXgWg0BrQoUOdO6UM0OOuA7YxHQMfjAE30hrQXz2zw06mMcAAgOypOD3p
	 +EUPZIjoqyQSt0hMrgozzLwf5HnXPlQiZJ6XY9nOwTk4l2iOtKyUxNc06UpYoqJwCkyu+
	 7q1+/YeOjHe0e637mCBS+vSvTNjiKMxXFPTmH8tkbyEqrMMoaywhGSzmpPeZUaYCQ6jvR
	 0jEnSQO2wWg5DxUPpWrQqvWPEpo6/cdUq4Nl1WiIKc22459DK5qELz2jJilCUoMYYUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216668;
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
	bh=ohbyCfKnt178hKJo4KrXPtHBx8Hy203L49rWQCGGhRo=;
	b=ghi/Gc3uB9DVALBYNS9zjip39t9u82ipOmtpuXY0wBi6PHWpbCfhiOvi/wWLK+xzSvgW
	 gJbyBaTVVBvI7+hxFWjADKuFxYt24lN/FJeuWXuAgZWbvX7/dDTcH8p/8qlb3XTjp3pDs
	 VVdSP3UGxg9cnVnNZ3BjFdHP/xwwXheO/k6mzgNiqIkS+rwvLrB5g7IlrpGCnuKPwW3cs
	 sngns95YhGtsnp2WTTPyAf2OAnvTMMzZ3Zy85agK8rUxNONLwKyLNvAd9jS/lLbnoV2h9
	 L4vCQCoMM5dEyC+sy1EX4zDQZf0MVqArDYObqE+Rtlh1ujSzsb0Nr9056ciLQ/fnyPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=MgxOnEoX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.71
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazolkn19013071.outbound.protection.outlook.com [52.103.20.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FEE7606A31D;
	Mon, 14 Dec 2026 02:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FEE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=MgxOnEoX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vTTct+hnQr9bhs1+MJXIYJbjRzAzNOxOJHh0Rfcele+/d8bEqpqIlYqMjkAztwEatdCQiMKJ3DSK09jQY3Gb1r1WclvCFjZFWEMAjB5JiQKlo/xmJDqH6Rm+VbdMZDX+Uks0U7ZlkdEp75zEmeCJCw5pno+18XP0cYNi9jb37+kZrryxPV3uv8t/rQikSvw7L18jikPYCteMqGMzkhZEUx50s5F730yJYJFg39z5+izAa6lJFPWQTNwmoYndip8qMMcfjeiCjildDcBybrhf/LHSHCYg3aUhv6fu1ieoIFL4lkLDsazkQzVZjnUDFjVGRB7JQhRqdv3RwbrYWH+L0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ohbyCfKnt178hKJo4KrXPtHBx8Hy203L49rWQCGGhRo=;
 b=h5DGVN7mXTqxnqphh435zdE7+w6sEIcY5RbI1hPHljTGh/7YvNKGRKHVlzIT1kRavXquCDlybOQjJp87N7E/mSXg4EzxwkcQ8Uj7s4s7ocsdKJzYAsVYnE1K/CzoW/E4MkiQvuL7Bur78mmOw0WRbYCDK6GGsHv2tzrD8mOoZxY1+pisXs/VB9ihfNp9I+I6AQTnzQM4Nklnxhj3aLOv9U01vqB7fbSCok0CmHfn9v30838KxZh0DdNiT61dn2pZ+gNm0DbgmT73kL3uVmxvIsDzVbE+AkZk8JgA5GkXP7S83aq2sxKYW6X3EpQDV/gG02APo03EpoRna2ESmb9ROw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ohbyCfKnt178hKJo4KrXPtHBx8Hy203L49rWQCGGhRo=;
 b=MgxOnEoXxbfcRXUsonrdwt2RAxOTibYoaOuQaEVjQcFii4YOIAHEeLViVvvXWyhgDUlM/NBW64yEwPfek3cbnP8H9/iIO77cKeSQE9cqL/eYUt571YBkfsf4gML5pJiO1L7fLhDQJj59kgA/zNWFcF4Pam3DWLrjMfpXA/7ZhHBpmrgifHy36dQnhcN/wN/gzBf1r6ZQ0u3YbaABnrh52ypeuzYqjpGzIadgGXUN3OFkZZQPZQlNdnbgAapZdP39faAM+tSMkxB7X0NEfMCr4Xe0PMhMRrcN1V6XhGc0JU0ov8+Jsf2rsdo0MdZ3zd1PpQAFJifuif9EBHMHJTQHuw==
Received: from CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
 by LV9PR19MB9157.namprd19.prod.outlook.com (2603:10b6:408:2f4::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 02:51:05 +0000
Received: from CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb]) by CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb%6]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 02:51:03 +0000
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
Subject: [PATCH v2 3/6] rv: Show the mixed enable state of containers
Date: Mon, 14 Dec 2026 10:49:54 +0800
Message-ID:
 <CY8PR19MB700992057F5C198A2C2DCD4CB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TP0P295CA0044.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:4::6)
 To CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
X-Microsoft-Original-Message-ID:
 <20261214024957.538737-4-liwei1412@hotmail.com>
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
X-MS-Office365-Filtering-Correlation-Id: 6232f8cd-e058-4661-e2c7-08df598d17c0
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|19110799012|8060799015|15080799012|51005399006|25010399006|55001999006|260925184616899003|24021099003|5072599009|25031999004|23021999003|41001999006|40105399003|26104999009|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?1mO+miK5A16qouo6Ughlpq9jw1lZ8OFlPVqdbcwqqXwn767YLIf4M8K+zPNS?=
 =?us-ascii?Q?FOFjguAqthR7Y8bm7I3+F+gOawQiwUKgR/Puv5nRYaBHULXkQdZKK52TG5sT?=
 =?us-ascii?Q?mBlD+/qP3eG2o+yYcgGV0H/uDAO3263YUtyU9129c4P/W6daRbNgQ4NyjM8s?=
 =?us-ascii?Q?rK9ybJAEBQxK8OxOc0TS6LOvD85GuLWFFc0bi0GqxFdV4UI3bra89p2MWZKQ?=
 =?us-ascii?Q?Nt5YvbU0qwWoTHyN2CREdJBhrJAI7J6Tb0jyisfh0+cMcaR+Hg7XNjSlbZyO?=
 =?us-ascii?Q?IE+KZ9V3zlQFOeJBxtnL8DIzlXlwfEkwkDzjQttGlDiFdPv1aS4kUaqE7NNN?=
 =?us-ascii?Q?0mSH4TXHqLFdr/SpS8S3DWEW2fVBvs8CAGLFfax1W/5PrZicR8N9Mqsrpy2w?=
 =?us-ascii?Q?wnmZyDvfiPTK6l647U/pNDzeEJ45r7g1EhNi7KuNWtMYBF4+zdZVaMJoDVoR?=
 =?us-ascii?Q?GNZ1oaiHoxW0xAcBen7qwHu+xGkEidftz/9+JWNsaB9lT1JvwA6AqvhbSc2g?=
 =?us-ascii?Q?aBbz/2v/hAmftTuqb4evZ2CtRuoZeBkgpHMYQMwIg8Jtq3BsVDvWCRUhWoFk?=
 =?us-ascii?Q?c08rbSbyeqku9PR6St0y4t3vkV8Fh/y0KYEmq2nc29uCAL3L4fYb1vK26uSI?=
 =?us-ascii?Q?OkyxxoKtHgf7Ck/F0QDqSWb8+5E7Z+jiOw6pKQHQEauU/R5uLHHXCrrDL/+W?=
 =?us-ascii?Q?Mn93S/HcaTrwJQipomvphWRqAhj9Veuc1TSnXQRQkO380r6aiPaDOPeH0G1/?=
 =?us-ascii?Q?gN0HpUhzMxQnO6j58pmWLccyjk8LMfYghWmUvmmagYZ7TGeKONdIfvbYTiCX?=
 =?us-ascii?Q?ZZmEMsp/n6Z6lUpJrGw8fO0iyhoEo/SrNhJFHjHUzKx/OUIK2A96JBEr6H3e?=
 =?us-ascii?Q?uQjh0PimidAUVjp7MuZ7WOwHL9u4CM+ZNqyGQ7yz6Mwj8aUNC2TbmUpxXN4Y?=
 =?us-ascii?Q?Z+j3t+x3IVAuVnA/8tQ6PTIia/oXJd/6SC0Va5HhCCrG9WreL7/7UEwZ2nlw?=
 =?us-ascii?Q?gpDULsouTTw3NrKJXtB08DSxoGTUUFkxCxklqGhsi7E2S8k=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?W255CZsbZzHgE0A0O7+AOcQxDQ1uEZc+wIrq1y4L8D07ANYmfqFz5CYCvJk+?=
 =?us-ascii?Q?sv6s2P/oTiKQPUzYMz7HIl3UREYfTXq5LIerPuiknQOT4XKGLQV5jpBqY6Ar?=
 =?us-ascii?Q?QG7mDPsCpQ2O3qJrQA/TpJPtoxPr+QK4jrVfLUgWpWBaagsY1VBLyFo70axg?=
 =?us-ascii?Q?HHkQH2ey+4/6KFEApY4RHoMxBCe6n80Ne7ZV6gxqNuWah4F528AatFEV2fUr?=
 =?us-ascii?Q?T1ZPq0h4sSLXq3VbWINNJuIpgXfLehFDQKmAOM8mcC3V2BD9vKwe9ZSpLWJF?=
 =?us-ascii?Q?cp5iy2CIhdgIXvma/4LPi+SBiLOskr33aPsKLRINWJ6fg9Y0I/SVpzebj8ix?=
 =?us-ascii?Q?4K53mBjD03pN/a2O+IL+xlGs/oN8vqNbfUJW0lYDxNbYcykWZyu4X2z7zV0g?=
 =?us-ascii?Q?G4wcZWV3RP7EFspXmOMOCbmzdGFbWACbLnfyE5F2efQQ0LIJEJKfzUFGKPbC?=
 =?us-ascii?Q?ppaBh8xonn2UEPyktACx46ueZYnbdP2X4zTmtqhJWb239UhrfMhAdabY2Zv4?=
 =?us-ascii?Q?TilTP+Q0QLQF79EIDNqvLLZkR9qXRo6GlKjZtIPsHA5xV20nZroaiP6xpf2l?=
 =?us-ascii?Q?wFgYO4DcQc4yOpcLDR0/bzfbCSm92uRsL2QmdMpu/x/4LKZ+KEufHoudo+Y4?=
 =?us-ascii?Q?QGLxs40TYhszqYw528v77T5vhHioB1buXQ8IPCUACDpxhHv2VImDlmo4jHf0?=
 =?us-ascii?Q?qqYR5/Emq00v4gPfv6QcS1YfUfR9vheYhxcRwnRKjQBs3WvDGJkeDK9+LLKc?=
 =?us-ascii?Q?HTZu91Y2WcB2JIecXU5bHtcrge+jdZRMl3lMhAgr0iTkXjhU6S/dbQsccMsG?=
 =?us-ascii?Q?7kMXIS9MQiHCfEdIxioS3YvR7oKk7wlMzYiesdMvj5kW+uTggThikVbjiHLu?=
 =?us-ascii?Q?mbd9W1SrRcRtSBIqyJP5Iqo/Toii7s7U7jU6qdcVwvEhgO3gQsdi3Nz+63dc?=
 =?us-ascii?Q?fAI4/T02ImnTFPJksPC5St7cH5MfekeTeMyUij4ut53lUsE0UXWj5IGdcW6E?=
 =?us-ascii?Q?Ia5Wu4Ex6HUOXfvh69ptVjy4LaG+dDxaxqR3iMGPJbk7Xps2MYt4SDvls2hu?=
 =?us-ascii?Q?18JV8cbmgU+gGaf2h65UN4MSMVp7C04B0A+dAAG2C4u12Tzx8FL4mviqePcN?=
 =?us-ascii?Q?uYjX1MzOvgpH8wo2dQpzFnYmmiJELy0HsgpYrEgTaFBj8GPMvNVCJuQ27/1X?=
 =?us-ascii?Q?r16cKxPqW/B8ZMFPA0aqNAHfEh7o2g5UlakJFYzBgGti9lvV9DsCpyorQ7Gj?=
 =?us-ascii?Q?d9+vJYNGOQ6QOQy8fwwtOIJzkThhmS5d0+Pw6aoP/E+o2e5doO4ycl0PgzwA?=
 =?us-ascii?Q?BXM1WNIz7hy9+lo8HjmjsBHPBQn8cztnEYjH2F+84tku9lpJfite29YvZSqV?=
 =?us-ascii?Q?QFk5Ku9K+4tKIe43aJIm0LNsVhiz?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 6232f8cd-e058-4661-e2c7-08df598d17c0
X-MS-Exchange-CrossTenant-AuthSource: CY8PR19MB7009.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 02:51:03.8986
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR19MB9157

From: Wei Li <liwei391@huawei.com>

The enable file of a container reports 0 or 1 only currently. A
partially enabled container is indistinguishable from a fully enabled
one. Tracefs draws this distinction with the "X" value in
system_enable_read().

Turn the enabled field into enum rv_monitor_state.  Refresh the
container state when a nested monitor is enabled or disabled.

Signed-off-by: Wei Li <liwei391@huawei.com>
---
 include/linux/rv.h   | 12 ++++++++-
 kernel/trace/rv/rv.c | 59 +++++++++++++++++++++++++++++++++++---------
 2 files changed, 59 insertions(+), 12 deletions(-)

diff --git a/include/linux/rv.h b/include/linux/rv.h
index 541ba404926a..37ca94d3c4a4 100644
--- a/include/linux/rv.h
+++ b/include/linux/rv.h
@@ -136,10 +136,20 @@ struct rv_reactor {
 };
 #endif
 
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
 struct rv_monitor {
 	const char		*name;
 	const char		*description;
-	bool			enabled;
+	enum rv_monitor_state	enabled;
 	int			(*enable)(void);
 	void			(*disable)(void);
 	void			(*reset)(void);
diff --git a/kernel/trace/rv/rv.c b/kernel/trace/rv/rv.c
index 4e689d4590ae..0cb786aa2961 100644
--- a/kernel/trace/rv/rv.c
+++ b/kernel/trace/rv/rv.c
@@ -235,12 +235,16 @@ bool rv_is_container_monitor(struct rv_monitor *mon)
 static ssize_t monitor_enable_read_data(struct file *filp, char __user *user_buf, size_t count,
 					loff_t *ppos)
 {
+	const char set_to_char[3] = {[RV_MON_DISABLED] = '0', [RV_MON_ENABLED] = '1',
+		[RV_MON_MIXED] = 'X'};
 	struct rv_monitor *mon = filp->private_data;
-	const char *buff;
+	char buff[2];
 
-	buff = mon->enabled ? "1\n" : "0\n";
+	guard(mutex)(&rv_interface_lock);
+	buff[0] = set_to_char[mon->enabled];
+	buff[1] = '\n';
 
-	return simple_read_from_buffer(user_buf, count, ppos, buff, strlen(buff)+1);
+	return simple_read_from_buffer(user_buf, count, ppos, buff, sizeof(buff));
 }
 
 /*
@@ -251,7 +255,7 @@ static int __rv_disable_monitor(struct rv_monitor *mon, bool sync)
 	lockdep_assert_held(&rv_interface_lock);
 
 	if (mon->enabled) {
-		mon->enabled = 0;
+		mon->enabled = RV_MON_DISABLED;
 		if (mon->disable)
 			mon->disable();
 
@@ -269,10 +273,22 @@ static int __rv_disable_monitor(struct rv_monitor *mon, bool sync)
 
 static void rv_disable_single(struct rv_monitor *mon)
 {
+	struct rv_monitor *cntr = mon->parent;
+	struct rv_monitor *p = cntr;
+
 	__rv_disable_monitor(mon, true);
+	if (!cntr)
+		return;
+	cntr->enabled = RV_MON_DISABLED;
+	list_for_each_entry_continue(p, &rv_monitors_list, list) {
+		if (p->parent != cntr)
+			break;
+		if (p->enabled)
+			cntr->enabled = RV_MON_MIXED;
+	}
 }
 
-static int rv_enable_single(struct rv_monitor *mon)
+static int __rv_enable_monitor(struct rv_monitor *mon)
 {
 	int retval;
 
@@ -284,7 +300,28 @@ static int rv_enable_single(struct rv_monitor *mon)
 	retval = mon->enable();
 
 	if (!retval)
-		mon->enabled = 1;
+		mon->enabled = RV_MON_ENABLED;
+
+	return retval;
+}
+
+static int rv_enable_single(struct rv_monitor *mon)
+{
+	struct rv_monitor *cntr = mon->parent;
+	struct rv_monitor *p = cntr;
+	int retval;
+
+	retval = __rv_enable_monitor(mon);
+
+	if (!retval && cntr) {
+		cntr->enabled = RV_MON_ENABLED;
+		list_for_each_entry_continue(p, &rv_monitors_list, list) {
+			if (p->parent != cntr)
+				break;
+			if (!p->enabled)
+				cntr->enabled = RV_MON_MIXED;
+		}
+	}
 
 	return retval;
 }
@@ -297,7 +334,7 @@ static int rv_update_single(struct rv_monitor *mon, rvmon_update_fn_t update, vo
 	enabled = __rv_disable_monitor(mon, true);
 	update(mon, data);
 	if (enabled)
-		retval = rv_enable_single(mon);
+		retval = __rv_enable_monitor(mon);
 
 	return retval;
 }
@@ -314,7 +351,7 @@ static void rv_disable_container(struct rv_monitor *mon)
 	}
 	if (enabled)
 		tracepoint_synchronize_unregister();
-	mon->enabled = 0;
+	mon->enabled = RV_MON_DISABLED;
 }
 
 static int rv_enable_container(struct rv_monitor *mon)
@@ -325,12 +362,12 @@ static int rv_enable_container(struct rv_monitor *mon)
 	list_for_each_entry_continue(p, &rv_monitors_list, list) {
 		if (retval || p->parent != mon)
 			break;
-		retval = rv_enable_single(p);
+		retval = __rv_enable_monitor(p);
 	}
 	if (retval)
 		rv_disable_container(mon);
 	else
-		mon->enabled = 1;
+		mon->enabled = RV_MON_ENABLED;
 	return retval;
 }
 
@@ -533,7 +570,7 @@ static void *enabled_monitors_next(struct seq_file *m, void *p, loff_t *pos)
 	(*pos)++;
 
 	list_for_each_entry_continue(mon, &rv_monitors_list, list) {
-		if (mon->enabled)
+		if (mon->enabled == RV_MON_ENABLED)
 			return &mon->list;
 	}
 
-- 
2.55.0

