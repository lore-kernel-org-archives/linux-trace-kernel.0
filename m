Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.88
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798462741;
	b=OdOlDB3veIT5jIc1QVJLg3DB7x3S/SUPsGMYjFHGN7SVmFG1IMXa3v+aCS/1TXvNYpVw
	 IgO6Z1CyACyALZ1pJ5eUhGegqZuOuoFF8GdEjoxSdd2RuJJHtrfrCYTZOp4D3LdpjYTM4
	 5igHXQUIrz+ee+XtwUJmuLyJcoCebk6+VC/pLL31HXGn6nrgI8ur5I38jQ4s/sUxr+HUf
	 UPwAu5fLPg1lFofZvFFEY38BHjJswF03VkMth3shNTnfL+6Xn2zg6nlVwqRY0kgYndQkQ
	 3xWn6nLu1TLrEKdSznwASyg97Fxrh7V1W7sImjKxenPAHV4yPMQ+vhVoDhSyHKPzIyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462741;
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
	bh=NJBKG6K0MtGN5zxMqe3jEFfPAbjzKDLoPnyBZxxZ0yM=;
	b=YoRj1rSKB8wPTYY14dQTfyQ8GF4uOX+TAnq2xydfUfNN5sTISOomVPPBWW7mHu7gAiN3
	 w+l8QKZuiU2nm5csPXzrbf5pcLAHnqqV0b3PbscArRfgeu2bIPrjzWNn8/nispKEzHWIW
	 ArOn3nq+tJI2H0RaglINHkN4tPq/B+rMuI0V3620zRIQq+8IG4mDXgTaTtC6pBJNV/CwQ
	 J9fWMmxHk4zz+Df9rQiElm7mvOjTLpDF7YwXSx+/MvA+XXpuSfbcYv/zscm9sDWzs4pZW
	 47dnQnZuTAHuguM4sCMR6IlU/RTX/ZXLZ181KIgZihbYa9NXcz+UpCsigo+aOk+8DqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=fUcICS+r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.88
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19011088.outbound.protection.outlook.com [52.103.23.88])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E416A606A682;
	Mon, 28 Dec 2026 12:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E416A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=fUcICS+r
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IUkutGMFI5RQVyU/hKxfLnrjfBBWJG70Y/U6MLBqFANM7xUTQ8OX+A6VqECcLsk1+RARoCf3amwbDaRal9s8ZrRpuowYQU75R68oWq15bQmxL9xwqyaCdgFeO+YZrb9ecE+zBCWspz3OuP4qdhXB4UaO1PYVL5gXHlk5hyLXh/YMyF6TjEZXSFOHAMb0wMBVIrrRLDogK58qY8Wz1JWjRm8b8Zasm+o/eNnH6aT1Jpg13gNlcgWQMPbWX8TKd/TWaPez0h93I1/oDpdOoCgm4h4qVwyGKYfhTZj0o9H+TEWRQ7a2d6O8W76n0Sm1pYOYXkXrizPxs6aJPct8UOKzyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NJBKG6K0MtGN5zxMqe3jEFfPAbjzKDLoPnyBZxxZ0yM=;
 b=CrXObNvmmnffNtlgvFgAIysS0GIm+Mqv/aI58tz0QsJs3C9AEHY3R4GO5EWpKg0cWCEs0C4Omv8AgV2sI5xl6YqJdF56qZ7ZExo/zjpwWseHqgtGvY7/MuXILtM059iXKbvJ2MEEyIRcmt7El8yLxoFKf0VHALH6vuY9nlxtJxh+vQ64TOUgADgXrUAsNst1LAB/VUYYBCqaVIsWrwZ+I242an2g43z0AxLMk3gozatbnae4h4r1FCi0HP2it5jJ/f594OGkgso7gD+hbf4z5oJqygNFf86N/eygpl8ahEQNMRkG0UNLZBB934AJXVO03FGHg29zCp/5Gw/0jVNFkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NJBKG6K0MtGN5zxMqe3jEFfPAbjzKDLoPnyBZxxZ0yM=;
 b=fUcICS+rsoulEbCJ07fMdZl3lV+YoByNeCzduI6ewut3POCyhfAQpUXeCn695RxluVPEaImsAzt2DrG6O8XNosa3s2t4kmGygyXbEQog9BmsqxgeR5saASKe5h/ruMINgo4tJcl7xgr0SUQRFR3J2qAAsVF+3HxC3xgo31YYAF1xZqd+Y+/yoNQN3vpo5gULxmE7tvPt7JZTwGNvEyXiWIkMaU6oYnssmZP5E3ve6LId8VtMDPueFn7vZUByXkWat2B0lBq/GJs97rmqZ2vogA5F2bsEC4NDok0qiH9YaIumqMiYzV580EF5ZVwclPCwZAm133DnBX23gnjznfEEtQ==
