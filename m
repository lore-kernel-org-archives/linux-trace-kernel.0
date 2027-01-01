Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810263;
	b=ppOwFpCmfND7o5Hat/PMCAjA3WPwi1HUFxtFrrT8rKWonzKAvYz6RXQ1eZreIRcygYgt
	 iR3RzYxs/nx27rEf+XE0SAaWo+ZMJoD3LB7PRCreFGxBuR2V7laIybDMWM2K84Tv4uNTw
	 307P+VlIZ/rcDyzbPMKiFQIN1PqKpUq7Zt9V4M5PT9bSIZXwBPWUUwUgfP4j6kwp+ui47
	 I9LxSSdshaYNOdvRqCWJ4x5b8U+2qc3K+KEHC79dswqYu2itk3XDDRa3N4oSs+xUiL1AC
	 7QsIOuqhSHfaZnQoEQOAyPbW9uep3WM0gnCJXFS+695esi19wK5ZUD1QYizfXdxeH0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7mVSvMsArvifgQQYM65OT6gqqb8J6D1E6DtUa842PWo=;
	b=DjsZZSBVelY5RRR3wyweg4duHYVjC5T1gF8udfqrjNfJvWVe/JDzX6yedR8CJZClzrfI
	 rE+AXiFZsIgniv+VePwtonVB0T0D2WPV74EFg4uvj71855NJgqqwBkH0VMpMaONVhkOhq
	 NX3LMLlKFeHkBnIKa/jaXWq01OmIcMf0Bq2i7jP+z7T5X/grt//rNoOlsVxZgC8G/871M
	 QzSLf1NIi4r1d0oLqfG6daPhqsr2Uwf6H144trqcd9Fo5J+fupemhWC/Lfjt/8rSUKPwx
	 Tbk5rae1XOeBDnZQWv2HqD6/XBkkAjfYdf35MCjvU/Nh0DI6uugsp3o4G6TS2ZDToFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ralgUFJ8;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9576D606A683
	for <linux-trace-kernel@vger.kernel.org>; Fri,  1 Jan 2027 13:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9576D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ralgUFJ8
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bbd5501dd9so3557998a91.0
        for <linux-trace-kernel@vger.kernel.org>; Fri, 01 Jan 2027 05:31:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810263; x=1799415063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7mVSvMsArvifgQQYM65OT6gqqb8J6D1E6DtUa842PWo=;
        b=ralgUFJ8Dn0VRDUyXkhjW6HMoCug4HrgmjcWF4GNqmwes/V/PhDnR28HmRzBYVSQf/
         rYSNKBhm9imX0IJ++bkZjw+0tFDtvZ4VDEOLioEIHxnalZ3JTrs2yknxnKPcBdBtoPje
         Wx+q5+IOwFpmR8S80lLyFaBl7Jkeehlorlkcq+jwqXA3wOZrRgPCA7NtWPufjT7h6WRZ
         GQsXL1p4kffynKKfOEeJYTSKD9uQQhrFDdIDarE5iW8IW4Bbb8SeBIUlN1hJrSYul70u
         AYWflTEYZ3fRRaBzeWr6aL2XzWx6UwpcOsjBgY3XRkQHaAAwwJrfJFuy11Q7Ho4f4Vyf
         bVKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810263; x=1799415063;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7mVSvMsArvifgQQYM65OT6gqqb8J6D1E6DtUa842PWo=;
        b=ooyZSgVFUB6+BJtcgVYzjjULVPLSZsgZ8cEfrlrfLSmV1OfbPai+j0XL6nQTfwAv9p
         7Re7hUx6z+jelB9BbO+faWQyopn9gMnuTwsqXbnp9CLVVIF5PDMKdRUnjBAPwCS6eaE6
         d9we3QEJq0QG1nKkU47+yqs+yNdbjxYxN58ZO2/kWRmK7IolaZhzea5DOTtnL/OYEm0P
         77aEXTD6B1Iui+UX5IN0RVkj+lUz/Kn+AUvDLy85FEL1NArZ0DV9HfT7sXx10JoFaqaN
         leamqTW/5Q6teNjAy0YdtAX5PRBs2VRsuDW2+NjX+4VUMoFh+WOwVYOPxtD6F+17QMH1
         TLXQ==
