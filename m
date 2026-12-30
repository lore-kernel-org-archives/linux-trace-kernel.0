Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634694;
	b=HeFyB7r1yjNE+LKrd+d5w5fLKuJfw7kctGEd/ms0wYG7fki66PUUxZ8wINENrOxGnorc
	 WLIZF8+gpyEUegwbcO9gWPwyE6/fAQoCB4QsfYU1KpxI6XRhRM5ANYS/CHEfm3sbiEjSV
	 ecUzlwTvpRtIXm797htxwGPhLKh02fa7MPEiJyQKISuzLxVv4rA6tfjfBdqndA+c0cWlT
	 CTce+c68PvRjUy3LtWkN8L0yYcyFOMogW3AnGPUTU/WaTrmho2+Ashwz315JXjpuhZSoO
	 I5tQbHJ+/SDO0k5ydFq/F5pmyESC6hSKylPeN65iPjQEDfKuqM5jjMOfxpV0s4oHNpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yv/0JC1gmzASEy5tUpp4vspZvF+eF7N5EOpoq84siaM=;
	b=aBxjXijZHaHDbxgg9RJRvB+KyQaYQGffPsOnTWtogfkFgtqz4wcZdJRpiQiYzwkCRhiI
	 lEgJWsPzsg71s+DO/6LuN4P7NlhD/f/jTiRcG0Yh+KQ2Z7p8ZEbJZ8pVZiMEnsoyskRsv
	 E2g/T2O/SxhC1ImPYCJ1AjAJNORCm2otash+RlxlDuJ1asi2BAGW4YeXwdIqjj+8IakAb
	 uQS77Ruh6ZtYMKuqbKuWVWFCX0F0tKalpTrtds2JMQPnROXrjeGVM1Jc0s3rmKvlZpzWK
	 xcg3V1Fl+9Tz8lEYsMWQIRAZEcb2bYzrws59DCWJhdyX41H7RDaS5p0GyMvkH6jiCsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7F1Oted;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA85606A686
	for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFA85606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7F1Oted
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so4298623f8f.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798634692; x=1799239492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yv/0JC1gmzASEy5tUpp4vspZvF+eF7N5EOpoq84siaM=;
        b=w7F1Oted1h5n7hXNercU+vJXSTLiBD3zY7v/2wNlcjkz9uZK6SXiCwbqPaxYLs3QvI
         IjCp5YKPsEinpkcY74fMzycgw+L9pBeferASabPrBdr+9pcOExD3AVvppg7QaVghn/qi
         zJVhQbIsyWL5ByIj01KQIMFZ4UG9Tko10NKPNj2p5bkGUCPoafBI2Q7XsheDR/b+Ngxi
         7jr4wRmQ4p/xHNcqTea09Zx3uyYfJT36V7DQDKVkUcE1fFvNqpQ7hiXbQiOxd3nXqnBT
         lhWPLkFHC31FUl1ifOqZzAtLsPae/I91yj16FQfQIkjG6YQE5KEhBQ5m05+FcQiJ8uxz
         uvhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634692; x=1799239492;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yv/0JC1gmzASEy5tUpp4vspZvF+eF7N5EOpoq84siaM=;
        b=ckKwnEbArJFNYKR1JJe1oMtqD7ibGqCMZ1F4rjuUg96Fl2pvjSDAGKZY+hnNn1z+Ct
         i7J2f9sGVKFFlgfkLXUe8vMYCPHqV8rlcd2LSL5xWNVq7QzyunYIvz0p7t+CEzM+8q1i
         jBpP52qvO+s1NQfo4ZKC9K7JY4DM9yLGePOLk1vBZxvEtk6oeqwVba/4Joxe+BGOxCWS
         6/zcBaXNSlNTGHrKppIqOY9BM7EGhpBXw7TomVdDECH0XErIxigW9OzyAMCdWI1h059x
         M0/f1jVG2AeRErSCnE11eIGeEbc0pecqG5tVkUyCzKLu5sQz+5sQOI5FrO7FlHtrrZ2O
         u8bw==
X-Forwarded-Encrypted: i=1; AL+hErGlMMRujH6YZFEwfrIEZm8Tqpzz6qUEhxlbbXcFwY0rl+K11LAWGsvHfT5HfCMQSzoIR2Os9LN0kHnwn/l45V3ptoo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6pRWDAiPKyl+Y/VI6dzP0sjIA3E1ISyEkixV5NSs8GaiR0LTe
	YcSOvhhAyBe5Egbj6XHpO9kq8lccEsgYXSf4wL0IV4RU04Bzqt/wZz1r
