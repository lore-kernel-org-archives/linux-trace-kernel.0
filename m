Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645631;
	b=d3QAxuVj4jK5ShwUuMo+wagaAfjzz8GW+lqVbE1BCP8a68iqWsEEYFUP/sQHU+rluu1a
	 SMzDMuEAlLEt6IEtcC0QZ18N3/zTODRIDX/qLH0AuM63zGJapMp1DBV85SyWzB+lAde+8
	 IfoNoeBpOpNE2PICGCwC9TtdDuo6mzw1JWVTaO9SPC+ORwfK+jmuQPBDbWlkGs7krszwA
	 AxTcKhbWRWbUTsbvIDuartd3Y2uCjBT3TQemgT/9bbHu1SlfyKzbRKav7hnqaPaAi7usf
	 crvUz4PqWORd7v/4CP8nSzHwO3tUEG2lpvo60xMtcIxYhMwt5mfPzflTvO7LmoLpzXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5J0+1MEB+vLtCj/kAXdWZIzCAVLGs00640frMHET5GY=;
	b=W/bHy0dGCgCStvnMfairfhqcuNi1wml/cSUMWhUW1pvNicXB4P+uw/+DR1H0hZiWh1Aj
	 nAxVihI/9rgKrkrLpoSTLlWQ/kQHrxiu+9VUBQwXTNKC2sTy0U0MWKRPYGpxwvxYXNDiQ
	 8FUQHtw3Mczl+vz8NiqEmASeUfnvzAZk2WTRMXZDIrlVCmOzb3gp1axzh2v7b1bE08aST
	 ncOb1eD7X9gK8pO3VKeskzP559FvCs9aSgKpWUFs5HwcriiR2xl4tq+LEtxXHXHHpiBuF
	 3QPaekyMHfHNQdPaarK/eGbvg1+iJ34LGVD6KT1vNyyrOaBrNvklEeVLJi897x9WM8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="NKw/MlIZ";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD610606A322
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD610606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NKw/MlIZ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so23190125e9.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:13:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796645629; x=1797250429; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5J0+1MEB+vLtCj/kAXdWZIzCAVLGs00640frMHET5GY=;
        b=NKw/MlIZpJacZmlBDXiFJkR5baBWZV+/xeYDoh2T8bNqXz0GcOvJsztOGmN2MeoteI
         3InzMVe13Oml6G28XWmlAXVtXmCaXoqJDOZHW+YCw0i/nFd0Yx7qn8csXGwxmxL35ypy
         pcihJtDtvsgvuya51lQdltW/ksTo0nT8wF8dCNtye9GL+j1bDWfd4PObrA0D2MsX57o+
         zMVXVMk2DjWdG7Y3ZhesJNHu5QCZxV7JWwYoLPbyfEDl2wTRl2XsUBEbZiMdtrFuHRuD
         C7e6LUn6mOUhsw6W0D3W3pRx2OKKRtkhAAGU43fnlXKbFGu+zPqeWoh0u3L5JBjcgm9X
         jluw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645629; x=1797250429;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5J0+1MEB+vLtCj/kAXdWZIzCAVLGs00640frMHET5GY=;
        b=qsbmQhXclXtX5fzzhTknSwiyifjy0kM/PAaN4ZZB8kbv+0nUyJdEjA7HdEqFLaoa8T
         XztDZBxUSl0uwgDmKb8JKhYdlTqXR13plOFIn2HXmkCDgvwjXHHP/GKVhQ8LoQIlMg1S
         I2NB6+/CvLhhhVjEuDJaDlGUL41QCREykOtt1T5NTf8JwS4snG7RHVUij6IlXCEFgUW1
         uUKLtOML27g4X4PgsNEK8jR3AhN0vjkXW/0yxUA6ZYo87UPc6TubETp9hbA5fsR5C5Im
         90yaT61AnknVXS/QUP+pXivcD7PXjXuB+4GA5JyKzwi+XmMXrUeePLMgd5oLputEVU21
         BI7g==
X-Forwarded-Encrypted: i=1; AL+hErF+NZlhiMUZ24nmiiLHEWuyluD20iTgSeV4FoPGrtH8mQJXSWhfbMqsbpH7XWJSaEoPwPuT0mIv62WNdQTXSzeFcSs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Wg4NiSC2npEEqZN5+kjRz+al7YXJM6TxJ72e1tkffLx80OGcF
	minWiGxrT5Yg290JwfGNtAUHmrqbOPSxJkFEz9zzQxj0iah2SgGFki668/iP9tM6WdU=
