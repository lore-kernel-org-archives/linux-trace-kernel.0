Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291441;
	b=kGRHL6nL97tnThAzCJpooz+3NPOkOxDmpOIF7480oEqWowEWhA5AxRWxGa99EyYBJ4ip
	 uoJqciItI/O3YLwxriTCU6BZN9nuOI4fRfzF5X0MbFzBXm+z8qrTumUHxW9al5qw/NqCT
	 CEolS8vr7AvYI9OF0nu0uPSsQscLsX+SbKPXIhhreqGyq0JwCFgXiVYHco6Ne7aUg8NQq
	 iC+faoRHZKjZwKXSey8/lJt7wKU5UNoHO4cNCG1nben7g2+/Ng4XbsYOlw+C3odpnCZ26
	 5zr018bCX9Q6OnJ757sQwHLmW23BueVQkk3RIrpRH3+GOcVsm0qHY6D5iEjLwfdAazQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=132JN1FYOoJoxK0jQ0M2xLJBO66OLX50aDEw9OReIh4=;
	b=yU/1TrpDSRUVaq7Wat6QTWqbFnMxctBXhCa3xYH03YP0Wnnqfdv/zXQ+tA1Dh2+p4lYs
	 acLfqCC+sTyK9+vhgeSpFZEEj7eo7o7xLTomjxN6KH1MTv1YLVstfesAQo3iPVCAgtANz
	 hk3ji0SLuKO8SPixUavo9jtNNxfxGUKjo4vH04VnPzedc7vI0nt93QVrq+EFt6DjjkHq4
	 1wSrlMfGxY2iZTcfTvMU/kDzHSV2dXk7NUR+NE+uNxTkRcrxQ7c52k8nj09VMJZa7Dbbu
	 aJhpdsCjVbUVKggBLAByhEIPkV8drOU36ifngKyLycYJvm8NC0rh8serl6pfHMpAaBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DV7OjZ2X;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B162660A2634
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B162660A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DV7OjZ2X
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b56c696405so415110c88.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291440; x=1797896240; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=132JN1FYOoJoxK0jQ0M2xLJBO66OLX50aDEw9OReIh4=;
        b=DV7OjZ2X13t92K1yqEdTNEvt589lk6oEZNdbu1cjPOIX0yjEwH9q494VQGgkgWCcjh
         zEiMBqaOwu3ipircdttQRyXVTz4LEOVJNhZxKskLjjem0Em4U/TP4PKS/hvJiObINiZ2
         Fh3dkHygp5JlVKCSqGDl4P0c5H57/EJSqup+ky5VY79q76CEqpntJFdffm0vO+mHQ8om
         5pPxUyIOHlbOrmQkJb7xyg1sMZ1VvTc3JCTmVhDm0rAF3fWAM66WmJv7KolvzePepa1q
         vzy+2FT84kcuwNMtNLuwd2XLU1JtFr4qo68NRqUGIlZI5rCHFNCcTuqD7PnfloP/AWKd
         Vsig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291440; x=1797896240;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=132JN1FYOoJoxK0jQ0M2xLJBO66OLX50aDEw9OReIh4=;
        b=2dJ27WVJciM5gkCDIEa/+EWg4eYdPwIGIaDBRn+gAW9TxqAlXnG0X2AN3VC2liltJp
         1JdRqUEtdalkWHewg2YdTALpoZv8NmLgkVtj9wh7bLNnh3oJifV5G/ebLqQcoZrYumB2
         DRiKlrM3oRqHvzkw8uAWMxWBNM4AmI5MMVhUbeA2gz7Iwc5rLk1JuA0QiufG2PIk8kuh
         2dKPZcW4qCOHm/x9IoyAIcyClfAk93Pp1tMeOzBXH0CTSS2P97Cm10uDuiVf+psSeZf0
         HXzdg+yqRqGQKAx8L7gI47y2eRum5HKwTpWKgEzLFAf5AuGOsPRNRfXy97DViKZZU7gQ
         jNlQ==
X-Forwarded-Encrypted: i=1; AL+hErHMX+mkfjRx4jUnIl81X1T8PsXKmhrxf1U+dLsqHfL3y4yPmSz75h0pSqL7LEk01hm/q4xY/eillxY8Op8vEOmuXdU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HEmOtBTG5KLHtHNt3hwmMvlq0em1XLZCq8aQn1skj/qrOOcJm
	zZzNvXbF+pmzlP7rfCr8LvbU66pBKrEsGX3HhjrIk0p2VzcuhrWaomPJFQ1Wjue7udDT2EVEVsE
	Xw1PevmFdlQ==
X-Received: from dlbbo35.prod.google.com ([2002:a05:7022:43a3:b0:1b5:b49b:ce13])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:8148:20b0:1b2:559b:67ed
 with SMTP id a92af1059eb24-1b783c1f6a3mr151441c88.26.1797291439444; Mon, 14
 Dec 2026 15:37:19 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:28 -0800
In-Reply-To: <20261214233628.2800829-1-irogers@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233628.2800829-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233628.2800829-16-irogers@google.com>
Subject: [RFC PATCH v4 15/15] MAINTAINERS: Add Minimal DWARF CFI stack
 unwinding entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, acme@kernel.org, namhyung@kernel.org, 
	dylanbhatch@google.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, wnliu@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a MAINTAINERS entry for Minimal DWARF CFI stack unwinding covering
the core .eh_frame / .eh_frame_hdr bytecode interpreter and KUnit tests,
the user-space PT_GNU_EH_FRAME VMA unwinder, and the deferred user-space
CFI kselftest.

Also add arch/*/include/asm/unwind_user*.h to USERSPACE STACK UNWINDING
so architectural unwind_user headers on x86, arm64, riscv, s390, and
future ports are routed to the user-space unwinding maintainers.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index aa5ea0090cb6..efab106fe510 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9487,6 +9487,16 @@ Q:	http://patchwork.linuxtv.org/project/linux-media/list/
 F:	drivers/media/usb/dvb-usb-v2/dvb_usb*
 F:	drivers/media/usb/dvb-usb-v2/usb_urb.c
 
+DWARF CFI STACK UNWINDING
+M:	Ian Rogers <irogers@google.com>
+L:	linux-trace-kernel@vger.kernel.org
+L:	linux-kernel@vger.kernel.org
+S:	Maintained
+F:	include/linux/unwind_dwarf_cfi.h
+F:	kernel/unwind/dwarf_cfi*.c
+F:	kernel/unwind/user_cfi.c
+F:	tools/testing/selftests/perf_events/unwind_user_cfi.c
+
 DYNAMIC DEBUG
 M:	Jason Baron <jbaron@akamai.com>
 M:	Jim Cromie <jim.cromie@gmail.com>
@@ -29280,6 +29290,7 @@ USERSPACE STACK UNWINDING
 M:	Josh Poimboeuf <jpoimboe@kernel.org>
 M:	Steven Rostedt <rostedt@goodmis.org>
 S:	Maintained
+F:	arch/*/include/asm/unwind_user*.h
 F:	include/asm-generic/unwind_user*.h
 F:	include/linux/unwind*.h
 F:	kernel/unwind/
-- 
2.56.1.987.g2ec0ab4260-goog

