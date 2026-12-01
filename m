Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796101585;
	b=fcR01BgxlqGxdPNqcChLKyCcYpjS60RF4bgRZ3m/Y1SXUjpT2XhEJz8PTTdFHAaHy8Hb
	 Wkqpw8jur3TSWynmn8fyVA6nNEozErN6OMoQQMhsSvahJzh2P3REfrPmSxwoEDUaxl033
	 +ZFAY0ZCSA7C5W+ghOeSPv0tLrbBsVFCw8fkDvm1degLZhee/QhMNMldJZm7uun5w/mbW
	 2CaCrnumLHQfLdDoLTye6nTKMUaWVfxtv+1o7o99gDfzKSLZAQFfdEFHD4Fb+zH2MvZNd
	 PaNfrTZAe+59oekHbikksxCv841J/zyIJwucSKgymC09EsMC3VnFTpdh7HO/AGeBLGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796101585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=30kZAbpGOEHoPU43MvXqX3D2rWgO17hqwIKgi0KC4jE=;
	b=qFQSZMlsrV6Yv6Ym8EmIm7BoD5oLTIVCleN7eBsrKJkwtU6cbpXNaH2nF8/gXTx+OybM
	 jeRt6yyvnZHRu8Htrmcqi2KSuHKnOqp+kJ0s0pD+KhSiZrQcbNo5Qu0z6gWaORm1PF978
	 DAFi4c3Os6/oLqOK+cyMZJ8bsTZnLPydYqry0Rs/xgsq0cWwfMgC2dYiqs7dFClG0Nsxa
	 kSZ+VM0+nIBy9iGW9KboQ4upxjAgBQWcroX7lGhfptMYZhlT453PNw2/L4+YzVKc5Krcn
	 IgHk+sO37eo/V8FPBp8d5cF4TCgryQ/9USccE1XvXraxXY7PbPVrruJiVWW+gI8T+RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FG27rbwb;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F797606A320
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 05:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F797606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FG27rbwb
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so7237176a91.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796101584; x=1796706384; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=30kZAbpGOEHoPU43MvXqX3D2rWgO17hqwIKgi0KC4jE=;
        b=FG27rbwbMZmqTJAhoUIAWNl9dJZYzfFwCWFUjpYoP+e+pvP8r+RSiiPZ3S/RkQfL3K
         +Hy0F4b2yWSqUVSptEnlXtQbnM+PkfkKKceHiFnXNbUFZxeAyJTTW3EtEcSvyp5MZGIf
         qir5mtlYXIlU3B/pkQRLCSzPfP0zZYVvAP0F2Gq/SdRwpqXS3kmgAXTs6cVhSLPJGOYO
         PaMTpFQw2+DAEq79ybKR6K2g3t4I/lLLEtYuz+kwqGRvfXyZ3GeGWtLyl7ERhTmfHgWB
         LOkZwkIjZVuldUSvwaRUB2wTzINu5nUxYKOfNi9vNDvqX0R1SmCGRZEk5gZEUI2f6t/I
         MhuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796101584; x=1796706384;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=30kZAbpGOEHoPU43MvXqX3D2rWgO17hqwIKgi0KC4jE=;
        b=YW+EyxAo7gAc4QMdg9aHMo6W8c2lhLJWcBAf2OI9n8yvmSNrQzuTuEWdWXwhMv5QiC
         +G0K3HiohUhv5YXKRJBrNyrJyscpipMrOc3KSD7ITan6oPWXfAynakL1/NZJLHEum6tk
         kbPbkgtQ50oUYD37yInzK+SLtUZbNNCq0HLywFYZSDMg+hq5Q1+/zDyzi66MuqpAzNju
         5JLvREoszb1pd3rtq90itO/4sqjyzISJDKPCFWUWVK/3KhnIcS4OSHWJdbDRCQVRwiqN
         Ob7Zeviv/41VlWgg8Ds2DcO8Tk7950SJtWvbmzEK5tBDaU4V/2gVDH5pv2TJ2hMlzwaa
         oOwg==
