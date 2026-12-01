Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139743;
	b=BQGnTITefd02o0uvFA6bkS4o2UwTe17v5KBFRrrtthvCK1C8FcVmVIb47LxVcR+hfjcR
	 26BNaiv+jmLst+JLQhriuhIfvA4y2yUlvEkpanh+9dwTEGWiOZe+NZatIqiaNxxiqEwEi
	 XenmSAO7Q31/9OkcmVK/RYP7KTt4n4juR4DHqQRNjg4NEi5gIIeSk5BNVPYv0cjg2FiyM
	 BoLmNcA05aj8aftTZQEpZ0eSsYLoEh5Eo02l5dEEQYAo6gVGM2eMnV0hJXW362WZ1WIrg
	 O3NRbnvzTDUUGfgSCEmaH75Ofx4IAstIIhLvi3FXuFtcxUqMOytAd0BaC/Py8r8El1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139743;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=SHzXKZT9gFcAVYxFAXbZbfU0BpgwM2tTznTQDpJkWFU=;
	b=TviFf31AEnTivptzW9oghr9B7c3FLx0d5fxx6EoKyFEqj0DWfllprq02sIR5e2s8UxNw
	 K5SRccdOwEAYgzsqi1xVb6a9nzqLlYJspsSx5JZNlx0oufeRm9v2cLfbJpihQ8X0J/U4t
	 VDf9EVwMzzKrn8S2tdpnS+1Wx8iqqnXbFEQ65v64ATdrv8wIlhMLCSJdz+V1F2vqdOxFc
	 kdeGV7e+5Og5ahoWdZGLlxR7umnVvwLcbtJqYEkmQitidnMhjjtZE7e0oRRaTYT01lDn8
	 8QcD90TbQ/YgBzqNF3DvckNSOYPlUlKAtxUeT2RyS1KFLPFyelCJ26IrQ8LhSJCX59w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="F/1/VOFy";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C01606A32A
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1C01606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F/1/VOFy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796139741;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=SHzXKZT9gFcAVYxFAXbZbfU0BpgwM2tTznTQDpJkWFU=;
	b=F/1/VOFyxbtkjWQLuv4V8CpZXcQ4QzMrvZLhwL00KfxduHa6IQYl7O9mb9DApxvlRYzF1o
	AEoRfLYiH9vkLM9iCO+VA8lCeSwRdw5QnmjmqlqH8nOVBdBepEkDULim6lC/JG+Ue2AA5L
	PNyZek3pT6pvuE3U41I0VUL4+Q9dK/E=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-493-K2PVz_HBNlCeS9oFHqqQ-w-1; Tue, 1 Dec 2026 15:42:19 +0000
X-MC-Unique: K2PVz_HBNlCeS9oFHqqQ-w-1
X-Mimecast-MFC-AGG-ID: K2PVz_HBNlCeS9oFHqqQ-w_1796139738
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4a7c864000eso6973749f8f.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:42:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139738; x=1796744538;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SHzXKZT9gFcAVYxFAXbZbfU0BpgwM2tTznTQDpJkWFU=;
        b=CIe0Ra6BmfmlVTHcp9rMwn5UTVoSMQ4WzBbf8aPOU7ptw83pUJje3dMmcVpZTK+DYR
         K3/jjvcpSX0RZw29SxFBbpXDK/094wNi3lM6/RzOSgtByYzTkNlB55KIAR6lQ1yzJcgB
         O/hG4UIk+mJzTgUKip6zWbd2G5X9DrfyK59jxAKlrVlT7CW+d/MeJy+ZesJ2RPpTExhH
         N5fWucwNyJdWF221wYks7NVDEODy7OFVTc6fsEFBZpXR8fiav0G6xMtR18bDBe32sTYS
         QVyMtkmcuTi4BnKnZmmz39eouL7sPm5+HoQo4t+SxqFMAITpJmysXfl31Xfm0yI4J8Qw
         wXOg==
X-Forwarded-Encrypted: i=1; AL+hErEXMmgGCmH2HmkyEimimWaQFOUntNRMw8oGBZXV+HuI5ydZKuCfTk+VcGNz8XM6OYJMd5GGFYSAtASvpALGeilYygw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9nQBNDxCkTqoCzSuETsGyndcbehO+H/YMWL61jbMCBk5rqLuhU
	U51HqfVtReaHm2C6w/Xb+yDS+GEYzgb5ktvsITdAcjQnwiGfaFxWAM907qlM923nuWXt+3uX2/U
	peQh+iEUfrCbIFRZ+SUEd23+V8dIsmtSlQP/taYH2eKeNwldXfrT1P/LKHOTDclgv32rBPQGUOg
	==
