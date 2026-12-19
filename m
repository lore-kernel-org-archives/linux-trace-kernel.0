Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661576;
	b=wDfc0rDlmxnOVAkNmPC3VZAOQntNpEwhVQdoURBDeT0p/eKjD5euh2/IS/t+YlGfRI63
	 cTVb2SK89RXaZ3CwZbTb/9RL0VJ2JLsd3ejS3vKbyarBpYagwjMOEP8TqUALdgzyjefr8
	 Ejt4m9mpqkwTdZQvcBtkaxLv12qY2Dssjab5PnU+LUToyMB7O+cCvp4HKlawNFdklqAGz
	 ZOhrMM1LxsILVkuXa8cRsJI6JuusZh82dbBBJwQ3QWJiwfLPnxDaGbAuMC1qcD2Rb5Aoj
	 lejRUsyl5m4XcYl/u6IIZhOB/jAw+YPGJ9Bvq6ZasFxPz49cLB8PPnHQ5dQq/wO07gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0+NbSZQGfy6WBcLT6cSopmeqCnn1LnLO2CsGDvO4DAs=;
	b=3Ty/8uDbjvRPDpP7fqdYMslKS+rghlcBJ/q0NI4+VNqvsCH1u0CrGbPrRU+4VszFkmoQ
	 tmZ+F5AMermhEg5XYIokt+cYNWY9M7NF8vwVgXEwX4qxG5+G/OAgieiRSDUDEd7cqORlA
	 YHGRImmJ8VxpSzgw7krTa+DVvfmeV/1RvcnlDCPDK34+9KXBnmjm2XZkpGT6itGnyZuPO
	 ngjCaXkAGadX4eRuJ4xX/4eyJSSi2CTcJZRn2MJp8UjFCr5dsUy9ZpxMRvNZgy/hVzyOz
	 iIT1bVmWYMiAILEBlCqgTAgRmH1XjkDo5jOtrWm9gDl523gj2N3lUxMblThN2XcaI6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZVq7swL;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09D62606A32D
	for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09D62606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZVq7swL
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e62bd929acso1669635b3a.1
        for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797661575; x=1798266375; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0+NbSZQGfy6WBcLT6cSopmeqCnn1LnLO2CsGDvO4DAs=;
        b=0ZVq7swLwXOG+3RqOeHqqEPwfbn4m1pa3bq3ZXqFc0OePbCoHWAt5XTAnguCNvn+WX
         VhlDg53HibMcvOOp5r5EHFjd6xbBjxDFBI/lV3Vw+WtPK4dT/ElTwLK6ujBVyGs6yKBg
         zh1FyDF/N1rADWOjweCYxCi/8ccrgZLLFN3aF/PHD6cVVxotjzPv46LR5flC482ml67z
         foM+gMahIAp60VywWYJVDw2WwsScJzTOgQpff+KVof56n4X40K2tFv/7S6eUmRoawna6
         015ZSF3VrXYtlLKa87+w4NVBFcG5iTIlnY09oDB296+2WvjZeWZ9Igl67QJI8AlH5vNp
         b42Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661575; x=1798266375;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0+NbSZQGfy6WBcLT6cSopmeqCnn1LnLO2CsGDvO4DAs=;
        b=LB+Acu6UfMz/9QZAPBxPK4j2NDyIdkJT4RFRmmEUgIDqvFDPiEwTXD2xIiE2HZTFGY
         eCv0XzrAjS4imkzQjmmOIN9z++2vSZjdstQuMsHJgvNrHn9qePfd7dBcyW7eW5NO0Z7c
         xDWq+f37+DoOWR3KuApXYk+Tp5IN7VLCmXlShru/kLQm86TKyD/HiEqF0t1Yxe5vAawK
         rt5MBYrY3/kxYBbqSHBrBogdJaOid7yuK3bXFN0IMwqxwdcCiIMwwkX5USZ+Pmimi+b7
         ONO8cuaqL4KPKZqK2+i/xWxEAdoxT/p5uayWgmENOX35Z0Qdtt5hndOBZqvoDJ4rOAav
         2yvg==
X-Gm-Message-State: AB4q+uHq3TLZSxsFjya+gWvTlxmS1A31v26PhFl3UbYGXgtCKEv6T84Y
	hSza6mLrGOqYREEhXzrse642xurPbwYvUZaPTYGidImRCmnSCctbvu2WuiqU7bkZxSg=
