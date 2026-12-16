Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423232;
	b=hqxeJPLaH2bA3b9syBow2kd6QxV3iAfRQMoZfJOZE3QQeirYFxi10mDoQnOxTtygi38D
	 q1Cgo6TlS9JfrUhoEXiu5LiVZYAJQev7WwGX2YMDc9nAAIY7bQiFFvvahuq1dgytRFb2r
	 x63E93+2Cfc87WYhX79nfbtOdyKOEknZQnbeuNu/cDFLK6GGibox+G3UMKt//xc6XDH/O
	 KzqXwdkWTOtvxoHeAX7rFbQpoaWNKK2NLPjRLuwdXZjDZPrDCtPj5nfWrELm8SWflHq/G
	 KNQoG4XFPs9tsZ1K7G+Z8d4KRCmwRLubxTvBOWaX+IYrWgZ3rfp610Byl2wxArT780w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BeYgGkG34RAFD7p9U1D0l6cGdIGxx7CyiFfWq5kAl2U=;
	b=3is1uzkH1R1mbXoXUFBWvSFDuetrf+TT0e031a1sn9bKfXWApH/h6wbUpq09Wv9f8VOo
	 Ws7G8m8AqAG05oXVIOxKQILDy+p6VmECml8gliofFgtTovFYlwjrdM6E1YH3WZZ3eYH8B
	 5ix6QoQINUTmRYv3+JnVBlO7LiTGC+70J9Rqo44KjvoDOUupVTGYBc7K5IUTG6vi5bwg1
	 1c9tnWoKUngu5IYlnzd77mR4GXaum2yxLZn3Y9W44VLRK8/iGXc4P/gfH5zl4ZwJtG3bT
	 yBdqF+0H4EvggqdmGi8maLBE6YegV3FRS5d37UBz79qOHCI2DTLVfjKsNzn1Y9tNYbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LzxVU2+y;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9FE606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D9FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LzxVU2+y
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so14043955e9.2
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:13:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797423230; x=1798028030; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BeYgGkG34RAFD7p9U1D0l6cGdIGxx7CyiFfWq5kAl2U=;
        b=LzxVU2+yr6Mke51BPaZ2WbbQArdSc9THV5SM1iQX4SI2AdZmtwMrqJf55AkUJV6Tt3
         ZY52USS0eg3SpOXAJ1vYwbFStSqYzV0mUSSQzcBbMjRVCPVIVzYPsOI0XkwjpjWUDOFY
         KAjRJWw+CeCY3qWFS9uWRyGJSyytRYF4276Nz1f0j6A5o0JK/KLo94VjbY45AcaMS0lO
         rxHRVbgsWQxgHcW/JlIncxDdJZGKKIJ8b2M/Z+CBwkUOhP05IVLapjsQAsh1O0pptSar
         F3frgVTBvBQQ2i5ea/oVtFflIfdnwJLTpldIzJsQJo20HyStkaLWB/sUoX+5rzeQ1mj3
         MCag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423230; x=1798028030;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BeYgGkG34RAFD7p9U1D0l6cGdIGxx7CyiFfWq5kAl2U=;
        b=xjc+XSoW1H4if8vRNjWBvJv8di4b4aqlRCYkoAA76e7Sa2bx+3k2m5FyYVYCeKKKN5
         iPvTSLBqNl8PvEnB5wjVX/E5/Vxt6uYUXrwq8OHdxRlTN7LFpk5VCqk4BbkNY5Y2AinA
         J0bB4VDzvNNY3bYzWWHqeiqfDQH4fnNmsnzTcSoYh93BsB8TBk3FYAGd1oPHSEpfJ1lj
         TQlW8OYoRmQ/GuQoeCst9gcLwGnWRMa/mO0I5rVj6bQiLnLHCv1M0poudo8nRJ9ZsoGd
         H3j3fU5zX6HLCLUI6ExzKX6w76yTs7/ctXgwdqwgPm245f4KDmhz3pEIBVK0m/CNnXAe
         BVCA==
X-Forwarded-Encrypted: i=1; AL+hErHGs+6jbU4yWLoWYQgJSLPMrsI3k32BR1EtuauHbzTvrVWoF1Xic60OOaBxk9lQ7p1W/QGuFtIcaWfO/SA69FtGuPk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQ1DhzRaq7u3ocdiLD2nnNrwEDLn/xYi+1+BnH6U94VQYnTmTg
	QPJoDXxgEXIUZJSZpS8It+qcR8R4d8iZQ2Tp8JOlzTHklyh03T2jbdo/EGymbSMjsQs=