X-Gm-Gg: AZFdTZfVX5eEo19LZdrMq4OnWQ10H8JLsOs3LWw4YCeJqifCoHf2y730x0tx1s5EcMm
	m2rUcyIsW9Mh5VZcNiS7ri8EGMtWU5UPSnVy4kCW7rt+J3Ua6iVeQoHEESQ90GZ4J6ljlCnt+Pn
	dfCXeTpN0N+PFfvjR7/x8JGU6op9WY32ZfQOSQ3QKjy0QhYXRvNtKvGslpV4kHdOuVq4H+rm8CK
	CexVI2FFuGb7d2M2N3izWdmHaa9dn8h3wC858Yge6zYop8D6+HxyTdOeTtChEGwN2Cw+SeCWp9i
	HwfCyKtqR5CB6dUZ5X6YCQSLEAX7+EL00aHfBmngeBdv2DY9MT6oQMfCfjdRCCIE8nCVFF5IiE6
	Kk5zCdd0IwvE/zeJ/pWDYhIenGIGWdX5K2coPHso5wcq/biNVsBid6J02Xp3HBgb8JCq9jzznhh
	9gNw==
X-Received: by 2002:a5d:5f91:0:b0:48d:f9dd:e3df with SMTP id ffacd0b85a97d-4abb386134bmr67452933f8f.18.1796139738628;
        Tue, 01 Dec 2026 07:42:18 -0800 (PST)
X-Received: by 2002:a5d:5f91:0:b0:48d:f9dd:e3df with SMTP id ffacd0b85a97d-4abb386134bmr67452889f8f.18.1796139738246;
        Tue, 01 Dec 2026 07:42:18 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe48sm65909889f8f.23.2026.12.01.07.42.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:42:17 -0800 (PST)
Message-ID: <08aa4bd5bbe71cd546f17fa9240154d7de32966f.camel@redhat.com>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
From: Gabriele Monaco <gmonaco@redhat.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, 
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
	 <mhiramat@kernel.org>
Cc: Nam Cao <namcao@linutronix.de>, Wen Yang <wen.yang@linux.dev>, Tobias
 Schaffner <tobias.schaffner@siemens.com>, Viktor Malik <vmalik@redhat.com>,
 Peter Zijlstra	 <peterz@infradead.org>, John Ogness
 <john.ogness@linutronix.de>
Date: Tue, 01 Dec 2026 16:42:15 +0100
In-Reply-To: <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
References: <20261126130004.127155-1-gmonaco@redhat.com>
	 <20261126130004.127155-6-gmonaco@redhat.com>
	 <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com>
	 <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com>
	 <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: AIfy-3CtLxsKQTRBNhF-nrjvOTmn9_d_1B_GdHKbL8A_1796139738
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 2026-12-01 at 05:06 +0000, Alexei Starovoitov wrote:
> bpf_printk is based on ftrace/tracing/ring_buffer and it's definitely flo=
od-
> proof.
> Last time I checked it worked from NMI and from page fault handlers where
> normal printk isn't an option.

It may not break the kernel, which is good, but if rv floods the ring buffe=
r
(unfiltered), it may as well drop more important events that relied on
bpf_printk.

Another point in favour of separate channels is that it can be interpreted =
as a
somewhat stable API, we can attach handlers to these tracepoints and implem=
ent
some generic reactions.
Having to parse bpf_printk works too but is more brittle.

But I agree, in its current shape, the tracepoint really looks like printk.

What I'd really like to have is a structured version of this, e.g.:

  event_monitor(state, event, next) -> fmt "state x event -> next"

This however needs me to pass a series of strings to the kfunc and the only
meaningful way without exploding in number of arguments is defining a struc=
t
uniquely for this purpose.

There's also the other issue with NULL termination you raised, so in the en=
d I'd
probably need to do something like 2 rounds of memcpy to ensure data writte=
n to
the ring buffer.


If you don't have anything against using kfuncs themselves and passing a bu=
nch
of (structured) strings, I can start drafting that and see how it behaves.

Thanks,
Gabriele
