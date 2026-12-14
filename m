Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.88
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216660;
	b=zQVw2fkFT1obEGPwZ6F0jLTYDXxOocKYulS6Hrbv3ai97PIQFAWlAAr8UKt71glPR4+z
	 Pap6llZXBSjOcHsSNPwyoXi3fIAKnVLGD62b2cwDGtOITGAYtkefqTPHJWA1FayXVw8kf
	 Gq1rs0Dlq+9lqp6lK1315ltAAChsk3B9T/fpHs2ZXhCmRKNh7ajn+7SMJ07+czFGvrrWy
	 JZ0blmMU+kB6MyepDSpj6nJZ536f/lj55qBu+wD6A1kr33pQRsE+vNa/09hizpQ8E5aa2
	 qCIIBF3eOK4nGIa6XiZiAriCH9ILG1KcWkcyadGUXI1r8IEMhAh0g4yHMLBeLq+Li5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216660;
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
	bh=BbFnHlVwllUijwy+b7ivo0Tro2ZUnj6YE+tLdDNE9UA=;
	b=A6ayQ3Kfh1ZeUI54hz8GkLCqRV3+pT68BoC7j1Y9CZ2sRHgrkbNEl9csk1XzAq6/fkIo
	 2uPMfBszaCOZ3aji9ggL10okTCCZnNrVOa3e7LdF/d1xWiRhhW36AVwjm3bnTnt6tgEg9
	 aDGt16gf7fd5Rl7scM+pCt7VqDIR6HhYjpxFLG1fkyQwehxq1O9gvc3ZZRgcq6Ey8hpNl
	 14/zjNINg9yS0IXoam9/2/aKkQYo7n3UZhYvfoW8uqUIBPcrQR3zFwxcOJ1byYrXfU/kb
	 Khx4L+IX7p7EAN07NsaN7mppOa8qTiGKTYlcKuiC88lD9bqBGE7JtZDm2riPqfBB0Jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=D0Q4e4LV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.88
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19011088.outbound.protection.outlook.com [52.103.23.88])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579B7606A31D;
	Mon, 14 Dec 2026 02:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 579B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=D0Q4e4LV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LItZKtgEYELMvlEtokFupQ6Ur1LC5Mtz7Pq/lKUtPxuc1AOQnTiydpSjN8XakLeXpD2/YDFy5X5NhqVIEunOy4QfdWiRuuGb6e/Koo3Mt4XOdi3pZvJhSXWdimcY5Zmvh0O5a2vi1iUhsWO7bjXO7ebL6+sqxxsYBTLind5CSWK+8YG9TwE2dGnOD7a2ezLcxfjcvp9/b9lpp1u61RVajVhExtfyNOHlqraqqfbZV8qwerWfrMTkoO1kVLH6ynH8dopE1CpyP46mPXYZwsMrQpuARYIedAeuXw7NQayZIkf5W+Aqgds1J1nMF6NenLKLQjVRfip9OPLWqgZ05H2pSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BbFnHlVwllUijwy+b7ivo0Tro2ZUnj6YE+tLdDNE9UA=;
 b=Q4GSClhrf9g8CP6vEdMdasvZ3914oa/6njqXPOh+uTjE3FDLxvl7QQnYX5FRB4mlyeywE5dEg9Xz2X4nDMzcoPoSzNsNBpf4Bxgb1xMYPeJO8RV35JWEiltSGNUrv40IJclS4+hdmkjEsyv5iLzqKT7Q6qjAYIKOcoxXOdI1UcLuXY/umPmACDg3/pE7jP8z8r6g/zcr4MYEfQzmQYwC+gN16pHpl5xpelC5a0BrHwlSGak59PaoTAKsQ2VWiv89PuOLwJJ8F35dd9zXmNih224c62NgzfPXTR5E3jYgVmc0HJNJg4aCvuFTUcNaYGGm+klpLmRjuRNpC90FjbHdQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BbFnHlVwllUijwy+b7ivo0Tro2ZUnj6YE+tLdDNE9UA=;
 b=D0Q4e4LVmTvzseGDeyr0URyoHjnBt7Z6PKULwAgMEt1N/Vg9wgLf7Lj0YPt4ufrgu+W4y5f6ZzHA9VtrLucuhbeKFr9AFiNnSXKk5lly9GTsddPqsoOy/y3y1SRQm+TcFf8Gtg6EG9KlVk60EI4RC/REvgELGT4Xd8AVHtjP3aAUBzd4UXW0DQciEiqAJLDnl7CQmLeCmZFQqliYvEtuYF7NQVh44VXH8z+GZ49nCg2I7pfoeRkMenpIsj+gEsFt8vAbolCiRO6n9nlDy3TRhQ0X/AkvuwSr3tJcldR2zEAsv6dHyF4AW608WfenpxSamnKPyfXzFwBaryaxPDyttQ==
