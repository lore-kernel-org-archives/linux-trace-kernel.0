Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216655;
	b=Zb6jVXD1G4+chk2JWUD+TO82w1VxSDGzaF4KyWeQZnKU6iMLVFglkev8C8qa5bOl5+Vk
	 tScHLo1xhS2EiZdf/vIt+tLDRHhPA9tGP5oig6PyGTPUWY9VgxdPs1f4PYR1Lj9TX3xBo
	 KKk92Hq47JdW5J5jo+SIIz+zl9BlByRZXX7h7a1+ZshQP6Fp59orbdaH/ib1vA5HfX+oy
	 miAGY/F1G8jz0cQsU+RxuJOnpqLBeRXhXuDGG/5YWqhqrzk329SlJmPbNp0BhRiAhNdGg
	 e2LzK5Wu7PPg8AtMoV5+DB/q7o1H4Cqo/ClwbsdwWDiYiwTmJ5JNm0ll0jXwcNjGO8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216655;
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
	bh=aM8OcQzxJerzdTT6htpxnUE64+z7dfHlGERrKyqn/v8=;
	b=gDn5IDNvVkalCOGaNwnXHJCUU1dnXR9k1NTKqgwVql4Kkccxlryo3U1osPZSGVVDFW+B
	 f/YIJe53JfG1Xw3ygEZcxi7coh4THTooUEU9GyDw2AQUqGNTrnHGKl2vmTav+gD6JY9Tt
	 yQ7ZU6VaDV1Y6pv/tlweO0JN/fkXDfsN6MERuV5myIUdk5h8Y4bJkO8hbca650jWXJgs3
	 rTi92yxda+ZqdcYEwyeLd1ZcT5a4lThHXFG01DCtUoOmthsysig1sYLu6lEnS3F0rqDyW
	 HdHffYYfOQwEIUdO8aNlt5TEZJXrhfKl8VNACYt/q40Ey4AqeMSL683tgCqjIRkTE2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=GWrvBWE4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.68
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazolkn19013068.outbound.protection.outlook.com [52.103.20.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82555606A31D;
	Mon, 14 Dec 2026 02:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82555606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=GWrvBWE4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f3qiLec5y/Nyel4FnUl7Ki8RkP5RQgag6aRIrVl6hlBPtwUUSnJyHrkk0FFrfZpzgZvi+++IJzKni7AByNz7R+fLnePndbt/txwfgqA4LHLkX0vzVVq1YtWjx1uwhuENv0IX1Pof/LY1Y9u1/UROPT/I1JdC3TPC1c6+GzzIFktOyF0uF97q+lO1pByEl/oqdm0XHY5YjiIK9IPNCz4Z25gclE7Q69DjPAsMAVuZPLM5pKiPdCXJxceFtLwQqk3IorYwqQIZtJq864AcH72n+75NQifERs4f3HJzhGRdAosymGT19MIfhgrmcQ/HdQ70VgSck4XpbIFnvnKgbNjXSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aM8OcQzxJerzdTT6htpxnUE64+z7dfHlGERrKyqn/v8=;
 b=BBxOmbWAD1DAVlVFGdJqS9wNpQE5ZW3zsE7eR75Qo5ov/DCQS+/LHiUuDOMacn2dekc3jRRtXqYXrZzJQJsKCs1tpYZsEii53w7RoZlzxZoftwhsD53Mzu15RBi2nK7v7PnKvZEiSXs8AsywCbaVfhugT1a9jXD01WOmTFlnbmUcvMWzy4N7uXs9tg77hBK70troWibNNyyZynWsacKvP5A1AgLtdAOUGKTaUqOxhjORn5+etUeAhgVff14iAYXki8Gbl7jVm80p3euaDFfjR33BzQi9Q9HbkxpEZx/Hj/Ni9i7+ZAoMOSQIkNO3WYgsTQR23p4NXgJrIZUl0jyXPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aM8OcQzxJerzdTT6htpxnUE64+z7dfHlGERrKyqn/v8=;
 b=GWrvBWE4MNzrLr422THFpWgEDcdzs5dHqLV79cCqYVblt4L3L8PR0jsqk/KwJ4immVM5/qrHTVIEEJR026gqimcXgfHsQRHRLLFkCcY5MlVJCerGI7EBxJdDdzMEfpGu3SKlKEGd9S0RNHfDvRGgA099YL6ieksu28JUra624bSb2VVdBA1L6ekOlDISzgJ1oAGXWTy+LvemDkwPGwooGLyCsjqrkHcVHsH/73ZGklmsStSHldU/6E9LlpfRYKs1Du7tr4QYHsNFIULyF38o5yEDE0OtWtPhihDif4MQKNBe6Ez9ROz08QneBzVx92l+MSpnm3e8jpJH7PPst1Lv/w==
Received: from CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
 by LV9PR19MB9157.namprd19.prod.outlook.com (2603:10b6:408:2f4::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 02:50:52 +0000
Received: from CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb]) by CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb%6]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 02:50:52 +0000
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
Subject: [PATCH v2 1/6] rv: Mark all reactors used by nested monitors
Date: Mon, 14 Dec 2026 10:49:52 +0800
Message-ID:
 <CY8PR19MB700990569902E30BB4B5034AB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TP0P295CA0044.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:4::6)
 To CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
