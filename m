Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790066;
	b=LMii+Z5OaADCPsP7K1aJ6X52JzIBodaRhFvEetIR9Z+DhgVs5bVzP/77NyCWXMFk0vgJ
	 1ZqaiWcy7qR1zVW1yJiojVi88STcVyiyaXpQxA1fLZpcOGXdCDxhB6f84x1FdnZjCJMtb
	 061jCW9JyyHmDNdlRW26uIFVu9QcAydhRkXCJr476VcfFzJ1B9akn49VGJmHqSW3R51dF
	 b2dp20UbmUA9QmnIGPwFqj57ONKsf+qwENNAdjF+JNTLE3bT0AsGMmCY5ax2MxxhJGkXm
	 Jmf3YEQxCjhHWJhsAfG6xUq9SVwAYjm2QEnPqiF5irVH9a1tTzk0dtfnQh6oLxdLrjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790066;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Be3fMqztwXO360nLlwjmZ4AQ2D1ARHqVCFU4JV+jUvo=;
	b=4g3gc6Y6gZg7upLfDvi4HEpnjK4CmGSjmP7AJ1SVrBC6qTvO6WIoysSGrlZmgsA3mX0/
	 9Wz2jvFNb7DffzRmD1YlCEReczW3pZmXeJoYA54xPuCzTr0wm4SRYO/od0IUVeL0uLm+c
	 OjC9ZIFaowJi/rBH1tBJn78qftsAV4WleWk/JfnVp1q71tMA6bH7DdWtq8x/Bmy1wLBcI
	 5uriLTxO6CmfDElxNCs4B1W+9J2XOtF5xwLi90GBBOU353Qic9ocCUbpIfzK7UhQZo8L3
	 QbysNJ7t6ZWDMyknqmc0DKZVg1Qx6Fp3YN2tJYSE3KlP1zkdo2aCFImbAy78jP6Kcig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aIwVqTQT;
	arc=none smtp.remote-ip=91.218.175.1
Received: from mta0.migadu.com (out-1.mta0.migadu.com [91.218.175.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B24606A32F
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48B24606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aIwVqTQT
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7eAKWsBPR7mErhBtKivU6DHmXvS+bVca5MNkAYMVrJw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796790064; v=1; x=1797394864;
 b=aIwVqTQTlFftcmZWr4cdfQ5X0AB/JpZN4/W5oEVwGLxBjvwxkZIxblkMhKWKL2yLhQe/WmDB
 SJ+bK9yIXbTHUXrteSWzlLANd13ur9QO7381PScbb+YSi8imOn8bfYQKX18Y6yaVYeTYUGTCWdb
 YjPWXbFUpCc5uy3VQt34zkh0=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e46513e83d5ce964;
	Wed, 09 Dec 2026 04:21:03 +0000
X-Mizu-Trace-ID: e46513e83d5ce964
X-Migadu-Flow: FLOW_OUT
Message-ID: <21a583c3-2c82-456f-88a1-96b890ec8ef7@linux.dev>
Date: Tue, 8 Dec 2026 20:20:56 -0800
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
Subject: Re: [PATCH bpf-next 0/9] uprobes: Don't stall fork() when mmap_lock
 is busy
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, oleg@redhat.com, peterz@infradead.org,
 mhiramat@kernel.org, jolsa@kernel.org, akpm@linux-foundation.org,
 liam@infradead.org, surenb@google.com, david@kernel.org, vbabka@kernel.org,
 jannh@google.com, hughd@google.com, kees@kernel.org, mingo@redhat.com,
 tglx@kernel.org, x86@kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-mm@kvack.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, Martin Kelly <martin.kelly@crowdstrike.com>,
 Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
References: <20261022015712.1297331-1-alexei.starovoitov@gmail.com>
 <2c336bb5-b497-4b1c-8ed3-1e1847fd5fc6@linux.dev>
 <DNF2HH0FVIQL.1IAYICOMTTJ5R@gmail.com>
 <71356bbd-62fa-4bb5-a8ae-9f311f92317b@linux.dev> <axfUOhvGOyDMDWlW@gremlin>
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <axfUOhvGOyDMDWlW@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 1:56 AM, Lorenzo Stoakes (ARM) wrote:
> On Mon, Dec 07, 2026 at 10:34:31PM -0800, JP Kobryn (CrowdStrike) wrote:
>> Sounds good. I'll pick this up.
> 
> Please make sure to address the unaddressed feedback from mm people when you do
> though, thanks.
> 
> In general the mm bits don't look to be the right approach for this problem.
> 
Ack. I've been taking the mm feedback into account as I iterate on this.
