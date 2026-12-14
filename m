Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.11.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216672;
	b=dX0cC71xUcV5+wlzf5MuPvwlpnFjiHKHIiiNud+LvOZnTaIxdxMlb+/zQJt1Qqo0NHAH
	 CIbXOjBsQmlUY+qUZcW4SXpNZaVOouZKxexHw/Gj0l7vSBtOh0XVPG4+kJh/fz81NeFqK
	 hDSvEb9bhImjVE4sxIo/r/JzSilxf9Z5PGzLBgHF1qB4vzX3h5i6P3cVTds43JHqnGava
	 Ga0zL5Bkce7ufa1XioOeEJmn6xOaLDVtD+YBaNAZwGG5sTYCHioi+MDEguqwNSSekF/cr
	 0ZzY7LHnLYg5VWqkftg2ghj7oC95qDmm6EAp5pww8pPucRzEJT0L5FjzNYUEkeO2oXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216672;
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
	bh=lq+AWG6fgXBja7i4b8SLNsnqkuURBqEUaqTKRtfuW0E=;
	b=O/qIf6s53ikt3FEQeC9++0ooFsIECbaGX22OMpxwc45O5RAn82Duk5+TCIDWLjpLYkEg
	 ZhTR6yXiDvnhllPujgskMxGpBExkg+KXijYxNr8NArULXmnFFsdn4yqd4EL/JJnQX9pYW
	 ELLdQDQ+F1pQ0A0Ae9pYAgwConNSauRHiNXIRoyHoQP7N0pP5KqRMIxJf++yV/L+sP82+
	 +Uz4qmWpjBWipxwHfFCbU+1Gv2dbCYCBZjdug2vbYPv2AEXoJKVNI+fF8IoijIhu+7EkH
	 s5M0NUV4KbGehOs+yiuAJruarZ/dSG4CXoq7eVlLGUxBISM74Z1uQXUQ8Ee/yPNmR8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=AHx42QPU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.11.20
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazolkn19012020.outbound.protection.outlook.com [52.103.11.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C54606A31D;
	Mon, 14 Dec 2026 02:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=AHx42QPU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FoRag26DovWQsl77d/rEl22WEzPIQBAp3jYuJM6YesCSSZLP3yeul1AkTP7gcoHXEKF4H9E8ATtethQp3zxTJQnRzLYrcN4BCmGljwjHxAaN/Fq+wGdI1Y5FV0gBKEhojz1++SVHXIMht+IKIHWz1sVvQNTOpxLLYCouDHWVjjYWc/jqUM80RbmizltzikfQgll8i16zpC9+RAZZGUSF8X7mp5ruhiWJN59Fk5TmJfOiX6SdZ0KROMDkNiTahsm5PW3oXxOvXPimzrp1EtwdUQOcaTFTJGbWBqgD0wosI3OtHKGTNhsk7R4ctKD7iJXqWR/w4tYOdakptHgMf3xIsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lq+AWG6fgXBja7i4b8SLNsnqkuURBqEUaqTKRtfuW0E=;
 b=dZZmyMMbMZBUmxoyvAR22KY6kFXZINPRviAd6X4p4r+hb66dLkA5Yuqp7a0VRsv8SuPr2DOHgEeTQZ3Vlxbz8px5iEY9l1gEBJvJrx9oH3b05qkEPlknMCq+9XCqHJSXbJBwCdgnkc/ceY54oJiZxRarNcb6HE/ugWr7BGy6+Wv+5yOPvEQ3ESfK0lzX19yGC3LA+4seBjOaa5x/mhs/7SVS3D2T68iC/qyFlOeYgxGZWLkLVOyZm0jdTOcInBF+3XteWGlYr0DsbwzG2dl+3r1F8TGEqhSNGPumFIN1csJ56cPyyW0yn9c1MjoT4mCDAKOaoV6ELlTanmWr7751Fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lq+AWG6fgXBja7i4b8SLNsnqkuURBqEUaqTKRtfuW0E=;
 b=AHx42QPUMOlaBdJl2OyChOP/+ynOEI++w4nyd8JIAF6mSwzRHBdRl6w5LBJrv9g0qNXX+7bDl4abMoq2UL1Wc0o+e8E4p7eE9+k/ffOTBzVWS+09fnZLYYcNdeLXJ7+nrXrjdFielwDkOwZR+lwJunmY9X9T272/mE2BELX+k9/k9Z6XFSu+OphhJ6LW5XTIBxxuOifn9kwHSyvNtlMKx3GRkbH/LoVBHWFhYFiTGxCpdZcZ6UtxmCMtxpyIrqavcvqTVoBsKJUxWFBpt8qh0aiKW26R2GAZO1o1no3H37zFrlE/gkz/QiU4lCEuPZDDguRMjJQhs0YE6g3PxZYRiw==
Received: from CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
 by DS2PR19MB059743.namprd19.prod.outlook.com (2603:10b6:8:401::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 02:51:09 +0000
Received: from CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb]) by CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb%6]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 02:51:09 +0000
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
Subject: [PATCH v2 4/6] Documentation/rv: Document the enable and reactor states
Date: Mon, 14 Dec 2026 10:49:55 +0800
Message-ID:
 <CY8PR19MB7009066D2F393B3646619C4DB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TP0P295CA0044.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:4::6)
 To CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
