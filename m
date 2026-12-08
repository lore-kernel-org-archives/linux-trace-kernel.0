Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796697427;
	b=SMdHhkahvB+CmP5Y4tPsYUYdZ9kQrZ8ShMCXiwFCQS3iehRL5mxiHVqbB44BGrD8jADv
	 JjFcCwnBjfxBZAI8shpAPGP4wdowBhPR9W7OVxPe3qyHG10SmwuLl6+zNoRTkk55KP52I
	 22iNWEpB7KMDrREFnwIcsaKHqVpazDN+mDIgGpra9n2xzIEbHus/JZfTCsYoX1kqph4pd
	 ifMQ8k3iJyzzJLnbgSknw1keQp1od+1+5ioikWL7EiDTyY7Ldx+zPzznbjZoWopEsQXe8
	 kacuaBY2yPW8ey2G6Gf2JkyL0AuZYPLfkndpQmUg6EVz41qx+Ze+zYrFULEgZnfVOfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697427;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=YzlzvE4BG+Q4/s7T4eD/TxnoZ+M/O0jehxTcjnhJa/I=;
	b=sBbeh1ShjMAi1B1VR9hy4SC0fsiZ2/3zbQZUuREfQsCaSTWocVyZ0k7y0snvBFazKnNl
	 pzlR/TgZb6HbY9KeGoKHey/La2Dyl5d0lrMbH64Q7l7aLGALSGBpDveP+Us96CpwexV/1
	 jvrZZiP8VpTrX+JQbTADCP1kQTUH7CY437BKhUwLPvNxuS2xPysiqQhkUWrTYrH8NqT7+
	 Yzu2vDglB4TjjRpFo34t+Isg+N8AYB5YFNMKQMKtKe7KslQs+3UG1T2jdGGQKNuvxNaSQ
	 fDwQM6MuT3FrsuI/E8WKIeD2CWyykDL9EeaSjw/9Yc4rTGNSd7Gvx0v6GOZGCkuqbeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HpxN490q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.49
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011049.outbound.protection.outlook.com [52.101.57.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C285606A31D;
	Tue,  8 Dec 2026 02:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C285606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HpxN490q
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r/u/svi7TcpV7IdHlaJ5DdGa6rwEOLdCq3wU9SUekKumzRTNRCw62R/PX8B2f5CzzAKqsqIV+gUjhm/ukn/u0adviN/Mrlu0hSllbLSrhAlmc56sna2P+WUpHSEoLfIag4V6KIhaxwcwhg3Nz96j1nv9Pq2vCN59oE76+b9qaGpfHoyA4qEaCL39oeNaczKbHrAIrBWK9xvoXJhcBfe3Gvej5tHPTvggxIIbGYuLVzUvj8kqN5Fgk+YNdFNOvLszxF3D8oXCZaWHQ+8WnPNAfpMSfyh4G4hF+JpD2mRgGvo+0NuGzX9cRuzpVg5P0MMQYecqcbFgcUUqRSPLGUuKyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YzlzvE4BG+Q4/s7T4eD/TxnoZ+M/O0jehxTcjnhJa/I=;
 b=ZLQHcyzyfm7oE9A89I8EDjw70lCL3abxpzlAheLJI0X+3k8KYTNDI1X0dqxhUthEGezpz0nf/XQbHEi4h9gmVEsfc5lXs4m/5ryIAv6X7gPJQw0DsRVGnzm6QnBkfycVFvte77+Yuiu5n5RFW4lZMLZft5V48G22nRbMxQQ9uYBx8la9oNe3A85ZJO6EOArqZR9ao5RNb9WGKS1PLY7IhflAHGCkSG4yfPvwy8IzVyaEUD6U42Mgi/0tf9x+ZGhf1jKeU7HSxq1oCjdXfFOjEoakoN+haSX7WrucCkggUY9lN7Lrk4iiqUX/0dIVUm7qZCnBrnmQPR1HxNYf8cKJvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YzlzvE4BG+Q4/s7T4eD/TxnoZ+M/O0jehxTcjnhJa/I=;
 b=HpxN490qZWbrKJztfGFy1G29s+5BhqVrYHOtAhn0pKpwQgOBdYt8F9wXOez0w3z3ZGeRFwVZNGefQb8dbTutOZ6RLMONlRYcdWlFOGyt8PZ1N4YwCflIWo55QMCs6lydxv4h9jvHAyIamZbwoEv3hNhvvaDezyXpehUxdfJTAdU44aKIYKBrMdr5qHbgtB5xfC0miH7x20u3Zx+9eBsu5nRQe4bEtPyhZpQQZazdLOSqVkrXVcXU4EygoRdMPoOcShRDg0ET4Cnb4tTeOQgIWg/rXFZKYT/iGhsJYL0/i1QemCRqK+k+exHAaq1PaAmUVkI6qyebl3yP26e0hWTXrA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH3PR12MB9730.namprd12.prod.outlook.com (2603:10b6:610:253::9)
 by IA4PR12MB9785.namprd12.prod.outlook.com (2603:10b6:208:55b::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 02:37:03 +0000
Received: from CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128]) by CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 02:37:03 +0000
Message-ID: <f55e7a6f-6ad1-478a-8dc8-adba2b6eb8a9@nvidia.com>
Date: Tue, 8 Dec 2026 13:36:51 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mm: Generalize PERF_COUNT_SW_PAGE_FAULTS
To: Nam Cao <namcao@linutronix.de>, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, linux-perf-users@vger.kernel.org,
 David Hildenbrand <david@kernel.org>, "Liam R . Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Justinien Bouron <jbouron@amazon.com>, Peter Xu <peterx@redhat.com>