Received: from CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
 by LV9PR19MB9157.namprd19.prod.outlook.com (2603:10b6:408:2f4::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 02:50:58 +0000
Received: from CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb]) by CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb%6]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 02:50:58 +0000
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
Subject: [PATCH v2 2/6] rv: Update monitors through a quiesce helper
Date: Mon, 14 Dec 2026 10:49:53 +0800
Message-ID:
 <CY8PR19MB7009FABB2E87B185BDD93B5DB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TP0P295CA0044.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:4::6)
 To CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
X-Microsoft-Original-Message-ID:
 <20261214024957.538737-3-liwei1412@hotmail.com>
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
X-MS-Office365-Filtering-Correlation-Id: ca8541ab-2b5e-415a-4152-08df598d1487
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|19110799012|8060799015|15080799012|51005399006|25010399006|55001999006|260925184616899003|24021099003|5072599009|25031999004|23021999003|21061999006|41001999006|40105399003|26104999009|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?lsRgnloTKhlU+p3kTOcXQio0Y90tPNTXR19oFyNLNZt7ewTdTlnw+GMDYWMi?=
 =?us-ascii?Q?WqAhwDS0JXz5his1I1CZzWBCNIkVsYCXlFrKBYx/p6Xh8VfBwUle+ulgekV0?=
 =?us-ascii?Q?ixquI4sY7iFZn6E+2j8acz+YVJVrKcLx5IGHdlYMysqKqIndYqfdC/dbJ7p1?=
 =?us-ascii?Q?a7NbHhkUhTAOXiWe3rm5FH+3eiCrHXvadSkb6mUb8QuyHA9zqeOWnSwrzgFv?=
 =?us-ascii?Q?Zh76mnpTNM0yDtZAY7uT8iGW+raXhAVsBuDRddrR6j2K0PirlYSmqjRhtJqq?=
 =?us-ascii?Q?IuAUcC/niG0eNSQLBsW5cOmlcqZ4DwwSRFm+zol00a4Ywhpx/xKUc60hSMNc?=
 =?us-ascii?Q?sxxc+YVibx6SohsCDNq2ONjijw8Sh484GDvu/GRULqT1TGDFcTN06gRNSaGY?=
 =?us-ascii?Q?42kn9vXGXPJceutY26SOy7wzcdClFgWxW1lghn3hiyr9wttf1inh2hl6P7TQ?=
 =?us-ascii?Q?+IjD6ZPMj68vQpOfVxThCnLRj/ir+oTBWUtU6hOneOepa1kz3+TqCfsLLZhZ?=
 =?us-ascii?Q?ClJxeRDgQ0npe2U/YdpV2Bm1t/DeiOVsGhCNismv0bDHUitdkeTAT2ANyFA7?=
 =?us-ascii?Q?PivtkVWdBVX2c2qJI0vC9WQEDtxZy8VF1rTL3nZxgzLxgfQR9LRkwWR13GIf?=
 =?us-ascii?Q?3TCk5soeW60H1m2wj8vmRhBO4r/FTc7YunSeBVrAtSQCjCtqkPAtf8dRx1ny?=
 =?us-ascii?Q?hDAeC9eHpsNPs0LPHzu+M+6C7d02f6lcWroVQ8LK+vJMQCWYTEU/uZDv0ISK?=
 =?us-ascii?Q?fQ3zAKc8xiGXe07Q/HtXtmqYoo2KPngEWMoZ/DOaxiVS9r5yQ8v8OMszFdov?=
 =?us-ascii?Q?xluGmmV4miZbB64kJk+KQxAh9G5BjGmOfjZ0csMbBFoiJN8EixylU9Gd29/Q?=
 =?us-ascii?Q?zc36AvsiNPk3L2LnRs9wKmj5WJni991rjV4GUzrVMFg6KkKknleFBckGoEaK?=
 =?us-ascii?Q?GkAoQLEmiG52WVsPkVtdOOykck/r1rJYg7KW8s4RMga6AiVSiI0wqgjqdlll?=
 =?us-ascii?Q?FovFnMVXgixUtoCep5qhFvDqMxeUyg8SpPuYSdBPbwjnftofbyQoJFW32Rup?=
 =?us-ascii?Q?WWV17sbD?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kq9224ISa62Hgk2peANXeReoWLbjt/yENm0vaByAoxEA1GBYwXfnqDqt876m?=
 =?us-ascii?Q?L8N7A08ep+0CS8iRWzknwn/BcSt3eoDAP9Cdxx0uhVXn73Uh9n1qPmKfCOKm?=
 =?us-ascii?Q?J/3ALbpWnYwErqT+DolVzhr0SooGjlmrPbvYWQbt8pI8n9TtSLNBXqMJAj4+?=
 =?us-ascii?Q?RnleJGBSTyXsZE6xrVHdft7RyQJwOCJYyUTWYyBF054bAwikjqkkzYX/dFdf?=
 =?us-ascii?Q?Z6Tg9SWO+m0pGG726GYFnJ0m0osCYZJYJ7uLtyYMxnTkAMLEtpzoGOQMB00v?=
 =?us-ascii?Q?AsjqKY/09TjPQamvqaVIyJCc/VbBxwTi4T3xFg0DAWExMrlyFnDj8m7+wS8E?=
 =?us-ascii?Q?Lnc/8FO9IZjEoM0kKtn5Ds1NuM6FL7W5tZJfEBwMB+gYxRvNjZ1LYkTauScR?=
 =?us-ascii?Q?wR6Q1k556Rx4neMLW+TQ0sYyyBELdIuWifPfi5l6hbnGmxY6XaIlToTxdn0A?=
 =?us-ascii?Q?QJcz8005g5kJZbs/KNvbypNsbcX+xdphK18c9q3tXQdDQm2KO956UQrmAY+2?=
 =?us-ascii?Q?c2PGDWUWPUqHfvAlLpAWp0tnrDeMIYSLz1/N1eH6s+OYrBKgnW+C+/ShnMdo?=
 =?us-ascii?Q?iyj4VCES43QzKbyGoAz+ZZvcFTXjpFPNMeJ4+2nOTrho86ddlKqD3aHVErbN?=
 =?us-ascii?Q?DkuE1QYlRMD9X+rD4j4er9zoJyAZ5b+fTkZ1glEdAscXS6YbVNyUjDNMg79n?=
 =?us-ascii?Q?SUBl+m6EkvdL68PaLgHkGMvOfdvBDbNgPUGw9CIuK3vwpNf1/HuwgNBFWjub?=
 =?us-ascii?Q?QruUE96ZnOLpQj2vMGOiE/oUson4z2GZhS3GNFHwaLrEb/FDjiBQSrE6oj1i?=
 =?us-ascii?Q?u26IcCw7hGIVAT4b6oVOolPYLs2kKEIFCZkJ1Xi4HP3sP/U51yxxjPM0btEu?=
 =?us-ascii?Q?bvNFhVqG/FPlpfyjrewriT4AxSaeFKMbvP8LxcweE94EYFlNh8Tx0WO/7xto?=
 =?us-ascii?Q?NYCZiCkly0SOgr6af3OrAIslWoMjVAERfrcQDoYOBkOB9lueEsRKr5DtesHl?=
 =?us-ascii?Q?0MKyepbM0D83+iTd1Yc0y2ijYrSxLBtNGnjNAAv7BrBgqRUvDpYPxxbhBbRN?=
 =?us-ascii?Q?8MtE2wYMcGBMIv11pqOxpjVMuRVa/WztJwfCWen0GbAohog12OScdo0pHM+P?=
 =?us-ascii?Q?NkF7RfwwWOlaD+xcFtUlI5hVq6SrDL5vsiQipHY3kW586atw5vSKApOSCheO?=
 =?us-ascii?Q?hoSfIMBo1uvJNA6bx1uEGpz3hz8qJhJ0BmpSPma0s6+Bw4OQBjrz964z1AAB?=
 =?us-ascii?Q?8Yw1XjRqT0K/8hRcPAa7lNo+2dZZ6UewDhX0SFwNBv7YsMfvpwBhePSjL3BH?=
 =?us-ascii?Q?4BaE8mhf9GgVKBciZ1/LIyt/DjLo2sVS0ZPpT8nfKkeGpBqoNtUzBmaIU2Xl?=
 =?us-ascii?Q?w60Fu6EAjUk48uvMoWvZIg591uAf?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: ca8541ab-2b5e-415a-4152-08df598d1487