X-Gm-Gg: AZFdTZemhX9gX2B4XRz9E0NIt7Iqif/AK76gvSR59FOwwC599PzYq2X4OytgZVsfAa9
	2rqeQ+aNo5KT9pQyHyrW+IqADMQ6vEB8X3oqX+BZr/PehxlZfsastixY2RYgOmE7mqkMcEK4BeL
	pGhKC79ovhFWDZm3J1CScQ7rlicSLK6/5VoJeyMtVKe7olCW4278VDwn22oEs9CbQtvVj8B1+8F
	ARE0nBGN+q//GH7B6FhmZ/YVYOYWFjvakD/Hd5zc0dhneqpBgImQmoJ2aJ39ODGzKtnOosdV13c
	U9FdB504lE9H6gziZ/bt8/QTPqGHoAIV/AjAV27McBC2Zs2zzomquYjFprdmv6B7iFQfhzyaSjD
	FvJhmg3DU1WExEukXVNeovf6SVM9B7819Gxt/QuPcytpHsjOJBWRQwk3h+YT4lp+eKKdBx88FK3
	f7KXxDu58EvAWs0DrznLjgMzhMe183HM4iqN6yuz6n9/0RhYVRdnszOnDR3vc9lqYvve+0if1qD
	p156A7QrmG6kN3gK06c3WHukp6kwdMQxJ//err1slKV1i+8D5ZPU7RHe3pvF/E4yfGfZdBrNs4o
	Og6esdDED7mBl+n/QRyxB2norkkdPzrINrbt8m4Mfn3laNmOaQeVqibgreGQ8CIbM0d6ffh+qs0
	S7NX99SfcGrE=
X-Received: by 2002:a05:600c:6986:b0:4bd:8f32:ac08 with SMTP id 5b1f17b1804b1-4bd936a268dmr38686865e9.6.1797423229811;
        Wed, 16 Dec 2026 04:13:49 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm134189925e9.13.2026.12.16.04.13.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:13:49 -0800 (PST)
Message-ID: <57a08488-c57d-4256-b9f3-9c6049261591@suse.com>
Date: Wed, 16 Dec 2026 13:13:48 +0100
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
Subject: Re: [PATCH v3 1/4] module: Remove BUG_ON() from
 strong_try_module_get()
To: Chris Mason <mason@kernel.org>
Cc: rostedt@goodmis.org, mhiramat@kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
 mathieu.desnoyers@efficios.com, mcgrof@kernel.org, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, jolsa@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208005001.15208-1-mason@kernel.org>
 <20261208005001.15208-2-mason@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261208005001.15208-2-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 10:29 PM, Chris Mason wrote:
> symbol_get() causes a use-after-free if it races with a failed load of
> the symbol's module, and oopses if it races with an unload.
> 
> find_symbol() skips modules in MODULE_STATE_UNFORMED, but free_module()
> can set that state right afterwards. strong_try_module_get() then hits
> its BUG_ON().
> 
> If free_module() sets that state right after the BUG_ON() check,
> try_module_get() only fails if refcnt is 0. After a failed load, refcnt
> is still 1, so symbol_get() succeeds:
> 
>     symbol lookup                 module load
>     =============                 ===========
>                                   mod->init() fails
>                                   mod->state = MODULE_STATE_GOING
>     symbol_get()
>       find_symbol()
>       strong_try_module_get()
>                                   free_module()
>                                     mod->state = MODULE_STATE_UNFORMED
>         try_module_get()
>     use the symbol
>       /* use after free */
> 
> The fix used here is to accept only modules in MODULE_STATE_LIVE.
> 
> Fixes: 944a1fa01266 ("module: don't unlink the module until we've removed all exposure.")
> Signed-off-by: Chris Mason <mason@kernel.org>

Looks ok to me.

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>

As a side note, I think find_symbol() could take a parameter indicating
whether it should consider only MODULE_STATE_LIVE modules or also
MODULE_STATE_COMING ones, which would allow checking earlier if a given
symbol is really available. It seems like only verify_exported_symbols()
needs to consider symbols in MODULE_STATE_COMING modules.

-- 
Cheers,
Petr
