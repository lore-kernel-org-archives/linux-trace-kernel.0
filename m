Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798462747;
	b=fJ5j58oQqB2kcFIh8yBJn42iwU/EnGWghw2siTohOKNyE8S6oeM+oodYnkr5B1LeGD0h
	 oPOYFViyNIYrtMZ2SLNCcRFbPGy9J/nts1tQZh9rmAHBM7d7OYREZsVBlsEcZFRzpEJYJ
	 LeO4WgWer02pxxPEdk/Vlu/JiPpf1zH/kv/moxJI3xYERVhLfKh80OY/93NUGhKYCEFxV
	 cuZBGkIwO49K7et3QBjVBpyq7U9HmO76nWsTD2ksxQbUi2zTHFWW+fAmDqF7FAZ8YfNI4
	 m4sE0e8COVvU8C9ZMLy7WKQ/5pxmvY3wlwXQWoKnuUtFzfqYqPwFF5tb9c1YwNU5Gmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462747;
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
	bh=JgF48MWH/DTNw5oYNW3Wgy2/SsWVOhUMV3oGLSi8uNE=;
	b=ZZ0z2ffYCbfgqUWPqZjtzdT18a/8gDaCzHzlo3HjT8w8STrKs6xNMYSPg+E7AV3XQ65x
	 8UvlRasga1YAFtRMckL7KJMC3nPS9I7HEsy4QsPgE+MxX9sOxL0q8OPJibPmNYMAEAs+C
	 B43nhEihKkzAji3ssqFuSSK0WhlmP+z6CwkH81Ti3O9EWcx8rf5VVr1ZFGsPIwbgbZojG
	 z29RVwGStYXJHphpKu7upWJuYvPjrDqGxs4F9nS1uKTrTm3sC3n5YO+Ml3GEs4UDgOGzL
	 pYsk7mk/NmGgnDlujwynTLCEHsdMiuhp2tRdFoVoepZojP09AlnDLtVGcUALcKoXEEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=Zl3xsdmJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.40
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19013040.outbound.protection.outlook.com [52.103.14.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A266606A682;
	Mon, 28 Dec 2026 12:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A266606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=Zl3xsdmJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bLl40HQIciibxoE9B7TUfuxVGV6T73O098pq5QhYCqVijTTZSf2UzvIaDfBOKyn6tun6Gk5DIi1ftgHmT1VtScvdFMiqnOavoNZZXHq5BL2kQYqAjroqj8C7yn477zVgtY0xvjypue9wd35ArftoPi/8rv8FuHlWJ6Sj7p92uxX8x1TW0HVgvgszASajhXmMM8KFNBMEyeyvoeMkDwn8UVZ5e1GZ2baO55Uwjz//tmhZdegLpZSDjL4X4liGuc2sPMDSZo9HkmnL2QSWFkEJbJIT1QFQLUBPt0q7G39KZBDbC9tS2rJH5G7cNsZK3MYFuCWsQ6TtUdveCNzreS15rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JgF48MWH/DTNw5oYNW3Wgy2/SsWVOhUMV3oGLSi8uNE=;
 b=UfrVdxCthp8ho9qWJ6Szo2haLnbxKFJda9JyEaQYICF1xdItiXLb7CmSSw1j19h8EDVVbwqp/lJ80U25I7ZUQPzFF2QnaXhGu1ffVsmTQ1iiAcMQwmtRTlsxBrYd0cpbzkrBjoCl5TfC7ZuleLG19A3V5e/2bu36g8uQ1Jzf6RomsyvmETcXQg+p9L7F9G3fmcAdGu278qqm8+4nATK+pP6ZGCBlZn++feJAwOftIdITPupF0NMnwCe6Y147kGaPaa7fo4r7H1mGcOHIetAFqXRgeUKnI7rrehxovDxXU98xC+Pxc13hr2txS8YFQLfWfDKmxKW8bucyOfCdtckfCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JgF48MWH/DTNw5oYNW3Wgy2/SsWVOhUMV3oGLSi8uNE=;
 b=Zl3xsdmJEJSX/zAjelR2ZOLuZbaJfz9lKudkCRYlwwbtsXWajRmn2JwtOnfs+woccnJYQe2VPW84gl+bvau/4sO9JqmqNFqh/Wn7ZY+DI1Ba2nSQs+vMEZcgUhyFqJ0rr8BA1iyRBchUNlD08fYoQ5Yvh4D54GdGWeVYP/mx9G4DB94cUrrXLAKdo9by+teqNzzBKRSv2JQ2k+bGCRgqNfzDzRUmwH7iTdJwZYdMowTVVcX0kOmu0NXCS6Z+kye0Js8l69DpWaC3rnNqgcr0jaKVc+L8Q91chjjIjA2QkrbXsRIF3RHq1OQqK3HH5HYQNroB1RnR9uz6j6FFoCfz2w==
Received: from CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
 by FT1PR19MB867036.namprd19.prod.outlook.com (2603:10b6:170:55::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 12:59:05 +0000
Received: from CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb]) by CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 12:59:05 +0000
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
Subject: [PATCH v3 3/6] rv: Show the mixed enable state of containers
Date: Mon, 28 Dec 2026 20:58:22 +0800
Message-ID:
 <CY8PR19MB70091255901BE50969E655EDB722A@CY8PR19MB7009.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CY8PR19MB70093315D7763568F917867BB722A@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093315D7763568F917867BB722A@CY8PR19MB7009.namprd19.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SEWP216CA0136.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c0::11) To CY8PR19MB7009.namprd19.prod.outlook.com
 (2603:10b6:930:5b::17)
