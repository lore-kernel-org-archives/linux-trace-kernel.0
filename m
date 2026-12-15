Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797322860;
	b=06WhZGBVNIowX4kpLKRP/ferkQ51utElMaHYh2IUOAEBk69BTp78xlOEEE7kjT3bD8MJ
	 brFr3IxEO++BzRiXhCvIBb66QAN6kiPsbbx93bKisREWyos+I/XfVC53aWXXh7qUjVJaD
	 UghKd8X7Xd1Kkc8Lljyeza0iLdwABQ2JYCjf7Dr13zxf2ZVEY27fODAKLCLYt2qMNWQKr
	 KwUeaRzcbNClQrhICNiB6NaUPF4ATnr/vom2MjKEhphPCoq2T8uPV0xofN5WSGzmT4mKl
	 +7swpfi8Yk+PJEDzquntp5QP9GPAayPBe5K4ceeJVPJTpi8PJjLCA9l3MgL+xz4IX9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JzEMMrITfKg3gHHa+GxbIFonynLi58NSlER3ufSVOpY=;
	b=4gfEmrZ3iq67mM9SCw8Dn+EO0aeHZeXUADoGhgJGqUwSXCkOP8e0Kd3K/Z9P3sA2xdZ7
	 f5dS4WyFKbl0tcG2LyInQyYeOQKEmiR1ACi7o9zwB4/kwlIpz04EfaO42uXsDjAq2vM0s
	 jOjRfA98HKH9jdehRMxgfmQmAAmLjm6K7GaxacqENNXYdbS1O4Q+T1Jadh14sDT+7JXLQ
	 j3pFf1E2cMddkaCFUTUvtPJ7+4vzOhuBskKvZ9CamyggHVggoKMT5x3HqNqSm+CyyBdKz
	 DyawHvq6mMtGDCXOMqaagLrfQcq4dSxHqCi4ANmcB5oOH/oaTd9E+cVHDrtgTbbtSJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rjk337EW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61504606A32F
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61504606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rjk337EW
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71b7aac1211so163238eaf.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:21:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797322859; cv=none;
        d=google.com; s=arc-20260327;
        b=mc749o2e9yB62Hy5VbRbhNLDWgSy/Dkk+PQegb6nc1pXlKXadm3A25cmfJKg1xXuIz
         ae/z7Gky08W0IqwX2uY4r2zVB9T6dR1BWohj6G2sEfUsyqvaqqIvUOSb1nAanBicmTnb
         AWbm1RnLDnWBKZF8xu7lqvNZxD9uqMvcvFuij4TJldYeKsTWIFR2qxJ0vRph+PWpLc1F
         sKBh0jhSMR0RgV/RWcr5OLaS3AZVdbXRX3Kp5cCs1dRkji3JB/13zIR8L/u27h7dVcNq
         VkApsSNbz5OC4K5abOCPDgncq3Gfbprs+zDa/m/bJ31mYXxJ9hzDaKECKymQqB+M2AsI
         B3OA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JzEMMrITfKg3gHHa+GxbIFonynLi58NSlER3ufSVOpY=;
        fh=X+tPSs80tEfyttmgQzPY29l+Djr7yujPZjc6pgS9/vQ=;
        b=n6BRlujomGBIcVvVN3SzlGUP4v6PQ10VIMBNxaPFowSbK2HrfbeUpbg2qK2DQG7LO/
         yzQzEyTyWKh9YNKY5FwfcpfNLCzczxIADwg+vEw2H4zKMk5mbcAgD1X6khsncxcTyR7j
         L6NBCSJVhmIdWOtXtbZvEMMzCTpEBbzh7kaWvI3oRM5LUoTHg7GJrWBuZv1GzFTCoTTf
         OeKF5G2uhZK3QA+WLsZPUwduaQk4G05/dmGLYNzgf7/5+JVxNUYByerIRbKVGwc4pJzG
         /gciY3C6wtbxMtkpUBDaYgjpJ3R7xkXZotxtWfDGQtlR+OcvglT4Bgxbl4P0o9Ck78n9
         3Igg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322859; x=1797927659; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JzEMMrITfKg3gHHa+GxbIFonynLi58NSlER3ufSVOpY=;
        b=Rjk337EW2gtR8UMgHKJTYWEwFaDmwrphpZsoKwTpVixelQY0Vmhah6rbNn54HiEvTj
         DPlOJU1LtO/bu56ay8l4+HhrtoNsosOFFTRYOg6wfZbnls7jIL4Lv9hU9Qt2c/K9vZlv
         MatXknHne4e+vLhUNZa/wDoW+L4yYW5fNboSKM3cR6zH4dBzoamerzvjb9b3q1Tuga8C
         2ZsCBdbKJSfdX2Ad6t3yDQsF7QyIZXyBfxWtRA6qKz3LNPonontZbsUGqVFZeiJhEzcL
         YazO3S0V0G1ClrssIk+pNOLfJ5inVtSsnfgxRnHpHW1uL6FRLJ/eNF0WlI8W8fPT/UiR
         VWbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322859; x=1797927659;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JzEMMrITfKg3gHHa+GxbIFonynLi58NSlER3ufSVOpY=;
        b=BANlASxg8/mUjRWvRt6Lbx8uzCrTjBEMXdFKcwI5P9gyp+T97rGZF8nOixPtXesGva
         17JBHR26CCMEMSeN1aX2M8AZt5k5vrPWEHhQMIQJUtl6dzX6nypIF7xbeFk3Fwi7Me1v
         jLjTW+kjyIjn/IouaoViHUMgg9Foh3TrNjPCSo2V08fUCXW5KKf+D8tFtUjyepojGlh7
         Ftoz0T+ZnxienyJ350BQKbBO1azkl58uVdacvRP68CubogPTiuxhozwops77jGllu4TZ
         IPm/HvFQA4dSVlJvSOvfp2jGUelsu6SUOXh2T8y2I39de/daE6cPlSGo6d4fKYay2E5n
         SKZg==