X-Microsoft-Original-Message-ID:
 <20261214024957.538737-2-liwei1412@hotmail.com>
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
X-MS-Office365-Filtering-Correlation-Id: c0123b07-998a-45ea-22e2-08df598d10bf
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|19110799012|8060799015|15080799012|51005399006|25010399006|55001999006|260925184616899003|24021099003|5072599009|25031999004|23021999003|41001999006|40105399003|26104999009|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?0TtgPNMSWNCEhU9oGI7SKJFTEMJHPPnUP8IU+g3hVji3wXQs8Dv1rHY8Q7A+?=
 =?us-ascii?Q?3rhqa3QI+vMXCDwJZItrCYuST2ijuZDzxNA2sILfAB5GRj07S5vzY+DaOTO4?=
 =?us-ascii?Q?XRZ3XAQJOApTTin5IAGxudekVpyc6OxR6J8XVr+VH65UuBWzX8yYBmoIfPVd?=
 =?us-ascii?Q?KYewS749K7faUm34g8BBp0rYFfL9pakvtpb/nlnKcFT9Vkx4AliMh6KPUe7j?=
 =?us-ascii?Q?zcWNn7JCpBw/A7dqnTrRTiEnffv1hICVASc6zewygzo+cUy3zNH3ejKr3a+n?=
 =?us-ascii?Q?lNG52FPu6q2LY0NPvxxNhi75K52mnhScBI2aRSAQb+SUZOaCyRc8UDfgbMDZ?=
 =?us-ascii?Q?AScoFCEY6n6j4kYdbF1jDtLskOFRha1eqYmV0SAsC9Bhnf8F3LHnqZoMUU3O?=
 =?us-ascii?Q?eh7xu51Ic/I2dOfDfmFp/Qpn2YyEKCjBB6CEKqsDIz+YyI5vmhq6O5dGI7E2?=
 =?us-ascii?Q?pBai+V0Py4sgZNoDZFARRXbwhCDvU9hUloPr1gva9Og68h6tWtn7pwnUflYO?=
 =?us-ascii?Q?qvjEF9suG/ACfNVryvL3xFJsnyghkbPCQr7GlLELJSh+gHIP+Uzmto41UlH1?=
 =?us-ascii?Q?3+Er/nHl7qxUkhpt+W0cgHYaO83T0/A323sqwwu0biDs8e8eJV/b5ZWKDgsK?=
 =?us-ascii?Q?jaI/uNOQNxNIoLK4THdirPpFDQ3i6f9R1bob2klRidimXyO9odUs8HKc9f7b?=
 =?us-ascii?Q?OM7PiouQYWKIPiRHS3gNYBWkBKxS/s9HUDy740A0ICT4BRQ8h7c7E1TxDU2t?=
 =?us-ascii?Q?x+61sg3rx42biMnla9xMwm4ETmGJodATM3MwzQoL4v7vz9VljWDDL0rUcZs5?=
 =?us-ascii?Q?VdZA0TrcM870ZluccLaxf2s+mDTy6Ndq/7wKrEtdmS2QJwTExvJm3N+0Lp1R?=
 =?us-ascii?Q?yYidNHzbI1+Jj90t2NRiBi61/ENsOaDMF+NXNHramBCHbEj5g9CF9VHyVCdg?=
 =?us-ascii?Q?dF4QTPUOhRhrpvEi9qiWQKg5VsizFgkd1gkBTMqkJBEdbtejhhCRa42hUr0i?=
 =?us-ascii?Q?lULiEY0mHC10KDPyY6dL8dTNKA=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?oU8LFcCzvk4BUr66/QIblntO98VbZ8dJPFhRtOxg9QXPilBhkzO1zHdtEVZn?=
 =?us-ascii?Q?b26sbedOL1RWmZJuAo6tEzZPIQ/PhuDkWfTkz3BwpUPTvrTOTw1UeF6KIsGx?=
 =?us-ascii?Q?CQf8KjxB4Fa5cNNWMfhjcbrDC+8/K9O6AagnP7h23lSlaJugdlqwEQFw+HHJ?=
 =?us-ascii?Q?CZOAS55aSCk7vCGVNQWfl9uiyKa2MPiYrNWoqx2DKnIOnLQFAkZXf0cNQoY5?=
 =?us-ascii?Q?APjrWMxfkRb3x5Q1A7tJL/oScy0+1oUi2spft8Kwtju7qwSahNsdzF5rqL2E?=
 =?us-ascii?Q?xdQ52CsZKyUCaeiqJz4iwfmr17hfSnIkuZoNEie78zxkeXLk0GGaHh4+XmiQ?=
 =?us-ascii?Q?w3kYU3Y7ioPwy65BKarbNUcCdZtqGQB8anWPmQskzz0ixWUgI/39iv8/iEML?=
 =?us-ascii?Q?V5M0u/DFe8hUcykGhCPT21tumTGclZqecLPsgkE9+sQwZ+CTkTNyOB7xe5x0?=
 =?us-ascii?Q?T8mVKLNqtdLpNZh8gQm9AH/nasyMNKrS1VGtUglOg0KcxEgEl2VJ8niFSeEI?=
 =?us-ascii?Q?lSg0tIUTtezaBq3XO/vFnZy9Txy1uxYExQH/C/Q7JmAn9KFlRriCIW4NM4lw?=
 =?us-ascii?Q?LQ3LtPdqbi5Euht9T16lMS4cXkyuPZBg8C15W3ACxMzkjqm8htLFZakZtj02?=
 =?us-ascii?Q?ZJxWU3Ox9YT6BWw6lrsW0U8sbfwlzh7bmZmLZzOsSzgyEXET6Fk8mtNy8DwS?=
 =?us-ascii?Q?NAZs6r6YI1+ZN4sIMQA4579UvHZSa/sDIpEkod/t456YtWEGyncujzUTQ9Y6?=
 =?us-ascii?Q?5PJFoXcNj1aKfXs6pdhG2dyrqCSgSRvsI09VrBH/1vFQGBOlMiVAZt2fgyu6?=
 =?us-ascii?Q?wBML+hT7W4zvYAix2tzWBWfvpXD1zF7yCC4CdmmhaNMmZ2XQ58GsxQolNzbd?=
 =?us-ascii?Q?R7J/Q7xq0TxRLMpUBCTfQLGPxHFrIJcXk0yXeWFq5TXGpFFGlbfXXYZrRCK0?=
 =?us-ascii?Q?Jc4ZA2K5jh8U8B+C5B4gizmAQ0UmmCnRG5asIO3kKlrghaAtXg8xwG7xyJwG?=
 =?us-ascii?Q?Lsx04blohHo01EnLXHncVMQNpVpcwUDjSAFNCTwxIp60I7kjhOwSOZH1NBzS?=
 =?us-ascii?Q?GyHS2uxgYhMDu5MJZO6wO9xqLuwtX7+Vkj7VcuFHY98mfkPmoAx/D4wTEHtR?=
 =?us-ascii?Q?IhS4gXrQZvaeOzaO5WUKLVfYsS6DoaoGCE/AGyHQBMBibNSeJ9VzKkz61QSg?=
 =?us-ascii?Q?GQNidymMNY84nvPQJhb5oleUZgDO0NE4dBrz/AzYDGcbV5PRoelNJR+SCd8d?=
 =?us-ascii?Q?UVgQ6fSWEDGlqtcq9mTbIHU3dvYZQToxaD4E0wstx6d/HjLchshlwgWmx3kU?=
 =?us-ascii?Q?HSI8FNTr6lFKOn1+VD1eiZoc6zNRB8uXPbjcNt4oJdV5wzYAD8I4ilz4rM90?=
 =?us-ascii?Q?+w/rDxHn4y/wAn3CkZCAXt0WIjcH?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: c0123b07-998a-45ea-22e2-08df598d10bf
