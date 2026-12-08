Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.249
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711680;
	b=ODyiXYqbjFGwrqxIaCTbyqIS2wAfW19jCZtyb8q5iMicRyuQF9YIInR5596SOeFLZott
	 GXoHxQ3LfHrL5IJe77t/0lwvC5XxQMzzRejqXBGmXnzybaG3yeGsn5NcTnp7epKY6CH5O
	 YZi2Gg6ROjBSlcor3eTrTT8/bOpqkLZBGdIcdCiInW+/qa0IbkDE3Qn6xvgtS6RVSuY8b
	 fwwMoJyh5HAH4EtQzvWs77gvpsi157kqqmcH+JvfPL3GbEzQZmivYpPV1ok5tX2Kbpb9H
	 lQTf+mTQGXarTQNLqtqlaKrHo53wIWG6wJ7qgEqJLZeRWauHZvzcjyu7JQoOc7kgzRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711680;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=WyLemj6xCtn1jsWs8Lu9mu97oOgd0lIZUDBXngwKO8o=;
	b=wkc5oRor27ddCpuzoUTOxM6nVfzfeS/zUsMEfzBWMiE17VMjtiDyGX3GAIUxem+THgqi
	 FnswUYuzLswhbU6y391rOlnd05OLIOR24/nqG0s8lfDTktwSHFXYORpkOrQkYT/8znzWR
	 AUAFoQ0RjF+OoTPKt+fqO2v1imQfHaA/Gvi8rzS6d+SF+HCcUkzvhemuhd5pu3vzzN9CT
	 riqsAZ1/fAOtCdhepp0iYbDFrT4nWPQ2fv/f1DcHuLMxRmFBrShLQsjdXo0haFbEcD2+T
	 v+nTEPcHv7/M9QS/T64d/82BcwshpIadoveM4E++h6uflsJ8n5KePGi4rkz9uSqeZtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C+ZLuL6w;
	arc=none smtp.remote-ip=95.215.58.249
Received: from mta1.migadu.com (out-249.mta1.migadu.com [95.215.58.249])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D35606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D35606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C+ZLuL6w
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=SIcq3aNYMUB7yMBndcYFgxrH0PhQis+wx3ZvOgDRymE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796711677; v=1; x=1797316477;
 b=C+ZLuL6wdxzMHz6XtA6Xf44ZjzgDd/1JPc43ZZgYgXZIiDTtKjmHEhJfcgWbm1BQ0wIaJFxO
 vtDiwED2wHzXm9ZnAROJQxX4NL9e8sL0YU+aD2/bdd1YE54LWOmVFQROSe3tNHiJ68TaBBmDq7g
 rDBzivpBbemZuNOaJEi+QZFI=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f1a529be294ca7dd;
	Tue, 08 Dec 2026 06:34:37 +0000
X-Mizu-Trace-ID: f1a529be294ca7dd
X-Migadu-Flow: FLOW_OUT
Message-ID: <71356bbd-62fa-4bb5-a8ae-9f311f92317b@linux.dev>
Date: Mon, 7 Dec 2026 22:34:31 -0800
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
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, oleg@redhat.com, peterz@infradead.org,
 mhiramat@kernel.org, jolsa@kernel.org, akpm@linux-foundation.org,
 liam@infradead.org, ljs@kernel.org, surenb@google.com, david@kernel.org,
 vbabka@kernel.org, jannh@google.com, hughd@google.com, kees@kernel.org,
 mingo@redhat.com, tglx@kernel.org, x86@kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Martin Kelly <martin.kelly@crowdstrike.com>,
 Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
References: <20261022015712.1297331-1-alexei.starovoitov@gmail.com>
 <2c336bb5-b497-4b1c-8ed3-1e1847fd5fc6@linux.dev>
 <DNF2HH0FVIQL.1IAYICOMTTJ5R@gmail.com>
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <DNF2HH0FVIQL.1IAYICOMTTJ5R@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Sounds good. I'll pick this up.

On 12/7/26 8:30 PM, Alexei Starovoitov wrote:
> On Mon, Dec 07, 2026 at 10:30 AM JP Kobryn <jp.kobryn@linux.dev> wrote:
>> Are there any plans or would any help be needed to move this series along?
>> I wanted to share that I tested this series as of e34ea5098071 on
>> bpf-next/for-next.
> 
> Thanks for testing.
> I didn't get to v2 yet, and you have the rebase already,
> so pls take it over.
> Don't care about authorship. Feel free to tweak patches the way you like.
> 
