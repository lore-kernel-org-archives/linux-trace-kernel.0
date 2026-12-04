Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378752;
	b=nYQ3OGGXm5+MjYZ1GRfQ7U4+dPCem65ih9t9ON0zFZw8zBPKw7k2nYYHm11ujVMwLWej
	 qrdT3eDzbKgRVO4DXrLgJigwOi8p1peG9IoxA7diw+djC2pCxUH08AKdkvN8hLl/L2lWN
	 F8E7f7h2vs2Eu/9WS39efkjIKe9xVmaqY1muI1P9M0jWR9WqeE2DyDMLv3LgM/pCzJnhK
	 PXeaLl3hAHCbQ4DBW9Gq1piH7gR14qAgDo0NCwc6I6us6QzJprVIJhZ+ZPkuBtZP4Kvd7
	 sowHP2m6OBC9KPiU1l+gwkKFUh5VSJVa2pBbgmKE2eG0n874gQv3do65vsv1URagXZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DttYcUFcUCsZqGv2VoKbpyo3b+B1BSHztbfBFhGy5Vo=;
	b=OSRZ4Y0IwAsi2ogt9Xl5ScPSDj/yF/UsR9VYUWyxAnzA8r5swLeq/0JFpN39ZtFqG4L+
	 GyeKLH35KTto5i/BLOlc2Xz5u3ddGp2b9nEzrIvgt1QQBcP8u3Vttd8JqATF6X0tQ/NLi
	 1K4hJd62tqYDWmXalHGzR1hUb+Ksub8dDqckNnoquwaCdVX8YuG3ooflyqt+qdhZkEmmv
	 OApPWld4UvuYSAziDrsdDQnoFtiJBx5q/KhBRl+9sMLCgJDqgsMDOqZwd8vaUO10tK2wK
	 bLMLLk3KnO4sPdU2PoLUTkqV59iugPv/pybt0xnSnsjJt+auu9PetqWsf6X9wF8QMtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rINB9CRN;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C29606A332
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1C29606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rINB9CRN
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so4204405e9.0
        for <linux-trace-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378750; x=1796983550; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DttYcUFcUCsZqGv2VoKbpyo3b+B1BSHztbfBFhGy5Vo=;
        b=rINB9CRNXpLkNVfW9Xbo/e3Kcsop1bkHUibGi6wQdkoDP3HCPR6df+jv+CkrIv1x1K
         JhxRh5CT7uxLkq8rDn3tz8dROYZC89IQVuKJlXzBW5XaZ/f6gsT3wk0/lYWI3+OgD/JC
         ussONPNzY5nsaAfJ5b1jFmFECdYmaqALFtlEDO0u37eaAS0MXrx9oUk63JdiZ2ILw0rx
         2IDU6CHkGcgKGyIFhgemWqp2dcw6629cMkcEQx0+VsPXbSeBxxCYzpOCiOW+76iu0ScW
         GE0NtSZnsqLE+5Ytst6AinSs+9vgejMH/E89wcb0XL2WGg89P85xtevtDB8AJlzDfCpK
         iRaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378750; x=1796983550;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DttYcUFcUCsZqGv2VoKbpyo3b+B1BSHztbfBFhGy5Vo=;
        b=F2BuMUI1m7z+zcrQ7bvOXfxqE91Iy7fi7+9GEGDr2989zEtcyKHp5wjnwLVqpR6xtp
         uKzHRxsUYEU1FcUV2lgjxWZ2dtAyzn0GWt8ViErtPay9jMGsu6iukWgN8mFd1coiVnvj
         Fwe+8GG2CeOhPiyxQPz6BD90KdxpuSb0uDjarXr797LUnQCRfvQYr+QRcuiTy/O6Psp0
         w3Cr7RCZu1cpTrodmX7NWpD5a4lSYYI167o09jUViNvsJ5fek/BmC23OPo6rrRo5OyCC
         DzB69wMvneWyo2R+uJ9TXoC062C6lSMWaXxmwlAimUjItJEwFjk9lM1O+xB3wrP2cNGz
         EkfQ==
X-Forwarded-Encrypted: i=1; AL+hErHz0vnZ/you0TBpjcsS6Io/hu6lL7KIaGm7gqq5yydr3EcuzoxXszL/jm5eBLBFRJf9lFjoq0Gxu4pWYuWKlkUkm+k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NzmMtFR4UgFE+RPNUbNfGhtr+DIhVHj/1CcSTPMn30POYfSda
	zHw2AF6P2qMCFXHK5v5VKjz3tmUGPfwl4xkCpFcywLVg9l3c5aR/6CE2
X-Gm-Gg: AZFdTZfoekLLxEsdQCcuscta2l2rGlxzi/zUI3NSjNUFsXj6oXMieczlEhuRU86a0rm
	y+8PWX0DDxh7hdE9Xoi4c4iAAGZN4Ww/ap2mwnYAMTvd+y0nL91sB+nBYkevtZQY4EUtVhY/x1n
	iZKBFNnQ2N1+REiBwo4wFP+uN0TdKiRMOrtMx4+cYgQzv5RFyODALofRDb+lrUPsB5KxnrVGekU
	MWXz1M1nPr2545A+ZipKy1dW0AE9x9i5FScfU8RTssoriX+YsFOmmLwGf9ffNoWmK0uptoqWUsa
	+l3ljCj7HRTjK+xzmVbNpBLR8+IB1PHdnG/w8iTTDCIgW6q2JSY8g+iqbXegMKen0GGnSK8Qp5W
	XVDbdI5pSxVqjw4/v6V1SYw8Tj3QTjgbR4FIaPzLXlXJ00hF4CtfvcXxwmLQH29p5MuybpQJtBR
	jVJb9SBaccfqXPxY1ZI94SgoxV5FsSdxOrs9wLqftxYq3P2F3yxHXZCRQjLN3SJNw9DJeF76xg2
	svf0ZxFRiHKXVcaF+D4WiQ/suI6j5BcxkuCURGRJDDIs+2wouzTag7haM4j/g==
X-Received: by 2002:a05:600c:8b64:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bbeb89563bmr25599105e9.16.1796378750321;
        Fri, 04 Dec 2026 02:05:50 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f3635csm4325016f8f.26.2026.12.04.02.05.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:49 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Fri, 4 Dec 2026 11:05:47 +0100
To: Chris Mason <mason@kernel.org>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, song@kernel.org, eddyz87@gmail.com,
	memxor@gmail.com, martin.lau@linux.dev, yonghong.song@linux.dev,
	emil@etsalapatis.com, ihor.solodrai@linux.dev, rostedt@goodmis.org,
	mhiramat@kernel.org, mathieu.desnoyers@efficios.com,
	mjambigi@linux.ibm.com, petr.pavlu@suse.com,
	linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf 2/2] bpf: Reject kprobe_multi links on coming modules
Message-ID: <axKQe6swZjR5d65A@krava>
References: <20261203202617.31741-1-mason@kernel.org>
 <20261203202617.31741-3-mason@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203202617.31741-3-mason@kernel.org>

On Thu, Dec 03, 2026 at 03:26:17PM -0500, Chris Mason wrote:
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

I wonder this is a problem in other places as well, like in
trace_event_try_get_ref and possibly other places

jirka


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
> -- 
> 2.55.0
> 