X-Microsoft-Original-Message-ID:
 <20261228125825.324982-4-liwei1412@hotmail.com>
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
X-MS-Office365-Filtering-Correlation-Id: ca52bf8f-4957-4986-65af-08df64e25a2d
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|55001999006|15080799012|25031999004|23021999003|24021099003|5072599009|260925184616899003|25010399006|41001999006|8060799015|19110799012|51005399006|261223233016899003|40105399003|3412199025|26104999009|440099028;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?RN12XwRvvapDAZRan+CpFakIcd/QzolBXZ3wToSss/h7YFvFZx8UpUzXA8fv?=
 =?us-ascii?Q?kY+ec7WrL9muVUxjXTobEA13HzdHw/Y+SSO3ZbrHTMyxLHwIamg7rCdKNfX3?=
 =?us-ascii?Q?+tKrcTzMLWo2UvivyM1Q5iN/Of79Y7pmOruI0Mr3LUC24R1Xt2kCmAGhYHov?=
 =?us-ascii?Q?eyRun2UlolVgoqO9GyzD0Q0/5h4785FfPOAHXvxehWcdOoSSGNrPEceoK2D6?=
 =?us-ascii?Q?ay8vStmFP7+hAM02xoETOrKHiTQqMYV6dJmmGlo7V8s5ooGYDxkmi+nc5ubS?=
 =?us-ascii?Q?kYrj3b3JBnhn2RNqy58GsNQOqMRgLb0L1hKkdDZYI/nmMLVGEOvi0b8DC0g/?=
 =?us-ascii?Q?PyPSiBDQd6xOiLYDCItcsB2EWpzjb2xOMobg69DOM0eNoGf1zD88iojssbhF?=
 =?us-ascii?Q?SJzJ2UkurG5xSK/3ARVVjCcZrF+EwAeIk9I0Haakj1QtH8C2dl2NG6Qamkdc?=
 =?us-ascii?Q?sccFGqd7lNOSfWvwPmMMKcZeMyErQXjRhlLz04JdKDBsWxmW5UpeV9cdwCEN?=
 =?us-ascii?Q?RLBbDoNU/oFmErd4XIyCsP2P7H5OCoVcUO8MIGppLNrqkSAo8MaTQEXqfn5o?=
 =?us-ascii?Q?vchHiUZIZl+kyhTfjFns6WBenD+A3KlI55nYveuyRAqjk7R2p/YpgikvDDu3?=
 =?us-ascii?Q?oTzzoH1dcA9EB/j1lcULjrqND17qoi+nUrnFW6VDxDhoRSUx9HYFPbDgBZsh?=
 =?us-ascii?Q?3zCRjBAUo2DyMzM8ppyaVjqilnIT7UH9kvJNYg9fEQsplgoBuHS8Q+Jw6Odv?=
 =?us-ascii?Q?vOIpu0lTwP6KuS3GQvlNWOfSLMgi+reANn4vio+ta0itAgU5s84YwQQzVhO9?=
 =?us-ascii?Q?ZzTR1Mwkg65ATjB7dDykApq4bqw7CDumRzapZXEU0/bmPVzr16/2KfUPDVmn?=
 =?us-ascii?Q?D9JRbe+/Duwr5akx3tQEltBrp6QCS8TXHcr2skTUrp9iJA2XoAtsULBswnzj?=
 =?us-ascii?Q?L7b4Mv4XU9dMSIwMMcy8ClZZX8E4O+/FIhejyrhQ6FvTnhItMW908Nk5VW6J?=
 =?us-ascii?Q?rJwu1QR7eliIEdmN9ZysAYxADQ=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?pKrSOSUU4KH4VaxYUcyck4X21hXoWt9gJbbS2A09Ove7UxXMbgugplOX1ghJ?=
 =?us-ascii?Q?RThUzKXlvISmokEKawVQjcPXnMsI6cVYwDq7DSjy96Dcrg5OhdHrwsAEiZO5?=
 =?us-ascii?Q?cLRJZCq0vFTF2/QC8rEpdENjTXmerdQmszQ8bRns15i7bC+Ad4HtoXuu8TF1?=
 =?us-ascii?Q?+nLBEZLwjFCWaVZGokrdjKS2WQR4syh1P5IKWYqMsAlTvUn1PY3qyJCctfEX?=
 =?us-ascii?Q?cquJ6gomRiKQCKzNrcJNevLCBMWy1BMuMytp0QGDFViZ1dhsftKfioc5+HYv?=
 =?us-ascii?Q?aNxtSsl0NfCzBM/Bo7u3e4NatSA31WF7ZDy1mnb3hUHMZovgePVxOzLvfS1m?=
 =?us-ascii?Q?EOB44HGyZf0wFBSkKjhEfccNhYhnYuat8DtipvzmCu+FqKrUmZfabuaWgAxf?=
 =?us-ascii?Q?p7mmaKK1JpbpgFJlCQdSuNj5F5v6ZvLO6chEbQkmUVSCXuioebukNL1Bwc3t?=
 =?us-ascii?Q?zEh+fA15hdpi+p8K5QqZLUw1XtWJiQLWB4Axg5FOx3OsJ9FGELHJJ74bvOSp?=
 =?us-ascii?Q?7bcyOoDIdRHotYzLHH64Y6kvzB5+7eS1IPckKyvbQgNLi6BWlwOyVhRrD/o5?=
 =?us-ascii?Q?9nyKZYU3hTJKYp/GAPggLucAPxr/RSovDiV2+PQ5h8PWVnf5cyhW2UZwQ6OX?=
 =?us-ascii?Q?CQ5gfQeyprUxJCUFbPx+AphZ3Z4YmI42wYcMCz02IB61Il6kyakM9B9IUZMp?=
 =?us-ascii?Q?XV/FHxUmgZvLHVerEAefffZ+Vra2L5U1Y3TThTRc7tqBn7FjhI6TlXRpv0c4?=
 =?us-ascii?Q?jGpkMazIIUboT9biuNfF6/y4oEtODkz0LDox9yKKJ9NGU4LaJC7Vp3C29zZ7?=
 =?us-ascii?Q?M0rH1rWVbH/frIIf7cXxb583lwnd82McSawAJjqzMxnPIzV+jdbRs97gThwl?=
 =?us-ascii?Q?Eu0uzoM6B+rNSo5R0D5KzNttYymLWIgfUJaLo0yO9xm3lAXILK8FY25R9NTU?=
 =?us-ascii?Q?zDs+Fcs5eJFWKnn4qZzcqvF/peAtzCTwXHw2lnj0Oic0ag9/CLtgM28Lcvhi?=
 =?us-ascii?Q?PVzC6kKlE8LyiPuDI3EdHKmu+HvvqdMqgGdr1VHojfN0FWncTLNWxTS3OgcC?=
 =?us-ascii?Q?gCPozbO/WUrsWT93ZunWzu2DAWvyydgJzmd9qn3LbGyG4kDOmXMfZbB8XwGE?=
 =?us-ascii?Q?tO2fo5BmbuCTF648JI5NgcNxCOhO9/ekpXuWoPIHdy6SeE5Cx0SbR3c7VeAi?=
 =?us-ascii?Q?arIlcc3dVBJMyChcp6ReaZb6hptsc+e0eOss+CjQgofmTdVNnh1SJnsmopbZ?=
 =?us-ascii?Q?ZB2TI7Dg1IeUGfHkfJlwohCQVN89bQcLJG3H4w2M7Poq85Hb25E4Msq6f1kT?=
 =?us-ascii?Q?ApEC3PyhOTCqE3wnca3otrT3SgmE6j/hosywugDz6UdYBKuTU+OX1UAnShk7?=
 =?us-ascii?Q?FstI9DIn6Wf6Low+yDo9/AAAhVVJ?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: ca52bf8f-4957-4986-65af-08df64e25a2d
