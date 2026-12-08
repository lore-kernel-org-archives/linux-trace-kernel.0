Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746660;
	b=rHO2WVt+exAOKHRbmELWKscC1d49liOMDgJe4CtnwakKUftdWD2maNrW4eBT9clQJ5d9
	 wgUn2ixrU8mJ+fANv13U/hqGAacgCAqcm8wXVfypV9sPn3tmDSiJsikMiHCUOMFrl6WS8
	 tywmZtdAFV3y7JW1GtGIUFAqUdNj/gLLz/U6X5S610XdvYNACAGj+wKKggQ4LQ44WsPGP
	 YsuaH157DT7pMUMe/29Xq2ptKNKmBNFFWXgLlOmQwz+S5Tgl/pWoEfKPV+xy7G3SSLNYG
	 Ai+HKJH8GJBcECLp9A9BkBbApRJ7mrN5mr1kl9q1nuXtCa0ayuPC9cGzojFsIIBWR0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ngjOHwwaBgJJeHFdKcm0GfVHy5W5mEi0w45olOBlBuc=;
	b=gWx53yj9JcKTwTBRvKV8LHCjZL0ABtX8piyOAK7qW4NPnMOAB9m8vL3H04AdMhXkNMGh
	 4LjSzNo7Zes1hpThGjIRa+0lNu3z4epeHcewSM60LVDDOiengdfRtA4O20nZhnSWeW6y+
	 BLbJq6IjobhJA2i5D4jCBircziFfVFSjW/+/WryfpGDoykp9YDmKQAnkRyw62mlHNytbA
	 b93qpTc+McHV76at2wF55rN8/FBt3LVhA6S8Yl2cdiZ1EMqwV/wM1sC/43QUW5DmOXoYk
	 q3o4QzQDSeAZYthQg5XccxMYWqSoTEXwcKLYPyXial+xqzaOivJSOk0yD+LwdI5V2bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DhFqqSOA;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6650E606A335
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6650E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DhFqqSOA
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso45258565e9.3
        for <linux-trace-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796746658; x=1797351458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ngjOHwwaBgJJeHFdKcm0GfVHy5W5mEi0w45olOBlBuc=;
        b=DhFqqSOA33d4FBaJaP7B406ey91KDnusERRvHapfO10o8/8K/os65/ddfj0ETVjhu2
         e4Pv70lPJeSWcyEU7rlcgrc6BKmPXeEMNThcr2W5s8S/rRhTE3DiHRresFi4oP3J3O14
         DAyOinfPRNM58Mlsg+gC6giwHeJ13Trn0ewxsxhyZbmHTCJHaKDA7zR4rT0khCA2Op6i
         /5wV56RWy+o8jtxGIBKt1mS435S2OauxdmuHgJXwzvAbp0FtlQ6dM0L+tHVo0xjGvhBJ
         P5IL0kk4RJgR1gFct8fNP2Ln9W5u00KGtV6noI4Wl4/bx0rt+D0EFKH3NCFq1Z4JMEiV
         BWQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746658; x=1797351458;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ngjOHwwaBgJJeHFdKcm0GfVHy5W5mEi0w45olOBlBuc=;
        b=oSE4Xt5u3Mx57S59IXcUBYs8OqIg90L2Qh5kTP9EoeoYpIGTULCU2+slVAqgY9qZuq
         K2sz0FbcpxcF393EikyP0qyoqCmk07IXNeqBTv1TN70bK46/cYvSkFyVOPNeWB1TpM3S
         FUZRH0WkeSzI/70cNjwS5aegcdaWqYrEuFvkAo8JI15bbL35mEw1+Y9PeH4tRSh31C4W
         ZBjfRFspP4RKfY8e6m1RTwN58yXfzqGrQatacIf42QrKkZTn4MHTIHO3Z2vUMVCNOKpF
         pgr7OWm4gngLMiiYysy+BJMDQOi+X7u/dOH9X02G4HdwTnRhjCh3z5ox1l8U5SsyVa25
         P7IQ==
X-Forwarded-Encrypted: i=1; AL+hErFQLn1hxIZm/w8jj3bH5wKnB8MoVE33GUp7zQTg8NF6PY9nSyv7dGkU8g7dQjB3evq0n5MPJ+jHyFrITdMwFNl7dPc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ep4eoyT1ZKYV1DqzsZ7NlCMteMRZJuPWgBSRAkBRWPG07X2sV
	8DaLjCcq1SzD9QzGmGFFHmfyMF1DXGCTvge+6GJkmr4djeg9UVuB1LzxnF+tVBXxk9EColLUdQK
	KIK4QKSk=