X-MS-Exchange-CrossTenant-AuthSource: CY8PR19MB7009.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 02:50:58.2928
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR19MB9157

From: Wei Li <liwei391@huawei.com>

The reactor swap inlines the disable-update-re-enable pattern in
monitor_swap_reactors_single(). The nested flag splits one helper into
two behaviors. The container path re-enables every nested monitor,
including the ones the user left off. This abnormal logic seems to be a
temporary strategy from the comments.

Add rv_update_monitor() helper with callback for generic update
processing. A monitor is updated with it quiesced and keeps its enabled
state, including the children of a container.

Signed-off-by: Wei Li <liwei391@huawei.com>
---
 kernel/trace/rv/rv.c          | 49 +++++++++++++++++++++++++++++++++++
 kernel/trace/rv/rv.h          |  2 ++
 kernel/trace/rv/rv_reactors.c | 32 +++++------------------
 3 files changed, 57 insertions(+), 26 deletions(-)

diff --git a/kernel/trace/rv/rv.c b/kernel/trace/rv/rv.c
index 29f155c6968b..4e689d4590ae 100644
--- a/kernel/trace/rv/rv.c
+++ b/kernel/trace/rv/rv.c
@@ -289,6 +289,19 @@ static int rv_enable_single(struct rv_monitor *mon)
 	return retval;
 }
 
