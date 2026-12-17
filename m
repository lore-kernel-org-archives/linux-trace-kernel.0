Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510252;
	b=g3Ox0SAmdASSClhK6HghnD0hK8eOF7Lpf0pOswnjq0VmBlRGY8nnjve1imKsRAOhjDjq
	 LXFFJ4xFj5PokZaK8MwyIAmFtX4gFvvLV/oNFSl32cWG30c8nQcDO95pgkHPLipCmNdOI
	 lpKqDEkVBGgP1+PaV0fEREZDJSHOdQLJmVneNb1TfvV5QENUYDiTui7f8XBtFy3fDRIiq
	 nJjngGYrWwubUyw3f1b3u8xTH26Bomfa5NkLtSoFQ3P2rT7Q7P/H8VVcZn4GuhWF4/TvN
	 uR9CjzeSbyP2HqtkQZiPJyncLBm8CxvDWWsx4wXbJsVFK7CKmdHOl9cVzZ+Mbp/PcOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UfB+PaeTjOtgesXaOPScVH9+xZZPmL/9DdgjQOZVxtU=;
	b=zdi4WQxhkwyXQZ673AB0Kxcwk1OYwOrHtMCf1Y2Kog3l9cgCcoJ661+a9mYzaQN1cmHf
	 +6mYuRiBQ2lD5yvtPBd3n2rLsovdqM7UL0niQwgyP9RGdB0aALlRBQMrQ9kKQGOsRh6DQ
	 CDB4OGJ1rd6ejd8/jhxcXIm0ul22Qc6k1QISNAtkbshuQfTVMFgZPvmMOjGMsKG+rFzB+
	 QO3DKP3E94qEW1thN+Kx5wWhcghn+dEIO7TNhwNGLKDGEqDMFdDzN6q46vrHpIBG/t1SI
	 K13270rjgsJGkHK3lCVJyym5sFIvC5/kN+KDJrt6AMJfI+jc6TD1HgwCRbH+JTDC45g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ngEiV9HZ;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B13E2606A32E
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B13E2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ngEiV9HZ
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so488238b3a.3
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797510251; x=1798115051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UfB+PaeTjOtgesXaOPScVH9+xZZPmL/9DdgjQOZVxtU=;
        b=ngEiV9HZxrjHlnA6sMDRT6Bd6XdFSa1pmqXc5geomeu7oWrd6+/xy6dNVlxUfTCVAu
         TRp7RA+tot49QgzX/kEKnmEHleQ+dUeCedJUESJdSN+viXagW0WGBT6iTvTJTE65tl5V
         w+3YLJWopYT8bK/+tVJJfZhoBYTjluDiSBG74Hn+544zfR4/UREHIZXNcb9fjMhEYoR/
         ImH09p7oNtIPO79TRKcoovxMGZ0O5jmgKPDW1wJF0xv0wpYYUhCv/LdXElg3Ny5VR7im
         XSvWTIOwwSp3YorcoAHzkWZi9bl1Vm5xwptG6ktLhmOGB3EW9U4/guLfUB99giTqaJDg
         Epgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510251; x=1798115051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UfB+PaeTjOtgesXaOPScVH9+xZZPmL/9DdgjQOZVxtU=;
        b=W7SyOFZqGya70w6dqowcsd1hwkzjF0W38i4E7kwAY0gb0+lwnEk6xq5WHCRrar2bM2
         2pE1/z6jfUpTX+wtbFIjSnS+ZxUpdaPaO4TEp4gfL4LqWT3sZI9Vbl1Cq3UXPioNkVBs
         0sicnlF725qOmlPST+PEdyyItFrXdhYq+N7jKTb6GRH1oT6oBoS64wkQ7BWIP89Xbjs/
         72tygq2KCO5PH3NdstLvIB6Q/cOH5EfiiPlw/OLX9Vypy0qsq2qadUOenWPwUfNPVg17
         A8wfkEa2BwHqqlqSTHfW1Akp5AOklvbSbPzBrxMvrC9Sh75BG1SWFcp2WtCGEFOW5+yE
         cfKg==
