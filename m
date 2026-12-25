Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186699;
	b=Tew3tKGxL7T14DfDtGjAjTZgYr1Lb0redztjSsmtFN/84oSI7V38C2pVfaXQ7VzyTCq3
	 G2RDKbVXDPXI2mYIyB0hDnI65W5AAlMjqVjlM+k2Nv657ymLjwPI2PIJfu54kDHUFB0RE
	 LumEEwxJPlV29WP5VEZx8b3tQzaqV9KZE2lRJDS30Tp3F0n8pURbciqaWvjV0W0OrmhZn
	 7OP06dvT48hbzut9j3O3B5B1zxP8wN1TxyguuxwuLddyJAbjLqfB6RpzWi1JWNWOAWD6H
	 PTuXhFabpzQgFnWj3fMZq/bx+yhk+VMuPp/GgIvXfVuCDCkf4BNNXC5d5ahFa+JZxEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vuohbvpAaX6MwaQUbhOfZlhVfBwO2uMjYfCOzWbxiiw=;
	b=WcleWicbILNyotdU/vu4ud35qD0RVnMSbZLCo2R2iIvqZupmVemL9JQSXMdpnyiAvjA/
	 dv1grLmFqgXXF4KZz240Q08lECg6/i+FOdGxJXIpw4pYJtLHDvXHnhym/dXKVPAoQNlxE
	 KK/UlqZ5SrCRdqfpllE17Hi47r1QsRUS9fPG6vy4pM/lIMDP6fGaYNF61a1CMPcMbe1RP
	 pREfgsKN412ltUlT70UsZyEmrFpCzU1d0tzHm5Oe9tgcsbUdB69PpWumtIMkowxh/cAPP
	 LzpCkjR2rtbYH2zWkcHislyYMSjP9i0seYnGr+pUMsjapcuh8FMkSxkWUwmwfqec8Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uf0y7dNX;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BD7606A31F
	for <linux-trace-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65BD7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uf0y7dNX
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ffcf1681so4435149c88.1
        for <linux-trace-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798186698; x=1798791498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vuohbvpAaX6MwaQUbhOfZlhVfBwO2uMjYfCOzWbxiiw=;
        b=Uf0y7dNX/TbHswLFm8bxoa2qMkn/OwcI/04jh7YI/S9MaUTmCkik2aBuKw6nf+jemr
         hr0RoR7p3bBHWftix14uI67Ho2FVqAomIlNnAGBVIUkXVAp/PpCJXlM4WAXIB1ZUn/jO
         HMMGV/U+SA4lBCWBIdZYxWVSMZVhWGGBDKXwydZGJVp7ismA5kml6gQw69QHD+Owl5n/
         xz6OnbeI06yRE17kJ45Y8nZf3tbbJMvndPRglT5mhwzLpfBO6mGoM9+zN3iAFlEfCffs
         sMnMw2+T2bJGOWbHLyu9kTfvNfYGreuo/pUfYG/Tg1NXqs3SBurz+o6pBpf0IUqVLcfx
         NMDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186698; x=1798791498;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vuohbvpAaX6MwaQUbhOfZlhVfBwO2uMjYfCOzWbxiiw=;
        b=Clcue/5S7efaeFZ12X8eh30OFKwcow2oxQX3ktEy0nzh+dmziYznkzQ05tgjrVNepi
         f29pSqvpLzWC6pVw0RR93lOrD4ZEe8VtbETUJ1hZDnm36zIRKW3nMkbitUEBrbnSkxKQ
         zGYVcTm2fl4iYxG9A4lvtXXJ6FMOOF/Mb2ju7FbGoS4ptRDnAb516s6oyVdPOvkrCibv
         vb9u9kFWe1GTAY+W5uCXixFdeUSdsmGj+0l57GiZMBhrTsAN7AN2mnugkQSfh4hU1Nyq
         h1PgF7JM2mZskx5QZRbGHJjaDaUzJaayrbK29iRxoXottBpYsZQrp03QmT9REEDhiY8T
         vZeA==