X-Forwarded-Encrypted: i=1; AL+hErFlbINuPAeBNDA5Db5iXi4UVRzVDHFCGerslxnxqpSWDN2weU6i0ogqagf/dLjYbLBdD7P3ox/Is5TvGqk97a3EKbU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmWZgoy7tuktUCKLDS1Kv84AepIw9ncPZZ7Y2FmFt9CJBG/4up
	AIyUdK3poPdmkO9+gJYRaQewASjhosA6wfgjUjJirmDaqrL6eYcOznIV
X-Gm-Gg: AZFdTZc7OnZCdZn5JlPrdJqpwqELNG7us/76J9Lf41Ehqoeo1SIzGcaeuBESP6pNNlJ
	+UV9WnmykzodFhKumBywn088MkdpaMUKhJ7ZxDDP/FzVLkRCDcucP7/96b5JpaLSDGa2gdGQuLh
	IwsMdyUPQ7d3kvv7pBULtewD/9bg9Nh1pSGcSdKTFZQ+8/TSdgRk/7z4RMbemjkwgPoaxRGUwT9
	UkrOmJWwWbSyhXszc/AnUMET0fW+FGf7ncjqd4mUUWG6Uz6YTuFyUJTKnqvmrs5iPMTCTI5Y4SY
	ces7vWQV9reaHymnyPBapxA3EjA/VdjUfnBYpEhjq9AskZ9eD168519E8BDqzDSm9eJpLrTCh7/
	PUIucqgXL/mYROSQRKlWZg5i9K3OuCUV3mYyy6EKv0wZH80O9yn1i9LKEYblwdaIOnXYjeM3qif
	AnfEfaLcQVEBCC4lusVdSzc2bVTv9JvMMIPwbmciRl8TVlIl5Hx7k6jtFdAErzsnx9unrMS4o0q
	SL1HWUStVjQEvlP71FKh60S48OC1Ovb4YSiU3eIJNcEanAjEeLKGo6cXtjNgf9r3zjEVVzsWnRe
	FfCceTTxP6xncj8ifXXqJMyayfQ3JkiRMgMllFZlCVmE5RVJi+Jq7+zqmEac
X-Received: by 2002:a17:90b:2ccd:b0:3b4:1982:473b with SMTP id 98e67ed59e1d1-3bbbb485b19mr21200829a91.18.1798810262785;
        Fri, 01 Jan 2027 05:31:02 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm62501216a91.15.2027.01.01.05.30.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:31:02 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH v2] ftrace: Fail instance creation if the fgraph ops cannot be allocated
Date: Fri,  1 Jan 2027 13:30:57 +0000
Message-ID: <20270101133057.748545-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222102103.2478717-1-zhenwenliang@google.com>
References: <20261222102103.2478717-1-zhenwenliang@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 22, 2026 at 10:21:03AM +0000, Zhenwen Liang wrote:
> Allocate the fgraph ops together with the ftrace ops, so that creating
> the instance fails with -ENOMEM instead.

Reproduced and fixed. Tested on arm64 QEMU with KASAN, lockdep and
kmemleak, on a79543c10b20, using failslab.

                                        before              after
  fail allocate_fgraph_ops(), mkdir     succeeds            fails
    then rmdir                          KASAN UAF           -
    or select function_graph            oops in             -
                                        graph_trace_init()
  fail add_tracer(), kmemleak           fgraph ops leaked   no leaks

The last row is not in the commit message: before the patch, a failure
after the fgraph ops had been allocated went to out_free_tr without
freeing them. The new free_fgraph_ops() call there fixes that too, so it
may be worth a sentence.

With the patch, failures injected into four other allocation points of
instance creation unwound cleanly, 24 instances using function and
function_graph could be created and removed, and the instance and fgraph
ftrace selftests I ran gave 8 passes and 1 unsupported, as without it.
kernel/trace/ also builds with CONFIG_FUNCTION_GRAPH_TRACER off.

The v1 report about tr->gops being NULL is covered, since the instance is
no longer created.

Not covered: boot-time instances under allocation failure, and other
architectures.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