Received: from CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
 by EA3PR19MB9640.namprd19.prod.outlook.com (2603:10b6:303:2b0::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Mon, 28 Dec
 2026 12:58:57 +0000
Received: from CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb]) by CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 12:58:57 +0000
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
Subject: [PATCH v3 1/6] rv: Mark all reactors used by nested monitors
Date: Mon, 28 Dec 2026 20:58:20 +0800
Message-ID:
 <CY8PR19MB7009005EE249F1404235316BB722A@CY8PR19MB7009.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CY8PR19MB70093315D7763568F917867BB722A@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093315D7763568F917867BB722A@CY8PR19MB7009.namprd19.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SEWP216CA0136.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c0::11) To CY8PR19MB7009.namprd19.prod.outlook.com
 (2603:10b6:930:5b::17)
X-Microsoft-Original-Message-ID:
 <20261228125825.324982-2-liwei1412@hotmail.com>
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
X-MS-Office365-Filtering-Correlation-Id: 2181080e-2451-47c8-faf5-08df64e255c6
X-MS-Exchange-SLBlob-MailProps:
	CLk2x5OX5VamqICzye+315pYcDqahkiGcP5B+YSMoAuiz2EbXC0S8q5TiBdCAZZti1gGDAbJG9tlm9nfDP0lWyHbjoqDQn6QJmbHbAK8ebWjA5oCxuR+S+4+LvZV5NV6sG84YoepEeyCmVj9AUFbyS6UZ+o3WLNB7deFj/j+bH6fWxG4Qlmu5+oZ/MCqTq7BYl9iM4mUhOqQH83AiptmizG0BxnHO5rcFEGeEWBv7tZbK3jxvpvLH3Pp0JbW9LuPwUiI/zsoON5QNjgiRHcz89gZh6Nj6zEtA+kso8gdlOSZhfij/7scckCWI7ZpXjrOx3KDfoIKxtwR7kum6mW7osERDbexHAQ3S9dQ4/OXPOw+VuitTm3UA7YTZrw//5NVW57tdDt7CqZQFY93H/1q9YQYM0hPflpovYLWaivEnrIf0O+PbTMU65ZKlmMWedQrbM4At1pZtq4cWuG2UUaMnfXy6j8cGpL51G+JpeOytPIh41MPkVqYh/zchhNGYbszF2QPuVeXKxbIbZTfLRn960QtcLjXLSajMi0j9sjsGzqVRBjMNykSdZJXlscDweBMnIRSk3QU/1taI3jT5a52ZVfY2jlq6JKKfTgobs2uIKPXec3aNS+Rzde9aIBlels8dEjQ3aXJx5IBLjGlgGc/tG4Vi3pFRzcuWYqYu2GiwYI04vqj2bQQx1nm1YArj1Eu/F4SSshwkZe9Up1FxMYnTQ==
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|41001999006|25031999004|19110799012|23021999003|8060799015|260925184616899003|24021099003|55001999006|25010399006|51005399006|15080799012|261223233016899003|440099028|3412199025|26104999009|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?UuLQzcRFKc+GjwRl6cYEU4Kt21RePC4yBrbTIqE2lghzj9ml4WbiTv2049uS?=
 =?us-ascii?Q?WgU8qRHnPFxCWGRfHTeUTZi8oo9IOzTmLpgCRFe0PdBqrPkqqrMbFzAk3K8+?=
 =?us-ascii?Q?VdcXQmglTQOl3mV8gyd9cbLUqJsl/r1uGk7v322ood3TKFznfBAkLNr5HJ5E?=
 =?us-ascii?Q?jXLxFkzZB2XKeGpMfkRyt2sKYEHqxPjwVKl3m8G49zAR24FXMf1eQXCt7x5S?=
 =?us-ascii?Q?7hCe5BUWDPGjFT02Y7qfhYD0or7uaS4K0neo/Oi6BX4qww1+sZEuYrl04afX?=
 =?us-ascii?Q?WxQw6oRuQPBvD+JT9Gb9/L87EigEJgpu5VcfLzDdpic2G1rG3AUwiIunFFsC?=
 =?us-ascii?Q?6B8WcI7jh7H3CAAI0ND7gCdZXkEdfULYw3QQwDeG/ThcaFUOZcxMoUOgrB7j?=
 =?us-ascii?Q?5IEO6RfypE/wSDjJa8CKw87w1//IaLRoxHo+kBrAl5uUTboo5oFQ6UfQyiYM?=
 =?us-ascii?Q?cDPgstXiD0GVSbQqPtfGfFz3w8yYWHRSnDqdQx6pjjX+iOVfb+0Q8SO/e6yB?=
 =?us-ascii?Q?BgiQeLYNas31StXSniBIudSW3kEHpngugEyMPPkidTVXCyB4jcHEPxQZs1SB?=
 =?us-ascii?Q?HwB9WG+xPn4bpIhTMh0gBERNnJhxZTTehmcptpDXYiM6jYcLkDrwl8Vn4Vdv?=
 =?us-ascii?Q?9p3VB225556vwIWBYIZL9qS0OVweuWVTocpq65bEz1fOCIieRJRp4rS350dU?=
 =?us-ascii?Q?jqcWjisCldERbTTLspnOvtHSemB5XggLECgqTzZ4sCTqUq/Ie8broBs6ovO/?=
 =?us-ascii?Q?kwkwZ0yzRdOKka0b2ZJxOIMUlcZQ8SOL5A3fOHXuuDpSy9829ry7KapD9qP4?=
 =?us-ascii?Q?QcczZ6KVFp7IgQEpgzUBViXZHDpHQb38KMeupTPDnQiiQAsGsFKM/GW2phzL?=
 =?us-ascii?Q?d/gGP3v/49yJanf4w1d2eK6/jGjGZ5NAU+DSPOi2qbq56rgz/u06Wm+1ytm2?=
 =?us-ascii?Q?oHYWowCLeJXphwPkWpeMWMrsREn6zJeRI3nHlryvB02bUgX/tOhpl82AXegv?=
 =?us-ascii?Q?qyzh2jFXiGArn5TRAK8iz3e/1w=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?MCnS1wHzqbmVzPIipoGD4yMSSCc1N/MrtquaFa0llKIBc/1taU3wkVYjPw1d?=
 =?us-ascii?Q?Wj2PFtV31n1cHTcTfUyTE/8WsWu9MAh/KHdWzUEc1HyJvGVw51NNteGzpPBS?=
 =?us-ascii?Q?YJzQM9jJXO4hhUJCKE/JJYEoOe6I7bKhqitqOtihXcpSBFcoc9f3lrowp0IJ?=
 =?us-ascii?Q?D/Scfavetk/EqvRRmYAdBbjqtiqTQHwgkA5IXrAqESaz/vKQmzHMrRBV0SkV?=
 =?us-ascii?Q?R5LxzyAj13md9IzsQ9KqV+diBDrEcED9JAo8wM9xmQ+GshQK2HU3EId6GZha?=
 =?us-ascii?Q?X67m4ZdXbTzb/ikLOVIt8eGw5fa5SAQq8nZf4HjqJHyu8WWzM+Lp1DgNcxbs?=
 =?us-ascii?Q?6UtzVzvS7nY37K1SYKHLnep0rMjU7ijJytmjqxPF3nFAxUOUUk9o15kPPe5I?=
 =?us-ascii?Q?5vk2TWIMjT+8cpGZ5hfmSznmTbvu2qzydwgnWUklYDXYKultyPgANkYBIVEd?=
 =?us-ascii?Q?0fFh+3ATaJCMRwu7ggkNsbsM871Z/pQ9jcSmDHOqn9yS0tzXEMQujijjXs7M?=
 =?us-ascii?Q?t9jCfZpHovxu5t7Mu9lMbskc6kBPmDa7svXWNIY0AB9sjng5avynQbvg+L1+?=
 =?us-ascii?Q?0Kb1EQA8CiqE8jwIBeMo1ULEg8MlENFDTGPxelOH5dpiljrhICX0NmgGcotW?=
 =?us-ascii?Q?9gONXAI2SrYbmbc1PsoQGpotVxY0PcQFIRgiMFjGkjTsnFh1vhVEbSWOLoK0?=
 =?us-ascii?Q?nv3Z3XWC4RcoTcpFCPSPRhQwvgNyu6MvRiX82QwxRPtGOJOrbcQoy6yAJD5c?=
 =?us-ascii?Q?NdHU8Fs5a6KG4Qog8U+PCn1BwWbN+X2PLZR8NLBWEaUApzEm+12Fn/YPY4Lb?=
 =?us-ascii?Q?MpKCVE085src33qTj+JuzeibofdEPffH+RIrfBuReX2MqflSt2fouo5hZfNj?=
 =?us-ascii?Q?oWQZ7fqW8jDP9FzCLdsr4uTc6hgTv0gP2hU/bjryuyC31k/jTeWYkO7q/N1x?=
 =?us-ascii?Q?T3gCEToJn5nM2QpAXKuHTU+gFyp9qybQQuyBGQQ7YSQ5/3hZVtYQcqpcKKzc?=
 =?us-ascii?Q?sMLUua+wqDsgKxwhNFgdofLhchFXzZR0d9gLVhdwE6zAfvLoUph7bgtQePsZ?=
 =?us-ascii?Q?89Rfy47YgBwSfk7H7XTfITuGWuAyRN0QOXmAPzNhYbvb55XTP974uOYT6Hii?=
 =?us-ascii?Q?+VSJnXTH0VVwehkO6eSc/MaTaJjdH4+YL+4j4ysWgLcqz1m6+eQnSgo0Chuu?=
 =?us-ascii?Q?VenIpEFz49DBqBWnSw7DDXBfij2Ja3lizOt9xbsEbr2uZkhRjSbu/KR0SVem?=
 =?us-ascii?Q?ibWnNO4i1fRALnu1y9/clRsZZvQW9rR7xdlMWdT/wHhPvQcKfzORys+2AmFy?=
 =?us-ascii?Q?md58ZM/IC5CMuEXdYN4qhb2pXXVQAD6yaBK2xSwyk1fF8WI3quP125AESMqR?=
 =?us-ascii?Q?WSEPfx8/TRCwF2NrTrXmUqB36fQu?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 2181080e-2451-47c8-faf5-08df64e255c6
