Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054659;
	b=WXXLLFHVAp0KyKH0DSMpYidPPAyRPmBAoIBvX2Ldc2HhbbbR+vcZa4OK+JfpQ7M9QR6L
	 Gh+pFFbDKFhhypIvIgUUm7L02Rw8ziVlq4cDpB14dhAFKeLSBmPgZP80lukzWgha/YxTx
	 7BqR3pqfTtmgMrnOh2A2u0R4UpqU/A+lawZgh1q8oPt7FjaqFc9yg1yalZZJf7XRSS6Hl
	 7wKhAmb2nJEPFnkzHVXlR9E+2+u1XHlripWHAEQBgU4cWKQW1vJXmx2kvqf94PlWDaab9
	 REWAwXr6DuQ16t9d1/DDZGUQsWDvgFg6PVM2nSw47xu4Skjl3/effBO9eLH8h2xfflQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=MXWf7aMXyy9B1X69laqGtWIT82j0a5HmGdgHUi43Eco=;
	b=rnvlYcdjsIdqleKXVp7mbqhAIWu4oh2IsbZq0m8hWmjJ/UL4a1IZlOGm0ZT+P7JVN2GN
	 10Z7TVzaOG5rg9g+naq+wgDdyU+8rVXZbIJtfSaXbzeKwTR/4wVA7ObSmeK3KS+xa6sLY
	 h+7OqnYCIjolIygbXAA2RcSioED2uwH0JnoQrSJDLCQURllttTMQdSofYx1LwnXsqKpQl
	 jVFRCJLEpOnOD3qpDo+m/dJXPI05MiNEXpTj+Hte9ZgTIu7Y0xrUuOFweoGB3XEhnGz+C
	 Vq0sbL3B9DVlN/Hf6DhDg6cUySmlf6ADPIXzGL596/ZCmtw8TJKKOWAitAHH5zvlFFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="PV+Fuly/";
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7CF606A333
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C7CF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PV+Fuly/
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a35e1d2dddso86416955e9.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:04:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054657; x=1796659457; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MXWf7aMXyy9B1X69laqGtWIT82j0a5HmGdgHUi43Eco=;
        b=PV+Fuly/4f9TqDZU5n+z8z5vawOunvz6ds/iS2ccEVW1u80NAAJecvauVlUN19gJUG
         MUeEewZFfdTR+weHnXWoNb8j1Q4MbtCEylmF4a/VOHpuNR/Q4L1M5+l0pNR9tMWVQuBV
         uI7OevoS/hMYYxv+pVs23QJNvFBbP41JZIie9Tvt5W4kTdVSuZdc1A/IH3joTF9wAKOa
         oixXJVIUeJpe1aIV9WtG3e0j0Wh2pMMfAlZF8pDlg/hy8sFET51a+/Vi7nkHvBwvpyEb
         1mgFyzFklQht4NHdOdxAqhGQ+CrMAczt250QUwnLqSnUeo4K5BH2N9qCmeHWlqKnRtzD
         9mXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054657; x=1796659457;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MXWf7aMXyy9B1X69laqGtWIT82j0a5HmGdgHUi43Eco=;
        b=DGFI7l4emEMruokqkjOD/ec6ki6ILJ7ARlxu+uTBsnrRMD+3PDpwupEOsKF1Lf9qZF
         dLd6HqnKmHrBslBlovD7PikKffZKU0O2cs3sXY9PnB903S9TeBPBGBJuj2lcKkDRUJDy
         Ol1UVCQavHab9A3m63Fg0uoOgg7zr8isdwD4foxKKtDeveXas0ZTsxC007hIjB4RHDmJ
         lRaOB7+V6gZletBYSeFIBSRM4JhQSgglt2LM0D1Myz/C7FjCgBsFeHBbGSd/iHXIm/jO
         fYWmqZTbtM0MxI21BmSp+m3SIxt+3ksEDC3LG1Ge3FzJ0Bd7W8YMK8TqnVLVUMoZXyzT
         6OnQ==
X-Forwarded-Encrypted: i=1; AL+hErFjAF4IUfKMvNt+t/6ylZly55E85f4YpXi+m4gECDmDIcTSkbD7sgOYIj7g98Vo5nlzXv8zXNa8JwDYaf0lU5TI42o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Fif3eq8sMeDmHpKH7Heyt4mFJtPqzvaNC6lVzaaK6thuDNwQK
	SaaHvuBag/TBgP1CqdSzHH0Kt0HZ7to3HNkRPv/crS6Nbodjiv9QjkgrgfAswK3xcg+mZ/O7RQ=
	=
X-Received: from wmg12.prod.google.com ([2002:a05:600c:22cc:b0:4a1:8e4a:36d3])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:34c9:b0:4a3:5d64:df91
 with SMTP id 5b1f17b1804b1-4bb88810d28mr750706215e9.18.1796054657328; Mon, 30
 Nov 2026 08:04:17 -0800 (PST)
Date: Mon, 30 Nov 2026 17:04:16 +0100
In-Reply-To: <20261126154041.GJ49833@noisy.programming.kicks-ass.net>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261124180611.75836-1-dmnk@google.com> <20261126154041.GJ49833@noisy.programming.kicks-ass.net>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261130160416.2641921-1-dmnk@google.com>
Subject: Re: [PATCH v2] perf/core: check perf_allow_kernel() in PERF_EVENT_IOC_SET_FILTER
From: Dominik Maier <dmnk@google.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Dominik Maier <dmnk@google.com>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, linux-perf-users@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"

On Thu, Nov 26, 2026 at 04:40:41PM +0100, Peter Zijlstra wrote:
> Does this want a Fixes tag? Or should I stick this in perf/core for the
> next cycle?

Putting it in perf/core for the next cycle sounds right to me. Counting
tracepoints intentionally skip perf_allow_tracepoint() when
PERF_SAMPLE_RAW is unset, so tightening PERF_EVENT_IOC_SET_FILTER under
perf_event_paranoid >= 2 changes long-standing behavior enough that
soaking it in -next rather than backporting via Fixes seems safer.

Best
Dominik
