Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089395;
	b=xPhAg5wOgdW5AGRbvaDnEMrVFZLFxv7BCT3x0q28xs5K3StujMQ8xQbcnoP0my+AmM3y
	 V5hEU0B04QgZjRC+LU5CYhwjRj4c8VUsjet9WE28ChM0LX7Bz5x2KSS65/Kpyx6w2Uoz0
	 UKXRlh0BgwxbneEg35U18Pn9RcKy9aXi1nNQNkkM7fQBl3jPvQm6xgJ4/DvS/S3nygOW0
	 eKlKtnBoFaDJFKjbdoFDDeYvQNGe/U/ilKe+TPQJhT+WZ2+ky0MCESvoVpx6YzW/jWPiC
	 z6vFpPwtYDB+oLJOzAiFOS57MGEUHEEdZHrIZps8zXafkuyTT9v1GNInGhMylFkrtdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089395;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=O5FvnjpR0K4lb6SNrokjSyxZJfOqhHXyywncURygI5Q=;
	b=Z7We6Z19Lu5JoIGipRBCogk2XWg4iyKGEbAyZvDmRevsTpoyXt35h7suHSn+LrG5CpoV
	 T6Xt0Y5Z1OUOuCDUkPJS5HAA1MLJTjQhUCoRrtTfbYcrupfYsjVec558PYkiFxx2mfhQ9
	 vrXoisCp7uyTwi1NoHVYvU8bX50ciWwU8lOaCHLUwUhHx47v121aqiwXkTcSGiA+5hgY3
	 lPoYluPoEI6029dPoLPVY5F7Xt5PyXcj/rRD4fflK6ty1w+o088neqJy5h6BbHstFnVrq
	 VG9jsZI5npuHqMeIrn5FjT88lCU2JXj1l7VWdYIqnb/i/YFeo2Rdnuli2CF/88kc9wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DV+xsnDG;
	arc=none smtp.remote-ip=95.215.58.182
Received: from out-182.mta1.migadu.com (out-182.mta1.migadu.com [95.215.58.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C01DB606A333
	for <linux-trace-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C01DB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DV+xsnDG
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=71b8X6hE+f7cUpyUs/kbWEgeUMbrT3vTqqagzeqDtfs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798089391; v=1; x=1798694191;
 b=DV+xsnDG8CggYe+Du0fG14wb/jJpLmfaw4W4TxCICBkeRivs6Yi6y/GU22HhFXCA8R9dnxHN
 JuCCrkYjbAvWgMnswjwApvh2OzbVZGxLxs00vcpthQp0KmcCcXjnhQLa925vULsmW29w+cr3W79
 1DlxzIN7iHxMsED0YoPlLeG0=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cd4dac563a2aba2e;
	Thu, 24 Dec 2026 05:16:30 +0000
X-Mizu-Trace-ID: cd4dac563a2aba2e
X-Migadu-Flow: FLOW_OUT
Message-ID: <a4f7b85e-8170-4c43-9a97-ac0d360f5f92@linux.dev>
Date: Wed, 23 Dec 2026 21:16:24 -0800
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
 <ayV13vZnYfP-M4NO@gremlin> <8a28bfcb-8404-459b-8ccb-c145b13b754c@linux.dev>
 <ayvpoqhS0PES-hDM@gremlin>
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <ayvpoqhS0PES-hDM@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 7:33 AM, Lorenzo Stoakes (ARM) wrote:
> On Fri, Dec 18, 2026 at 10:51:21AM -0800, JP Kobryn (CrowdStrike) wrote:
>> On 12/18/26 10:05 AM, Lorenzo Stoakes (ARM) wrote:
>>> On Fri, Dec 18, 2026 at 06:01:09PM +0000, Lorenzo Stoakes (ARM) wrote:
>>>> Hmm but we're talking about quite a big redesign in v3? It's last working day of
>>>> -rc7 and you're talking about a respin right?
>>>>
>>>> You're also putting a bunch of work in the fork path too potentially here in
>>>> dup_mmap().
>>>>
>>>> I don't want any of that merged until VMA maintainers have had a chance to
>>>> review it, and Linus said to send early and not later.
>>>>
>>>> So can this wait until 7.6?
>>>>
>>
>> v3 might not be the final revision anyway so I think that would be ok.
>>
>>>> I am also on holiday from, well now at least in theory :)
>>
>> Enjoy. I'm going to explore the SRCU approach in parallel and I'll just respond
>> to this thread letting you and others know how it goes. I'll wait though for
>> your input before a v3.
>>
>>>
>>> I have no issue with you sending patches 1 + 2 separately for 7.5 obviously.
>>>
>>
>> Let me go ahead and split those off.
> 
> Thanks for all and happy holidays :)

Happy holidays! Just a note that I have made progress using SRCU to keep
uprobes alive instead of allocating fixups. Initial perf numbers look good.
Looking forward to discussing in the new year.
