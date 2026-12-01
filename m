Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160358;
	b=NgkiGg/bj6A9BjhtboqixhqJ+K2j+5Pfmtv9pTmr4f7w4BCgpU9wtRzb7XroZ4E56RQG
	 qhUpdWYgHxeKXjTHDynaJGxAz6KZDvtcXIMRe7wXSX5ZHMfCkl/QbP+sW9oABv/YCd/33
	 hnWGele17nUUVp15awBunxZS+7f2O032EQVFwKmOd+6hUc8vanCx3Ko0ZgfN4pjxTzCGM
	 6MZzqRZZv+A5cqJu84EkqYc9qgU8Zc+yy21ytoGVDleKdVlw7LOdqy1LCFnA9Tu65FO+j
	 M1MUON6P8vdDLSW+qj0D7UBuUUHJCqMFnyoMs/Nnar50R6SA+OPA0cfnw56aQvx1tSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=+YeL8ZhcGOnNrSKytabC+BR0t76VnE2cHFWOJqIRWWQ=;
	b=O3279fMRVmDADcaca3y7ODH/CFiEEsq6hYfaziG5W4lhRTxDQWsmjYRp66y3oHAs0U0i
	 cVpatP9xzouTrN1uRjkdkeLEt39dwfW2QzAUICLwujIdRJdvJoF1HDPjcGkF/e571cadU
	 gTxM5n+2ZjLhroLQsOqoG5B00YwKe0d0FH50LCyJNVm1vwRal0xh/qc7OK9gNnwrYewYK
	 izH/t9A5g/SSJseyHOONNH9HctuJJDOg7igcO2syEIHfXCuZdl+OLv/q8ZQ/DSn4lP2JJ
	 W26t3wgf75/p8LYcWtMtChvdgByER/6ZEebYcUr4NJUUufsuutLrNR2pgiMVaU/pGcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNuuAEjb;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0823A606A31A
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0823A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNuuAEjb
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso6196508a12.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160357; x=1796765157; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+YeL8ZhcGOnNrSKytabC+BR0t76VnE2cHFWOJqIRWWQ=;
        b=eNuuAEjbvALaoBcbuERBelLfFPoThulU/WFG+TTBSSy8zotjz6SWC5pNvyd0oXUanA
         3v/tKx6ouqxyotQKFbLpzA5BDRwMWHAVghYtHZRDvodT5Hu+Kmu0WsH521rxwdD6pRIH
         0awxbd5uHcOxLwxWKtqMyrHA4vH7iEH8U+sObeHNz8+fIy2kUwHJK4C+Z9WVwMzNI6W5
         RpWG71hGnfcg9uuobWGw4l/3GXYZnoqYJKEj2PUZhY99DGBTm5CyEQDBmwQMsn2YJWKF
         MgPfgrJ8MllYGt9tS3XPvb5c/Qd7UOgirgjeVrBT3p6kCwXYxKZHS3loDagpl2YVIeUB
         JcCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160357; x=1796765157;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+YeL8ZhcGOnNrSKytabC+BR0t76VnE2cHFWOJqIRWWQ=;
        b=JPXoulW1gCD+L4bf9oFQKTvp0si8jkrsYcQJmyTmEVUCHeLwO4JcWfstpcNR0MjYA6
         awnbSNpqxhOHjMFX5pcD8ddPGdDRtDZfsmaCW+QmrRBEzToXCVuUBphD9nk+FvgPOQCo
         uN6kX8mlWvRb7YetQ05u6z9V0jlp3Lavx4l+sFji5K3vPtwGnoERG6h3P1FwcAp28Cxf
         QYaoHrhIsUVKbnTmNaJQBs+rewSN9RK71DOW3CZsu1PwGwEPUY/hh0DQs4zMQEmdcewf
         6SyQ9JISWnvcnoSHB6/y+nsJXdwlzO2nHLh9lvf3LOd/gf4/tiioEFrILg/AgX4hD3WI
         A+7w==
X-Forwarded-Encrypted: i=1; AL+hErGIxvgooyjFHzR8k960GNcLRnkMlm5rSmiuKh5hA8aWpJIKaqRW8zEaxE9HSbztvFmMN8RQwet6sJqPXKzzBN8nEnM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mPL86LG7eVdh40C0eJ6dL+5eV+hIMpJLg6ybdC8B4x6FjW3bV
	I9BpLQCLfvbrphZgJRIlItui5stcf8gHswNgbN16P5F0ptYfIH9PNYSo