+static int rv_update_single(struct rv_monitor *mon, rvmon_update_fn_t update, void *data)
+{
+	int retval = 0;
+	int enabled;
+
+	enabled = __rv_disable_monitor(mon, true);
+	update(mon, data);
+	if (enabled)
+		retval = rv_enable_single(mon);
+
+	return retval;
+}
+
 static void rv_disable_container(struct rv_monitor *mon)
 {
 	struct rv_monitor *p = mon;
@@ -321,6 +334,22 @@ static int rv_enable_container(struct rv_monitor *mon)
 	return retval;
 }
 
+static int rv_update_container(struct rv_monitor *mon, rvmon_update_fn_t update, void *data)
+{
+	struct rv_monitor *p = mon;
+	int retval = 0;
+
+	list_for_each_entry_continue(p, &rv_monitors_list, list) {
+		if (retval || p->parent != mon)
+			break;
+		retval = rv_update_single(p, update, data);
+	}
+	if (retval)
+		rv_disable_container(mon);
+	update(mon, data);
+	return retval;
+}
+
 /**
  * rv_disable_monitor - disable a given runtime monitor
  * @mon: Pointer to the monitor definition structure.
@@ -355,6 +384,26 @@ int rv_enable_monitor(struct rv_monitor *mon)
 	return retval;
 }
 
+/**
+ * rv_update_monitor - update and reenable a given runtime monitor
+ * @mon: Pointer to the monitor definition structure.
+ * @update: Pointer to the monitor update callback.
+ * @data: Context data passed to the update().
+ *
+ * Returns 0 on success, error otherwise.
+ */
+int rv_update_monitor(struct rv_monitor *mon, rvmon_update_fn_t update, void *data)
+{
+	int retval;
+
+	if (rv_is_container_monitor(mon))
+		retval = rv_update_container(mon, update, data);
+	else
+		retval = rv_update_single(mon, update, data);
+
+	return retval;
+}
+
 /*
  * interface for enabling/disabling a monitor.
  */