X-Microsoft-Original-Message-ID:
 <20261214024957.538737-5-liwei1412@hotmail.com>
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
X-MS-Office365-Filtering-Correlation-Id: cfcaa886-a477-4a88-cb15-08df598d1b00
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|51005399006|25010399006|260925184616899003|55001999006|24021099003|19110799012|15080799012|5072599009|25031999004|23021999003|41001999006|40105399003|440099028|3412199025|26104999009;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?pNjVYO7gQfK/J7/cLK406IefshF8CBBoVyU+uqe9C0BFwZiObgBeTy/BzThl?=
 =?us-ascii?Q?OdQ5NIcTWPSNvDLAZjbEalesXTQDCJDIXeUJJd4YBrVPEE2CVtr6TgiwuNGj?=
 =?us-ascii?Q?b3YD147aiFQU0N8QaYkl2Cw1nFgAiPf1KnvwLV8UEPX8UexFxhORidcXNcuW?=
 =?us-ascii?Q?sMd7sAmdIO2YGdQezNkZHJdiTaXq4q0tL7WJe6OQYBTVz8IsENeNuqXg57D6?=
 =?us-ascii?Q?hE6kc5bMR1azIstf9KDBtstNDCMP7/AzfeyRzcnpAPNXvbZ+LswjR5FR7E/W?=
 =?us-ascii?Q?MIX/2xuzPmNmaeFCiEWYn0A5IgpDJVXDkCy8MS33OPgeuXCn8sWYFy/jHh2z?=
 =?us-ascii?Q?QerPaP2hTNjHHCOpWAQL5d74u1447iNGd8/cNRAQqk5F+DRSpWo6uCGoA0iB?=
 =?us-ascii?Q?DkPQCZaA4NyRLrcS2WXlUQPdsBV8FJX1JL/xAbNP79209Sduxa65a5WK4pmK?=
 =?us-ascii?Q?eu5Xzd2GN7cZpUtNZoeWHzIuFoBNUavGDCiyMHBJRBXK2i2yYh5drjGViJcS?=
 =?us-ascii?Q?a7tCYaGxmnUOhnyykd1lIVYJeGGGO0B7Hs5jSs8+ld3o/nGwygd7a0lxWVfe?=
 =?us-ascii?Q?gZ+bnlHFYOyAQU/4J//lz/qC/XDHFpF6M1M93WLRPGCRqZVVC2vLlYKDm75h?=
 =?us-ascii?Q?Gd2mI61+6BeegLT/Ho90oARcBfy308z/U0i5XYZFJvpg1Y5L+8zOM8PMjtaS?=
 =?us-ascii?Q?ZC+uw/ANx8/BhcMA+Kll6B+uTYGxPCB1+5suZ/cc5EI136gPcCtwzENGEZK5?=
 =?us-ascii?Q?KdN+kea1cJRQH067WbQHyeZHvC4D4E9CJan0nZZKEQN5S5nv4zgE90jDqn3X?=
 =?us-ascii?Q?6YEasVxsb0XMkMIy6rVLgE3qQXjShQcp7Io/ZFP8bQ3MewXhSWjGWw+8f0nD?=
 =?us-ascii?Q?BpW/4B2JYNxhspStOTKNGzc7TfqHCdmSjbL+heEeQusNmRxEJ1Eh9U1Kn6Xv?=
 =?us-ascii?Q?NCgCx7f7iI0bo2RhFu/eLflvyf0MRSMl3SbdSxALr8BH90t0QC1spO+t+Od8?=
 =?us-ascii?Q?wJuEPyOtC5uItdRkQNixCqycQzZr1Uy3K/cec7p8fj7x5bk=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?PVIIp6vpP+AQlNeEeqLFjxz2KuGSiE2qhmPxMYGYuEUqDoQRzYffDbbtXPxM?=
 =?us-ascii?Q?9eWSzrrsDdPiz1Re68ZtgmqVfBMrB2B+VnZ8mtRsgdgB/7BM4X/XRf7pMUa1?=
 =?us-ascii?Q?ZDLHKZSYa5fGlT/TZtsnRM7uhDf3+8Ri/QLdwBIfYgwY9k9K9+aYgVKC2/UU?=
 =?us-ascii?Q?A+WsIwgF0foZ1aqmwtTSUZioYyWEHBMPYBjK1pVKDq4YqRmRl5Bx0AnJ6bWs?=
 =?us-ascii?Q?QUVdD5nHGnU0u5yaEbdnGW3+xVHEKJMmKSRRsP1CZNo2JwPHxrIVAcJcixQd?=
 =?us-ascii?Q?/jG/sFb8DU8dp1B0NrlYcIfi0QOirMgW6xyJoKqxsuYb5Az71etVh8Hf+CFC?=
 =?us-ascii?Q?xL6fBESz5SDli6CiARoz4hLve8SK8YedqCdZKMhevdgRRMbpMxezKgjng506?=
 =?us-ascii?Q?5WKO2iXYgThzTolg/KDHUc8H54OjQP39Uu9dsKf1GKc9WrtTamhS4GYMy0iV?=
 =?us-ascii?Q?VqMNaiCg9WXVDMIGU4gHmSlaG6oKxeoUjks1+N4eqAeN1S9+x2Xb++LCG0F4?=
 =?us-ascii?Q?pEMYq8QiOPNBUdMSxdkc/84rzkFKsGbi34Mz8bHgjZUdOoIv3dt/wHr8sqWQ?=
 =?us-ascii?Q?H9ZTxe55jr4Kef8faPl5P7f+2qZDNsE272pPg9PSeQCr8HoMolJweMhexFna?=
 =?us-ascii?Q?/fQx6aX/+2l3CksIOjhr9BpeUM3KVWgv2hINK9X9h+/IVGDudMo0g1psNphI?=
 =?us-ascii?Q?Fiw1T8TwLnvAH0eGvYNYogqGg+TNMpRb74cMjeyfUjma7DUhnXZKXrLwqBmR?=
 =?us-ascii?Q?LRuXaGVFiy0/gskPi3FwsYsplyjsHVYWF3STjY3+Pree+Aa6Goy3OpZG+b7h?=
 =?us-ascii?Q?1UBGV/hLJwRrvhros+SLlhh0X7Of5U+gRkcipvKkJTaIOhKFOPiclDgpoLbd?=
 =?us-ascii?Q?reE2JFe//hAAA8BA5vFXv750BeET1lrK9ibhJSdEH20/Y0AQyBRZL4I9JOCU?=
 =?us-ascii?Q?upantvuniTY59trSC1CDU1oQxhuQ5KtX+TRDPCH9gJm3YCLv48xRo6sODBdq?=
 =?us-ascii?Q?HQl8T53PsRk5U8v0BSeQLB2qNagHXFxOsYZ5RK4lR0BpndRsf31d1e9/PUhW?=
 =?us-ascii?Q?46PWlLt2aMr68sGOcL/C1MjkjxvUV4MDqZz+jupwRy05bxgl0fNfSwXvbCUP?=
 =?us-ascii?Q?9BSJTzzoG6enDLi0Jh85SeDUCD4yVCKdq1cMotJnRZt1Rn806vK0dAnv49b8?=
 =?us-ascii?Q?208GlMIUE9TCoSZTTaEmZZsf7jzIjByNyi2sXvbNUU7QschL8RW+gowoTmK7?=
 =?us-ascii?Q?bXAdctN43KylBwOi89CmCZ1l96OsiZUtmmI+AOBLIrxLPvooaFhfLM4ERV4c?=
 =?us-ascii?Q?p7u9CZgPBXI4n8hvC55DMx9AxbtIW6vzIuHxfHOwyiKP3SWvv0seoXlIbSe4?=
 =?us-ascii?Q?za+TH5WNXsWvLTR+kXCzZOg+aYvM?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: cfcaa886-a477-4a88-cb15-08df598d1b00