X-Gm-Gg: AZFdTZfAPoCDHhPB9363vmzB91f0OK4kKQTYsoivOam2dLZBk/CIjeCzMULFc8VYNQR
	CzPQOe2/sjdzrmp2yTMtIQsyCkX6Q2yC/FJr+HBMg6dohwLCq7tpvMJYsK36WF0ZOElgwRB48HQ
	fX10Vcgwb/0y4LjmiXftlMu+zGH9AzFxvtLCsd2D+JltrWiIHRUtX9hHenWJ4Dckj2z7yfXurGF
	jee7ceTJ7Ca1fw4GJ/AT5REzTxMNohzeIVVrTIr9quMBhPd2BsKQek/WRse9bNFQRzgwTOBuHQG
	BO5Tq1ZGWN6AvaDDKxRJrjs0Y00UraLGVU+sKVhaoPc9g6kx0gUZNBk+XHVqOyjF61HmCFGp828
	oTVs98zl9sSN6FrmpbYmKb8q9AWjtgUkaFynyvn8kXyJgUw0q9VZRDgP5sCY3VR0Pm6jwE+Je/8
	ydYBGB8/cR8Awn/NYWjPc1oC+7Qr2ygT9w01P2YcD2LHme36uPLteMDCsS8IEbgMHXx3YYys/9b
	cit+oK9pWED+R0GvO5v7G/vGm2CgWRrYnmsMvSK096nzm6C8pcJS+L5G0NQc9TR1e/usZeLpUfV
	ioA0GQjEdcXpkBR6GOXnZUXyUq2Phf7+JJRpEMb+WauxNjYRg2ruc2tZmVyST44ApNm6l5Ve3eB
	FsGJ3PCg=
X-Received: by 2002:a17:90b:4fcd:b0:3b3:af45:6a6b with SMTP id 98e67ed59e1d1-3b9b388f54dmr822920a91.3.1797661575244;
        Fri, 18 Dec 2026 22:26:15 -0800 (PST)
Received: from [127.0.1.1] ([221.130.58.82])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b461c7sm2506414a91.14.2026.12.18.22.26.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:26:14 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/3] rtla/tests: verify tracefs instance cleanup
Date: Sat, 19 Dec 2026 14:24:47 +0800
Message-ID: <cover.1797661487.git.chaosheng.qu.linux@gmail.com>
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

This is v5 of the rtla cleanup tests, based on tglozar/rtla-for-next
(a3b0ecd75b4b).  The two code fixes are already in that branch, so this
series only contains tests.

v4 added a separate cleanup.t and helper script.  As suggested, that is
replaced by checking in check() that no tracefs instance created by rtla
remains after each test.  Every test case now verifies cleanup, which
already covers the duration timeout and a failing threshold action in the
existing tests.  Patch 1 also makes reset_osnoise() remove all instances
rtla can create, including osnoise_trace and timerlat_aa.

Patch 2 adds explicit tests for the -d/--duration option to osnoise,
timerlat and hwnoise.  Patch 3 adds set_timeout_signal() and tests that
SIGTERM (timeout's default signal) and SIGINT stop osnoise and timerlat
and remove their instances.  The SIGTERM cases fail without the handler
that is in rtla-for-next.

v4: https://lore.kernel.org/linux-trace-kernel/cover.1795262546.git.chaosheng.qu.linux@gmail.com/

Testing: on a 7.3-rc7 4 vCPU QEMU guest, the new cleanup check, the
-d tests in top mode, trace-output and failed-action cleanup, and the
SIGTERM/SIGINT tests for osnoise and timerlat pass.  The corresponding
new cases in osnoise.t and timerlat.t pass when selected with SUBTESTS.
With an older rtla binary built without the SIGTERM handler, the SIGTERM
test fails and reports osnoise_top left behind, as expected.  The
histogram variants of the -d tests were not run on that guest because
CONFIG_HIST_TRIGGERS was disabled.

Chaosheng Qu (3):
  rtla/tests: Verify instance cleanup in check()
  rtla/tests: Test the -d/--duration option
  rtla/tests: Test cleanup on SIGINT and SIGTERM

 tools/tracing/rtla/tests/engine.sh  | 19 ++++++++++++++++++-
 tools/tracing/rtla/tests/hwnoise.t  |  7 +++++++
 tools/tracing/rtla/tests/osnoise.t  | 16 ++++++++++++++++
 tools/tracing/rtla/tests/timerlat.t | 16 ++++++++++++++++
 4 files changed, 57 insertions(+), 1 deletion(-)

-- 
2.43.0


