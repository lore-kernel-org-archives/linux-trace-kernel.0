Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351039;
	b=ma/OR+2rZyQ4/7cHSQsK8YyrBc4YnI2/Q5C0YK1aF3qIgZce2bRV0B3LPWe1Xhny/LRA
	 TkIMQOSNsZHa0pavjgz0EGprripXYajzGo4ZRiDB2wqofTQITC9iW6q964pMHaHRszLuZ
	 NKyhza049jjRw/Je5jJA1ORri+5IY8aENnNckdb7D6www2oF7bcgs6ojzImImu471ckJ1
	 lcgCuSNUyIOgcYhgD5tVcQ8K2nVW0Iou0uUaCVgPbH5SbpvTN70CIuLFNodBmvsXVl0fv
	 cz8DH46NMmJVa384TeadoDhAIJMavHTsRR9KTKk3Ee9cRcSwOogc3FXijjNdaYH/gpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=t5nj0ZBbjTrbW0kDxTvDyYaKaD3ER5kYumKJf2pZIQA=;
	b=gW/83f3ka/ooUjkqtxYcEQQm69qy0KQMh7RXYz/4zrpsGHp2P5bKT/z4MGJ/yxZ1293A
	 JvSe9ZelM4/IAtrkseBHQVmUXgV0D3U1Pg3x9/7oY6AWt+gzRwbJEnwQi+Ph2iX3cvuUT
	 l11eMXxNM35voOWWBAO0Eh1KwF20VmlkY5b8gspRsZeD4WvLnq6ixlD5URdvxW1FT5rre
	 OfSmzvHCVmD5jkcqsMCiSj4qzk4SOCJmMwTscFeAObdmjtQk9JdtD47GVg2M2sQEymb8E
	 1v8Ip+TrWunX0Gm1jlplNIawjkohlWYfzFOLsCbK85Iv00Az8H4VymvoX6mEo13r0Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqHGYMFD;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 950C1606A31A
	for <linux-trace-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 950C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqHGYMFD
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7607efdb3so38553335ad.3
        for <linux-trace-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351038; x=1798955838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t5nj0ZBbjTrbW0kDxTvDyYaKaD3ER5kYumKJf2pZIQA=;
        b=rqHGYMFDn45tDTlfGvs8XFLKFtnLnQaVDBZYvZbCpzPZx1SfCdfCYONyAIIIkD5u0Z
         eyuHGf95kmviw0WMpqcrNwAGdINzkUCOcpSZ1MsuC/Uo+lPZgQbJ0ONkxG5CPwwdnR0u
         UEltPotgaPmVyxkFEYqqEVkrxlJH5Ye8J3xYT0YarpwYtRz2+dwYVnN7drBCSK/KZg00
         L1Usay0yLD36Ae1MXZ8NcvCbya3MTt8C8KJMoNqt2MWCu1JjXO/zSwYhNqN6ltFqLQ1n
         tfrvZEAJGF2/YvSfy7s9M+wcDAwUUBqOUr5onIk1Lno70z4MU5iG4QvQ5KJX7UI/KPmK
         4YHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351038; x=1798955838;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t5nj0ZBbjTrbW0kDxTvDyYaKaD3ER5kYumKJf2pZIQA=;
        b=u6kY037l/a2XKaWlmSQZTjdBwqsrHeizt+HksK3rpQex/LqT/wPbV6TD4bEg0e85+V
         PYvndPI4GwkrLoKas1tu+Ugm9tv40qQm0nfuLz6AGvSfiK2TGTFcIOL9Vf6rinYVmP5C
         jliXb7WBBzxnmoTyRIyFq7yMi1SfXndmVmmsl39QN1tdSSD82ym7b7+qe+ReTLD1cEQw
         mRBzYv+ZuQZ1j9uSR3yej+88eoLkRaZvN+YGpnWKIJBEqiUpC7NgZuZy7wKGklm9HtaR
         h6LS3l/a6QC8YIYTHzIyL+Q/zPR1QcvM1niQdBlAoBD+UvSGB8XCqIfQ70iJF11yU5Fz
         K5Fw==
X-Gm-Message-State: AB4q+uG4kS0avfFiOFugPw2qMVast0xJcLSS+b90O/wpMXVnXU793Ga9
	eRmIf5RdMa0s6Bnsm9XJ+Fup1Zt+oOMto2KHsVs5gIUliUmN982Q4LKLBStpWqh5