X-Gm-Gg: AZFdTZd6S2GlMXdQUj5khifI9fOZW3Oz8PfLqTH2wBrfSOE51w+8+KRN2LT3IL1bpdK
	TliffMscpWOFEnbizQYuAoWSrJNl+S5t9hv5QbcpyLEWUfNe3qBKW72NBgKvdzhqdZMsRtwhFLn
	a3hh990H9Nf4vpLmDYu+kp4uXsHkZEstz97cBNIiRKKCI2jCcK/7arE83f9bvGhBDOQgo6orcAH
	WlBfgXUVDNROr9+pQETKyxl6pisE0ijpEWrGz/gTYS9etmBDKAGfZzurVFa3v80rGUHj0j6474E
	89JtSBYQWq6lbXxiYDVfL9fsVFej2Rq35Vcq7Oto528jk5n699Ik7zZjZ9V2/se1IrL37C3qPbj
	ax9OtA/Zx704qctqzc+WsbkuHYcaK4OsZmwQgSsWGFJ56ww7s/p3mH6ybbaLBsxAZPyEX7HAU17
	Hd/bY6bl8rs/0oDHthjHz/UJxsrVM3wjpr9OP7PLOSSpM0jX4+wHsBH8ZIZ7Tn3hO/+dVtc1KuB
	9nBcWJ/5m1DlGRIlJ0ksyhKz5eQRX6gboghdgGBLCOxdjK82G9TAjyf+JfpAnrWzT43EagPmH29
	hXgU9WFx8PgmPrfj66oCRqFt8pYO2OgsTvAO9b9Mh5yG4DFCUlXMbwTtgI3h0wfQ5ATgSREEbrP
	xWdd2L/3FNBQPZbDZIDBOj68gd/6HA/iYkKbe6k7BoZ+fzxQcDm07tFhHTAfIiRKHDOOeVZqI8A
	==
X-Received: by 2002:a05:600c:620c:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdcf8e49ffmr436394025e9.30.1798634692120;
        Wed, 30 Dec 2026 04:44:52 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm877398345e9.6.2026.12.30.04.44.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:44:51 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>,
	Miroslav Benes <mbenes@kernel.org>,
	Petr Mladek <pmladek@suse.com>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Song Liu <song@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	live-patching@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] Documentation: livepatch: Kretprobes no longer conflict with livepatches
Date: Wed, 30 Dec 2026 14:44:44 +0200
Message-ID: <20261230124444.36858-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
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

The list of limitations says that a kretprobe and a livepatch cannot be
used on the same function. This has not been true since commit
0bc11ed5ab60 ("kprobes: Allow kprobes coexist with livepatch"). Only
kprobes with a post_handler still register their ftrace handler with
FTRACE_OPS_FL_IPMODIFY, and a kretprobe has none.

Tested with the test_klp_livepatch selftest module and probes on
cmdline_proc_show(), on distribution kernels from 5.14 to 7.0, in both
orders. Kretprobes and kprobes without a post_handler kept firing while the
patch was enabled. A livepatch was refused with -EBUSY when a kprobe with
a post_handler was there first, and such a kprobe did not work when the
livepatch was there first.

Describe the conflict that is left.

Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
---
 Documentation/livepatch/livepatch.rst | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/Documentation/livepatch/livepatch.rst b/Documentation/livepatch/livepatch.rst
index 2567e09..8cd3cbd 100644
--- a/Documentation/livepatch/livepatch.rst
+++ b/Documentation/livepatch/livepatch.rst
@@ -445,12 +445,15 @@ The current Livepatch implementation has several limitations:
     this is handled on the ftrace level.
 
 
-  - Kretprobes using the ftrace framework conflict with the patched
-    functions.
+  - Kprobes with a post_handler conflict with the patched functions when
+    they use the ftrace framework.
 
-    Both kretprobes and livepatches use a ftrace handler that modifies
-    the return address. The first user wins. Either the probe or the patch
-    is rejected when the handler is already in use by the other.
+    Both these kprobes and livepatches use a ftrace handler that is allowed
+    to modify the instruction pointer. The first user wins. Either the probe
+    or the patch is rejected when the handler is already in use by the other.
+
+    Kretprobes, and kprobes without a post_handler, do not conflict. They
+    can be used at the entry of a patched function.
 
 
   - Kprobes in the original function are ignored when the code is
-- 
2.51.0.windows.1

