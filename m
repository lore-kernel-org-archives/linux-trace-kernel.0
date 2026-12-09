Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821251;
	b=Asg6nuhvuFPz8WEapewU+3OR3CH6QUzmgWOSFODvcncZh3wuaRMxxQliHvk+Ong47Z/m
	 I/NUZZds/hUX8OMxY2oKgirSReRdBTZEi6YaRreMjeYSbXTZ3nlQWUo4qN+KO7gQxihk/
	 lVlJSSG9HoAH0a9nfQBKoKsx3Z0DhMH6iefFP4ekTmnltJOfAzslJ4hYLhCmxTYgOD+73
	 YVGwMmiVLXblB28m6Uso7q10TcxIMS7U1WlcVOc/+W2RitW2J3j/+YAcZ8tgA5uv4a24O
	 l8gAtAY8fJHzchWuREGoLH5rN37tEn9lX+UZpFHGCfUwThx5kTTba4CBp0WkDpKsMjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XcoqG+VYQrKtm7SALqeYVCrAdMYHIO+46zaZQMn80gE=;
	b=gUb70lEtwgDJoTKN8u3tdV4gX6W6X/8JLhZaT9aOIfQ3CmE9g+NI7F/khpJCHqG/s7vm
	 VA9WbTnq7Gc/FUSLpfiMg5w4Uo9ULBOsmGwvou46fkF1+499HCU5vRJQG7KLPQMoP+uUc
	 +UjGI2fkMUNgZNQwxdTqojn8Q0cHKP5j9ArY4YsP5Up4wlHv5JQ9uV+SEwT+ijM/VAEKt
	 7e0emNe5z+xiPMeYf91CdNq0fHwlQZTQb/vBnhc/KaKVmCF0NGe4GGqG0wwJIydI3cAYp
	 9tmJOugalXn97ZuDLn6L4oAY1dWEoWVnzsc0l5q6qwabumdfyNI8dVRImstc8J10QHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exhOM1gK;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3CC8606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3CC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exhOM1gK
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so7639235e9.2
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821249; x=1797426049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XcoqG+VYQrKtm7SALqeYVCrAdMYHIO+46zaZQMn80gE=;
        b=exhOM1gKmJcDxmisGCjcQcc1PXRaTb5dAE/U8EQ2Fv7wQxAeDdDnCwiJhOaT/nfXLP
         IvykNbqqa1Z6eHcGZfi83HZhbCpCxKAoKI+EaOG4zSsJkTtd6QVq/WoXgBHXTUqhATe2
         rsblLTHj3Rh3qyEPjaKdNC5+H06CaMgbkyuMBfkeNOz1zLA5/E5/IDhMcu6nvQdE9eRr
         bmtt8q8UNlk7NoxMI1DMa3EPtyNg/XuvzG/qsNqYWltbQ9MfD3gAFhgLXu5vtggNuMfh
         sw58XTufMMe2JzUp66uQUPOnsmyoiLPIZudmE8K7F/mwZzQhyKc47bDY/aSAKRS1oNNF
         Hefw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821249; x=1797426049;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XcoqG+VYQrKtm7SALqeYVCrAdMYHIO+46zaZQMn80gE=;
        b=XL2Prp0f13rrZZnlp/tg2wA8c2NEEvuaimJmiHYKko3765oA8hYIhROb7vtteEsj7D
         OnqSIILb6ef4ytY4RqsKLjTMHHMW7y4betXqJUE19rEfWiTohMQ3xGyaR1IoeWdwW+yl
         2GAAIX0Qq5JuhRXCSj/8SgcMkyAAoGzGVA0GGdp+5IrpEVCPTYwzkJsQCZa1ddJN8dwX
         VHEYEdNWxjkcIBV7ZsUdMNUWL0OKVfib8CoEX11hZ1L4sfzXTP17QrJzfYhzAKMRtCSB
         OPTT23hl8EBcEfSM0xF/QFvY5DvgdYY2tK6RiVHw4HrF43w/q/eb3/lU4woZE+9hCwpM
         vI2g==
X-Forwarded-Encrypted: i=1; AL+hErHBwNY3eg+Bo7QDQadO/TynlHN/w1f44j7dcJV9Scrhz/dEaKtcduS8ELL+YBFQWG3DWpoA49a8+yM+ixOJtFiGP9o=@vger.kernel.org
X-Gm-Message-State: APuU4Z93H7QijqltnEQYJ0WxXC/G9TVwILjyqxACc2JvIROOrNS3ispM
	5VxJbVWUtgmuc9icWW9LaeEEpal2r9tyEC6HWSslSEMqud+dufyo/hI+C+Q7v8KD
