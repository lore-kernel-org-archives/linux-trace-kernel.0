Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216679;
	b=VI9rSsOGKBTJulYIDVBqljx1ac5PrGLbD7ZLzfB4cGqSV0E0O2czy08ZvEiwDhx9liQ5
	 P6QcfI7yHh/Ic3VwnukXPLhBujinVthkqOwcRDlICNPxddz93nLunePbCpbwHabDC5fkD
	 b0yhNqokbOVoExVeXD/fonRJA6mZQzIv+uAb36XNcqBkAS/YemY1u+/++6rr3ixI0KLjd
	 LiPA/wPySmg7zgRdJBC3g1oc4IYSQigqXbkIGloAuE31E+VjV/B/+hah/SkXUpHji2bQc
	 Bg6JTWYfT4mADK1sfy0MOLq5/5DTnmPhA7b5gAiyiJk1s4zOHBH8q6rBCrGhLqc6vSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216679;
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
	bh=L6Bfq8WogQ5+R7vIGFsEnZrk7+uMuaTJOtaQriL10L4=;
	b=BpimcnjSJdS2fpBzZRVko21yB0L57P9FdefSG4ylKxHYzncjCEuFFcRGfzHjzx8H8I/q
	 YafQbcqbetxpTpf34wKM7/U6CYzfcjODN/BreTkkv/h4J/l8ty19mahcw9THl/g3mLu8s
	 Nnh+BGNfnVIZ9wkFw64qgX3p9m5WvzA49SmyP7sMwDurtJpn6EGjvSO9i18ZjHczBX8Hm
	 AoU9Igq1+xzzDq6Hu4+9rRy7BvFifeZGgWf3z1b9osedZizhdZXCkK42GF2bq8FJQROFu
	 deUxMAWaQ2YSETv8RqKK/m6BVcJjqNHXlofLky/IWIQLjlctdQ8GkKNDv1wpPdXJmPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=HOFTkeK9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010037.outbound.protection.outlook.com [52.103.10.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1E1606A31D;
	Mon, 14 Dec 2026 02:51:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B1E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=HOFTkeK9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WbtbbfffyIauxdmqRVHS2XL0+2yIdBI5eu+FSrN4LQz2EjFm5JevvdKI8zeBXNaQJhat/djIVtUNvENtDoItPt1LaVBnYa3AMfZLuRfCN/+BRminrmO6ouTlJictae/W6eGL6iTKpLy4bGM1W/S2hvddPUC5Ii6eXeMf8sfSN3cghKTxYRZiU+DXw1dTIlGqs9l6KJbRNCRcCQLacmEYz0jeHNCB8/aylRYOS60HmrkJTdRbcJzab7ToFBWmpYY04kd8wokv4YtHbGqbxOTSZxjgKrI1K+UgthNndDoY/etlHxzOEz/c71iZg0M95Hq4mi+8f9CzOYUDxbWavd+fsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L6Bfq8WogQ5+R7vIGFsEnZrk7+uMuaTJOtaQriL10L4=;
 b=tt8cfKR52bLep0ZM2F0UOfYfB9MWr1iqHxqLwUrXwRvrBQcoNjPvj22sPOcJ7fFPGwNASlAm5KKFBs84FcWe8r3te0hbsPwf2V5sBe54BUMEEtOzqfqtZRIYlloJ/QVaHzyT2OfINy2l/5lo7RIaMXFmP0XiteV6plgBRN/uo2ycVGelJOEprLT9UByuW39Tk0h9LueRvP73P9gbjkDk2GSmylKQ48f/mrIWKcFnyAmg/EcX27hOVm6yZxDAgGd4Yb0Cb8z5d+hNyBaNg9kf63vFBMfhOGf+DMKvrg5e+eS4O53ZAPJqDnXVZivsF2BdaFAoeOGJDMlHEGcd9rH4VQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L6Bfq8WogQ5+R7vIGFsEnZrk7+uMuaTJOtaQriL10L4=;
 b=HOFTkeK90iB+reOPI0mQ4jKllMStBTPYqOwmdbnglQJM1r52S1Cv8XKo/vceHEJA+T3hztTjfvs9Yffy3jy54/anVrITsoELJiRCF3VofOuFG7dujZq44oC1OzjIYAvZqIxC7l/GmUWoJJV5dRadWoq1PBTE1IYR5oU9XTEFRUP6daYraLRsPNU/6a1EBcczMmCHGQTlVeIebk6+J34P1mCo6eKTwdpWFAUK5fM+UcNgNUGcHvpXgCzXdqc3T9bc3vSnZxl1IrMjVBNU6tojaTpj6WU6IJNR/UVGfsHHJv9wSvYbB9ypons1M92BrUI55jR6PMvAXlJpQvkJab0cHA==
Received: from CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
 by DS2PR19MB059743.namprd19.prod.outlook.com (2603:10b6:8:401::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 02:51:18 +0000
Received: from CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb]) by CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb%6]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 02:51:18 +0000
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
Subject: [PATCH v2 6/6] rv: Do not send the trailing NUL to userspace
Date: Mon, 14 Dec 2026 10:49:57 +0800
Message-ID:
 <CY8PR19MB70098C290DE11DC20340E0D9B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TP0P295CA0044.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:4::6)
 To CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
