Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261919;
	b=m9y3HY9uOEeZyVEv1DRBR23HNfEb7Yw/ViaHbSKjZtg6LU1YjEnuxwl1pC95w7wI0IOF
	 D+cvewKtOfqQuShDwb9yy71LC8Zfgsi/rFHzZOeh3qgXGXvQVrd1EJPufbLoYJxEzD4ew
	 u3ncBu1e4wfoD3dQZe/r1tYwZ6cuuh4gGrlUwh//7wYeD+VSjRX6g3lcqnCe4Fh0MtZ/y
	 e41GjgUE4x+KmOClRxIdMAB51ZGPOMIxpXimM0iqKJ+aThYkq6EjJ7Fzm2HD8RYsAJICI
	 wxG5CfYTcLv4LVjMoEE0vTiKUxNzjnms3+QDP1JxNqkgKXAwj7cOVGJsPTH4+MW2vFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i39RA67v9OYjjkffqFRzky9C04/9Toz8msKACDM8a2Y=;
	b=kURqzQCArkZLTxt70S2QFthtoB9dCOQBdiorBNNj/AJRXt4JpQmB/nYCQFWDKEh3Gagn
	 2agAGbhRTNBWDnCNGtsEwf+oQt2IXoOi2mLUH8aALiETRJ9/mrlf7e6jE2XEZEvzHuvAw
	 Vw2mSG70/aXWMdny/b7OoXNvMiRJdc+3DmQpN8sqjQfYPK7q7AarZGQxtybtmCOxy7JC5
	 3kceO3vhO5mkFDZfwXOp6q49JIHGTZsx/4duUFuGMPv3elSYVv73lDAiLNdkBqUPiKzaZ
	 bFGjUC3YQsYCBp2yBgSu1+XB8YMYJnIzpmMty8599gLHug4uLcITM+g0moP5IETDWDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqp3Wu7M;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC99C606A333
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC99C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqp3Wu7M
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a357b1c649so7743269f8f.3
        for <linux-trace-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261917; x=1796866717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i39RA67v9OYjjkffqFRzky9C04/9Toz8msKACDM8a2Y=;
        b=oqp3Wu7MK5jSYpbbXsAmxLvKQLHCvq/ObPIjjozmyUV2Usoxn2wyyULODkTwr8j8gH
         qoow+Tp688mY9f4dymfuZ6sVeHq+L8jorTWHU250yz/nTY+vlRa+U5jCw4x15DwIPeaY
         2yi1bnhQKQ39Eu7L6zi3CUoD3oyHPbtFZyNUilXO3GnCRr2dYMvOwVhx/JmXqg/GyBYS
         CrRk9Nk0ygPpttXy/H6mjKDZ24+wNejltXUXh9C0J7fFb1DsfrO1/5cIBHkVNMH3VUH/
         cGJ9bGMRdFbRbSjx+L3eCQmOoB7UAoXfQVarjEWpRvABj6mqjgMjG9bP9JaD8DsqEx4r
         SRAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261917; x=1796866717;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i39RA67v9OYjjkffqFRzky9C04/9Toz8msKACDM8a2Y=;
        b=qsAxO+ivTXFSzUClMhmDMVO/gP/gyTYyglZoWFj4w+OHFoRM0cmRQnu0WqWD+IIe1K
         FxMhb58nfUgQHU3av19LUmNt+SUKipaERhLtvZfbVxzpAfZB++u0A5Mq1XxhIaPov3ME
         R2GUbolwcxV59XSVR/uMhY+LPJPT4YJw0k+OSTeEG5f/XmVw+XqkYC1Ja3Yy4cW0B7na
         9355k4hMInweDB5JPKE7hK9BNbHo8QdWIqwEMlhvHwpxllVYnAX6mSXqDe2X7G+2HOJA
         qTRAUFBpD7Ngjx+v00WG+K6wOgTlkGMwoHjEdD6TcICb9aKhItuCLTn7KKK4+qEsUfog
         fDsQ==
X-Forwarded-Encrypted: i=1; AL+hErHQgwOfI0UM5VL0zkG2qjv0i17zVO05FEbZPih2NFDzAlHy8cHAEuWELLC8eE1JCOp9bw26Dq5k7WY3lHEcWuI1FkU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GYUGT+9Rd7Ito4g1OGKH5O8sTENNdxrdyhR2dQbfm1tlVS/Fj
	xRd84FXhpfOqgYboUFH5QLsSh/jx1CsvgGNWpDFNCaJgX+blpgl85WKa
