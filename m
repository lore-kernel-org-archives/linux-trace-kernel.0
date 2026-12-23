Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021596;
	b=B2E0iXyWgpLa01dPMZRj/ysRyiOL4rLQbBkzRI4utXOCCDTAoKnB7bLpvGnGgX7aFL2Y
	 4hd329Paq/ACq3c4pJamixJ1A83RykYoMZZqLINJCfKwXpskrksRrANOUNLuifZI5u7FQ
	 ONdDpjRuh/UExVXUIdjmwzkoE3uqOa5WfWCVlXPEja3bQ8ecYut3p/WIXYVdmLA56YQVy
	 ALpvXGINCjaHHdfHPHfh4MyQR+Hkas7sFbnyvsG3+mEg1L4ln2S3OOE0FIGTZ1t38YHxl
	 BuWznxAVcnEQrRRNu38gZePAxhmKXP224AWBMZ/LSEkDpocu7pbS+Ybjl3b2yBVOx9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qIx/uZkwDFkXyud8m30bzYa5T68sAJ3dnFVvm0GXhlI=;
	b=2i95S4vXkVXrrOOZyWcbbYY7PENy6ZGSvNB7mj5gidg3brEIe2M7k5cFA1W46SoqXnEn
	 vZbRXv0iIvE3CqoXnHeNqSGVoxo2O/cHMWBssJA6+69D/NGZb1H2o9yotBPmv/DAEUF9q
	 ul9ctkXVtAZyOyTvLwqj87He5ichPX/yc8vMww7w0kXCs5iiYBQeML2YKAbbdXXf3vSyj
	 a0NPIDdEwgtUX1sb8e/WBZLLUWPP7Bg8eqQ7ODrDWDCvLK3Uw77n0vWUbpkXFIhUlYhEi
	 wsYOtCMJ64HX8WEq5RZMrDojyUzyHZ7v9hk1zhWTIIOU9UmiNzcSQsHBjflbiviOxHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=byB+L7h2;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A60E606A333
	for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A60E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=byB+L7h2
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so8954015e9.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798021594; x=1798626394; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qIx/uZkwDFkXyud8m30bzYa5T68sAJ3dnFVvm0GXhlI=;
        b=byB+L7h2UwKylakTgE6GZg749BVL4FMOjRs0bBP143f/xcZi47G9tZTXXuSHFqNnJn
         428S7gnuasWBcfaJoYlLG1nAsKc/lcEfB3yBtTSh7x4ASXFtpY/gFX9WJHn8Fex0qrmq
         WlClS721LaA/ucfbVNV1RaWJKDr1gqWZwcnKoP20ym5CleEbSgKYkX51HSm7CBEvdf4V
         HnMVQQgXmur1XqRkFk3NBNS7Z2IQP2rYkbhlBHuZDO8EUoGhcpvqFgflwxdwD4O9YYxa
         ckjAnWnIILVSs69UPwBti8Do/N4oln7/r28N4635A9Cyrj8DztcIcgQX3iilP6wtWTcJ
         gQ7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021594; x=1798626394;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qIx/uZkwDFkXyud8m30bzYa5T68sAJ3dnFVvm0GXhlI=;
        b=H7jLGQjH3ONas6eTivRFocv55izbb7jveuhHKvrsY+HR6zOFlcV75kwPLfL/nbsLrw
         sloXFK1xAsY9EdNXgyfVYC67PWcZAYbTu/L5smpqxCX7BofltK9NKKxSSH+ms7E+kE0I
         8S6BhDCeejYbefibCtdM1REMMf/HDYCsLr41MZSvztzR/1jqaHbMP4i+1WjS+zMkn7QB
         14XjADI2PhyMfZ5iJ37E52Mn6iOiVmVc73lHVLfgtfNZ7FwefD5//cZpPqA1brXBtbfU
         3lgLl60lpuGlpV/2+QSHjJLs6rrQKJgvFZydYR6xzImrfBztz/pEnuVovi2kdOa8TONF
         tXXw==
X-Forwarded-Encrypted: i=1; AL+hErGYBh8jF/OPSCOrwGVTtDo87hvn/13mSFIBy6IDQdjCBTjS10VpIKQa0wY96JuLOiFEnuk95EcR8bUuN9GspMhLsAw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFKfYzkhVWr3T94hnOeypSsZALFPzw3cw75jFcHyouyrWWf7J1
	czFwO2myEVA07QW42yTy4xjcCP7ygT3wwH7lwrW0zymKONJ0zn3mDCNTscqhKAxcksurEfgQOFg
	HykQVtg==
