Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796380151;
	b=dFTfpDAHam63oFjX1Ppnqnlj3vwHud+rJ1fRIRpm+y0kBUlma1LY5B7kZHDZiD9OvWFr
	 swBSqL2AIt+opt+Tk44Ct/vS4FeVq1hWs6TYqpLL0VwBVFBWYnFkLbmft4B6Lhd8FZrD+
	 YotjCcKh7tEliok3bC65QFu3q8hYJHxEZk/5mkQoeDMmvy+/AfihYKGqukcI4JeFI0C8i
	 3eb4xQH0L426uTS3lL2g3Ht5OJRQqkpNkoIY1oXhN+0dXHlZu7Fr+sbecFQvYdYevE9T5
	 G4ECtMqqEM8VpWyq9TIk6MvjWgwCGfQ7O8N8gbjJzapyndla7WnXGPY4hEw+IIYL0KA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380151;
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
	bh=IsFmUkg5VoUyco/PAftGerYGTjiEz6o1ve0xyzx4Aa8=;
	b=dk91EUQ5yIGLpjix4TGk8HYtN0hpLxWwS5ZBed0687UADHgouw36lhpIOA3HtPCWDlfw
	 4UmmQ2RG2xnjY0AZo7cbNzJ3/5Oa9e9sm1VZovlqHkLcImkWc6OH8RBStC/LyD7V3invU
	 kdp9vA13mBSeGurMU23eOSK1Brbmu6LP4tNe1ppA8h+0kdmKcn/meQR4ZwUVNyfDoTE+C
	 JcK0+C9rsCFQxLL9Iax8EaSqLxxTuuXUrmZ4X8ideHtiTNGo5ByBkb1N579eO6fYZNaC9
	 njIGNvz1/6CKhtMt3EIzqZj3WKO9a8blTwlwVFh2C81vzjyTYU+vfOtoe5DlzOuCTTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=H+wTynVv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.56
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011056.outbound.protection.outlook.com [52.101.52.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB7A606A697;
	Fri,  4 Dec 2026 10:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB7A606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=H+wTynVv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y5t1jNpikV3nJUhWqpkq71WQRxfZPx/Ut824XmZu6Q7N1ypyIcvJkzZbL/aYXNoLc1SSoqmbV/6bxfAN0JQfbz9jL92OGj5qWqjXuL+2hMhOqz2ptHiwhE5rMWQkirGwUjt3iQv7WJqARWuZmzZXTF44POWOOPTE5ovd7gDCOrapgSaMHZV2l/5JLdVF/0N1UsnJdyHUvj4tDOBrXliVxcJdJIxEzBMEeKXBjTs8QTXAzBsQT+Ezwl0zmGwWmNbbTAbN8ujkycPKArRRgITBwvM1HN89JBgz9FvIcq3HQEzyT6fpUJuoqlSHMt2fUfHxITm0roC3kqAT5joOLOIK7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IsFmUkg5VoUyco/PAftGerYGTjiEz6o1ve0xyzx4Aa8=;
 b=RjZjkGvXFPZqtYe0b02wSuLY5JHxW99aDUHPXpvYyxI+9xa8MBJMSB0Tjz4zgkRrGGao0qAbSjlXJSTa0tPQ7HubnLFBHMRh2KyosBtlGSyvl60d21G5M/xUDCEByVfBl4bJp6WZCR7hSGosc+Ixmeqh5CIiGUtRPHhS0KCf9TwaSWRclQKgBnPoczOJ3a9xtGcFvlhmoZ2LyfuJUEvBcp3JKHTkQcLfj8AlJlZUmbv2rbEmOMRsKuaXlIwJym4h6Wn9mcO73hfbWRpFOWu1hXOwSUD/y1k8XFz5tumYug+op7xcynKjoonTMFE0URHibUqV/ckMKFhAZCnnE3sw7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IsFmUkg5VoUyco/PAftGerYGTjiEz6o1ve0xyzx4Aa8=;
 b=H+wTynVvnS9l9AGswdM8HU6/Y6Ba8VH3BEVyovvT8+s0TBaLZH9JMCSHEDOmiWqQprPK5CDGTiMypvE+THeVgZLa8uG227O/pFXqkLIDYMVfFGpqQX5WuPLHNqKEdW6Bk4szVJdxPhV2odTpKRMUtOSDDw7AJysLGsP1Hqw0603xbKztQUU5utNcbDI8cMbJ04uVg7N0w5l5UeuqSs4JBBmpZb2A3NdVXY0rBjYQWxVf/nWdnuBbSQViSW5tXxku+1NP+mwY+Qho//Ldq94jQy7yg98Z3WC8DKqMnBo25WN5Q8EG5PZMHJNtdeT0lNPnH1Fo/zxCVz1K9g47U15mJA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by PH7PR12MB7937.namprd12.prod.outlook.com (2603:10b6:510:270::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 10:29:06 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 10:29:06 +0000
Date: Fri, 4 Dec 2026 11:28:56 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: linux-kernel@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Nam Cao <namcao@linutronix.de>
Subject: Re: [PATCH] rv: Adapt handle racing preemptions in nrp
Message-ID: <axKV6PhOz7eUZ4z9@gpd4>
References: <20261204080908.129943-1-gmonaco@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204080908.129943-1-gmonaco@redhat.com>
X-ClientProxiedBy: MI3PEPF00007542.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::4d0) To BL1PR12MB5174.namprd12.prod.outlook.com
 (2603:10b6:208:31c::19)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|PH7PR12MB7937:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b8799af-2d8b-426e-143f-08df51f16c7a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|261026140227099003|10067099003|261021123027099003|56012099006|11063799006|261102123227099003|261022075727099003|261009223027099003|261021121427099003|261022105027099003|261026121527099003|261028144727099003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	xCzTbRstIzo8Nqboi/AW1C2Dy9IRqUFPjavosDxgVVdmcin0zcUAZsa3RBY+lD1VNHDdXV+DP0TjYA6jNsyx3NUm2ItlvXJJOWKwq5QawYCisWBJuFI8LIgsQb2CPvLdsIBs/STy+qX65nAZwg7Ar4UP+YFCquskrC3q3Wz78l+LSgOLN1epa/6m/bE2Xo3EM7KKb9iFF6TTk3RyvBdHSNS/zMhEaX/Ro27XGwJp4v2Q681tx1yKHzkl/ZGgb2EzQUsn9kBsVGXImZbZBzw2fuUDqGD3ZmiKSlm6EKYEL7iBU4q5t8G/uopqyPBW+9DIyTLxyl+3SvvF8hEuKTAYAecV+XAHivd84BM03Uysu5nhMVFXRlZksu+o9i3tIL+i1ObnIhJVX8oY8nYDHd6JhpQOYivOoUFvQ4JwXfQc7b7Qu9LWXYcluoDIpcpQTLa6DFd6NW1PkO7Kbj4Di7xjCMyHbuO4gaNQKLbhd+Fvqa5vLt0chJBJ46ab7ZXkCermGmGJ5JLVDiE3aKtsyfDtBquAUDXdIlOmuMPOVMpVJ7tXhLhU6cZ1B0M/7abOVaQKlk1Om/TLlFpkbrmyeSzZNhkCpJP4EFJr9NVyRk38AUYwfRFxQMpKXJxL0k5DO1psLFZ0SScNTvA9SP+4xRLbHjQgmlDV+HmOllqYA9+dIx8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(261026140227099003)(10067099003)(261021123027099003)(56012099006)(11063799006)(261102123227099003)(261022075727099003)(261009223027099003)(261021121427099003)(261022105027099003)(261026121527099003)(261028144727099003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?blX9HuGMwzgtPE3eGUpM8FUzqhuSUficL8FkWoc1jEQVW1SXQbqChj7sTnG5?=
 =?us-ascii?Q?afZ3XHxbWQPDabwMqWAD/hohp+FLrdH4BiVxzRPBOVF8c02vnBTBcCaLLXDc?=
 =?us-ascii?Q?aN8C6Oit/26tNKiclCbLQW42b2zJsqwYxFv1t4jNodMx3jIAnpyx5khnSXZm?=
 =?us-ascii?Q?weug41xjVYdVYia9h1jVy4MTnxWLy0iY/O2rIncB1R6B2786I9A1ztteONrc?=
 =?us-ascii?Q?Op/Z97Vabq2MxHxvpUb0z1x83aXxQmobZcdArhpK/RWN5i82mKT8/lFVdRuE?=
 =?us-ascii?Q?htDHQl0vJgTy9JRNETB6NX9hkL7WLh6xpgtK+hrh1+GCfR7wS8JZ93HYIW4e?=
 =?us-ascii?Q?Y8v2fLe1q05K1FrvjN7Y6WF+P2/mBvWg5ZXOL+NNspyu1iwvzVAFL1fllCDy?=
 =?us-ascii?Q?/Xz4d5bwS/F0RxdvXN6tlvrBCjwVdHV7LQVClwPUjE22CLsulSzYW+3F5eey?=
 =?us-ascii?Q?1AQhsRyYuZ7lhHQeOHUbNPh86c/9DEQbfpk0mnM3zHSir57GXvz8LpILfq/1?=
 =?us-ascii?Q?tkIP6R6Xf3Ipd+nBd8dvGQA0aKiKfpzom1suhOvhjyzFDmXSsud5NFZNgvLA?=
 =?us-ascii?Q?Swvs6vD/qMYTNobRiCksLNaTWSWkQH/37OJKcuekYX529rJwyWwS0C511Oy3?=
 =?us-ascii?Q?DGG+pYtomqbN9j3plZqSDfZb/atavNNx7YI6urOJE73vAr8gqOS0CjgUc7UG?=
 =?us-ascii?Q?82WIzqJKnV6xJ3+gYKJwNydOeihrlMfX/yJ/pA4qyUkkkozJhyRXDJkSwm2z?=
 =?us-ascii?Q?gBz25//Pj68aNbsxKAG1H/tidbVDX7esCcv3OmIAV20eTaEB9tCBdN2wb167?=
 =?us-ascii?Q?hEgCAjDdxlUZ+fozw5PK5WW4jWDb4Tfy8dZTTil5ky4e+zVrJoWHR1WghF0Z?=
 =?us-ascii?Q?LRcGf4Iqbok1cIjWl2S4Sde7+xW7ObV9Qj1X6cDmfXNyoVk74ueyA4A8htsb?=
 =?us-ascii?Q?RhZgnIEgzqILD8v41fnex2c+o4LlCkvbd2xqT6zIy4d4RVklPK1/yq/Q0CqK?=
 =?us-ascii?Q?7Urm0s2zUsRUlIq/wMAvjtX3TSMKwSnscx8Cux5TjobKUvYAbrYu4NmClf2n?=
 =?us-ascii?Q?usuYXnYSVWP9iN8G2W/ycPbsbkcqkhWuF2IrKTxbWbGG1q3LxthdrBu4d3w7?=
 =?us-ascii?Q?aOit3HZzdSFjieIN5VlffRYf9stHQIRZJEnBhHhr7jfUIbmRy32kEoivpzFN?=
 =?us-ascii?Q?FcycxJzt85LS86SlbH6rekMsmKfumDCyuF5/bDmoduSf0P6yy/sFMGkRa+xj?=
 =?us-ascii?Q?0jjrMWFADuDp0j833sAQced0jz6aPA/Go0C6mk029/5k5UArBDpjltcdePJF?=
 =?us-ascii?Q?v6WPJwFpxJfVQb/my6dh4t2vGcSvUCHKcrVxb5z+vcjgyS9L7xljsQ8kfyiv?=
 =?us-ascii?Q?VhrQBaYZTPqA4D4eQiMaawSEVTt7ecrIsX8Op0pyj4kon6SUq32kd3YjWlWB?=
 =?us-ascii?Q?gjkgcgJuuA93B/eU/7a23F5lla4/k+INBXy5KWdlVMDeko+AOUwF2A7+Ccz5?=
 =?us-ascii?Q?EtUiSvT1a8z42X+kvAM/GY5hlXiA5Mjo50ziAEbbvh1AjRY2UTh/N4w95BeS?=
 =?us-ascii?Q?/cwtgnMsSkUWGXXO76QPQ9pV6VkRRa4o9maLllv41OZ+ppnPPDnxs+PQu2ff?=
 =?us-ascii?Q?5njr/g0ouO0JVAH65YZCQi0f/Xev33G2PW5IAzrfi9+uktlrk1tDOEN6IGtO?=
 =?us-ascii?Q?SeO+ocxov5zx94hSLVbCKYOUW7ar6hoa2eDLy3QOupO7UrxHb7KAIo/SGfmI?=
 =?us-ascii?Q?zoxBkNnJ/Q=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b8799af-2d8b-426e-143f-08df51f16c7a
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:29:06.0494
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JdCVy6EfL1KK0sXgb4Gn4pd4szoq18BEemPu4Hecg7M80O+XLt4rgXhmbCyO+GSYoEyPBqjlpZlxxY3nGeRqcg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7937

Hi Gabriele,

On Fri, Dec 04, 2026 at 09:09:07AM +0100, Gabriele Monaco wrote:
> As Prateek pointed out and Andrea validated, the schedule_entry event
> may be seen before the set_need_resched event that caused the
> preemption. This rare race can occur because the schedule_entry is
> emitted before taking the rq lock.
> The nrp model expects a strict order and catches this as a violation.
> 
> Add a branch to handle this inverted order. Essentially allowing a
> preemption provided the set_need_resched is visible before being done
> scheduling (switch out or sched_exit if there was no switch).
> 
> This weakens the model because it allows a preemption without
> need_resched where the flag is simply set later in an event unrelated to
> the preemption.
> 
> Guard this by transforming nrp in a hybrid automaton and also mandate
> the TIF is set when preemption occurs.
> This applies in all preemption cases besides a nested preemption,
> where the flag is cleared by a racing scheduler call.
> 
> Cc: K Prateek Nayak <kprateek.nayak@amd.com>
> Cc: Andrea Righi <arighi@nvidia.com>
> Cc: Nam Cao <namcao@linutronix.de>
> Signed-off-by: Gabriele Monaco <gmonaco@redhat.com>

In addition to the issues reported by sashiko, maybe we should also add:

Fixes: 53bc5c556b82 ("sched: Set TIF_NEED_RESCHED before calling __trace_set_need_resched()")

That commit moved the tracepoint after setting TIF_NEED_RESCHED, making
this inversion possible. Before it, the callback completed before the
flag became visible.

Thanks,
-Andrea

> ---
>  Documentation/trace/rv/monitor_sched.rst | 45 +++++++++++++++++--
>  kernel/trace/rv/monitors/nrp/Kconfig     |  2 +-
>  kernel/trace/rv/monitors/nrp/nrp.c       | 57 ++++++++++++++++++++++--
>  kernel/trace/rv/monitors/nrp/nrp.h       | 48 +++++++++++++++++++-
>  kernel/trace/rv/monitors/nrp/nrp_trace.h |  4 ++
>  kernel/trace/rv/rv_trace.h               |  2 +-
>  tools/verification/models/sched/nrp.dot  | 21 ++++++---
>  7 files changed, 163 insertions(+), 16 deletions(-)
> 
> diff --git a/Documentation/trace/rv/monitor_sched.rst b/Documentation/trace/rv/monitor_sched.rst
> index d3ba7edc202f..c2cc8f25ac18 100644
> --- a/Documentation/trace/rv/monitor_sched.rst
> +++ b/Documentation/trace/rv/monitor_sched.rst
> @@ -225,8 +225,8 @@ occurred, as the situation above is hard to pinpoint::
>    |                           #===========================================#
>    | schedule_entry              |                       ^
>    | schedule_entry_preempt      | sched_need_resched    | schedule_entry
> -  |                             |                      schedule_entry_preempt
> -  |                             v                       |
> +  |                             |                      schedule_entry_preempt;
> +  |                             v                       |  need_resched == 1
>    |                           +----------------------+  |
>    |                      +--- |                      |  |
>    |   sched_need_resched |    |     rescheduling     | -+
> @@ -242,7 +242,8 @@ occurred, as the situation above is hard to pinpoint::
>    |                           |                      | <--+
>    |                           +----------------------+    |
>    |                             | schedule_entry          | sched_need_resched
> -  |                             | schedule_entry_preempt  |
> +  |                             | schedule_entry_preempt; |
> +  |                             |    need_resched == 1    |
>    |                             v                         |
>    |                           +-----------------------+   |
>    +-------------------------- |    nested_preempt     | --+
> @@ -250,6 +251,44 @@ occurred, as the situation above is hard to pinpoint::
>                                  ^ irq_entry         |
>                                  +-------------------+
>  
> +The ``schedule_entry`` events are emitted before taking the rq lock, this means
> +that they can race with the ``need_resched`` event. In practice this mean that,
> +although the ``need_resched`` event is what caused the reschedule to happen,
> +the monitor might see it *after* the ``schedule_entry_preempt`` event.
> +For this purpose, the model allows another branch, for simplicity represented
> +separately here, that allows a racing preemption provided it is followed by a
> +``need_resched`` before being done scheduling::
> +
> +    schedule_entry   #=========================#
> +    schedule_exit    H                         H
> +    irq_entry        H                         H
> +  +----------------- H   any_thread_running    H
> +  |                  H                         H
> +  +----------------> H                         H <+
> +                     #=========================#  |
> +                       |                          |
> +                       | schedule_entry_preempt;  |
> +                       |    need_resched == 1     |
> +                       v                          |
> +    irq_entry        +-------------------------+  |
> +  +----------------- |                         |  |
> +  |                  |     racing_preempt      |  | schedule_exit_vain
> +  +----------------> |                         |  | sched_switch_preempt
> +                     +-------------------------+  |
> +                       |                          |
> +                       | sched_need_resched       |
> +   sched_need_resched  v                          |
> +    irq_entry        +-------------------------+  |
> +  +----------------- |                         |  |
> +  |                  |     racing_resched      |  |
> +  +----------------> |                         | -+
> +                     +-------------------------+
> +
> +Excluding coming from ``nested_preempt``, all ``schedule_entry_preempt`` also
> +contain a guard for ``need_resched == 1``, which is especially necessary to
> +avoid false negatives in the backup branch where scheduling must be visible
> +before ``need_resched``.
> +
>  Due to how the ``need_resched`` flag on the preemption count works on arm64,
>  this monitor is unstable on that architecture, as it often records preemption
>  when the flag is not set, even in presence of the workaround above.
> diff --git a/kernel/trace/rv/monitors/nrp/Kconfig b/kernel/trace/rv/monitors/nrp/Kconfig
> index f5ec08f65535..61a5846aa0f5 100644
> --- a/kernel/trace/rv/monitors/nrp/Kconfig
> +++ b/kernel/trace/rv/monitors/nrp/Kconfig
> @@ -4,7 +4,7 @@ config RV_MON_NRP
>  	depends on RV
>  	depends on RV_MON_SCHED
>  	default y if !ARM64
> -	select DA_MON_EVENTS_ID
> +	select HA_MON_EVENTS_ID
>  	bool "nrp monitor"
>  	help
>  	  Monitor to ensure preemption requires need resched.
> diff --git a/kernel/trace/rv/monitors/nrp/nrp.c b/kernel/trace/rv/monitors/nrp/nrp.c
> index 4b5646a70094..be6f4a036079 100644
> --- a/kernel/trace/rv/monitors/nrp/nrp.c
> +++ b/kernel/trace/rv/monitors/nrp/nrp.c
> @@ -16,7 +16,39 @@
>  
>  #define RV_MON_TYPE RV_MON_PER_TASK
>  #include "nrp.h"
> -#include <rv/da_monitor.h>
> +#include <rv/ha_monitor.h>
> +
> +static u64 ha_get_env(struct ha_monitor *ha_mon, enum envs_nrp env, u64 time_ns)
> +{
> +	if (env == need_resched_nrp)
> +		return test_tsk_need_resched(ha_get_target(ha_mon));
> +	return ENV_INVALID_VALUE;
> +}
> +
> +static inline bool ha_verify_guards(struct ha_monitor *ha_mon,
> +				    enum states curr_state, enum events event,
> +				    enum states next_state, u64 time_ns)
> +{
> +	bool res = true;
> +
> +	if (curr_state == any_thread_running_nrp && event == schedule_entry_preempt_nrp)
> +		res = ha_get_env(ha_mon, need_resched_nrp, time_ns) == 1ull;
> +	else if (curr_state == preempt_irq_nrp && event == schedule_entry_preempt_nrp)
> +		res = ha_get_env(ha_mon, need_resched_nrp, time_ns) == 1ull;
> +	else if (curr_state == rescheduling_nrp && event == schedule_entry_preempt_nrp)
> +		res = ha_get_env(ha_mon, need_resched_nrp, time_ns) == 1ull;
> +	return res;
> +}
> +
> +static bool ha_verify_constraint(struct ha_monitor *ha_mon,
> +				 enum states curr_state, enum events event,
> +				 enum states next_state, u64 time_ns)
> +{
> +	if (!ha_verify_guards(ha_mon, curr_state, event, next_state, time_ns))
> +		return false;
> +
> +	return true;
> +}
>  
>  #ifdef CONFIG_X86_LOCAL_APIC
>  #include <asm/trace/irq_vectors.h>
> @@ -73,6 +105,15 @@ static void handle_sched_need_resched(void *data, struct task_struct *tsk,
>  		da_handle_start_event(tsk, sched_need_resched_nrp);
>  }
>  
> +static void handle_sched_switch(void *data, bool preempt,
> +				struct task_struct *prev,
> +				struct task_struct *next,
> +				unsigned int prev_state)
> +{
> +	if (preempt)
> +		da_handle_event(prev, sched_switch_preempt_nrp);
> +}
> +
>  static void handle_schedule_entry(void *data, bool preempt)
>  {
>  	if (preempt)
> @@ -81,17 +122,25 @@ static void handle_schedule_entry(void *data, bool preempt)
>  		da_handle_event(current, schedule_entry_nrp);
>  }
>  
> +static void handle_schedule_exit(void *data, bool is_switch)
> +{
> +	if (!is_switch)
> +		da_handle_event(current, schedule_exit_vain_nrp);
> +}
> +
>  static int enable_nrp(void)
>  {
>  	int retval;
>  
> -	retval = da_monitor_init();
> +	retval = ha_monitor_init();
>  	if (retval)
>  		return retval;
>  
>  	rv_attach_trace_probe("nrp", irq_handler_entry, handle_irq_entry);
>  	rv_attach_trace_probe("nrp", sched_set_need_resched_tp, handle_sched_need_resched);
> +	rv_attach_trace_probe("nrp", sched_switch, handle_sched_switch);
>  	rv_attach_trace_probe("nrp", sched_entry_tp, handle_schedule_entry);
> +	rv_attach_trace_probe("nrp", sched_exit_tp, handle_schedule_exit);
>  	attach_vector_irq();
>  
>  	return 0;
> @@ -103,10 +152,12 @@ static void disable_nrp(void)
>  
>  	rv_detach_trace_probe("nrp", irq_handler_entry, handle_irq_entry);
>  	rv_detach_trace_probe("nrp", sched_set_need_resched_tp, handle_sched_need_resched);
> +	rv_detach_trace_probe("nrp", sched_switch, handle_sched_switch);
>  	rv_detach_trace_probe("nrp", sched_entry_tp, handle_schedule_entry);
> +	rv_detach_trace_probe("nrp", sched_exit_tp, handle_schedule_exit);
>  	detach_vector_irq();
>  
> -	da_monitor_destroy();
> +	ha_monitor_destroy();
>  }
>  
>  static struct rv_monitor rv_this = {
> diff --git a/kernel/trace/rv/monitors/nrp/nrp.h b/kernel/trace/rv/monitors/nrp/nrp.h
> index 3270d4c0139f..e2e71a940d32 100644
> --- a/kernel/trace/rv/monitors/nrp/nrp.h
> +++ b/kernel/trace/rv/monitors/nrp/nrp.h
> @@ -11,6 +11,8 @@ enum states_nrp {
>  	preempt_irq_nrp,
>  	any_thread_running_nrp,
>  	nested_preempt_nrp,
> +	racing_preempt_nrp,
> +	racing_resched_nrp,
>  	rescheduling_nrp,
>  	state_max_nrp,
>  };
> @@ -20,14 +22,25 @@ enum states_nrp {
>  enum events_nrp {
>  	irq_entry_nrp,
>  	sched_need_resched_nrp,
> +	sched_switch_preempt_nrp,
>  	schedule_entry_nrp,
>  	schedule_entry_preempt_nrp,
> +	schedule_exit_vain_nrp,
>  	event_max_nrp,
>  };
>  
> +enum envs_nrp {
> +	need_resched_nrp,
> +	env_max_nrp,
> +	env_max_stored_nrp = need_resched_nrp,
> +};
> +
> +_Static_assert(env_max_stored_nrp <= MAX_HA_ENV_LEN, "Not enough slots");
> +
>  struct automaton_nrp {
>  	char *state_names[state_max_nrp];
>  	char *event_names[event_max_nrp];
> +	char *env_names[env_max_nrp];
>  	unsigned char function[state_max_nrp][event_max_nrp];
>  	unsigned char initial_state;
>  	bool final_states[state_max_nrp];
> @@ -38,40 +51,71 @@ static const struct automaton_nrp automaton_nrp = {
>  		"preempt_irq",
>  		"any_thread_running",
>  		"nested_preempt",
> +		"racing_preempt",
> +		"racing_resched",
>  		"rescheduling",
>  	},
>  	.event_names = {
>  		"irq_entry",
>  		"sched_need_resched",
> +		"sched_switch_preempt",
>  		"schedule_entry",
>  		"schedule_entry_preempt",
> +		"schedule_exit_vain",
> +	},
> +	.env_names = {
> +		"need_resched",
>  	},
>  	.function = {
>  		{
> +			preempt_irq_nrp,
>  			preempt_irq_nrp,
>  			preempt_irq_nrp,
>  			nested_preempt_nrp,
>  			nested_preempt_nrp,
> +			preempt_irq_nrp,
>  		},
>  		{
>  			any_thread_running_nrp,
>  			rescheduling_nrp,
>  			any_thread_running_nrp,
> -			INVALID_STATE,
> +			any_thread_running_nrp,
> +			racing_preempt_nrp,
> +			any_thread_running_nrp,
>  		},
>  		{
>  			nested_preempt_nrp,
>  			preempt_irq_nrp,
> +			nested_preempt_nrp,
>  			any_thread_running_nrp,
>  			any_thread_running_nrp,
> +			nested_preempt_nrp,
> +		},
> +		{
> +			racing_preempt_nrp,
> +			racing_resched_nrp,
> +			INVALID_STATE,
> +			INVALID_STATE,
> +			INVALID_STATE,
> +			INVALID_STATE,
> +		},
> +		{
> +			racing_resched_nrp,
> +			racing_resched_nrp,
> +			any_thread_running_nrp,
> +			INVALID_STATE,
> +			INVALID_STATE,
> +			any_thread_running_nrp,
>  		},
>  		{
>  			preempt_irq_nrp,
>  			rescheduling_nrp,
> +			rescheduling_nrp,
>  			any_thread_running_nrp,
>  			any_thread_running_nrp,
> +			rescheduling_nrp,
>  		},
>  	},
>  	.initial_state = preempt_irq_nrp,
> -	.final_states = { 0, 1, 0, 0 },
> +	.final_states = { 0, 1, 0, 0, 0, 0 },
>  };
> diff --git a/kernel/trace/rv/monitors/nrp/nrp_trace.h b/kernel/trace/rv/monitors/nrp/nrp_trace.h
> index 2e13497de3b6..70682a53261a 100644
> --- a/kernel/trace/rv/monitors/nrp/nrp_trace.h
> +++ b/kernel/trace/rv/monitors/nrp/nrp_trace.h
> @@ -12,4 +12,8 @@ DEFINE_EVENT(event_da_monitor_id, event_nrp,
>  DEFINE_EVENT(error_da_monitor_id, error_nrp,
>  	     TP_PROTO(int id, char *state, char *event),
>  	     TP_ARGS(id, state, event));
> +
> +DEFINE_EVENT(error_env_da_monitor_id, error_env_nrp,
> +	     TP_PROTO(int id, char *state, char *event, char *env),
> +	     TP_ARGS(id, state, event, env));
>  #endif /* CONFIG_RV_MON_NRP */
> diff --git a/kernel/trace/rv/rv_trace.h b/kernel/trace/rv/rv_trace.h
> index 2f8a932432c9..373e939d8b3c 100644
> --- a/kernel/trace/rv/rv_trace.h
> +++ b/kernel/trace/rv/rv_trace.h
> @@ -154,7 +154,6 @@ DECLARE_EVENT_CLASS(error_da_monitor_id,
>  
>  #include <monitors/wwnr/wwnr_trace.h>
>  #include <monitors/snroc/snroc_trace.h>
> -#include <monitors/nrp/nrp_trace.h>
>  #include <monitors/sssw/sssw_trace.h>
>  // Add new monitors based on CONFIG_DA_MON_EVENTS_ID here
>  
> @@ -189,6 +188,7 @@ DECLARE_EVENT_CLASS(error_env_da_monitor_id,
>  
>  #include <monitors/stall/stall_trace.h>
>  #include <monitors/nomiss/nomiss_trace.h>
> +#include <monitors/nrp/nrp_trace.h>
>  // Add new monitors based on CONFIG_HA_MON_EVENTS_ID here
>  
>  #endif
> diff --git a/tools/verification/models/sched/nrp.dot b/tools/verification/models/sched/nrp.dot
> index 77bb64669416..cbab8fec6c57 100644
> --- a/tools/verification/models/sched/nrp.dot
> +++ b/tools/verification/models/sched/nrp.dot
> @@ -6,22 +6,31 @@ digraph state_automaton {
>  	{node [shape = circle] "nested_preempt"};
>  	{node [shape = plaintext, style=invis, label=""] "__init_preempt_irq"};
>  	{node [shape = circle] "preempt_irq"};
> +	{node [shape = circle] "racing_preempt"};
> +	{node [shape = circle] "racing_resched"};
>  	{node [shape = circle] "rescheduling"};
>  	"__init_preempt_irq" -> "preempt_irq";
>  	"any_thread_running" [label = "any_thread_running", color = green3];
> -	"any_thread_running" -> "any_thread_running" [ label = "schedule_entry\nirq_entry" ];
> +	"any_thread_running" -> "any_thread_running" [ label = "schedule_entry\nschedule_exit_vain\nsched_switch_preempt\nirq_entry" ];
> +	"any_thread_running" -> "racing_preempt" [ label = "schedule_entry_preempt;need_resched == 1" ];
>  	"any_thread_running" -> "rescheduling" [ label = "sched_need_resched" ];
>  	"nested_preempt" [label = "nested_preempt"];
>  	"nested_preempt" -> "any_thread_running" [ label = "schedule_entry_preempt\nschedule_entry" ];
> -	"nested_preempt" -> "nested_preempt" [ label = "irq_entry" ];
> +	"nested_preempt" -> "nested_preempt" [ label = "irq_entry\nsched_switch_preempt\nschedule_exit_vain" ];
>  	"nested_preempt" -> "preempt_irq" [ label = "sched_need_resched" ];
>  	"preempt_irq" [label = "preempt_irq"];
> -	"preempt_irq" -> "nested_preempt" [ label = "schedule_entry_preempt\nschedule_entry" ];
> -	"preempt_irq" -> "preempt_irq" [ label = "irq_entry\nsched_need_resched" ];
> +	"preempt_irq" -> "nested_preempt" [ label = "schedule_entry_preempt;need_resched == 1\nschedule_entry" ];
> +	"preempt_irq" -> "preempt_irq" [ label = "irq_entry\nsched_switch_preempt\nschedule_exit_vain\nsched_need_resched" ];
> +	"racing_preempt" [label = "racing_preempt"];
> +	"racing_preempt" -> "racing_preempt" [ label = "irq_entry" ];
> +	"racing_preempt" -> "racing_resched" [ label = "sched_need_resched" ];
> +	"racing_resched" [label = "racing_resched"];
> +	"racing_resched" -> "any_thread_running" [ label = "sched_switch_preempt\nschedule_exit_vain" ];
> +	"racing_resched" -> "racing_resched" [ label = "irq_entry\nsched_need_resched" ];
>  	"rescheduling" [label = "rescheduling"];
> -	"rescheduling" -> "any_thread_running" [ label = "schedule_entry_preempt\nschedule_entry" ];
> +	"rescheduling" -> "any_thread_running" [ label = "schedule_entry_preempt;need_resched == 1\nschedule_entry" ];
>  	"rescheduling" -> "preempt_irq" [ label = "irq_entry" ];
> -	"rescheduling" -> "rescheduling" [ label = "sched_need_resched" ];
> +	"rescheduling" -> "rescheduling" [ label = "sched_need_resched\nsched_switch_preempt\nschedule_exit_vain" ];
>  	{ rank = min ;
>  		"__init_preempt_irq";
>  		"preempt_irq";
> 
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> -- 
> 2.56.1
> 
