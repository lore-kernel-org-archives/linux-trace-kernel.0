Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709122;
	b=C4NeHvytzDIGyxyH7uwFuQzjPYcN7refVawKyri9Jt/2WSFqCNJ/8pTAi3UBcagpupQn
	 02xkXCD3+7aPocgggbeTo34K/aTW+17uz2asJ3faT92K/zITREHrlUermeU2O6B9+6cnM
	 U+jU0BVAV9xRV91pMcZveEbXifJVeWDhyZToObFApH648yBCiApmtzt0rc4fi7w5TSUDh
	 lAN3w8Moph6Q7kJWz6XGzzbh2OOz5+HCPHgXohTOEO0yDzWXD9tI+KFYD5N+A6nfvgEoI
	 3Xd5CSuDeARdRX0lg6wifr8vyBjmOGGZRLLrVKInWc1NrLgrCLDjTqHUKtHhKmjRZGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709122;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Nlf8jpjPzK1THB+zLupdvrWqmlARBi6m831q7SabIV0=;
	b=meKq61uTJPHZ6GnKyLfXzWEfB2pDNsYwUGvHnlWiHWznHRD+8NkWHBE8L0MCoYpY+JQG
	 tywzeqM5ODqKcYYococx3H5E2EVlMHMX0H85aN7OG8/zwokRu+4lsFhTg0l3ztbHBiaaA
	 XtnFJ5G4m12UhGSYb/v7hI+qMHzOPbaI8SWIMNyrScVc8NAbYTfj6LuIUehC6zje7nzEc
	 F1VdT+ExCpm5a6ZLv6+cS702Iek95xRoeVaIMMzSEVKL2ehL4VPq2n1H8QIk13OY8ftOs
	 Ljd0Pk1N6cakvHOF2GLADd5sMoClkYd5LUHWRyFcwPyz25JwlPp1PU6H4s78+LMb/8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="LopO6r/7";
	arc=none smtp.remote-ip=91.218.175.115
Received: from mta0.migadu.com (out-115.mta0.migadu.com [91.218.175.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0DD7606A330
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0DD7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LopO6r/7
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kYv+BSpuJ4/UuqqMzev6wC3t1gQ+Rj/MZgts5F6cY8E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796709116; v=1; x=1797313916;
 b=LopO6r/7vcYE9IWkRuEfdhm0rbUOTqlUfg0CqbMisHxGF6xRZhGFQloHBDObg03+oH+1VdPB
 GtRV7LJwuG+hOXV0Aqliroif/bvenLKEwGdKPgeCqEkQa/FpeIvJFeU7LLBY3Ob+0UZxZAO0bF/
 wE6fSenXnjJV6nUOzv48Wz+Q=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 861fa03cb16468df;
	Tue, 08 Dec 2026 05:51:56 +0000
X-Mizu-Trace-ID: 861fa03cb16468df
X-Migadu-Flow: FLOW_OUT
Message-ID: <33332ce9-4ad0-4bb6-b0c1-d30f5cb4fd66@linux.dev>
Date: Tue, 8 Dec 2026 13:51:47 +0800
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
Subject: Re: [PATCH bpf-next v2 2/4] bpf: Add log support for kprobe_multi
 link_create
To: bot+bpf-ci@kernel.org, bpf@vger.kernel.org
Cc: ast@kernel.org, daniel@iogearbox.net, john.fastabend@gmail.com,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 kpsingh@kernel.org, matt@bobrowski.net, rostedt@goodmis.org,
 mhiramat@kernel.org, mathieu.desnoyers@efficios.com, shuah@kernel.org,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, martin.lau@kernel.org, mason@kernel.org
References: <20261207143634.40150-3-leon.hwang@linux.dev>
 <284da99424288e5dcf33a50343ad21bfbed312dc3dd535f14ca33cf3fac45527@mail.kernel.org>
Content-Language: en-US
From: Leon Hwang <leon.hwang@linux.dev>
In-Reply-To: <284da99424288e5dcf33a50343ad21bfbed312dc3dd535f14ca33cf3fac45527@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 7/12/26 23:13, bot+bpf-ci@kernel.org wrote:
>> bpf: Add log support for kprobe_multi link_create
> 
> TL;DR: Nit-level question: the !cnt check in bpf_kprobe_multi_link_attach()
> still returns a bare -EINVAL with no log message, though the commit message
> claims failed checks are identified. Add a log or narrow the claim?
> 
>> diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
>> --- a/kernel/trace/bpf_trace.c
>> +++ b/kernel/trace/bpf_trace.c
> 
> [ ... ]
> 
>>  	cnt = attr->link_create.kprobe_multi.cnt;
>>  	if (!cnt)
>>  		return -EINVAL;
>> -	if (cnt > MAX_KPROBE_MULTI_CNT)
>> +	if (cnt > MAX_KPROBE_MULTI_CNT) {
>> +		bpf_log(log, "kprobe_multi.cnt %u is larger than limit %u.\n",
>> +			cnt, MAX_KPROBE_MULTI_CNT);
>>  		return -E2BIG;
>> +	}
> 
> The commit message says the patch will "Identify the failed check", and
> every other -EINVAL return in bpf_kprobe_multi_link_attach() now logs a
> reason.  The !cnt branch still returns a bare -EINVAL with an empty log,
> while the upper-bound check right after it gets a message.
> 
> Should the !cnt branch also log, for example "kprobe_multi.cnt must be
> non-zero.\n"?  Otherwise, could the commit message be narrowed so it does
> not claim every failed check is identified?

No need to add a log for '!cnt', because it is really obvious to user to
identify the failure.

Thanks,
Leon

