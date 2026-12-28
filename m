Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798462743;
	b=CAY74XwLnHrt3j7e2z17jJWwWVKVvLJlHcup+sLrR5t8S960rEZ5Ycyoj2PQAN+VdaQw
	 NRkY+jQ0X/RZH383JfWSrcO4AWENqY3NVRSLG1ObkyaS0mnbhDlw9/nS7NavLsA+mx4Vb
	 Ny17ABXy7toXjgBiUlZmujIAf0aKexvCi9vf7Co4mAo2K9P+bfDgFRctrP5S5S82eUP22
	 7ugl75R1j6x1narug9wzro6Xuer8Hv49P5qRUBjo+775aI8e8mY8QpKRPSsP6cdLhij3K
	 XZPS3iZkm2MDMkImqENnnB7DvFyUDKYD25oQ+gJV53nWH1pXxVHr+FoVk+rAwp6wveQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462743;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=9RvHcS9rZb6HXg6c3opS2GmByoeSn4xxxrEgydrOavc=;
	b=wk2rlbT1fnPoxG0k42HJtsbXofIY0Rx3cifjgPP40mR6y2c9vod2XUU9GV8MwII4Jf4P
	 d1xZq/UCofCH+VI4VHdGSyVJuf4HYFzkJnUTu+pOmqDQbR7g4UKAetmHwJ0NvEZpdqZAL
	 0O1LF+GUejbMxs8Fth2KP99Tv9xYu/jXjdKWo3JzEbpEFg1Y0Efr7iWe+m3InxhxZurAO
	 Ejepp9u8WW/uU//tfAv588IiqpX/8GqQY+nzDbjaX6pB2LR4gVTfQAK+MD16kuuWlnkmp
	 4QSIYKJ+72ZYFia8C+Wo5IVZ+COE1by/QmeWZp/4b2m0MfNtudzw+10NXb9h8aIUD7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=rP6QxWXU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.18
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazolkn19010018.outbound.protection.outlook.com [52.103.13.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C05606A695;
	Mon, 28 Dec 2026 12:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C05606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=rP6QxWXU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IFEkugM9KFnN6lyJCXX2BuD+dD5p71IwuhU5uhDW1wMMVWIvWObTGnyVrpR0RijwlQDkqCHOIwI0M/0AMIsKG2STFZnvHQD7Uh2TE9y6XyRndbnTdIpqRaq7PxjFuHsKo+CeXX/kuuMDqQdeu9zvZjD3vQdef0IwxubgqmyCDgj6y2wD+oI1SzQ1ACEfQI2W/3NFbgT1w2Xts7obCSIncO9ff1b2YKBfFg2vSLOfXU1gnpazmL5Fo0w0yRi3hwcis4NbsSU2TrgucvB7teHVaBdx+i/KdnrTG4GBOojiCrOCtZt6PNvxhKqBRUpiLe05pB9xie4SEoo3taxI1pTMTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9RvHcS9rZb6HXg6c3opS2GmByoeSn4xxxrEgydrOavc=;
 b=ffMA7pyGyqCPJkPFyHXxZ7+O1uxyWvH3n8+oDq0AYPVpWms9E88dxvKjgW5/yJDEqtbwVHA4dS7n4RY5xyWFhuC3VembHRioZMrTHzfL1aobR2NGVzb+c5rd6OWVLCVZu3xO6QnNFo9VdSm5Oz1k1Z+PLda3f/EfD/j9h7IyCWkHpperAcuRJ1hM9XZX7Nqq6rkcpm445+lKM+1oMNTHnYA4cENAXqRsmasjAtba3XPm667SavePPfWnagqCW21AmbNL3It4jP8X7vdiUbyaFaysUe2iPsbxrUdB02hnckoM1SiP5/WWZsbLya4fkDlY2snpFpkCs5nhhvCPoVdYMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9RvHcS9rZb6HXg6c3opS2GmByoeSn4xxxrEgydrOavc=;
 b=rP6QxWXUtRhvi3RuHL/E9VC6HRJ+oszpHy8rlfOz34iFtJdCYtSaH8D3v2rDDiTJk0ZtgEuoPHNa+pSVMlitqB5aAV5SwAZ8zqyUyDI1ouC/VUuXOcf8JTQR27lLAvwpBZcKKLL2hUqkjlhe329bGDA/1MSp4H3jkShyTqd/6QzjE4+kCCdJkQG+SB4qC/OvOVG3L7QGO1815jnHdfiQ7kXOJg3yi3T3nIMaZN4t8kdAPR40dc4IE9Ydb/kF0NwdxDDN+1NWE9JyHglvkMWuISgY5dV2yiAvoa1R+D+eR5VkumCzBsBXdNPBqewDkvt2c8Sjl0/XCdCTFNrnShQECg==
Received: from CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
 by EA3PR19MB9640.namprd19.prod.outlook.com (2603:10b6:303:2b0::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Mon, 28 Dec
 2026 12:59:01 +0000
Received: from CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb]) by CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 12:59:01 +0000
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
Subject: [PATCH v3 2/6] rv: Keep nested monitor states on reactor swap
Date: Mon, 28 Dec 2026 20:58:21 +0800
Message-ID:
 <CY8PR19MB7009C66363E52CC23A99E5D5B722A@CY8PR19MB7009.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CY8PR19MB70093315D7763568F917867BB722A@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093315D7763568F917867BB722A@CY8PR19MB7009.namprd19.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SEWP216CA0136.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c0::11) To CY8PR19MB7009.namprd19.prod.outlook.com
 (2603:10b6:930:5b::17)
