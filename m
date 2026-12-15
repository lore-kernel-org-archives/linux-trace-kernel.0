Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294466;
	b=OaOgXzcnAM2QjB2yAN4OipAI1MuS6stOkbdy/CFYHuMYAACt77UeF4vp1M+tcJqG+dW/
	 T/IZMHYbwpy6DpscHkaIvKtJS+wpy2oV5cTKVIoS87dMc9Obp/bKL0dVrd+6Fu34tEUbA
	 dSlwUtr0R2VNI8TZvYPjRAY+qauQBlpCuRRHWbBqiG8uEwS8tl5MJ44X9u+X4sm4OsDTL
	 EOaNouaI2pB9dW9lalsCgtFyBcgZXorOIk0jFROWgDyIhg1vNzhxWkX/gpik1F/XrQMhj
	 vB5i+MwA4uwVaEieDHZ4rZCWhss6AEh4xkBGRsRimExgp5Phr7HUByzVFX9d+Std0pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=JChx6Gc/MgvPT5iK+Et+dIlaoUahMrMPSXePW8XeyQg=;
	b=Zl9dRq8qp3QyGfp1jY3GYww9TUdmx5YNBHpoTMnPZvKwphWgdVnvuN8P2mBae5tvrDnP
	 RX1lqQUaHORr+TF+331hHQ5yNphM7SD7WhXVObdoeJllnw8PHCog4Drgb0UWmEMbBgouF
	 hjknXP/2dJkL7l/BzVV8mkKVEKR/iAWmK2I5AhnrzjgeIilUOnIQYitQBvyhYEUQAEMKi
	 qFpdZkaGR7YXqgcMQj57+8GN+RTXwlYpf73MEAP5eEcyDQhHc5/hbIX0UX2RoR+XFgUDy
	 JY4NjwXYagxX9/P+TZN8F6TTFcZFd6D80rNQeBZU9DfEaEIhIx6SV+R83SdtCmgbOSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rcfe8HRd;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51DB9606A31F
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51DB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rcfe8HRd
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so240669c88.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797294465; x=1797899265; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JChx6Gc/MgvPT5iK+Et+dIlaoUahMrMPSXePW8XeyQg=;
        b=Rcfe8HRdhdY5TIKkiLmvi2tE+3RtbTlxHLRfxFgw6Bb7raK4mavMUxqHADgrcEOJ3e
         CB19jyXdYGpQD66UEHh/euRk6L/AeXhez27yWalmedncsWLmXbDNpl7dc9wSdw4LWXvu
         gFogE5jZ2wTfkcUA55o/SEnYSFdsKqwshjysJjduE77ql2cGak+uxUonNaHYdSImGVFQ
         t/oIJWR+pEC7QMGWwwdpv7t6c3dBmKvKA9U8C+bfL7kEX1pMpw/IRDAtUzv6CyUt5TyB
         ZfgJb/k7BesQglQOPpBJ9REZaoe6FneglJx4cG721i8iB/hwmR8Zd6ckF1aBb9fn/fEf
         H9pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797294465; x=1797899265;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JChx6Gc/MgvPT5iK+Et+dIlaoUahMrMPSXePW8XeyQg=;
        b=nQRjiYdVHJf1myKgbKOecBaC2P7RP6uQt/imTSLli4wjawo8+Teip7p2etrtzKmjrV
         6erof8M+EsMQpeW0QzAsx96lp3f7yyZU+wkwHJd3bami9ve5oHPUE/vR5tXdS3EvCJ+j
         kBHZNwDSM+aDw5P7HPg1/fIFaxGKOBUFw9cqLlXEzVqFihOi6BDTkg4nvRYwJGOXZHSL
         zWbsgU31d/xZI4lP+3UtBPg/DvP+6k73MdHBStsXZJdr10NwcmYWtZ2+7oWhTGhGWJvH
         WqXEUqH1UpoWXSQI4PjheKsda5Gzw/hsxSpNtFuPpadhZBBbYBo98f2e8sH0A0Q15VjC
         yvGA==
X-Gm-Message-State: APuU4Z8dwUNSK7v9+IHWnn/ezVmXQ7q89wYRh/q/fOm9pgoRNZ207GNp
	XmVEFFgJcNG7fWMVt4xZi1O8PVMm2YJRi+yWAT+Q5KiMYsppanL218kM