X-Microsoft-Original-Message-ID:
 <20261214024957.538737-7-liwei1412@hotmail.com>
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
X-MS-Office365-Filtering-Correlation-Id: f25e3d6e-21bc-4ba1-1223-08df598d203c
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|51005399006|16051099003|25010399006|260925184616899003|55001999006|24021099003|19110799012|15080799012|5072599009|25031999004|23021999003|41001999006|40105399003|440099028|3412199025|26104999009;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?/C5YwrD185pPm7nVZgEJX0Fy6gJAJula2zeyGuSuo9tpKvB6skmse5A2k2JS?=
 =?us-ascii?Q?1+R32OBkl1wp9ymhD0RN1dTzWQZVkdb6q6WBY2cZLrEkeRDVv+RL8gQhQs3n?=
 =?us-ascii?Q?291vUYDIgQ5xQqs9GAGWN8dfUDYH2E2wAdtFu5WmrY/0lzu1AJZ2PbG3NqVd?=
 =?us-ascii?Q?H9WekdEszgMMBQkyrML/6M5cNqRhh6eM67yAERJ+Nc7k/kq9XOq5wH052d8G?=
 =?us-ascii?Q?TljjndbKTHWP/MT7onMJPFXMGxPwLd4vH0DL1p1rebZjt2ogyDWy0GS9KGqk?=
 =?us-ascii?Q?tGgJz2BSPY4nxj9Sp+KCh40/iMFCsrpLAJ40o36DA2uUUtgAklHVJnGbq5H9?=
 =?us-ascii?Q?+AkJOhpWJ65s56UZgLAz8M6P7QOAbL1uikTch1q/mGtTbyqlHfi88FT9x4rK?=
 =?us-ascii?Q?laWMGvjvKL8gi3wzDUE7500UH5wgPw5i07izpJWmPDv9JoUmQC3yd2AqdnwF?=
 =?us-ascii?Q?5z+Sglm982bZZ4UULRmYlIhHpITigWOCeIa78JpJ9Jm0yKRTBtHUpCeZMCj5?=
 =?us-ascii?Q?n5a2jSnMpoC8EBluvuPrEtlGnqRlGERgOEGj//kAGstGsuhVxgIFnib6Hs6n?=
 =?us-ascii?Q?PMLd/vqDHecc+ubCAiKzqoLDTUXj1JGGL6uOIIpOh1wRRZU20osxQp2YOiOZ?=
 =?us-ascii?Q?ufn84TyvEqErheayfWudCReVFoiXJziCC14obDKiFEP1mIwdnyOh1EwFi8oA?=
 =?us-ascii?Q?ehuaS20E5GDNBtMqclWXkr+53eNxSfzbsZE6v0CDwW2c+ItYBltyusdS1MCA?=
 =?us-ascii?Q?b3ey7krUGOigeyQEmndJVFSNeOhvhBI2m+b0icad7qsYi1RnKQEoc6EsdrKL?=
 =?us-ascii?Q?GXz7pnt4UPybuHdXVw3HbgjA7/qQA24kZr2eyamTPK+wxZ5FJX1wDhQUkWe4?=
 =?us-ascii?Q?hRRC29T//MgbRYNDhduZFEIbO5gkph7SimtU8WysP7dLtU8FOoLEzzJn3jM0?=
 =?us-ascii?Q?CNRFqbmCgQyw6g3KCSD4Z3uDqsBHd2Y9UK1VreN3Ao9b7ZHvdfTdbusJSqHb?=
 =?us-ascii?Q?10vfOFquRao62a5r0cW6iTF+6Q7VdoQsY+RsJqKvbG/W5uGN7HMsoT4JnCgD?=
 =?us-ascii?Q?GccU/E+I?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Fb1SteXDeSrS/53wqD5yX0bVXLRCcP488SpRV+AgJElSsZGTtkxdXIuvmdh+?=
 =?us-ascii?Q?QFad58ysWDzptJ23bMbPSv2qJge2rGTi29AB9FwkV31xsFl0iVQ3Pvno7/Tt?=
 =?us-ascii?Q?Zl0bBXSS625UyXwkXHP6ZHIT/wlV+rp8VV3nbldCD+LbThWdxWK7412DrKoF?=
 =?us-ascii?Q?A9uB+yH8gfXYxwfm9O1UkXqoeTz3cvIMq7QN/NnmxKrIxpnAg6DXctprudQH?=
 =?us-ascii?Q?zwI/M0ZrWLOSomJ3Evn8GrUKn8NqrF4uqLDqK3QyMufMHnU954YK27OeOBic?=
 =?us-ascii?Q?Jq9KNipNtW3K170H7iLGkaYPU+jVkt8BbUNo69Elp1XeCNYJVpGwHUOlQQtJ?=
 =?us-ascii?Q?YB4ft3++155WtHodpclUqePAhZgE2qEuudjeUbWc/+VV6VPNXKNTMVG5bdQw?=
 =?us-ascii?Q?QGko6dd6gqV1fAZA2vOAPWbTW/cZyQqszzdMO3w65Xl7+vZOzb5GXW/Hh6Gf?=
 =?us-ascii?Q?CHKmcYDq/ewhjBARBQD5/cG7UcjyxGTl+Vx2cozMvNwJUmQX7osVavqSxvtY?=
 =?us-ascii?Q?joQHbwJR5jZkiZmlq4Rc4XIyneHnskw630V4BDdOh3yUgV1QVgpTB9m5uMr6?=
 =?us-ascii?Q?AutUZRypEr8GIlzGuapfrXduxYG/CPxMXbhXGf7pGfHbVe6BtUUhh+8Aayii?=
 =?us-ascii?Q?APirPFB0GefdKCEFRHBQXZS9ikhalwrCFRk9uOVcyE1NXRxBEzA8hlhTHR3e?=
 =?us-ascii?Q?s0KmnTBEYmFLa4LsYFag0GUJfEiNEyJpRmlWkhEDhtiKLluXTYEQZOAXYQlZ?=
 =?us-ascii?Q?/Ae6PDUk3Cf0ZGghja29jc2/En8BOH6/8wwX0QT8bYEUfXA8L0T4Uwywd5Xn?=
 =?us-ascii?Q?cZFdbTv36xs3W1itVTENvwmp8bpIbhIrIZl+Ap9G4yCaQN20Ln5duu+VybT6?=
 =?us-ascii?Q?FA1bzZknZUsN02jgRm/Q/yvtoa4t8xQJ5ECzMPSfdSVuBWY3Vkzlx+DW/Psi?=
 =?us-ascii?Q?61WTAUmbl50te2S0cisM+NR4ndSdXfUsXHGtmjjuLjCa6kJ3dHoQpcp6/nzu?=
 =?us-ascii?Q?J+SbLGdGbItWAOXrrRH7mM0cQVAOz2hiswxEdPRvuyLu7VqqoSmEJhig7rZ3?=
 =?us-ascii?Q?Ch/xaPU3lf+7r+LblRKmyBtc+X2C+vmH2PKumuJ4M3+LSmfcT1e2NBKEoa4H?=
 =?us-ascii?Q?5nXntPDU38QSrKhW5o5DjqJqIFcwpV24LLwYCz6NyWCNu8uOkgWv8jAyp1h6?=
 =?us-ascii?Q?TvT49Pm5VIsetP1aHvqKexq1SW0UDPI5yh04TWn1pbWq5qDdFRS+gfmeSF4N?=
 =?us-ascii?Q?0zvyHMKWelvqM8SXpRxwXkDoircA5+CYFl3xCf0RYtThpObE1Wg+B8gft6Va?=
 =?us-ascii?Q?7F1F/jVHyXzgsBq30b08QQ6zFO7tOTBSu4sJs3dwzTlsWkBGGJy/GIMYd9Xn?=
 =?us-ascii?Q?7xpfywauc/ayI2gVPk7+ZZLCOPW6?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: f25e3d6e-21bc-4ba1-1223-08df598d203c