X-Forwarded-Encrypted: i=1; AL+hErHko4pZeSRj6WhdXDGjD+xpqhdQyOIrGDCrvwoikacTmgo49RAJfvlZ+GVeLfy8YWS+Pf5wP8yRO3DyIk9mdyq08NI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xVMneM1489cLdesQdJuGAz6cERBCu8IBFFAozDYx0y9Ic2hJ7
	9Mg2Tc/EKW81M57JImHO+nofOu+ZJAIEfo2+jRwqu31cRAA3DsHzLefn
X-Gm-Gg: AZFdTZcbOasp/zxuyhI/buOsY6lM4m4WH0hbiQ7fE5H9To+70gZPXOH34hVuJ3suSvj
	qjtCnA4TMApIPZ2JxPNBKQSWnyrZpUjbMXaXzX2p0tNPIDQe2yG11y/Xcevc7bxRhqC3bAwQhHS
	rMbCGBDcH5B8x36Z7I61ouEQl53g7yepnLGAiFp8ZVWhD2xOSdBlL24aLmbvnLsDdFtMSodDUJM
	6Kx0YM8wDJGVHkhB+IbtuytdLn3DVTk3OyL1jHqDfBs7XcpFFW24Bkysvxl16CZ+bVb5sKGnNhK
	tfggyKTqp6hGC/L9ZIet4AY6h6DS2AU0NGx36z4bp0X21NYrHBlzI5NlnvDmO5a1uN9O9lIgp5f
	Bzd1tRn55jkoI/giT2iu5LIrwmcySluwox+/ktJy4ZPwwxpdMn3BUqweqPn6glcTn17rMwabgMN
	0PYXUAnhOBBQN7HqoH2dGyUp6CGJQutOl4m08xSK7+zoQQwY8USNmnEcLSgerwBvIAl7AHgnZfX
	qgQgWWE58Whloc5IktUPdH7CeBKt9Cf8+dNZNH5/+lpp5CZlQJGvM/IB0h2zXxQPAd1j9R/o52b
	TMzs+m0nYsiRhLrDvatTwqv1ZAW8uwN4SGf/9tB85y37s9BXK1v1DFhrdCgk+DCf4jJCeyVAYvI
	KfvA7cwsqbbrNovAUAXGfPvqRWE5NozxSUPw=
X-Received: by 2002:a17:90a:e70c:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3b41cafe407mr37970536a91.47.1796101584267;
        Mon, 30 Nov 2026 21:06:24 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ffa98esm58322987a91.17.2026.11.30.21.06.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 21:06:23 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 05:06:23 +0000
Message-Id: <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
To: "Gabriele Monaco" <gmonaco@redhat.com>, <linux-kernel@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <bpf@vger.kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>
Cc: "Nam Cao" <namcao@linutronix.de>, "Wen Yang" <wen.yang@linux.dev>,
 "Tobias Schaffner" <tobias.schaffner@siemens.com>, "Viktor Malik"
 <vmalik@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "John Ogness"
 <john.ogness@linutronix.de>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com>
References: <20261126130004.127155-1-gmonaco@redhat.com> <20261126130004.127155-6-gmonaco@redhat.com> <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com> <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com>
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

On Mon, Nov 30, 2026 at 02:56 AM Gabriele Monaco <gmonaco@redhat.com> wrote:
> Especially the events channel has the potential to flood other bpf_printk
> readers, I'm not sure whether that's acceptable.
>
> We can apply filters for rv, but then any other user interested in bpf_printk
> would need to filter rv out.

Well, yes, but one filter drops them for all trace_pipe readers:

  cd /sys/kernel/tracing/events/bpf_trace/bpf_trace_printk
  echo '!(bpf_string ~ "rv: *")' > filter

trivial thing, so I really don't get the idea of introducing extra kfuncs
to behave like printk-s.

> If the amount of messages isn't an issue on the standard bpf_printk, we can just
> use that, users are going to need to parse strings either ways.

bpf_printk is based on ftrace/tracing/ring_buffer and it's definitely flood-proof.
Last time I checked it worked from NMI and from page fault handlers where
normal printk isn't an option.