X-Microsoft-Original-Message-ID:
 <20261228125825.324982-3-liwei1412@hotmail.com>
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
X-MS-Office365-Filtering-Correlation-Id: 127e28c3-b53f-4dde-d493-08df64e257f6
X-MS-Exchange-SLBlob-MailProps:
	Vs63Iqe4sQkGaLwEdeYxLY7yqos8lGqVhC76JRkmdk+4yMf8QiO3hncRBwcVPLbeQu2BslPUt2V/p0fQ0x1dVOAOtRni2LWO8F7/o6X7jviDHWJkjrb7Ulb30kw4VJvSPMmafqWaVkPJmIoGjttCrfXfhY5FSa1Ktrd+uVe1ULbHDjcUqKD/FHNb6yvYzyV2/G5StzvlfUR3FsWTNS/Pl7z4KBATRvXzab1W++0rD0C9Y2Yq5H4aa3ArMdKkiLvihWQmyBNi6c3IX3WcR0mzdbJVjRZvevUCHN3nhH4TbWWtEpTG2k5z6I0Kc193NQpDb2ehZBXg7T9jj72LSuk74P4apvgiD0PpwfHlTyFbAayZ5sdNB8DVAPk3hBSLxEuPhgPWOU+cUDMiV8q/BLAvHaTFPqmhUMt9vOCUTP/KWpceqLIgHmMpZisWhAN1mVsPVYRRlMMgBCeK4/sIXolauO5CPc/3p8XAMo/Q80Yu7pYLh2WQy5jdE7YDwtz2DYs7jVfWBRHsC7r0Ept7a7AWbmQPQ6KO9LsqWnuH/4fY3p9dDn3TOjFk3c9sTrK3EjJZDVIx8dQEUF3XPKEkcgZ+WA2L1EbRLUuauGLyi38k5q2mZ9zSbp/2QaG2Q6jYiWsyb0eP2nqXyDosIff9zPw4bAKJphamLiQziIROrcm8BMLKYzW76G1EVgFZQucTgWGs6O4nJB80lK5uvPf+dsgwAOefUUh+piK8/dmVhIxLpk0=
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|41001999006|25031999004|19110799012|23021999003|8060799015|260925184616899003|24021099003|55001999006|25010399006|51005399006|15080799012|261223233016899003|440099028|3412199025|26104999009|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?BwE8Fig6ALJyYp2eUnH/ttMnAn0fGx4TMDe7A5crLqhtVtDgHOlZ4F9ABIi4?=
 =?us-ascii?Q?IibGuOjOwWEcQuVmgspQqi03moSzbxPkHs4L2NWwTcguJx4/HODf9nwdtN9W?=
 =?us-ascii?Q?tMSOk2Q0I5l2jt3zfNrjfowKm3/p8Th2Rk2x8cZnjuOT1ZN3pX+tKUm0jsra?=
 =?us-ascii?Q?hg2XyINW63wRXZKnukBzH29X0m0lrkYC1mCfHRisN9ChwYMW4qpP6LV3wDX3?=
 =?us-ascii?Q?CVweVTzMQTakkCaEyoBtbb1gzH9zNXFY4KTBZToJyMSIqjknpxMg3wY5J97o?=
 =?us-ascii?Q?s5iMMs66FxOqKqZ9MTiQsc5XRwEHAUwHsxJDW7Ry1hTtpV0rFHMBSTzXzOeI?=
 =?us-ascii?Q?PQSiDSR8dYE07MvZ5CQRkVTqBL1v3kzAikbTDzc+PPpxH7NXSgQ4xMmmLhnR?=
 =?us-ascii?Q?u2/EHTGJnhA1ezdmmQycxq8hZuVYMbUY5Vrc7io3IhAxe3375x5915lI66NH?=
 =?us-ascii?Q?2dbgp+5dvbSBQLaL/HK/Wl52u6gLaRbnOy6CHaYJJeSX0jDJRZ8+IU14+7z9?=
 =?us-ascii?Q?q0XiGkqpabdLLnlki7hts3I5hCcFYgH4paqilX46qKG0cXhEn2ZLKogcrrIV?=
 =?us-ascii?Q?Vey6NmEJf4TBLTYAg690nxptu06ylms+HC2WYh55rK6jBJie82WReMY1LC2j?=
 =?us-ascii?Q?Gj2dJcouLxfq3U71LMqgU4FKvgiseBR974k9W6OuMn+LOnAWMLLEhOaBQyGX?=
 =?us-ascii?Q?71xFfDPyoJydHhu6mEAlkoFp5hXu9++EoGT2dKqblyNluOamvDdGO916iL+v?=
 =?us-ascii?Q?AEgUT9mdQOATZ9+uPvpfFX8qL0V+bgkPPTKXFmGW6jl2XDHC37xtNkhUv9ZO?=
 =?us-ascii?Q?eiYGjnNwtYFGA2DFOhdvl2S4a3vpWCy8FsaCopxZMuJFRH9AWefyjWk5pnet?=
 =?us-ascii?Q?9VwfXj5+pZSZ1pQWAH72p81oHfHSIHVeMCIFq9nMtlI4SyzkXk5ks9MdfsYa?=
 =?us-ascii?Q?dcZ4oBVsIa02nzHP+pW0AYRWttJ+30GOOk2R7CthmvDgsz2V78V/l8UhIiA4?=
 =?us-ascii?Q?uKbBClEnd1mbHnhGptSkCc7Tvg=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2GqhnvvKxeYbrUAMIrYfLAbKOyFdBSsKVepJK8McxEdnFbhqXdmwpR2WNA/R?=
 =?us-ascii?Q?II2A8riA1UMDdzx1fEy3trqnb9sALcFLR9b1N7YV3mfDsUXf5npGxjGpMTkB?=
 =?us-ascii?Q?VwOgmw+Xr3etcnVJM6LH23qIGXwTqAHZOO9MpA5sgJd7LneiFSWwj8tsWuL+?=
 =?us-ascii?Q?vLXfXlnN9ZRoxxVVLkeS6jiTR2C1fVRoWxOi0krS4l7+cN9//kY+TZ5wvFeV?=
 =?us-ascii?Q?ZjRurTOgAsVVzSG/iW6R/EddJnktUewDSFLvOWXkzcFlyUm8XHA7hFcRl97N?=
 =?us-ascii?Q?n18+RjeyKXGniHgN2nBcei0SAIO8d29CbLlFgIjazuwCRNH6ELNU16nfQj4e?=
 =?us-ascii?Q?wytIL0r52oatTYL4GLCM/eRkjIb2ITM5C+mGLvqkl23qRmPBCQ6Jhn05Pcds?=
 =?us-ascii?Q?p1iAzo1RBbrCblIHcR44pXtUOBTuI8c9qjfb0ffLItt8BWUflWK+HDmuXRwn?=
 =?us-ascii?Q?Rp5YhV4XbV7c6Bl9z60HHJCmecB/dRs3Nuo/UfRL1zNGxQhXlcMUQlTQKck8?=
 =?us-ascii?Q?PXnkSV/do8ZLaQ+ub3aJzj5vMUmcDU9XJ9UejhOH/uVvX2xKWkypCY3/KLre?=
 =?us-ascii?Q?mHmnF7zV47nWHHMqe65QGkHjuKvmfa/UcFZihDNKvFH8Yt51CCh+gBdSu2MT?=
 =?us-ascii?Q?Mc0vFabNTHsV1CzGN6Et0iYKv6cs9e+WNaE85UOIUyOfw8gcNs1XwA+UNgXL?=
 =?us-ascii?Q?CPYpYeq7Hq6i2PpsTx4JAqEL8UDIZNFl1AZveC4T/jdXVwG8m4Oi2YYvF/Vw?=
 =?us-ascii?Q?Z+wMgCL62/wbMwivwFotCMa1lKKpu4PIc4q6cmT7D5uh4K1VZ1IFV5WxhQj2?=
 =?us-ascii?Q?3F483T+JUk4vVAk317ThAo/aOAKEwz38HEAQ1f707s8ATqMvnHYRMT+7Q8uH?=
 =?us-ascii?Q?Q4lSpkEsZuwnJlejPeYNPU7zjqxjaodTRqKrF7pM+BMV1h9JVRQUgdPdYboN?=
 =?us-ascii?Q?Gykx0lcymX2WxCcrbG9Okf9OVt886t+px5Yq0EqeTSp7uhZ4rttKcE1tNijO?=
 =?us-ascii?Q?o8emSUMtuNHwglnuDqEir22weJs+Q27HEg9PbpEXRpWMPPGs+b3vq22QYcAv?=
 =?us-ascii?Q?FFn4znnsnYIgedhvO64Paza2M/sOuATAjvJVctMGZxhvkDjp2cocr6hUsei0?=
 =?us-ascii?Q?SrN9NFr/efwIEFwWH2SYlHqnaQ5N4zZg0xyGgVpLDhZa6y0Bz39dzcHVrENn?=
 =?us-ascii?Q?AOXIH9S+UtBd0IxcYbVzVU9dfE0qrm5Gq8fYnaMYpS3kBDd+P5ceNpdaCAdX?=
 =?us-ascii?Q?CrkhFu7pjBPx2dh//1/a/gs8b0DwHO1sMpNJg4Ok1Q5LGzwYBTl5GZQMgYzB?=
 =?us-ascii?Q?8Bu8NvqNc5+osuM4z3UDRu/7Ih7heF3YLUUwwHXFAUBrp5tY4JbiDg7sS8hh?=
 =?us-ascii?Q?x43bU68ebstQ1pZpXSPStaAxC0bU?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 127e28c3-b53f-4dde-d493-08df64e257f6
