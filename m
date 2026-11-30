Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796056215;
	b=QMuiHywvTyVXjTe3WW2zbxV1qK+fgmt1quNhK0ofOSL8DIjQP7g2S1zRBuMSdgEHocDL
	 cRIu0+H5a9T0EocLSy7qadw4Z27NEExErxbLSLHKgteLWHUV1xuWupmaIF1eYdSNcPr3O
	 eud+ax//lf0VIZ1ZZUkYS2jzxGN5KVmnnhB10FaJXQ4kcxXIE1xZxVxD70Nwt39Z9J0XK
	 etR6VI/aok0dqh+bM+/wPp4cDj0dZnx7H0KG0WvkZjI/67T5y7iix8J0F2J9PIUU7Ip2J
	 8CJ1XNDLphC4lBLtk7YY51ffy2LPBMnSSiKco8Ytr8v2lEnoMCEk2LeobepybaHx24Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056215;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=0EiAFpQbif0CcsBgoXle2tBqSqHfsEdycCj33NqUiDs=;
	b=PYLs2bz88MHzIr0OSM45zL0iZrzEVM+OvzATfZnKjRYqKPAeh8xOKbUK7g422g5B8Yur
	 gIJUbtKTpkPnf7Z5n1Q2A8GG3RyQJ5sdcFV85iBw1XeRy/EYihS7wm5+7fbutyvqfXFVx
	 HpqPBRH5s1isbAxFtv5mdwO8xOljuFDwQ+lXxkcMn/pgWJVNOAnS/G8SuTgCi/qal0uji
	 V9dgNuhnrQhD0bwlU0zRbjgjMVvL0jADDpzIk7J9+R3tQ0D6GssM92VQgq7GBckCvhAL/
	 ZFzzEzLwB6eWEpSzgZOOK0ZoBQPfsaCy7xT4rumT6wwkOr4ymDot8dLNXNdraOomt6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YyRpPwKh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.58
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012058.outbound.protection.outlook.com [40.93.195.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800FF606A32A
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 800FF606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YyRpPwKh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jVZ2+UAcjVhupSB3uhlvXf22FI21NZTMrBmP+BqLTWVf0ewH8EJC8bdKzsWKOClBgWnaM9XhnpbguhYlmVRjfGM95u5/JnF74JJDNRaHt90ZfN8gfeYmGJa2fY3HqEHFajl8m2gqPFFNnjouCYi/MlWuWSZouCj3x7e3akZ9r/3Wzo2+f4r/8KTB+bPopHWiM0UY3RdbOoBm3g/+03LZaDcSFD9Gq9Mv3U8a399hlTu/roK3a29VeHrVZRdvdCiLja4Sn5jubVxR126v0aNGR2yM/QUbZeOc+c5V+XWhWGyYhhOwSmoVL4+FAEZH7BszI4nLvpnHNJKEo9H6HW70pA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0EiAFpQbif0CcsBgoXle2tBqSqHfsEdycCj33NqUiDs=;
 b=bMKGga6BrwgsMIEDrcYB8uy3KdDVB0kKhC21B0dPNZHim2IWmTeboFT9T/WK0GtDg3/ao4vahbcqBu4s0RhLTy/Q6wrxkWBybXlVX7CKKxh7hb39sCmMIjtr64cOD6SkNAjE4W0rD7N3HrB2VMRa81nRRYUUjYO3ZkrqKn2MB53ThDzj+KSZ3PtpT0w0n+aFarGjwsM9GkgorFllwOGwsBbpzniw0xqWbQQezV8+SYBVJiqaUmS7fR/mvjO0VkyMck4rffY1GlaiAIiTuYZsp1m/fTYQAmnW4BIGE/s2t4Gau/rKOzElUw5WZE6oVzWnV2xeMz0datmoasFvx+w3ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0EiAFpQbif0CcsBgoXle2tBqSqHfsEdycCj33NqUiDs=;
 b=YyRpPwKhKnf5Vf5NJDGR/rs/pRFYjwrbPhGfrfmFsy7RwBXAeDGqDar8urm+cayQcc7p/2CjKfe8ME1IZery7I8skUKJqORNUPuqA8z0QSf96TSb6cxvl3qBEWijH334wwHDM9YYWRFCZvlx1BvVZ4B98dCS6rR7Da5mKKZu4DeVGCdHC9Xr+NAg6foFX76QUnWfmnjFejjYUT4DyAm5rv7cGl8c9wgZDCexbuhrFQAIPRlqdCtkgbrHdBKu3HqWf5sxm2rVm2YTgF7g9nmY6LrwBINEaCiqAQ1eNFrN9DkRFwfN002opcDblgAFpuf/5ogdK0FGK73XK5WpBYXjAQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by SJ2PR12MB8805.namprd12.prod.outlook.com (2603:10b6:a03:4d0::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:30:06 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 16:30:05 +0000
Date: Mon, 30 Nov 2026 11:30:02 -0500
From: Yury Norov <ynorov@nvidia.com>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	David Hildenbrand <david@kernel.org>,
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Kairui Song <kasong@tencent.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Peter Zijlstra <peterz@infradead.org>, Mel Gorman <mgorman@suse.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	"Liam R. Howlett" <liam@infradead.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Yury Norov <yury.norov@gmail.com>
Subject: Re: [PATCH 10/11] sched/numa: bound cpuset trace masks by nr_node_ids
Message-ID: <aw2kivt32qCDRpof@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-11-ynorov@nvidia.com>
 <sashiko-outbox-239132@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-239132@kernel.org>
X-ClientProxiedBy: SJ0PR03CA0023.namprd03.prod.outlook.com
 (2603:10b6:a03:33a::28) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|SJ2PR12MB8805:EE_
X-MS-Office365-Filtering-Correlation-Id: f3ec09b6-491f-4ec9-b066-08df4eff30d0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|10070799003|4143699003|6133799003|18002099003|22082099003|11063799006|10067099003|56012099006|261026121527099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	Yp2jolGYzBiyfILuAPOsyVEoSL9DIRV/Juq/Bce8lOa64Thqk08Niin17B+kJBALfAGXnUP+GSAopMap1WEM9UdKINqPGPLJujNrGLi4Qa+905427D3ANIM9PORrZSbmqM+oKR+RmI4P9sGjKBhubzXdBBsN6bVgoMc1/xZvu/brZ+CmKvt1DPKw06dyuowo6ecSKTPJF4p2/qgESuzt7rWgZz6RQlBg3hQzWF7qXwYdPaNd0+joBtASjP93f7Ci9IIECcfLrfeynzyreDF07Aen8FHuMIBFLxGhDKwJU/wdQH5w/udZKZT7JujvuJ/qrlfqp7iNKMzz3oXhn+VoWRi2vVEQCARuamrRvjPD/uHjdl840a1dQU6rUqZSBCqr+E5N+ChutyfEehH6jVlVjQcB6cfVAgJjvpQQuQ+tMGSiiWB7Oy5aTZ4oo51EWrL7ZMg+qVhUVMNeNGIqeY+H9zzTMq9JdeksZA2h9dCGTZXfZXDDOOPsVVFd8UfhoJQpe8u53SKlfg/JeWVYXs4wBolfB1g00Cj1YaNTVkQQxm21zEGPlBewtyxR8Fcqs8pwkpgN72s84N+jl+zCEziRCyPWGv1/Z8jNXUrkCxhjmoJ5ZaArAGpXQ7h3cGStcRzORkwDGw9Ywe+d8CtdfVazqhPksr3f/sfUkfcBToV8T64=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(10070799003)(4143699003)(6133799003)(18002099003)(22082099003)(11063799006)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?n9kNnaohO7CSG9DOdwV1x6YwEZxt8xEt/rdwEHZW22Ifiepa8hI7eeTHR79r?=
 =?us-ascii?Q?TczZAw4avADXJUdXSe9SuIQ4ZbhX233Ahx1h/LJeOWHTk+A5xOu9Ezjuihha?=
 =?us-ascii?Q?E2B62K69gwoib9cRefJIYIkEZEyuqLaWkovZhE6Xby39wL2/PdN2lX6mMQqy?=
 =?us-ascii?Q?Zq6O/G+PZj667G8cWbZwWapy+OjC0DETTa+bvUMT3nAw3jlnZlpY1y0N9Ygy?=
 =?us-ascii?Q?cj+VieAXnHvcowjuiaIrG6bvMdgBfHmJRruq8jJVcPcrYkINkKQaCkzcmAp/?=
 =?us-ascii?Q?0AKLDD4Z1PF6JEBzrUYiHzvAZH/rRJHSB09Qx87C71m/Omj79asIc5Z2PAx0?=
 =?us-ascii?Q?kvpHEBPst7pgZ4QOpscvhL0aV1accmi82WV4uy78tQUfXTpMIC/6U8iW4D7K?=
 =?us-ascii?Q?Vcv3sDeUyHwb1l5tPDcEypqYF/1OhizQ7cE5G2M9hHCBv/UNfZpldJ+8Dh6L?=
 =?us-ascii?Q?b+3C5IAQYN1C3iDFYeCO2CBh7G/jmo3Hl1VuZbHblm7Ro3Ew8D6T64Q3rqil?=
 =?us-ascii?Q?bY/HcGAgcMygR/s5cAs+oTsoy+lkChwtucZjvyo99f2zmt6dpMDp49DqgAmK?=
 =?us-ascii?Q?S5kqSgAYEOBfSsnyC1vbFy6FhQwPv1IhOgfwK/2VFESs+KvLfR5flMxZQXzR?=
 =?us-ascii?Q?4lgKn1awe+Ke2FPCj7OqPZ65j+hQqes49yA3TEhr5TFohSah4vu9A66cKeTy?=
 =?us-ascii?Q?PYp+7tF9uiubldoEqr2hoYpdB+aYH1ZE/evROp1LQt0UF/TFGMJhpaJVi0Ag?=
 =?us-ascii?Q?iBFvgcelAfulWn5XEufsxBjgZYROZlU0WyITxOeTgTSYWoE8gTkv4YAP0+0i?=
 =?us-ascii?Q?loqzqR1xB2Da0ygjkXNCPNO5q3SrdDWzMxM4NXSVIrQVb56Xa0d8WUHw901/?=
 =?us-ascii?Q?RLuV5iyTVTaNNx7XcGW03LrlkrNu1u6nNT1PbM1U+J+qKFA1drHfjTgt9Qxp?=
 =?us-ascii?Q?GAr7LeYg5+MtmTbIM3nGpQeika083VN8+J8kzkDuFjc1VecjETCb0Dy2Gz+C?=
 =?us-ascii?Q?U5s8yNHK1b5cXkXTtBAZ57uUBNPThA9qBLy9akPS7ImOUnSAt/2JIlf4i1YV?=
 =?us-ascii?Q?3pIVIoD5mJCeV/e1qQz/bxKQVGEqMBS5dH6jKtCmhWDZd04LFf3AEa50LFGB?=
 =?us-ascii?Q?ofYNZ3ET5+pJtrE3rkgJZePNMssMs/qFZ6WqrO9vNZMnJK7MxYNm1HYP8EF0?=
 =?us-ascii?Q?rhCXNu+6FkNITPFEQ4x4GB6pHEzG9wYlK03KmpDjKmRu/E3iXQwXxqHqesWv?=
 =?us-ascii?Q?2tj+HQwYxYgyDL6zV4FyqizyMcViadJNOB60ZM9QaDEgKeGFyontptNs2C22?=
 =?us-ascii?Q?+F1LJFu9XtEnpBowB5ER7xfjIZvvITZ25jH0JCkEs6hnYGUtiUQqBcNfIwIz?=
 =?us-ascii?Q?/bafeqOSYhCu1svTK6ZbscB/HprAQMt6d2GTBkxUgVvmG6lIYsxsJJJ818Ay?=
 =?us-ascii?Q?/oWH8Ap1SnBcaI6JfNGrG1s1Xzy7dZ1TdoKqgOkgE0wDFZhrTLgPg4kCcW/C?=
 =?us-ascii?Q?Mj66cXoiahv9Gvjo4BpvMs7cY8poHPSRj/IFA3znUjqPWqJHt5E+oL36mPun?=
 =?us-ascii?Q?2tHZuzLMTLqRBrEjhy5rxwpqMyiOyEQQjoYMw1llMXFgy49PJhbhQsub7uEO?=
 =?us-ascii?Q?CUWjiHEqQqKbXQ6ljzl+mNXePnS/koq8qn0XazXWuQqqdmiIENkTLiy/s+g5?=
 =?us-ascii?Q?j/TlDYwB1cQeTjbzGeMAlvFuZc+J6jytIG6fNu96At4ASTRcMic9Q+or/9AR?=
 =?us-ascii?Q?UVcKSTwiE+d7uM648UEusqkFoBkzCBhQ0AZL+zoXyryCZVZrXkM6?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f3ec09b6-491f-4ec9-b066-08df4eff30d0
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:30:05.8282
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +paGoYRb6KqNYXza3cCQ2Sl6VLHvVZJ2RyHppGHZuUEaJyI4XmbTBC8t8xO/Y/5BQ54U3zRCVm0Z+j5HV4IDDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8805

On Sat, Nov 28, 2026 at 11:02:56PM +0000, sashiko-bot@kernel.org wrote:

> >  	TP_printk("comm=%s pid=%d tgid=%d ngid=%d mem_nodes_allowed=%*pbl",
> > @@ -802,7 +803,7 @@ TRACE_EVENT(sched_skip_cpuset_numa,
> >  		  __entry->pid,
> >  		  __entry->tgid,
> >  		  __entry->ngid,
> > -		  MAX_NUMNODES, __entry->mem_allowed)
> > +		  nr_node_ids, __entry->mem_allowed)
> 
> [Severity: Medium]
> Does passing nr_node_ids to TP_printk() break userspace trace parsers reading
> the sched_skip_cpuset_numa format file?
> 
> When MAX_NUMNODES > 1, nr_node_ids is a runtime C variable rather than a
> preprocessor constant.  Stage 7 stringifies TP_printk() arguments directly into
> the tracefs format file, emitting the literal identifier nr_node_ids into
> print fmt where tools like libtraceevent, perf, and trace-cmd cannot resolve
> it when decoding raw trace records.
> 
> Since nodes_copy_and_extend() already zeroes all bits from nr_node_ids up to
> MAX_NUMNODES in __entry->mem_allowed, keeping MAX_NUMNODES in TP_printk() will
> still format only the active runtime bit range via %*pbl while keeping the
> tracefs format file valid.

That's correct. The fix is simply dropping this chunk. I'll do it in
v2, or inplace when merging in bitmap-for-next.