X-Gm-Gg: AZFdTZfgGuKDgStwtxNtH5foXeBoKhnuWL/xgDdN8e7bmrldjdBWJqpMf9RA4+gBBnw
	+jE1qAzKKZFsWAkh+mDhzRw4yw+lWLysLwewvtveBYEt/6jSxYaxdBS2gPEOTiTFp/gNaOVGEhz
	H7MorD4DCsZb/HHFGN9ZuJPF28g5HDhzIvVFrTQ1PEHKUjuLQA6m79t5fjdG0x/PBfdEZbbB00Y
	AcLZ3u/+rXPD4/iR3d07o6NJLq0lX+MaiJgePsH5hwOU2qoKenzMhGX3Bg4ssuffvSXiMpJb6dT
	L4aAeMbl5rNT0DJlOZI1Xy/fHPm7uledD0wHHJTWuB7RytNS7DKF+Mo4Ag8EHfPxNK+k/RtBoZ6
	YeTT6Zl+9c1VoZFfbVkRy1zbvy3RfvJxysTQ6+iyvxL+IUJGZP58oIH+Kw+6iwlK4NXDI5sAN8j
	DXqcq5Kzt6blsKJwVOeAVWSlSPioZwUClTrBh9U6otxdNFZ1rbx1fAdCU/XaNaJQydBnj2/82fN
	7DldUxcWHTH0MuJ/o3HzIDlRwqGVDQkmW0Vpxhe7kwL0AGGj8XDEQWp5Q3TEakbKh72UqHolJt+
	+SvV9I+cuB7EW/0LWKrC0uLelTFgSyZgioT6dTN7owaEOom1jESd8SXBqVFtqc3POdHBGrwfBxV
	O
X-Received: by 2002:a05:600c:4e01:b0:4bc:866:305 with SMTP id 5b1f17b1804b1-4bc0ed2ef3dmr52285235e9.25.1796821248923;
        Wed, 09 Dec 2026 05:00:48 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11da3e85sm49550125e9.9.2026.12.09.05.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:00:48 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH v2 0/2] tracepoint: Fix stale probe data in system call tracepoints
Date: Wed,  9 Dec 2026 14:00:26 +0100
Message-ID: <20261209130030.110787-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

System call tracepoints protect their probes with RCU Tasks Trace
only, but switching a static call to a single probe waits only for RCU
and tracepoint_srcu readers.  A preempted reader can then call the new
probe with the old probe's data, and crash in ftrace_syscall_enter() or
bpf_trace_run2().

Patch 1 fixes this by switching the static call of a faultable
tracepoint to a single probe only after an RCU Tasks Trace grace
period, from a work item, and keeping it on __traceiter_*() until then.
Nothing waits for the grace period under tracepoints_mutex, so a probe
sleeping in a page fault only delays the switch.

Patch 2 drops the RCU and tracepoint_srcu snapshots and waits, which
faultable tracepoints no longer need.  Patch 1 alone fixes the bug, so
patch 2 can wait for the next merge window, or be squashed into patch 1
if that is preferred.

Tested as in v1 (see the v1 notes of patch 1), on v7.4-rc5 in x86-64
KVM guests.  Both race sequences oops in 3 of 3 runs without the
series, and in none with patch 1 alone or with both patches.  Once the
grace period has elapsed, a single probe is called directly, as without
the series, and getppid() with one perf probe takes within 1 ns of
v7.4-rc5.  ftracetest: 164 passed, 0 failed in all three cases.

Changes in v2:
- Keep the static call for a single probe, switching it after an RCU
  Tasks Trace grace period, instead of always using __traceiter_*()
  (Steven, Mathieu).
- Drop the comment and join the condition in tracepoint_update_call()
  (Steven).
- Patch 2 no longer changes tracepoint_update_call().

v1: https://lore.kernel.org/r/20261204153452.17096-1-parri.andrea@gmail.com

The bug was found with the help of an LLM, which was also used to write
both patches, their changelogs and the tests.

Andrea Parri (2):
  tracepoint: Defer static call switching for faultable tracepoints
  tracepoint: Skip grace period snapshots for faultable tracepoints

 kernel/tracepoint.c | 99 +++++++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 88 insertions(+), 11 deletions(-)

-- 
2.53.0