X-Gm-Gg: AZFdTZdLN1eVXtid/TsnbTjnfoxsKjysCeAXHb9ydLLVNlyMaFr+odglM6tH2aAIs8z
	Ok4xWcNz++ojX4I3DUKWof3xJj27dcZ+0E5a47pdlLFV7IDGzxJLlEUEL81g2E9xVmoDcLNGgNK
	S0LwDr9/n3ZlIwWnE7/+K1qLM43nExvbIAr9lZO9Tot6BYhEKb6SRO+MlUdflOw51bZq6rHJ/la
	4yXAQN0z0zWv9K0SzwRXewKC5CPiDB9LKnLMo6f+1oTuKTE7C/jKaaf+wGS7CZzIhDsyD/i4Wqy
	72XlXOdnABkV31o3BeS1L6gyqkE1MeBEscFXHIVjPXJEaKPYhenM93JTHxL39VSHnX7D7SEMWdU
	XBCFlm8g7BQUYRtijretbjjru5GgFibaUtXjo86ZRhKgX9RJKjyPuEhYZrysTKHrX+YXwlo0Zsq
	dmBx42Ag2NTwzMAfogpVB/RMRiR9al1Vq9AgAnbeOe8+ZiTnDxPRvYh2gZfqdD5Fgx7mqOlg7i/
	2tpfxiOlGOsLYqTtrH0fVrFv1AiGneI1rOPEPF2clb4rLP+zmAwyeDHYeVikyJvnFATJn0uUe4I
	IRjn70uPXu2YSm6i/8sJqIucPpwoD+8EMIipfhW1mFdZDc9o1AXMDuB6
X-Received: by 2002:a05:7022:294:20b0:16c:3408:760b with SMTP id a92af1059eb24-1b6252db734mr6175502c88.32.1797294465190;
        Mon, 14 Dec 2026 16:27:45 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841f8cb3sm369611c88.15.2026.12.14.16.27.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 16:27:44 -0800 (PST)
Message-ID: <0762bbb6-cb7a-4b25-8a87-603b6b4bc795@gmail.com>
Date: Mon, 14 Dec 2026 16:27:43 -0800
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
Subject: Re: [PATCH] tracing: Batch evaluation maps by trace system
To: sashiko-reviews@lists.linux.dev
Cc: "open list:TRACING" <linux-trace-kernel@vger.kernel.org>
References: <20261214173817.4179345-1-f.fainelli@gmail.com>
 <sashiko-outbox-269201@kernel.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <sashiko-outbox-269201@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 09:49, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] tracing: update_event_printk() early return aborts batched eval
>    maps
> --
> 
> commit 2c6968a5c9a38cfab07d5e8e18852380e2a5cee1
> Author: Florian Fainelli <f.fainelli@gmail.com>
> 
> tracing: Batch evaluation maps by trace system
> 
> This commit batches contiguous runs of trace_eval_map entries for the
> same trace system in trace_event_update_all() so update_event_printk()
> and update_event_fields() scan each event once per run instead of once
> per map.
> 
>> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
>> index 0d4195b43208e..8b8d1086dfccf 100644
>> --- a/kernel/trace/trace_events.c
>> +++ b/kernel/trace/trace_events.c
> 
> [ ... ]
> 
>> @@ -3629,8 +3629,16 @@ static void update_event_printk(struct trace_event_call *call,
>>   			continue;
>>   		}
>>   		if (isalpha(*ptr) || *ptr == '_') {
>> -			if (strncmp(map->eval_string, ptr, len) == 0 &&
>> -			    !isalnum(ptr[len]) && ptr[len] != '_') {
>> +			for (i = 0; i < nr; i++) {
>> +				struct trace_eval_map *map = maps[i];
>> +				int len;
>> +
>> +				if (*map->eval_string != *ptr)
>> +					continue;
>> +				len = strlen(map->eval_string);
>> +				if (strncmp(map->eval_string, ptr, len) ||
>> +				    isalnum(ptr[len]) || ptr[len] == '_')
>> +					continue;
>>   				ptr = eval_replace(ptr, map, len);
>>   				/* enum/sizeof string smaller than value */
>>   				if (WARN_ON_ONCE(!ptr))
> 
> [Severity: Low]
> Does the return after WARN_ON_ONCE(!ptr) now abort substitution for all
> other batched maps in call->print_fmt?
> 
> Previously, update_event_printk() ran once per map, so returning when
> eval_replace() failed only abandoned that map.  Now it receives a whole
> same-system run at once, so returning leaves later valid maps in the
> batch unreplaced in call->print_fmt for userspace tools like perf.
> 
> Since eval_replace() returns NULL before modifying ptr, saving its
> result in a temporary pointer and falling through to skip_more on NULL
> would skip only the failing token while continuing the scan for the
> rest of the batch.
> 

Agreed this is a valid concern, addressed in v2.
-- 
Florian