X-MS-Exchange-CrossTenant-AuthSource: CY8PR19MB7009.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:59:05.0315
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR19MB867036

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
 kernel/trace/rv/rv.c | 59 ++++++++++++++++++++++++++++++++++++--------
 2 files changed, 60 insertions(+), 11 deletions(-)

diff --git a/include/linux/rv.h b/include/linux/rv.h
index d83d1a98344e..d63d87fad635 100644
--- a/include/linux/rv.h
+++ b/include/linux/rv.h
@@ -143,10 +143,20 @@ struct rv_reactor {
 };
 #endif
 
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
 struct rv_monitor {
 	const char		*name;
 	const char		*description;
-	bool			enabled;
+	enum rv_monitor_state	enabled;
 	int			(*enable)(void);
 	void			(*disable)(void);
 	void			(*reset)(void);
diff --git a/kernel/trace/rv/rv.c b/kernel/trace/rv/rv.c
index 9a5d430348a6..0c41c4b4890d 100644
--- a/kernel/trace/rv/rv.c
+++ b/kernel/trace/rv/rv.c
@@ -236,12 +236,18 @@ bool rv_is_container_monitor(struct rv_monitor *mon)
 static ssize_t monitor_enable_read_data(struct file *filp, char __user *user_buf, size_t count,
 					loff_t *ppos)
 {
+	const char set_to_char[] = { [RV_MON_DISABLED] = '0',
+				     [RV_MON_ENABLED] = '1',
+				     [RV_MON_MIXED] = 'X' };
 	struct rv_monitor *mon = filp->private_data;
-	const char *buff;
+	char buff[2];
 
-	buff = mon->enabled ? "1\n" : "0\n";
+	mutex_lock(&rv_interface_lock);
+	buff[0] = set_to_char[mon->enabled];
+	buff[1] = '\n';
+	mutex_unlock(&rv_interface_lock);
 
-	return simple_read_from_buffer(user_buf, count, ppos, buff, strlen(buff)+1);
+	return simple_read_from_buffer(user_buf, count, ppos, buff, sizeof(buff));
 }
 
 /*
@@ -252,7 +258,7 @@ static int __rv_disable_monitor(struct rv_monitor *mon, bool sync)
 	lockdep_assert_held(&rv_interface_lock);
 
 	if (mon->enabled) {
-		mon->enabled = 0;
+		mon->enabled = RV_MON_DISABLED;
 		if (mon->disable)
 			mon->disable();
 
@@ -270,10 +276,22 @@ static int __rv_disable_monitor(struct rv_monitor *mon, bool sync)
 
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
 
@@ -285,7 +303,28 @@ static int rv_enable_single(struct rv_monitor *mon)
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
@@ -302,7 +341,7 @@ static void rv_disable_container(struct rv_monitor *mon)
 	}
 	if (enabled)
 		tracepoint_synchronize_unregister();
-	mon->enabled = 0;
+	mon->enabled = RV_MON_DISABLED;
 }
 
 static int rv_enable_container(struct rv_monitor *mon)
@@ -313,12 +352,12 @@ static int rv_enable_container(struct rv_monitor *mon)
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
 
@@ -485,7 +524,7 @@ static void *enabled_monitors_next(struct seq_file *m, void *p, loff_t *pos)
 	(*pos)++;
 
 	list_for_each_entry_continue(mon, &rv_monitors_list, list) {
-		if (mon->enabled)
+		if (mon->enabled == RV_MON_ENABLED)
 			return &mon->list;
 	}
 
-- 
2.55.0

