Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619891;
	b=QWusYmBkvD4hS26HZsLAtDKPOAZpyde+eomQoh+AhYmT+QG4KYhSB4TxedqCrsIcNJgV
	 efTQDikiu1lMhzVvJUUDy6U3cQenygiT5q2A6w5zCzVpuOELwBNQIY6LS5EMjtxzDpfYZ
	 dDwiOKfrjz958Do42UHvY9EQJ6uM24y1qQ0JErzZWjME6MZ7JD48CdNJhashnDcAsqvR7
	 LlubZUgGaZJchhZmb2ETp+g3V9VOYgchiVuNGWwAWL1TFQ14Mt4xebdC7k9/u8vXxi94S
	 lJ4LTHukiY+PIKsTf8qjsOkp36ji/nZznXVF3347lPsjq9RxEUhffgtqK9xNtfDBVSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619891;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=khY0CTGHeINYyiiG+p2nVH3d+EqIUPw+/UolhoTDKjk=;
	b=3kGWlOpxvD26a6ULiULpQGXo7QzI0xv4YRmGViSCsnRRMYOf8RqX/IojA7SN1z3etqdQ
	 aD7zcfIVn2KRGWL4WgnHLRqXPGjx4X1A7T0wa/QqA+knLMjWiMlg5SLGprJPrFKGH86CQ
	 oYF2sKhi4kwEXp1qqNLLqde40NpZ0nZDeJJHnv12HgKW8fciPIF2MaPto0ZI2R8kPlxJf
	 u8UwsLUCJ6vsRGR4wlMyC+htxj4PXiQwhuVj6SRfkr1R8cETlOWBxFwzu+r6bNEBHa8yo
	 0EbQzRnB7wKmby9GiJboXUgMCQIi6C3d28sF4KTFOrIm5VmZ82OeUC8aZHQgfUBn6ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="UiBTiEN/";
	arc=none smtp.remote-ip=91.218.175.99
Received: from mta0.migadu.com (out-99.mta0.migadu.com [91.218.175.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648E3606A32E
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 648E3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UiBTiEN/
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dFZ2YaQ7zpuPobgUybdxPxHLHQu2mkNgkIfKxOpATbE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797619888; v=1; x=1798224688;
 b=UiBTiEN/ri/rHqSgtn4P1u47Dx6PHy5jR/wwMxl0WN+gzVMIBb4bThhE1qjm5YWdhVHSF9OY
 V3bg/HtL0nrFjcBhjPDPrDBl2k2ExUtEvlYuxQ3p0pkizNkqPqxfMLC3V7y2Wzomb9HY+VgtrmU
 E3RTW57Wti+1ZnIlUTb0b9+w=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f90c3af1a4041913;
	Fri, 18 Dec 2026 18:51:28 +0000
X-Mizu-Trace-ID: f90c3af1a4041913
X-Migadu-Flow: FLOW_OUT
Message-ID: <8a28bfcb-8404-459b-8ccb-c145b13b754c@linux.dev>
Date: Fri, 18 Dec 2026 10:51:21 -0800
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
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com,
 peterz@infradead.org, jannh@google.com, eddyz87@gmail.com, memxor@gmail.com,
 mhiramat@kernel.org, jolsa@kernel.org, akpm@linux-foundation.org,
 liam@infradead.org, surenb@google.com, david@kernel.org, vbabka@kernel.org,
 hughd@google.com, kees@kernel.org, mingo@redhat.com, tglx@kernel.org,
 x86@kernel.org, gourry@gourry.net, martin.kelly@crowdstrike.com,
 andrey.grodzovsky@crowdstrike.com, linux-open-source@crowdstrike.com,
 linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
 <af0c8f42-5a02-4c19-9e78-ff5acd6b10af@linux.dev> <ayVQdeotgdsx7ZI9@gremlin>
 <1e514b3b-1661-4913-9cb9-d8d32ff5b534@linux.dev> <ayV0ZGOfSrMpPRdE@gremlin>
 <ayV13vZnYfP-M4NO@gremlin>
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <ayV13vZnYfP-M4NO@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 10:05 AM, Lorenzo Stoakes (ARM) wrote:
> On Fri, Dec 18, 2026 at 06:01:09PM +0000, Lorenzo Stoakes (ARM) wrote:
>> On Fri, Dec 18, 2026 at 09:54:06AM -0800, JP Kobryn (CrowdStrike) wrote:
>>> On 12/18/26 7:26 AM, Lorenzo Stoakes (ARM) wrote:
>>>> On Wed, Dec 16, 2026 at 05:25:05PM -0800, JP Kobryn (CrowdStrike) wrote:
>>>>> On 12/16/26 2:08 PM, Alexei Starovoitov wrote:
>>>>>> On Tue, Dec 15, 2026 at 07:41 PM JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev> wrote:
>>>>>>> Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
>>>>>>> I can rebase onto another tree if preferred.
>>>>>>
>>>>>> Once you respin the patches 1-3 should probably go via tip tree.
>>>>>> Later selftest/bpf can be applied via bpf-next.
>>>>>
>>>>> Ack. Will do.
>>>>
>>>> Is this targeting 7.5 or 7.6? I'd like to have a glance over before it goes
>>>> forwards.
>>>
>>> I would say 7.5 as long as timing permits. Also, once we agree on a solution
>>> and it eventually lands I think it could be a backport candidate. Thoughts?
>>> I realize I should've probably added a fixes tag.
>>>
>>> Take a look at the overall approach though and let me know if it's going
>>> in the right direction. Aside from fixing the bot comments, the main change
>>> is that fork() will no longer allocate fixups. I'm going to try and use
>>> SRCU to keep unregistered uprobes needing fixup around until they get
>>> resolved.
>>
>> Hmm but we're talking about quite a big redesign in v3? It's last working day of
>> -rc7 and you're talking about a respin right?
>>
>> You're also putting a bunch of work in the fork path too potentially here in
>> dup_mmap().
>>
>> I don't want any of that merged until VMA maintainers have had a chance to
>> review it, and Linus said to send early and not later.
>>
>> So can this wait until 7.6?
>>

v3 might not be the final revision anyway so I think that would be ok.

>> I am also on holiday from, well now at least in theory :)

Enjoy. I'm going to explore the SRCU approach in parallel and I'll just respond
to this thread letting you and others know how it goes. I'll wait though for
your input before a v3.

> 
> I have no issue with you sending patches 1 + 2 separately for 7.5 obviously.
> 

Let me go ahead and split those off.