X-Gm-Gg: AZFdTZdRVbfOXlEPv8jn+aEl7nn6GSbz6perJqT/gRn4qNiCMjWVtWNcZgu2BMO3Z3C
	QVq24hUp1kuNqrF+B5EGV8I1FDeKePwwt0scNHzhqdh7aUilKB0FKJ2yT/i4wVfcKJT35PXTmGd
	WPqIO3DL4Rtho/3roiTJs/G2qJ5K8Ie20r5+/m0np41hhTYu7GkjhytCVCN27Wsbx627P0iY59f
	uvqUhyGvq6am+4broDtZAWR+LFpiAdnkDdY4V2nkh3dGzydU3LdxDUOS8RyTdOrgZ0dRSE27wTU
	VIwWXcCzxJCGyI19yxB+sd0OFwzEBzeHQpuXXYtyA0B+q6oNiifHUi0I5CRkZFypTFdM2kevELg
	MebAPUY2Q3jFV0Mipp6ys5ni7Buo2CjkSufjw/OQ5odGR7qCWO2fo4XOcTPk5UHwSWGeDOhEGUJ
	CGK7pzxbdHBIBrIRIjFVU7yO0hmM0Umk2SBcW7lOihS/2Jrt/wC9vKY9Xdz3nyg3IH6jzVZbj5w
	UdalQ/XEYXqhO8+i1+XT5l7lxgEHMuDHOmj1ZrxG69mczwwf8UfNbprPC6ojcf3PReg8wpbJK1Q
	+WKFjWAWElnZbq2M+bI9riwnPCpuDHrNKLVPxqcpHKpFgUU3urZSTjSUixysVStQ8dFenZRqSr+
	a0P+tEkyiH/y4OCgq+dZ974GIPapIOqrIsut03/7xi04esEEGagiX+NEC3FZxiKM+W4mtAkBk0i
	J3bEFhj4VR85gg3Ks87rFPasruRTJ8RT5eFce/OUsjciHmmWo=
X-Received: by 2002:a5d:5f88:0:b0:4a9:b6e8:7c6 with SMTP id ffacd0b85a97d-4abab02c3bfmr76828764f8f.8.1796261916921;
        Wed, 02 Dec 2026 17:38:36 -0800 (PST)
Received: from MacBook-Pro-von-Karl.localdomain (dynamic-2a02-3100-b32d-7d01-c8ca-f084-554a-f0a8.310.pool.telefonica.de. [2a02:3100:b32d:7d01:c8ca:f084:554a:f0a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2050f1sm78249075f8f.38.2026.12.02.17.38.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 17:38:35 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Song Liu <song@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] tracing: Keep preemption disabled until the recursion bit is cleared
Date: Thu,  3 Dec 2026 02:38:24 +0100
Message-Id: <20261203013824.72197-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

Function tracing can falsely reject callbacks for interrupt entry and
exit functions, such as irq_enter_rcu(), as recursive.

trace_test_and_set_recursion() sets the recursion bit before disabling
preemption, and trace_clear_recursion() enables preemption before
clearing the bit. If the task is preempted in either window, a traced
scheduler function sees the bit set and uses the transition bit.
Tracing in an interrupt arriving during that callback then finds both
bits set and rejects the callback.

Disable preemption right before setting the bit and re-enable it after
clearing the bit. Leaving the RCU and recursion checks before
preempt_disable_notrace() avoids touching the preempt count on rejected
calls.

The preempt count helpers then run outside the recursion guard. They
must remain untraced, as preempt_schedule_notrace() already requires.

Suggested-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
---
Assisted by an LLM.

Changes since v1 [1]:

- Move preempt_disable_notrace() after the RCU and recursion checks,
  following Steven's suggestion [2], so rejected calls do not update
  the preempt count.
- Rebase from v7.4-rc2 to v7.4-rc5.

No Fixes: tag. Most callers had the same ordering before ce5e48036c9e
("ftrace: disable preemption when recursion locked") moved the preempt
calls into these helpers.

Tested on v7.4-rc5 in QEMU x86_64 TCG with PREEMPT, DEBUG_PREEMPT,
PROVE_LOCKING, FTRACE_RECORD_RECURSION, FTRACE_VALIDATE_RCU_IS_WATCHING
and FTRACE_STARTUP_TEST. Each boot ran fork bursts and the callback/IPI
overlap test module under the function and function_graph tracers.

Distinct recursion sites recorded, two boots each
(function / function_graph):

                v7.4-rc5     + this patch
  x86_64        0 / 13-14    0 / 0

All 14 ftrace startup self-tests passed on every boot with no warnings.

Earlier v7.4-rc2 tests of this diff with the transition bit removed for
testing, distinct recursion sites recorded (function / function_graph):

                v7.4-rc2            + this patch
  x86_64        103-105 / 124-128   12-13 / 13-14
  arm64         36 / 62             4 / 6

x86_64 ran under KVM with and without VMAP_STACK (matching v1), and
arm64 ran under TCG. Forcing a traced call right after
preempt_disable_notrace() on v7.4-rc2 was rejected by mainline's
recursion guard. With this patch it hung with VMAP_STACK and
triple-faulted without it. Replacing preempt_disable_notrace() with
traced preempt_count_add() also hung mainline.

[1] https://lore.kernel.org/all/20261113011333.20813-1-kmehltretter@gmail.com/
[2] https://lore.kernel.org/all/20261130113108.293e4d1d@gandalf.local.home/

 include/linux/trace_recursion.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/linux/trace_recursion.h b/include/linux/trace_recursion.h
index e6ca052b2a8..95c3a066dab 100644
--- a/include/linux/trace_recursion.h
+++ b/include/linux/trace_recursion.h
@@ -149,12 +149,12 @@ static __always_inline int trace_test_and_set_recursion(unsigned long ip, unsign
 		}
 	}
 
+	preempt_disable_notrace();
+
 	val |= 1 << bit;
 	current->trace_recursion = val;
 	barrier();
 
-	preempt_disable_notrace();
-
 	return bit;
 }
 
@@ -163,9 +163,9 @@ static __always_inline int trace_test_and_set_recursion(unsigned long ip, unsign
  */
 static __always_inline void trace_clear_recursion(int bit)
 {
-	preempt_enable_notrace();
 	barrier();
 	trace_recursion_clear(bit);
+	preempt_enable_notrace();
 }
 
 /**
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

-- 
2.39.5 (Apple Git-154)

