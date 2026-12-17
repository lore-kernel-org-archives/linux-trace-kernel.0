Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470718;
	b=ga34uwP2yigL+IAQ3C6CtXp62FZum/UtTauQ3JFezAwYncvtq3Of0YKwrPeaD42oHpZM
	 vYMJC6v2j3fqMF4afnYuBGuxQP828vLiVD4l/YLMJmcw1yXDcJw8pi2T0H8B0motLsuP5
	 c57wKjsR3SrWj/hHV+Uvhx+zWi9s3HjHz+dXogFj4jF+zmHRm7EJ5L7nYsMdFtYwycb0y
	 HRNFS7Nq4f+ZpZHDJ6R7UIFO1y7BvCLhJcyI8mXXgkCZhrR63Wowbxn/UjcSsNkhZRWHY
	 eqcesKWg5SYDjmjRsxNOOS8TddeI8FXGOWuNe0hxtrRZikUNk8vQc49B4c3NcURNLyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470718;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=aDZLtibfAA6SIh6MT9X/QLLn9rufv8O9XON1ugd2MOc=;
	b=rnFx4J3Op3tfSihs44UGatnR/qblgz3aCDW+JOsPlR1YKAKwM0Tt8bVTcnajglaKs6s+
	 R0EpR/spoLYIEONgGcdmX5y4PZLpDgdQp9TI6iAbjkxHBunwL4yLQe2g4+4L0dPt1DGQk
	 X8TXumBgYbafQbFDzRdxPoSIYMp/r5eypVgDHx5dcrXLWxqSJM5RJcSJpt9i+mQGB/4QN
	 ZciUbEg0NZ5gL2tXWkhBTdvYzDjVKSy4Wd1C9OiE3jXULYfZ2xtGAt4C4ycXj+1w/sEBQ
	 0EEk1HX6R2VlHyEKuCSP4Lpp/a+U22UdrSh53A/Lzd5xT9aAAOnDgeOLDPjwvVOMSyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LAfgA7IG;
	arc=none smtp.remote-ip=91.218.175.224
Received: from mta0.migadu.com (out-224.mta0.migadu.com [91.218.175.224])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B3A606A327
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B3A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LAfgA7IG
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=doKgeDlIwuZfClrBp8n49u6JZWC8D6b3VmH6d6UL8Y0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797470715; v=1; x=1798075515;
 b=LAfgA7IGPwGcPJM0Svav+KNqWng11Y2wcE/hqNMVjxLKWnSxzUSmmSWPjJfghEmkzq7m2WMz
 9Y9Taeb6rxYTsFDOa6cAVm7bE8ecOAZENXxwJLeJDW+UdAC1hk4x8AkJ2MxUvBIFXUeApifb+xv
 tg3hUlKL3pXJHD8gbGZj4k+I=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 628353227a7281f4;
	Thu, 17 Dec 2026 01:25:11 +0000
X-Mizu-Trace-ID: 628353227a7281f4
X-Migadu-Flow: FLOW_OUT
Message-ID: <af0c8f42-5a02-4c19-9e78-ff5acd6b10af@linux.dev>
Date: Wed, 16 Dec 2026 17:25:05 -0800
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v2 0/4] uprobes: Don't stall fork() when
 mmap_lock is busy
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com,
 peterz@infradead.org, ljs@kernel.org, jannh@google.com
Cc: eddyz87@gmail.com, memxor@gmail.com, mhiramat@kernel.org,
 jolsa@kernel.org, akpm@linux-foundation.org, liam@infradead.org,
 surenb@google.com, david@kernel.org, vbabka@kernel.org, hughd@google.com,
 kees@kernel.org, mingo@redhat.com, tglx@kernel.org, x86@kernel.org,
 gourry@gourry.net, martin.kelly@crowdstrike.com,
 andrey.grodzovsky@crowdstrike.com, linux-open-source@crowdstrike.com,
 linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 2:08 PM, Alexei Starovoitov wrote:
> On Tue, Dec 15, 2026 at 07:41 PM JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev> wrote:
>> Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
>> I can rebase onto another tree if preferred.
> 
> Once you respin the patches 1-3 should probably go via tip tree.
> Later selftest/bpf can be applied via bpf-next.

Ack. Will do.