X-MS-Exchange-CrossTenant-AuthSource: CY8PR19MB7009.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 02:50:52.4102
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR19MB9157

From: Wei Li <liwei391@huawei.com>

Each nested monitor carries its own reactor pointer. Changing a single
nested monitor's reactor leaves the container view unchanged. The user
cannot see which reactors the nested monitors activate.

Mark every reactor in use by the container's nested monitors.

Signed-off-by: Wei Li <liwei391@huawei.com>
---
 kernel/trace/rv/rv_reactors.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/rv/rv_reactors.c b/kernel/trace/rv/rv_reactors.c
index 8e57a95d446b..fdfe5cb0434f 100644
--- a/kernel/trace/rv/rv_reactors.c
+++ b/kernel/trace/rv/rv_reactors.c
@@ -134,6 +134,27 @@ static const struct file_operations available_reactors_ops = {
 	.release = seq_release
 };
 
+static bool monitor_reactor_in_use(struct rv_monitor *mon,
+				   struct rv_reactor *reactor)
+{
+	struct rv_monitor *p = mon;
+	bool has_children = false;
+
+	if (rv_is_container_monitor(mon))
+		list_for_each_entry_continue(p, &rv_monitors_list, list) {
+			if (p->parent != mon)
+				break;
+			has_children = true;
+			if (p->reactor == reactor)
+				return true;
+		}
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
@@ -142,7 +163,7 @@ static int monitor_reactor_show(struct seq_file *m, void *p)
 	struct rv_monitor *mon = m->private;
 	struct rv_reactor *reactor = container_of(p, struct rv_reactor, list);
 
-	if (mon->reactor == reactor)
+	if (monitor_reactor_in_use(mon, reactor))
 		seq_printf(m, "[%s]\n", reactor->name);
 	else
 		seq_printf(m, "%s\n", reactor->name);
-- 
2.55.0

