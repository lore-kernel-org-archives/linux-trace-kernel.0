Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821081;
	b=FHDZ5HLWZdYXGwi+LZS7OSgIw5Aui5ZYBwb0/qqSdWMBHxtMjeFtd5vWo1N1vfCCeqMR
	 wjokpFT6jY4XKtyjbgh6YNHvd40v9fIpB4d8HSIHLN4YwJjmKCutQlsfFwsWiAz4UPwLc
	 67CiaNBgF0SC8ODsjJSlXBR5DgOJPwC9BYzB+0HjO1GyZvoBzZHodZk6oqhNyzs/sW/eT
	 z03PN3SjLdvl45ORfCkJ9yk0Y8m+Ip2nGyYKHY3X8Q6/5TEvnYODKKGZWVg+cjl6gdDsi
	 6d182HGPprPfWqgcymWNifu2M1CRNHuoThDwG4OD78JdO7zGT+EDZfbqcIVYjYf1ZIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/MaxTP2Tv6ItS6Z4YG57PNphk7z7O3PuIm5BtfGf7Hk=;
	b=UKovtK37CXHT3X9GRQ1kVGQK33SrcGGmQrkQCKDFIrC07IyzdBdkEiLra4BQsLARRYNS
	 /NImS8wxGqNBG12uODqO3gMPAZ56m9ya2j8A6ap3vsOv5dCn2d/3gbENPABNigkrI1ez3
	 K66CwsQbGK26EOHxqzhkHHHzM0oLmWhZQsYWdLzzScihzXMeEH7W2k0tCmHzpKvngTBO7
	 Y1vGY3SjKEk5C/WMIhaG08OW7SRfMY7VmrNjzHx/mzOJSs1TLdLhMNctqGX0Co8v/TZnZ
	 WDUsb7b2y1EoZgYMdLGBbTrH96XtA8Ip3NfrocV3neLe2JrYXbd588yPa18zjT8L03g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gTsHSLLZ;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692FB606A32D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 692FB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gTsHSLLZ
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso440334f8f.2
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796821079; x=1797425879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/MaxTP2Tv6ItS6Z4YG57PNphk7z7O3PuIm5BtfGf7Hk=;
        b=gTsHSLLZ29hU/o43iNqLQRgXQa3icH0eQnFhSJOZPMxPjvfCBoccJJur3hjQBhFb/h
         NwEJqjj212JARy6bAHCAZvwDJwg60qWKzJf2Yf2XtSgng+iDyzMuRb3qeCd1Fr+YHS86
         U2ttHLkUMETAc344FnVwDsOsbkxEWdWNAe/UPlyBGd6xYcoJuixQJFvJ1UOi9JAJ83GX
         oosq7TCULOa65B7pDTBECynT2C5f1BmK3h9G9K5CSl3ad4npjr3fqSQub7aCatZ4NeB+
         7MLRYrrpgnpGQrKWYt+IAyEloxnL5YHs0KQe92xMZbgNYZAumb2fd5YV+gFXSUVfaUII
         PxpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821079; x=1797425879;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/MaxTP2Tv6ItS6Z4YG57PNphk7z7O3PuIm5BtfGf7Hk=;
        b=PuMHZulWnRBKHksnVY4Ba9jEGwsD9Bflu+dRHA2ucvYxAC35A+oR+PsBnYFLgd6mbQ
         aK3wC/58h43yotRRtqcdh1dfSgpcA+cYLLFTwusCRQlez7gtzhnlvBQNRSRJvYxJmleD
         S/DcnHovFRuBJKSOfU/I08SoK8f08VaqfSOIl/0+YExC1zDcLQhB+u1YYf38X7eHhAhi
         LQTCZxdb4+Stza7FEhigBI/dnjrt6aOrh+ApVtoHumrikrAL5oF7/ssuLdpNEH8j+NRx
         /aCyYy2ljqoPrV4vpRhJ/MhlpQu7FeCLhM0WuN1FRfYzqqdLFF5lFCHBrE8SqRhVA092
         Ej/w==
X-Forwarded-Encrypted: i=1; AL+hErHqoslz0tza0C3vM3ektilI7jcMmdKZiZmoBIH9yC8X9eBjydgnz8z+5XDKHvL63ygaolRVTvvXa6UwwBGqNqEKTTA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WJPisTQV/opMUZZ1UlA3O/PlKV0+ywlSMeW8DmGXeWucqDdZq
	8FH3Ws4NsLF9niQxm3X3mfuQhLFNr4nIWjQ39RJaIjvQIkMinR6fo5AAFVWysDZTpUQ12RYFXIt
	pLfW+c5w=