X-Gm-Gg: AZFdTZcPOWt8mucvOyzV5WC58eyFk1ie9PKxHQ7WEmjV68tfylK1GTI3/0ArtGW9Eg3
	ugCzEQNriWtI/BTBq1pFTCF5MkKZzHPQokPQuaW5AGszGgcCS7IYMBoNyoysz6yd41iVzvduu3V
	5wJl7zYtvRB1LqSxUYfLvJsv/XvfpfbtImek6v8AKOfVt/6mUcmvNqphLFTpQqqSHxhqXmpzkD4
	hkMzExXXKh7+lap0kuHRUbuLnY6AyG7cHfLMjIRRSpSonJs7EKrryYy/k2Z1TZfXXjjVYylR9ff
	3Sx6sKfyXdy3ettFgp3mUjLVFN7SSZ+WyVg4O/VAMZJ1y4wPEgyHX0JN5PyNwFqY8kQWj/tsbYY
	c0DviI5pZ8jhb7Mon3NJ1sS+FrcT+dsUquWWySVWI8LA6h+yTxlwF930jM4WjNeM/QhZOu4i/ux
	kaqi99+cG3PDf0G52raO0J/kVPJBshTzeK6eN0cYBG5mO7D8HnEovJtAsYIoERAvaic6YPeKAXy
	MFALgyN8yDzWtlyCt3ZknPcnPzCFsGD9t5TeLaZ0Jkzakf37DDS/YbvdRatHZvPA7cM1Qn7jxK2
	sM72P+K27b1yPeQUc+/pTIqPVt56rETja4d+2Og4kMZm6YKg8pkgUf/CVnKgJ7x97re39aonvBL
	QGdjAOs5bP05pnrbmzLLFE6KmcWbEtGhcTzqsQdpw8r2hbHOs5k6TVPw=
X-Received: by 2002:a17:90b:2f8c:b0:3ab:3437:554f with SMTP id 98e67ed59e1d1-3b41c92a519mr37882394a91.29.1796160357151;
        Tue, 01 Dec 2026 13:25:57 -0800 (PST)
Received: from localhost ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578d771sm60628628a91.1.2026.12.01.13.25.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 13:25:56 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 21:25:56 +0000
Message-Id: <DN9PPGBRV63F.21DUTL1IQVKIV@gmail.com>
Cc: "Nam Cao" <namcao@linutronix.de>, "Wen Yang" <wen.yang@linux.dev>,
 "Tobias Schaffner" <tobias.schaffner@siemens.com>, "Viktor Malik"
 <vmalik@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "John Ogness"
 <john.ogness@linutronix.de>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Gabriele Monaco" <gmonaco@redhat.com>, <linux-kernel@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <bpf@vger.kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>
In-Reply-To: <08aa4bd5bbe71cd546f17fa9240154d7de32966f.camel@redhat.com>
References: <20261126130004.127155-1-gmonaco@redhat.com> <20261126130004.127155-6-gmonaco@redhat.com> <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com> <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com> <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com> <08aa4bd5bbe71cd546f17fa9240154d7de32966f.camel@redhat.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 01, 2026 at 07:42 AM Gabriele Monaco <gmonaco@redhat.com> wrote:
> But I agree, in its current shape, the tracepoint really looks like printk.
>
> What I'd really like to have is a structured version of this, e.g.:
>
>   event_monitor(state, event, next) -> fmt "state x event -> next"

That makes more sense.

> This however needs me to pass a series of strings to the kfunc and the only
> meaningful way without exploding in number of arguments is defining a struct
> uniquely for this purpose.
>
> There's also the other issue with NULL termination you raised, so in the end I'd
> probably need to do something like 2 rounds of memcpy to ensure data written to
> the ring buffer.

Porbably no need for copies.
If your names are in rodata than __str suffix on kfunc args will do. Like:

  void bpf_rv_da_event(const char *mon__str, const int *id__nullable,
                       const char *state__str, const char *event__str,
                       const char *next_state__str);


> If you don't have anything against using kfuncs themselves and passing a bunch
> of (structured) strings, I can start drafting that and see how it behaves.

No objections. I still feel you're too attached to printk-like output.
You could have used existing ringbuf and passed binary data to user daemon.
With event_monitor(state, event, next) you kinda doing one step in that direction.