X-Gm-Gg: AZFdTZcly9efKlCUVISlVH7lHlvzEpSWzKUUUUWvlnswQTWRs+nUtJ73nfNiPi6bxNx
	gn5BtsSYrsqG4tAbRk+fuvEKvr8gRC/C4O6yWtkaA4P8xfz5zkL38TLQDbjX0iMGvNwOQUGRtHT
	4UfNUfxkA3Sm1cO+m2P+TxBN1xiTu+l/EMy2r4mSsJNwwKN5wjIVt09RCoLkGnY2rZgmBIci0pj
	T2XBPJDiPpNT8PH9d+NnqifPQuX9jRDYE/qGgRWFLxmLIoiHD29W5c/mNnhWJhGzLbYP7yB9Nlk
	mlB1Y8QOtFNF0vJeTa/PL0bdyIugOdxf/R/g2x4wB8cmw62yWoOZfXPURsh45SdS3o14AZ7A9dd
	t5LYw3o7pSwP8CFBD1LQ664D59YV4NkVi2D+Pmt/2o0OMCODrDiP61laFdUocGvLmz4K2xrK6xi
	5qpyHb3028h9ymrmnfZGPpPdyFwaOtZeEJNuBYVwAYX7QELv6l/DYM9nCPKuI0xVbKDEq8vmdyy
	oYw0M7QhjI8ATvD+KaxPtbklRa/gLfyqVtARe+OPTlsmf2f/Sf0MLawkMTLXHGS8E/r0lDalbWy
	cocHnc3d/P1buwvkUjObP9GyHq5aWjf3zJfGZ53Wtxi4ERCaGE60MxXzUJXsVIo9
X-Received: by 2002:a05:600c:3b29:b0:4bb:ac6c:de67 with SMTP id 5b1f17b1804b1-4bbeb895630mr302313435e9.14.1796746657693;
        Tue, 08 Dec 2026 08:17:37 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5a54sm19326f8f.11.2026.12.08.08.17.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:17:37 -0800 (PST)
Message-ID: <229d361a-9c67-4f8b-a07f-e59267532554@suse.com>
Date: Tue, 8 Dec 2026 17:17:36 +0100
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
Subject: Re: [PATCH v3 1/3] module/kallsyms: include empty names in
 is_ignored_kernel_symbol()
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: linux-modules@vger.kernel.org, Sami Tolvanen <samitolvanen@google.com>,
 Luis Chamberlain <mcgrof@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 Daniel Gomez <da.gomez@kernel.org>, Aaron Tomlin <atomlin@atomlin.com>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Jordan Rome <linux@jordanrome.com>,
 Viktor Malik <vmalik@redhat.com>, Petr Mladek <pmladek@suse.com>
References: <20261118145125.29399-1-stf_xl@wp.pl>
 <20261118145125.29399-2-stf_xl@wp.pl>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261118145125.29399-2-stf_xl@wp.pl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/18/26 3:51 PM, Stanislaw Gruszka wrote:
> Both modpost and find_kallsyms_symbol() reject empty symbol names.
> Handle them in the shared helper to avoid duplicating this check.
> 
> This also lets is_core_symbol() reject empty names referenced by a
> nonzero st_name. The reserved ELF null symbol at index 0 is preserved
> before calling the helper.
> 
> Signed-off-by: Stanislaw Gruszka <stf_xl@wp.pl>
> ---
>  include/linux/module_symbol.h | 6 ++++--
>  kernel/module/kallsyms.c      | 7 +------
>  scripts/mod/modpost.h         | 2 +-
>  3 files changed, 6 insertions(+), 9 deletions(-)
> 
> diff --git a/include/linux/module_symbol.h b/include/linux/module_symbol.h
> index 698d3db2b37e..b93ef616a3f1 100644
> --- a/include/linux/module_symbol.h
> +++ b/include/linux/module_symbol.h
> @@ -8,11 +8,13 @@ enum ksym_flags {
>  };
>  
>  /*
> - * Ignore local labels (.L*, L0*) and mapping symbols ($*). These symbols are
> - * not useful for the kernel, for example, they should not appear in kallsyms.
> + * Ignore empty names, local labels (.L*, L0*) and mapping symbols ($*).
> + * These symbols are not useful for the kernel and should not appear in kallsyms.
>   */
>  static inline bool is_ignored_kernel_symbol(const char *str)
>  {
> +	if (!str[0])
> +		return true;
>  	if (str[0] == '.' && str[1] == 'L')
>  		return true;
>  	if (str[0] == 'L' && str[1] == '0')
> [...]
> diff --git a/scripts/mod/modpost.h b/scripts/mod/modpost.h
> index 666beca685e4..eb01108702be 100644
> --- a/scripts/mod/modpost.h
> +++ b/scripts/mod/modpost.h
> @@ -196,7 +196,7 @@ static inline bool is_valid_name(struct elf_info *elf, Elf_Sym *sym)
>  {
>  	const char *name = elf->strtab + sym->st_name;
>  
> -	if (!name || !strlen(name))
> +	if (!name)
>  		return false;
>  	return !is_ignored_kernel_symbol(name);
>  }

The NULL check could be moved into is_ignored_kernel_symbol() as well,
but either way, this looks ok to me.

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>

-- 
Thanks,
Petr