X-MS-Exchange-CrossTenant-AuthSource: CY8PR19MB7009.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 02:51:09.1910
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR19MB059743

From: Wei Li <liwei391@huawei.com>

The "X" value of the enable file and the way the reactors file marks
the reactors used by nested monitors are undocumented. Document both
in the monitors section.

Signed-off-by: Wei Li <liwei391@huawei.com>
---
 Documentation/trace/rv/runtime-verification.rst | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/trace/rv/runtime-verification.rst b/Documentation/trace/rv/runtime-verification.rst
index c700dde9259c..8b1c939f23e6 100644
--- a/Documentation/trace/rv/runtime-verification.rst
+++ b/Documentation/trace/rv/runtime-verification.rst
@@ -210,12 +210,15 @@ For example::
 
 - Writing "0" disables the *MONITOR*
 - Writing "1" enables the *MONITOR*
-- Reading return the current status of the *MONITOR*
+- Reading returns "0" if the *MONITOR* is disabled, and "1" if it is
+  enabled. For a container, "X" is returned when only some of its
+  nested monitors are enabled.
 
 **monitors/MONITOR/reactors**
 
 - List available reactors, with the select reaction for the given *MONITOR*
   inside "[]". The default one is the nop (no operation) reactor.
+- For a container, every reactor used by its nested monitors is inside "[]".
 - Writing the name of a reactor enables it to the given MONITOR.
 
 For example::
-- 
2.55.0