X-Gm-Gg: AZFdTZdq0A16VGU7uWrlEJOrG6eKuohjhff5YR32ND2uDHOOdv+OU6nmvyWQoVyz3/h
	nZf+xpk+oa88pDAVa7b6Im1X0Apg/ac6h/3v1TPNBTtd/IuU3oCHcIcwsChoFaMj4fYZYGIPwNl
	rLWnvZdLffw6gXonl7EbTjDoy1u7pKm7twvE4j0S+rr0IJFEalkzLE7iHYtgDhSyCg1SL02fSne
	Pj/gWw68L77uz4Jkc/d0cg7VwVqmr1UkSMz8AfwKOpLi8qpChEcxMmkAGdJLNgQjkJxsTI+RVc6
	8jweL1U+xGzqJwZUfsVn9Us2Z5m4nxwNlSLzEPJFDLmlLLNBufLlsF641Fvb0lpXkWnhW9d4wZh
	nWHqWNKiFPCLWfgu8vcw1jwXwf2jJmB8vSbIamAQeFEKjXM3XeYJhMCMQW3CpH2DFTVZ6kCirkl
	nYrWmccG7xj9qA5ds++dy0KkIM1FN5wLUq7KBtpJ1o60sKe0USFErEe4bHU+lEBULsX0c6viwCE
	qP+yoh++0MH//5Bo23K1sOhXAjnXuFeLp4rKpODEcd0WKb3TwLk8O6XBAGm54Jd2xsGaJKG5CpN
	CUqny7HY/BMqdrQ5jehSS5SQk1cMXaS6Zx7FJVPWSpCaP1T6h3TUlqA1W3NdMjXtSOWgU0hh0mu
	XiFJcsN6fpPg6MXVbdoiGOvaX9P4to/b+mIbtl0ouoac=
X-Received: by 2002:a05:600c:46cd:b0:4bd:d4b0:c688 with SMTP id 5b1f17b1804b1-4bdd4b0c6e3mr79554785e9.8.1798021593928;
        Wed, 23 Dec 2026 02:26:33 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm10398134f8f.41.2026.12.23.02.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:26:33 -0800 (PST)
Date: Wed, 23 Dec 2026 10:26:29 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] tracing: Reset ring buffers with a single grace
 period
Message-ID: <ayuh1f5zz0PoH7pY@google.com>
References: <20261222-feat-trace-reset-gp-v3-0-c9d213a6d8af@linux.dev>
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
In-Reply-To: <20261222-feat-trace-reset-gp-v3-0-c9d213a6d8af@linux.dev>

On Tue, Dec 22, 2026 at 09:35:43PM -0500, Qiliang Yuan wrote:
> Resetting a trace buffer waits for two grace periods back to back, one in
> trace.c and one in the ring buffer reset helpers.
> 
> The outer one also waits for a ring_buffer_swap_cpu() that has already
> passed its checks, which the helpers do not handle on their own. Patch 1
> makes the helpers safe against such a swap, and patch 2 drops the outer
> grace period.
> 
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
> V2 -> V3:
> - Add patch 1: without the outer grace period, a concurrent
>   ring_buffer_swap_cpu() could leave a per-CPU buffer with recording and
>   resizing disabled, or get the wrong buffer reset (Sashiko review)
> 
> V1 -> V2:
> - Read time_start after the reset so events left on a CPU that went
>   offline mid-reset stay filtered (Vincent Donnefort, Sashiko review)
> - Name the tracing tools that reset the buffer on every session
>   (Vincent Donnefort)
> 
> v2: https://lore.kernel.org/r/20261221-feat-trace-reset-gp-v2-1-1ec5a783a1ab@linux.dev
> v1: https://lore.kernel.org/r/20261220-feat-trace-reset-gp-v1-1-5b784e7137c2@linux.dev
> 
> ---
> Qiliang Yuan (2):
>       ring-buffer: Look up per-CPU buffers after the reset grace period
>       tracing: Drop the grace period before resetting a ring buffer
> 
>  kernel/trace/ring_buffer.c | 104 ++++++++++++++-------------------------------
>  kernel/trace/trace.c       |  13 +-----
>  2 files changed, 34 insertions(+), 83 deletions(-)
> ---
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> change-id: 20261220-feat-trace-reset-gp-9fce43750b6d
> 
> Best regards,
> -- 
> Qiliang Yuan <qiliang.yuan@linux.dev>
> 

While this looks better and the list is quiet at this time of year, please
rate-limit your posting to the list. Once a week is considered good practice.
This isn't exactly an urgent bug.

-- 
Vincent