References: <cover.1796634200.git.namcao@linutronix.de>
 <0d47a1d6d9954299803b3a2f2a60cd4cbc0c94d2.1796634200.git.namcao@linutronix.de>
Content-Language: en-US
From: Balbir Singh <balbirs@nvidia.com>
In-Reply-To: <0d47a1d6d9954299803b3a2f2a60cd4cbc0c94d2.1796634200.git.namcao@linutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ME3P282CA0177.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:220:1cb::16) To CH3PR12MB9730.namprd12.prod.outlook.com
 (2603:10b6:610:253::9)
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
X-MS-TrafficTypeDiagnostic: CH3PR12MB9730:EE_|IA4PR12MB9785:EE_
X-MS-Office365-Filtering-Correlation-Id: b55bbb16-b803-47b9-5f8a-08df54d42457
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|4143699003|11063799006|261009223027099003|921020|18002099003|22082099003|56012099006|261028144727099003|261022105027099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Cy5IQODcoak0Qm7X179vZj1/b9NXGepKau269S7TQ+zhYrgL+mw9FvKH2/yOLcSRIGiM4cBqmTzTj1vVnxIzGTtExBnSlrNX4E01eeZl2UTLBn8z6HrX54OQlHYVpT3jHAbWgfbsUrckrh+g9qnJSii8XvLjfOxnnY+De/A0yCoj1Q+bFGYpuqZUk+bQPyXWoDPpIp+zg979TlbI8bgSVZ0mL4JVTuabD151bnfvmDUg7QXRi3T+lskBd+XR2tcDjqpe6xUuXCrVn9r2OxXRvmRykKkZkss07D6SjX964pNzgSR6qU1G8hnyt++4osuhCXinM7oWtVtbkIBrp5Rz3nJrHgRnhTz+AKyoSzVyWKUxNQzCGHHfHgmkT3hpU0eFD0xYOnO7EiCoXIWoCGrGfcM78eK5Jah5bo/+fE/DstZB4p6OcLYsh1KejiVmVaAg8DnNAxtbrwhg0aNjk6ZKmjTOqqN68ZP2EEwpTEEhC8R79LHSx+URRzjyfJZxN+oWhquhLI/ALtox2RrvFeqhU8lR3PV+L/SibqGbMv0eeKGUzk1QnT5Q6OiQPl54D5bvaYeeNOuEGnJtAluPfFOlDVz/WL1oYK/NilgrhRIKWJwnNgGtfJgoYpSRZBBZbXY/jzaBltIhd41/qUMrDz3K1/VTlkIpxNKw7HMyLnhkNe1k42JIb8gXYExZMCC1lMzaP0CUerlauA0Ar1+vnwlrTw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR12MB9730.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(261009223027099003)(921020)(18002099003)(22082099003)(56012099006)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d0R4SjVqVVFnQXpUYUlKZVphQ3lhcW9LUlZIbTRLcTlGRSs5Mk1HOGFhUWJU?=
 =?utf-8?B?NTFQcHpqSkdLWlFweXpTR2lBbW4waUxZcFFsWHFEeXFJNUh6SWUrQis5NzBa?=
 =?utf-8?B?MmVIeFdNNjQ1L1ZEV1JJVE1QR2pLcENXVTZBQ2thNExQeXdTbE9nWlpXcks4?=
 =?utf-8?B?V0lEcmNSVXQrYWZuK0lSalEybHJhN0RIRDlTdXVjQ3J1QnB5c2FNK2xPTVlD?=
 =?utf-8?B?c1FnU2RZR2NHN1hnTXNBSm5OUHRWYmZ3QmE2QWFCM3Zkc1ZONE5FL2JLeTYr?=
 =?utf-8?B?a3V2cEtHN2EvRk5COHlDWlVRRnVQdlRmTndUUEtlbTZTNG56OG15S2VaNlBs?=
 =?utf-8?B?Uzl0aFpxWGFWUGZJS1RlczBHbGJaSWhFeklGUlJiSXFuK2ErRmlyeERDbG9M?=
 =?utf-8?B?eDlvb2xrNUkzSWtIaVRIZjJTNWRseE45ek5qVlpFdUxWWXVpbWgvSFVnNmdT?=
 =?utf-8?B?WnVsL05CYVpSMG1idjIrSjVkTERKTG1kTjNCL3hNTFJaNGk3bHJFRHg4eS9l?=
 =?utf-8?B?MUU4OVhUSFhFK09ZSWFPcXlhSjJnMXhzY0Y2Ym9VTXFmZVVuYTFYN25FQ0NJ?=
 =?utf-8?B?UUd4Nkh6cVlJd3pLV0RKQUR3UFlxMGhuQUE0aTVlNXNRZ0NKamlqZmZOZFFk?=
 =?utf-8?B?eXhvMVdWUFZYSytzM1F0MStjaVJpSElvMUxLck5DMUJtUlhOSjZUT2NQbXFZ?=
 =?utf-8?B?M1NWR05TeFh0TW5PY0dzZTFRdlJCU0I4b2pXZjNZZnlJb1FRQllFY3RmSnh3?=
 =?utf-8?B?RUU2NVdEK1RMSWMxMnNRcmdyUjArd0pocWt4QUlidVBobHhPQ3pLK2pjbmY1?=
 =?utf-8?B?RnN2YndrNE4raEdCS2tHKzkvRTJPWXdSK3RFQUlGYkpqOVRLcG0xUVUzQytV?=
 =?utf-8?B?VHcrYUFGVU9UVGdNNzFOTjdPc2x4WWlOTEZMVTZCL1c0c1ZOMmFlTm9aNnl4?=
 =?utf-8?B?bG13VUZocXBYTFhsS0h6aUQ4eTQ4YXJqZytmcUROSlptSjNMWDJvS3F0UlF3?=
 =?utf-8?B?dE96Z1ZTdnZSREtKa0xzSlhzQVc3MjhqcFk4TDVRSnFOSTh0SGYyQ2J6cWNQ?=
 =?utf-8?B?bXcyZHdHaGd0azFZeDdDN0NBRjZ4UW12azFmblk1aCtqZTlRNmhQNTFFdUVw?=
 =?utf-8?B?TmpCMVRhUE00RXV2ZElEVWtVSGV5ZzZCb3RyUHBrbjBoYm53USs1ZFFlNDFh?=
 =?utf-8?B?d3l1cHdjcDlENXFpYkdrdHM5UWZLOE1DQjVNV2NnRnBYVyt6a2F5MzJXSU9T?=
 =?utf-8?B?Nkg1amlPVlluNko1aGxOY3dUT2xmQWQ1K1hiWk1YY0dvUjZnTVhTOUpDbFk1?=
 =?utf-8?B?UU1QVzFYRDI1eG8xZVR1UDRNYkRxOUc4UmR5QXd2eUh2L0xac05tTWF3ZXNL?=
 =?utf-8?B?TEVPQ2djV0FVT05MR1BrOGYzTGdqMUMrbm4xNi9iZDJSUVdkY1FRbWRyMUlZ?=
 =?utf-8?B?WVBseWl4UjhpemlCWG5BQXdwWkhyczZsZk55UXppWnhleXowcjhGUzVtNU1Z?=
 =?utf-8?B?R1VBdE51SUp4a3IraDdmUmhLRnd0MjV5MDZITzF5VlZuNkhYY04zRFhiOFgz?=
 =?utf-8?B?eWthUXdVbXhVdDlNbkRtd3FCUU9hVS9WcHQ2anRNMzlzUUFWTkQvd1R3cU90?=
 =?utf-8?B?L3plTHB0K1htWGVrL1VBWUpSRk02bjA2WUFzc1A1bGxhai9mNURUVWcxRm9Z?=
 =?utf-8?B?M3RYV21ia3dRbHVkTC9jeU5IQVd6b0J4eE5TMlFzU3ZmZ0ZBak9tdno2Vk5C?=
 =?utf-8?B?T255b0dXU09RZmEyU0toQWRkNjllaE1Wa2U0Y05XVmdCK0lsMTBYZDgwQzV0?=
 =?utf-8?B?WnFTV2ZEeDFPR2JCNTNGMmZUeWJKaU4rTURlUGRIWkpKV0Y5NnJaeHFWNG1T?=
 =?utf-8?B?Zk5odzVHRG1QaDd5akVkUldXOGhaUWNZL3lCcldsRytMNzhuVklyWWY4Q1hv?=
 =?utf-8?B?MWhxVGJTckY5ejZPcXc3ZnBvWk1HTWdnRmVhT1BnbDVMR1pwRExBMjF6cUpx?=
 =?utf-8?B?Z1NoajB1S1F4eWdKdS9XcXpPejFaQ3A5bE5JRUIrK1BXNlluVmYrOVI1ZHdV?=
 =?utf-8?B?THJnNHRzc3lNa2sxOWcvVmlJWUxWL3Z2TjhBMWpXV1laM3VHS0l4S0ZVTlU5?=
 =?utf-8?B?RGU1VW1oeXpURm1TMWg2MjVmRlBwYlhzUGp6ZE9tSkNmN2Rrek9WSWVtdUJF?=
 =?utf-8?B?N2E5RkFtZjJXQ3FaK0I4ZDVJRGFjZTcyTkpvYTlBOVUrNllweE80M0FFalo2?=
 =?utf-8?B?UVlwdDFkZDVabFZyNWFEK3J5SjVQQ0E4bFVYYnV2dmtscHBkUUxVbWdNUVZh?=
 =?utf-8?B?ZTR1dE5yQWNwMjRlbWVCUW42cGxlSk5XYXJvcUZTd1JCUWNibnZKdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b55bbb16-b803-47b9-5f8a-08df54d42457
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB9730.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 02:37:03.2376
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aMOanDSyHYfQZAT8649mm2WSrz8CZAtwCeKBoTGqG2l6487wz7Gw+lO98kqil+uGeAIeRbVp6bYoPYbF8bk2qA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB9785

On 12/7/26 9:00 PM, Nam Cao wrote:
> PERF_COUNT_SW_PAGE_FAULTS is implemented by every architectures. This
> complication is not necessary, as it can simply be done centrally in
> mm_account_fault().
> 
> This slightly changes the event's semantic. Before, it also accounts for
> erroneous faults; now it only accounts successfully-resolved faults. But it
> is unlikely that anyone cares about that. Before Peter Xu's series [1]
> which made this event consistent across different architectures, each arch
> implements this event slightly differently, and there was no complaint.
> 
> Furthermore, it is confusing that PERF_COUNT_SW_PAGE_FAULTS_MAJ and
> PERF_COUNT_SW_PAGE_FAULTS_MIN do not add up to PERF_COUNT_SW_PAGE_FAULTS.
> 
> Therefore, simplify by moving this event to mm_account_fault().
> 
> Link: https://lore.kernel.org/lkml/20200707225021.200906-1-peterx@redhat.com/ [1]
> Signed-off-by: Nam Cao <namcao@linutronix.de>
Acked-by: Balbir Singh <balbirs@nvidia.com>