diff --git a/kernel/trace/rv/rv.h b/kernel/trace/rv/rv.h
index 2c0f51ff9d5c..d0e89b8a66ac 100644
--- a/kernel/trace/rv/rv.h
+++ b/kernel/trace/rv/rv.h
@@ -26,8 +26,10 @@ extern struct mutex rv_interface_lock;
 extern struct list_head rv_monitors_list;
 
 struct dentry *get_monitors_root(void);
+typedef void (rvmon_update_fn_t)(struct rv_monitor *mon, void *data);
 int rv_disable_monitor(struct rv_monitor *mon);
 int rv_enable_monitor(struct rv_monitor *mon);
+int rv_update_monitor(struct rv_monitor *mon, rvmon_update_fn_t update, void *data);
 bool rv_is_container_monitor(struct rv_monitor *mon);
 bool rv_is_nested_monitor(struct rv_monitor *mon);
 
diff --git a/kernel/trace/rv/rv_reactors.c b/kernel/trace/rv/rv_reactors.c
index fdfe5cb0434f..328b7a8083df 100644
--- a/kernel/trace/rv/rv_reactors.c
+++ b/kernel/trace/rv/rv_reactors.c
@@ -180,45 +180,25 @@ static const struct seq_operations monitor_reactors_seq_ops = {
 	.show	= monitor_reactor_show
 };
 
-static void monitor_swap_reactors_single(struct rv_monitor *mon,
-					 struct rv_reactor *reactor,
-					 bool nested)
+static void monitor_update_reactor(struct rv_monitor *mon, void *data)
 {
-	bool monitor_enabled;
+	struct rv_reactor *reactor = data;
 
-	/* nothing to do */
 	if (mon->reactor == reactor)
 		return;
 
-	monitor_enabled = mon->enabled;
-	if (monitor_enabled)
-		rv_disable_monitor(mon);
-
 	mon->reactor = reactor;
 	mon->react = reactor->react;
-
-	/* enable only once if iterating through a container */
-	if (monitor_enabled && !nested)
-		rv_enable_monitor(mon);
 }
 
 static void monitor_swap_reactors(struct rv_monitor *mon, struct rv_reactor *reactor)
 {
-	struct rv_monitor *p = mon;
-
-	if (rv_is_container_monitor(mon))
-		list_for_each_entry_continue(p, &rv_monitors_list, list) {
-			if (p->parent != mon)
-				break;
-			monitor_swap_reactors_single(p, reactor, true);
-		}
 	/*
-	 * This call enables and disables the monitor if they were active.
-	 * In case of a container, we already disabled all and will enable all.
-	 * All nested monitors are enabled also if they were off, we may refine
-	 * this logic in the future.
+	 * Update the reactor with the monitor quiesced: enabled monitors are
+	 * disabled, updated and re-enabled, disabled ones are only updated.
+	 * Children of a container keep their enabled state.
 	 */
-	monitor_swap_reactors_single(mon, reactor, false);
+	rv_update_monitor(mon, monitor_update_reactor, reactor);
 }
 
 static ssize_t
-- 
2.55.0