X-MS-Exchange-CrossTenant-AuthSource: CY8PR19MB7009.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 02:51:18.1354
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR19MB059743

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
index 0cb786aa2961..85d415d3dcdd 100644
--- a/kernel/trace/rv/rv.c
+++ b/kernel/trace/rv/rv.c
@@ -484,7 +484,7 @@ static ssize_t monitor_desc_read_data(struct file *filp, char __user *user_buf,
 
 	snprintf(buff, sizeof(buff), "%s\n", mon->description);
 
-	return simple_read_from_buffer(user_buf, count, ppos, buff, strlen(buff) + 1);
+	return simple_read_from_buffer(user_buf, count, ppos, buff, strlen(buff));
 }
 
 static const struct file_operations interface_desc_fops = {
@@ -753,7 +753,7 @@ static ssize_t monitoring_on_read_data(struct file *filp, char __user *user_buf,
 
 	buff = rv_monitoring_on() ? "1\n" : "0\n";
 
-	return simple_read_from_buffer(user_buf, count, ppos, buff, strlen(buff) + 1);
+	return simple_read_from_buffer(user_buf, count, ppos, buff, strlen(buff));
 }
 
 static void turn_monitoring_off(void)
diff --git a/kernel/trace/rv/rv_reactors.c b/kernel/trace/rv/rv_reactors.c
index 328b7a8083df..3cfb2557bf24 100644
--- a/kernel/trace/rv/rv_reactors.c
+++ b/kernel/trace/rv/rv_reactors.c
@@ -356,7 +356,7 @@ static ssize_t reacting_on_read_data(struct file *filp,
 
 	buff = rv_reacting_on() ? "1\n" : "0\n";
 
-	return simple_read_from_buffer(user_buf, count, ppos, buff, strlen(buff)+1);
+	return simple_read_from_buffer(user_buf, count, ppos, buff, strlen(buff));
 }
 
 static void turn_reacting_off(void)
-- 
2.55.0