X-MS-Exchange-CrossTenant-AuthSource: CY8PR19MB7009.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:58:57.7047
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EA3PR19MB9640

From: Wei Li <liwei391@huawei.com>

Each nested monitor carries its own reactor pointer. Changing a single
nested monitor's reactor leaves the container view unchanged. The user
cannot see which reactors the nested monitors activate.

Mark every reactor in use by the container's nested monitors.

Signed-off-by: Wei Li <liwei391@huawei.com>
Reviewed-by: Gabriele Monaco <gmonaco@redhat.com>
---
 kernel/trace/rv/rv_reactors.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/rv/rv_reactors.c b/kernel/trace/rv/rv_reactors.c
index 8e57a95d446b..f57965b30de6 100644
--- a/kernel/trace/rv/rv_reactors.c
+++ b/kernel/trace/rv/rv_reactors.c
@@ -134,6 +134,28 @@ static const struct file_operations available_reactors_ops = {
 	.release = seq_release
 };
 
+static bool monitor_reactor_in_use(struct rv_monitor *mon,
+				   struct rv_reactor *reactor)
+{
+	struct rv_monitor *p = mon;
+	bool has_children = false;
+
+	if (rv_is_container_monitor(mon)) {
+		list_for_each_entry_continue(p, &rv_monitors_list, list) {
+			if (p->parent != mon)
+				break;
+			has_children = true;
+			if (p->reactor == reactor)
+				return true;
+		}
+	}
+
+	if (!has_children)
+		return mon->reactor == reactor;
+
+	return false;
+}
+
 /*
  * Monitor's reactor file.
  */
@@ -142,7 +164,7 @@ static int monitor_reactor_show(struct seq_file *m, void *p)
 	struct rv_monitor *mon = m->private;
 	struct rv_reactor *reactor = container_of(p, struct rv_reactor, list);
 
-	if (mon->reactor == reactor)
+	if (monitor_reactor_in_use(mon, reactor))
 		seq_printf(m, "[%s]\n", reactor->name);
 	else
 		seq_printf(m, "%s\n", reactor->name);
-- 
2.55.0