X-Forwarded-Encrypted: i=1; AL+hErHNE7ZQbrk7kbOIO6LCEOZjcZG8Mq6+5fReoklSbvlKki4tDJy847VxDABzDIZyMlZRpDHD0nQwdcN/CgW/lH1AIfg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZPpkDCzoUbHAsE0LIp++CDHI5m9y4M6HyIgwe2Qx6Rcn7VWqE
	aJx15thz6oy40k0XwdGj0zs2nnIIKeOuwLAgv0JUmUHvgk3xQiwBbasXILI9W3rbiKkM3PAiWED
	FpVnEk7FQJZgEyRDPrek6PuPT7FnrfL4=
X-Gm-Gg: AZFdTZcCKMGOfroIRJNq3LAAFucaxaohU7fmvivtbL5yvQu24SnhtZac7Gm1+jcBz7N
	6Z3X5oGZDwZHiU5GX5zdtaW1JnEZz4Tsd9vi2k/Kma05h+2zljUq62lk40WLmO8+MXRdQDQYPxA
	DEnMtuEE8pDRnEYSpeqvR50EU5HQ4IzL5KktZRZmbGNIpypYwgoix48ATB9iXu7I+LlEAZRFF/N
	SiVzgRptRyS9gzn73Jkl/uy6ZlbR8m+mTX7CfobjjVyPbU1y3JLuiJeUGz6eL+CC8Z4KpyfUocA
	zvr6tnXzcszK/5yeSJOKXzBCyVeelo3r9nHHgW8N/pz+525Q3O3oGhHZeQ3wop0ijxcZgh/pH/z
	d4UUGZoBtnSrgdVsjpzvp6705e94/6DSkLN7Iz1t/tM4MA6wZB3UDAoEmQzVcgEekBTzo6G/qxl
	W/rGlRMbbMVC4hSOZ/K5v4R1QApIIvC4GmcFEO5VoRZFCsr0j3gixpX2hK6NWo+hV2U5p5a9Se1
	5GvzXAQybLn4E3YLQBAQcY=
X-Received: by 2002:a05:6820:2915:b0:71a:f794:49cd with SMTP id
 006d021491bc7-71c623d86aamr7748052eaf.65.1797322859397; Tue, 15 Dec 2026
 00:20:59 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210234108.29596-1-dennylin0707@gmail.com>
 <20261210234108.29596-2-dennylin0707@gmail.com> <c24c7682ce79bb8e60810c78e4234304a51720a9.camel@kernel.org>
In-Reply-To: <c24c7682ce79bb8e60810c78e4234304a51720a9.camel@kernel.org>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Tue, 15 Dec 2026 00:20:48 -0800
X-Gm-Features: Aa3M54pAmhdY6DH01EBQ7qUP4JDnxXWps_cpAH-z6yBC_VyRJAYxiRoz_K9vj5U
Message-ID: <CAGEkeHdgbtk=9MnHTBEJgDH9cDyJtzPsy0RQoLJ8DPyrFLWdZg@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] filelock: don't hand out a delegation that was
 just recalled
To: Jeff Layton <jlayton@kernel.org>
Cc: cel@kernel.org, alex.aring@gmail.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, jack@suse.cz, mjguzik@gmail.com, dai.ngo@oracle.com, 
	zhaogongyi@bytedance.com, rostedt@goodmis.org, mhiramat@kernel.org, 
	mathieu.desnoyers@efficios.com, linux-fsdevel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 14, 2026 at 4:54 AM Jeff Layton <jlayton@kernel.org> wrote:
> The more I think about this, the more I think we need to unify the
> bloom filters. Would you be amenable to lifting the bloom filter code
> out of nfsd and into the filelock code?

Yes, v5 does that:
https://lore.kernel.org/all/20261215081231.96219-1-dennylin0707@gmail.com/

Thanks,
Hungyu