X-Forwarded-Encrypted: i=1; AL+hErGiPvD7QZyOnsS4DOSJlly1ccHezOIh4L7OeBomCgvs86it55Cjje8imKdNsSejTraMy9Yg7+ToqekQRkcIHrqQBhs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGymQlaKK8T45IVNLCFFOdTHUJBLysPtBf7BUprwXMR7albtk44
	BTbGcsr1cbubajP68zFHsepCreuwsyzcYzybOnFuZyJANJJ3qKPmlGA30BRyFw==
X-Gm-Gg: AZFdTZcSQXStEtOa+Fucmb274BoZFD7TTQi91V84Yd/z/uzeA4ys/biOMi0UGCCQPNs
	jQeKECQ2J2DqR7e7fHPT0S86Ojpxo+t+GdS7B3RDpXgts2A7mD1qiSNMS7krm8uZxjZhpIXpjSn
	0L/GCZEa3OvR1KFuTH+roDLmd7DE5Fw5Mlc4YMD5rxJrUUm1WbRvX4L2904yI0nYTQlDONy/ih6
	htyAsytsu89fMiPtezuX26BQJZExMtDdHkR0P3B4Ow5TzcksP1DVPouTJp6XnK84pxarQxJYryj
	NdiXo1r8dL24ALgxd43xNw4bpimvWEBWLe4X8fcSFloYeCJ4wzIAsFa6uciJBzG1nttOpUIP93+
	l9lk/gUoD91XkJ/f7SkwkarTMwAUegQ0Cma3iZckexDCFyqIUc9QEQeobkzTYmDM954SnazAv1o
	stQC/02pos7IV616VKGm4WralhVX1mKPwRCYtbE8P5beHv3j70DFOBh6g5EAiQLCvpL2QQYuXOj
	ukhNoYijKDJrgPq4KfCr1Qfa7spAvGE52YJXPHxQ1MuT7m6ekgAkHN5gfjEtv03PmkkIkjzI44S
	siej6CchOCfajH2NooXavXRd965HP7J7QcxUMDlw/Qti/A==
X-Received: by 2002:a05:701a:6987:10b0:1b5:d515:d2e with SMTP id a92af1059eb24-1c9b8375e0dmr10198320c88.5.1798186698431;
        Fri, 25 Dec 2026 00:18:18 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm55300584c88.13.2026.12.25.00.18.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 00:18:18 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC] tracing/fprobe: syntax for filter, notfilter, and symbol lists in fprobe-events
Date: Fri, 25 Dec 2026 15:18:12 +0700
Message-Id: <20261225081812.364728-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Hi Masami and Steven,

In kernel/trace/trace_fprobe.c, __register_trace_fprobe() currently has:

  /* TODO: handle filter, nofilter or symbol list */
  return register_fprobe(&tf->fp, tf->symbol, NULL);

Both register_fprobe() and fprobe_count_ips_from_filter() already accept
comma-separated filter and notfilter patterns, and single-glob filters
(e.g. "f:ev vfs_rea*") already work in practice, though they are not yet
documented in Documentation/trace/fprobetrace.rst.

I would like to work on adding notfilter and comma-separated symbol list
support for fprobe events (along with fprobetrace.rst documentation and
ftracetest coverage). Before writing the parser, could you confirm the
preferred user-space syntax for dynamic_events?

1. Filter / exclusion syntax:
   Comma-separated patterns in SYM using "!" to mark exclusions, e.g.:
     f:ev vfs_*,!vfs_read,!vfs_write
     f:ev vfs_read,vfs_write
   Positive entries would be joined into filter and "!"-prefixed entries
   (with "!" stripped) into notfilter. Or would you prefer a separate
   token/option?

2. Exit probes (%return):
   Keep %return as a single trailing suffix on the whole SYM spec, e.g.:
     f:ev vfs_*,!vfs_read%return
   (rejected if combined with t: tracepoint events).

3. Auto-generated event names & BTF args:
   Require an explicit event name when SYM contains a comma or "!", and
   continue rejecting BTF argument fetching for glob/multi-symbol probes.

If this direction looks reasonable, I am happy to send a patch series
with the implementation, docs, and ftracetest cases.

Thanks,
Cong