X-Gm-Gg: AZFdTZd349zhCGzIAgW18FzGzxChZfoMGB8MNc900Arq0+4KDfF4ZOmTOCOuLeoBxwX
	fKcZVKbcScWTNOA8RgI5j2AHn1hcgOfHBy1yEtOMznba11jxvtUiLEvURTGWINxwxcovXM6+cuX
	yTB2C6HOiulonCWvUu2Bxw/SYPuQru7DQGG5bABwlF5OEz3YxIkbfCbEtsGT0CXCMb6rwk/hyS8
	9vwBN+NG0y2vXMTGJGqRdWvw1XfxVnNJ851CEMbvmp3FBfZ4Y3bekf9sCzCs2QzlcHJqhctYHhJ
	3SonwRT3IaKPGOajsBI3+tvLWqbwz5tqXnqloev7alunYRo5SEx4nxbr5RhYcFYPINQkoJ7j66M
	/+SsQr/MThvN/u10a1np0G59Do0pkeSgzGtRA0Tub2cZzK05sNHLQeh3TkNfqKpYmHqlZeNx4Vu
	7Od85XWyJeBPE04kFRitLt3zIxOBFvRxU2ZAt+6Qm1UcPxMOlKmbriuais6kgddRJpZnCW6h14q
	0qxHoKyZTPNIzHwS44B/VoqtoNMfpkqJkfMTcPui+o5Xy25/z3vGlbGsHQ9OjCVtaIZdZ5+Opp4
	CgIIb1xFKGn2yLyvnSl3GNUsAFjOOujCQ2H4L/xfjQ0e4jZB0moFvebJdOEivYhL
X-Received: by 2002:a05:600c:37cd:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bbeb8eca86mr206030135e9.28.1796645629288;
        Mon, 07 Dec 2026 04:13:49 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm23757094f8f.22.2026.12.07.04.13.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:13:48 -0800 (PST)
Message-ID: <9692cd76-c689-49f0-b2ca-b86bb89d0320@suse.com>
Date: Mon, 7 Dec 2026 13:13:47 +0100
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
Subject: Re: [PATCH bpf 2/2] bpf: Reject kprobe_multi links on coming modules
To: Chris Mason <mason@kernel.org>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, jolsa@kernel.org, song@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, yonghong.song@linux.dev,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, rostedt@goodmis.org,
 mhiramat@kernel.org, mathieu.desnoyers@efficios.com, mjambigi@linux.ibm.com,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261203202617.31741-1-mason@kernel.org>
 <20261203202617.31741-3-mason@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261203202617.31741-3-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 9:26 PM, Chris Mason wrote:
> bpf_kprobe_multi_link_release() hits a use-after-free on struct module
> if a probed module fails to load.
> 
> get_modules_for_addrs() pins each probed module with try_module_get(),
> which also succeeds in MODULE_STATE_COMING. But the error paths of
> load_module() and do_init_module() free the module without checking
> refcnt:
> 
>     module load                         kprobe_multi link
>     ===========                         =================
>     complete_formation()
>       mod->state = MODULE_STATE_COMING
>                                         bpf_kprobe_multi_link_attach()
>                                           get_modules_for_addrs()
>                                             try_module_get()
>     do_init_module()
>       mod->init() fails
>       free_module()
>                                         bpf_kprobe_multi_link_release()
>                                           module_put()
>                                             /* use after free */
> 
> The fix used here is to pin a module only once it is live, as
> btf_try_get_module() does.
> 
> Fixes: e22061b2d309 ("bpf: Take module reference on kprobe_multi link")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
>  kernel/trace/bpf_trace.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
> index 7ad178c3d04db..dbe68a0805db9 100644
> --- a/kernel/trace/bpf_trace.c
> +++ b/kernel/trace/bpf_trace.c
> @@ -2780,7 +2780,10 @@ static int get_modules_for_addrs(struct module ***mods, unsigned long *addrs, u3
>  				skip_add = true;
>  				break; /* scoped_guard */
>  			}
> -			if (!try_module_get(mod))
> +			/* A failed load frees the module despite references */
> +			if (module_is_coming(mod))
> +				err = -EBUSY;
> +			else if (mod->state != MODULE_STATE_LIVE || !try_module_get(mod))
>  				err = -EINVAL;
>  		}
>  		if (skip_add)

The checks added in both patches are mostly an open-coded implementation
of strong_try_module_get(). I think a cleaner approach would be to
export this function from the module loader and have the BPF code use
it.

-- 
Thanks,
Petr