X-MS-Exchange-CrossTenant-AuthSource: CY8PR19MB7009.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:59:01.3848
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EA3PR19MB9640

From: Wei Li <liwei391@huawei.com>

The reactor swap of a container handles the container as a whole.
Enabling the container again turns on every nested monitor, including
the ones the user left off. This abnormal logic seems to be a temporary
strategy from the comments.

Update each nested monitor on its own. Disable it before the change
and enable it again only if it was enabled. Return an error to the
writer if a monitor cannot be enabled again.

Signed-off-by: Wei Li <liwei391@huawei.com>
---
 kernel/trace/rv/rv_reactors.c | 50 ++++++++++++++++++++---------------
 1 file changed, 29 insertions(+), 21 deletions(-)

diff --git a/kernel/trace/rv/rv_reactors.c b/kernel/trace/rv/rv_reactors.c
index f57965b30de6..7119dd07cb4c 100644
--- a/kernel/trace/rv/rv_reactors.c
+++ b/kernel/trace/rv/rv_reactors.c
@@ -181,15 +181,14 @@ static const struct seq_operations monitor_reactors_seq_ops = {
 	.show	= monitor_reactor_show
 };
 
-static void monitor_swap_reactors_single(struct rv_monitor *mon,
-					 struct rv_reactor *reactor,
-					 bool nested)
+static int monitor_swap_reactors_single(struct rv_monitor *mon,
+					struct rv_reactor *reactor)
 {
 	bool monitor_enabled;
 
 	/* nothing to do */
 	if (mon->reactor == reactor)
-		return;
+		return 0;
 
 	monitor_enabled = mon->enabled;
 	if (monitor_enabled)
@@ -198,28 +197,37 @@ static void monitor_swap_reactors_single(struct rv_monitor *mon,
 	mon->reactor = reactor;
 	mon->react = reactor->react;
 
-	/* enable only once if iterating through a container */
-	if (monitor_enabled && !nested)
-		rv_enable_monitor(mon);
+	if (monitor_enabled)
+		return rv_enable_monitor(mon);
+
+	return 0;
 }
 
-static void monitor_swap_reactors(struct rv_monitor *mon, struct rv_reactor *reactor)
+static int monitor_swap_reactors(struct rv_monitor *mon, struct rv_reactor *reactor)
 {
 	struct rv_monitor *p = mon;
+	int retval = 0;
+
+	if (!rv_is_container_monitor(mon))
+		return monitor_swap_reactors_single(mon, reactor);
 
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
+	 * Update each nested monitor on its own. Children of a container
+	 * keep their enabled state.
 	 */
-	monitor_swap_reactors_single(mon, reactor, false);
+	list_for_each_entry_continue(p, &rv_monitors_list, list) {
+		if (p->parent != mon)
+			break;
+		retval = monitor_swap_reactors_single(p, reactor);
+		if (retval)
+			return retval;
+	}
+
+	/* Nothing to quiesce for the container itself. */
+	mon->reactor = reactor;
+	mon->react = reactor->react;
+
+	return 0;
 }
 
 static ssize_t
@@ -261,9 +269,9 @@ monitor_reactors_write(struct file *file, const char __user *user_buf,
 		if (strcmp(ptr, reactor->name) != 0)
 			continue;
 
-		monitor_swap_reactors(mon, reactor);
+		retval = monitor_swap_reactors(mon, reactor);
 
-		return count;
+		return retval ? : count;
 	}
 
 	return -EINVAL;
-- 
2.55.0