X-Gm-Gg: AZFdTZdrek+YH6nka2/i6vWBb18+jckZwP7MzmEzMirXyYtsYEclo08atCrokN6v2g9
	2zidOEPQpKEaNBgFAYGnpgYWaWVlJ6MNPQg6lUsQ3Ktb4QEgX6M0iqRQyjjaSb1h0B52uOe7SFz
	SIz4RzVudWaJCsflZcZ3U7hyXkcGmJSFYOzDoKL2bmLvXvsqibvykdgho/CxRO28MVedKXksCuK
	FSZwncr+26709OkxYKxt0fz0xNejVLIoEFKtxn7+gI6kx4aBMYuf1H5aJNPCzy+cwSf0w9TaTwJ
	PBUq8z7g64z2STl9EdR1qi+JMMnTselX5FERm5QRNdY2Ghcr+gcU1P/uFuGBnElTYXAElINg0zZ
	kpQYT6zZQ20yhRxiPxiqx40N0kKMkTBsqmzPs28dP14155iUAWBQeAwuXsoaHU2X5IMqwo3yMA6
	/CMSZtFEXnDq1sQEsK4FSz1xjELlm20I1JTJPbalXC3FaTqc1oUq+qyMrlE5UEh18nPTATc0Eiy
	mgdBZFAtSYOG0ma6Qj/8ac1OwLPDtaebGqEm8DAThxwQ8qmDFxgnxgEuGepWDRcXRRHY2/cern7
	/r+LQCHUFYulNcYyS/qWlDTSUyijar1CrF73WLKe2j1068X5KTE7d17SsYZlfvU=
X-Received: by 2002:a17:902:ec8a:b0:2ed:790:b8f8 with SMTP id d9443c01a7336-2f77210c0f9mr149790555ad.2.1798351037838;
        Sat, 26 Dec 2026 21:57:17 -0800 (PST)
Received: from [127.0.1.1] ([61.173.158.134])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm159524435ad.19.2026.12.26.21.57.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:57:16 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/3] rtla/tests: verify tracefs instance cleanup
Date: Sun, 27 Dec 2026 13:55:57 +0800
Message-ID: <cover.1798350957.git.chaosheng.qu.linux@gmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

This is v6 of the rtla cleanup tests, based on current master
(a79543c10b20).  The two code fixes are already in, so this series only
contains tests.

v4 replaced the separate cleanup.t and helper script with a cleanup
check in check(): every test case now verifies that no tracefs instance
created by rtla remains.  Patch 1 also makes reset_osnoise() remove all
instances rtla can create, including osnoise_trace and timerlat_aa.

Patch 2 adds explicit tests for the -d/--duration option to osnoise,
timerlat and hwnoise.  Patch 3 adds set_timeout_signal() and tests that
SIGTERM (timeout's default signal) and SIGINT stop osnoise and timerlat
and remove their instances.  The SIGTERM cases fail without the handler
that is in master.

v6: pass --preserve-status to timeout and expect exit code 0, and match
timeout's "sending signal" line.  Without --preserve-status, timeout
returns 124 for any exit after the signal, so a failure to shut down
cleanly would be masked.

v5: https://lore.kernel.org/linux-trace-kernel/cover.1797661487.git.chaosheng.qu.linux@gmail.com/

Testing: v5 passed on a 7.3-rc7 4 vCPU QEMU guest: the cleanup check,
the -d tests in top mode, trace-output and failed-action cleanup, and
the SIGTERM/SIGINT tests for osnoise and timerlat, including the
negative case with an older rtla.  v6 only changes the timeout
invocation; I did not re-run the guest for it.  I checked the
--preserve-status behaviour with a small signal-handling script, and all
four test scripts pass bash -n.

Chaosheng Qu (3):
  rtla/tests: Verify instance cleanup in check()
  rtla/tests: Test the -d/--duration option
  rtla/tests: Test cleanup on SIGINT and SIGTERM

 tools/tracing/rtla/tests/engine.sh  | 19 ++++++++++++++++++-
 tools/tracing/rtla/tests/hwnoise.t  |  7 +++++++
 tools/tracing/rtla/tests/osnoise.t  | 16 ++++++++++++++++
 tools/tracing/rtla/tests/timerlat.t | 16 ++++++++++++++++
 4 files changed, 57 insertions(+), 1 deletion(-)