X-Forwarded-Encrypted: i=1; AL+hErFhRhQby0hunCFZRZyqn5q3jmWUrt19qc+3fQtt3LyctEQTqFPm9dWuHmALdHFSq05rJh2yQnYoWuLhur0VLCD0eVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2jNq3WSrwAtGC9GwUBpiGVgKDMk03PmmJ1GCq/raRqHVRM2bT
	lvi8xa6RoNM7gxSAMKrI0aAbdbQdIMi293xmkDqdQRVILuo1dPYCU+f+
X-Gm-Gg: AZFdTZfT7VjOhvEiyRqECkQX7kcx0WqVfH5p2NKlqEK6gPPUZqPH98Quq3p1cCm9I1G
	jwWidfDMGP7IeRw/kegGgdjVOSwEy5tJMzxQkQyVX7J6EwekmW3G6X9wcdg8a4raUU/ihlxre27
	QJJshHT1F2dWrTOGOQzy3Yo//Gu7wshNK7YhZL2WIK5cRiBc3MAALJBENexgbcLFQWxnHM5aO03
	tboS/ZovSvSHGzK59ZZllOztsnGsPqIlDDj/WaztLr62sm3InXXflbsUw8eQw2LrTD7xwv8UsI9
	5X5nuacurdC+DtJw9gqjA+40P5U8vkcAkrZLfRtLkzGhXoRizfol5tZjMhxVraJpnJmK9GEKgQE
	q+uQ7EJScy+btkMrKWuUkFVb7SLri67BH4JGaWTGdGaLNtnRmHPfV9I+D47oXkrWEd78kdoYTkU
	m/VSYeE9Jkp30aElVlgDXIpsvdafyMGit7cPZYHyO4vLdN4GVpW3YLnBMecakfa82Eh8fX17Fwb
	8HlLUpgcdNVxVcnqxAdEaTGPlC/RkB3mVpZYwhPqcq8ScKFcCGWQ0abPWJ8JBGxBcQScMKDX3P9
	WEXlOSNjzz/R+nHt1/X8aPTCKq7CRlMEDShEdAUCgD1WGt3JEoiwKGCERq0I7Q29jf90ybv270P
	YKi0=
X-Received: by 2002:a05:6a00:8d4:b0:8a0:3ed7:939f with SMTP id d2e1a72fcca58-8f211bddd5cmr1271950b3a.30.1797510250800;
        Thu, 17 Dec 2026 04:24:10 -0800 (PST)
Received: from localhost.localdomain ([103.150.184.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm8238930b3a.22.2026.12.17.04.24.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 04:24:10 -0800 (PST)
From: Liu Zhenlong <dragonliu2018@gmail.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Liu Zhenlong <dragonliu2018@gmail.com>
Subject: Re: [PATCH] tracing/filter: avoid redundant strlen() in pointer string filters
Date: Thu, 17 Dec 2026 20:23:54 +0800
Message-ID: <20261217122354.78282-1-dragonliu2018@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217105918.08bd82eb@pumpkin>
References: <20261217105918.08bd82eb@pumpkin>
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

On Thu, 17 Dec 2026 10:59:18 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> The comment above the call to filter_pred_fn_call() says the code is
> protected by either SRCU() or preempt_disable.
>
> I don't think the former isn't enough to let you use a per-cpu buffer.

I agree, SRCU on its own doesn't pin the CPU.

The per-CPU buffer is pre-existing, though. This patch only reuses the
length returned by the copy instead of calling strlen() on the same
buffer, so the way the buffer is used doesn't change.

The filter entry points I checked all run with preemption disabled:
trace_event_raw_event_<call>() takes guard(preempt_notrace)(),
perf_tp_event() has lockdep_assert_preemption_disabled(), and the ftrace
startup test calls preempt_disable() explicitly.