X-Gm-Gg: AZFdTZfaFl3+Y29qYJu5UPPGHyN0OoTubOaOcUDoVSfxdD9FW2X0cE6TFbc8eK+O4sz
	7pI4q9YagsTIlXEOfFUmsUY3A0rnpCEQhtkMy78XW2iIqNplVh38ycb5+Vjpb5ELpPrmhJiOzKT
	5D2DWv4meQ7U5PWuY6X4iHiFSvnfN4nftwQuEII8ACgxm4UyVcBQJVauC3jJ3kOg+bsIZIDuGb9
	3HGCbiWxNZmb7zd1fTv0DU0dItbrYxpcI0yJgL00VLmvPqFmJKz6jGvVlSmD9fHmwcZjso/HCV2
	GRlgSddIvNgNhl6dOcFPWFz/vfW7QRYyXhb2J8wjY5jZXuuvoVobsW6OOy4ye/0ZzRqgn/CI01s
	u0rBeOsbMbjbUpJ5qfFnS/9A+8LyfkTGZ2DtkLSDsz4cbSHhhq205q9806IJ6ZQ9Nn2LHgaKp+i
	8+1OH6MPBrQ1up+BTvQZh2AuSpj6nAe2p8IdUhr5hbXaA7fl+8fSWGuMhu19AQqPqpAOjjmg4ed
	7DN+fq0dq7nkjQNm/Jquq60CRJ6m66Cm44MOZ/ayOc/tJmuj91FEk8bv8qkJ37xCU3SQ0107xnz
	m3EJePCnLZAmpAeny7nLjW+o944g8/YWWu14OVaCOu39h5ohhydyoCz7/hspei9N
X-Received: by 2002:a05:600c:5486:b0:4ac:86c9:b09c with SMTP id 5b1f17b1804b1-4bc0ed1114bmr51259495e9.13.1796821078893;
        Wed, 09 Dec 2026 04:57:58 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dad090sm30572995e9.14.2026.12.09.04.57.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 04:57:58 -0800 (PST)
Message-ID: <4b57dfed-5e53-48ab-9416-879664d6fa37@suse.com>
Date: Wed, 9 Dec 2026 13:57:57 +0100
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
Subject: Re: [PATCH v3 3/3] module/kallsyms: enable indexed text lookup for
 livepatch modules
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: linux-modules@vger.kernel.org, Sami Tolvanen <samitolvanen@google.com>,
 Luis Chamberlain <mcgrof@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 Daniel Gomez <da.gomez@kernel.org>, Aaron Tomlin <atomlin@atomlin.com>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Jordan Rome <linux@jordanrome.com>,
 Viktor Malik <vmalik@redhat.com>, Petr Mladek <pmladek@suse.com>
References: <20261118145125.29399-1-stf_xl@wp.pl>
 <20261118145125.29399-4-stf_xl@wp.pl>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261118145125.29399-4-stf_xl@wp.pl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/18/26 3:51 PM, Stanislaw Gruszka wrote:
> is_core_symbol() returns early for livepatch modules, preventing their
> core text symbols from entering the sorted index. Address lookup
> therefore falls back to a linear scan.
> 
> Allow eligible core text symbols to be indexed while preserving all
> livepatch symbols, so core text address lookups can use binary search.
> 
> Signed-off-by: Stanislaw Gruszka <stf_xl@wp.pl>
> ---
>  kernel/module/kallsyms.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
> 
> diff --git a/kernel/module/kallsyms.c b/kernel/module/kallsyms.c
> index 4e7a1c5a3b8b..8f8ac540ab5f 100644
> --- a/kernel/module/kallsyms.c
> +++ b/kernel/module/kallsyms.c
> @@ -82,17 +82,18 @@ static unsigned int is_core_symbol(struct module *mod,
>  {
>  	const Elf_Shdr *sec;
>  	enum mod_mem_type type;
> +	bool is_lp = is_livepatch_module(mod);
>  
> -	if (symnum == 0 || is_livepatch_module(mod))
> +	if (symnum == 0)
>  		return 1;
>  
>  	if (src->st_shndx == SHN_UNDEF ||
>  	    src->st_shndx >= info->hdr->e_shnum ||
>  	    !src->st_name)
> -		return 0;
> +		return is_lp;
>  
>  	if (is_ignored_kernel_symbol(&info->strtab[src->st_name]))
> -		return 0;
> +		return is_lp;
>  
>  #ifdef CONFIG_KALLSYMS_ALL
>  	if (src->st_shndx == info->index.pcpu)
> @@ -106,7 +107,7 @@ static unsigned int is_core_symbol(struct module *mod,
>  	    || !(sec->sh_flags & SHF_EXECINSTR)
>  #endif
>  	    || mod_mem_type_is_init(type))
> -		return 0;
> +		return is_lp;
>  
>  	return 1 << (type == MOD_TEXT);
>  }

Looks ok to me. If is_core_symbol() is updated to return an enum as I'm
proposing on patch 2, the variable can be changed to something like:

	enum symbol_class lp_or_ignored =
		is_livepatch_module(mod) ? SYM_CORE_OTHER : SYM_IGNORED;

-- 
Thanks,
Petr
