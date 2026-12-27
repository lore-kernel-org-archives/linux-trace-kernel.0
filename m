Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798352307;
	b=Lw8aEjub7RibjNsy1Zd9p7pRNtjJ+PXemHDd24t0SaBJij4Va6A94VcfS3NUWLzzd6nR
	 JIUvPJ4OtdN2eWlGTbZF6mm+UZ2EVeKh0IY3H+QwSldHcJLyxlc1nDkAAUgYh1/HflpnL
	 /Eq7o2jVgVJ9DkwevO6PI3PbaxymttHSnMtl9p1bvRRvPqeo6l3+1GEmFuiEPd4NUmDeS
	 BTL/MpjZDmvyo2LeYWkClW9OH1HzL21PZPX++8zBinKLvihUWeqjmL6BO9EB+J+ar701A
	 t16E51Xt6i9EWxRcPdP0LIXccZ1/wGCPDK/LdaOCRxqN4GB9K4hhP7QPmxm93hGHXxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798352307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0Nkn6FWc/9JoTCO3zNv3SD6IlYHvKFXJgpd0bhPzmIg=;
	b=Q5ysgRQKR+I1++9kANqwmy8aP1yCEhYY5CQz5+Ms8agccb338wp+C0wy113dYsQ9c9Bg
	 WHg2Nhw67uH9LV88mcUY8FOxg0sWJrBhzpt8VPgC3KjhWhGDOn0khs89Aii3wh9ZgY7cJ
	 h45Ps6l6NhPaOlM7KC797x6eapm07H1o3M8Bgzky+PQsSufPvUDjF+si+Gc4HPd5k4p2T
	 AWHalVsFWLphg6h/3h/XgghSQeNnHsPn5RMab3sVw3DIsL8RkzCPI4hVi66bZqe5+0m5j
	 hS8Gfr+dOmXR6ouc09FkZEtA2Q56DnwY8qKiOHmtS0TfQBmKjHXc9NIGBO8K2tTl6uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gvo03bmN;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E8F8606A31A
	for <linux-trace-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E8F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gvo03bmN
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f72cbf9d45so30611495ad.0
        for <linux-trace-kernel@vger.kernel.org>; Sat, 26 Dec 2026 22:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798352306; x=1798957106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Nkn6FWc/9JoTCO3zNv3SD6IlYHvKFXJgpd0bhPzmIg=;
        b=Gvo03bmNLQ9PUwrWYAZnINuE805DVKKoF28j0roNuoTWXoknMb0SXcr62NQv/qD0bX
         SmRHuWDdPNZVCyp/vsubNBMVxO7jdlZW4PFKaOsteS2fpSO+w/b2qeGT4eE5OCK1VHfg
         SXcEULcdJab4VLzOGF7frEttP2WpLRtZ2hME8yvQdD+5aFl0NU5wyTCPNIUEVAu7UkkU
         0Em4Y4dlgPqZ7XXQ+Z0nkVn0sKgTw1Tcp836uswmCJZlaSwOn5QVZ/yOuPIDCsC5qNaK
         50Cb5omWLx7t4k/dHIiZUdpxO8xn5hB3891XSnMc5mJEYOPsQsMHfkA6jcPndpEXW4Mm
         /GmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798352306; x=1798957106;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0Nkn6FWc/9JoTCO3zNv3SD6IlYHvKFXJgpd0bhPzmIg=;
        b=1MD3dHm7hyK9tSFnh3vFv3epQAeQFunf1mQmPdlgA26ze6DAIvttZF9RhEJmzdK0oY
         wLmfNbpp9uNWbErE0+9KDuKwP0l3qfeJ0qDUQx095DYu/kZIhMai6g38PxjtZs3Kte8s
         GHn22x5XrCTOYtERPVn132SC3uL6PJTJnru8B+Ix2y2RHD95sjGaxDHdnf3nUEPFuFAc
         v36Tlnw3+xNp7b3ChZyGguVj3j3qeUIf1TmyIhEIs8zvB7FWnDgTglnplA+/ooZJoxda
         8Z2orlY1XtZN4XajXDH7PZs7YdLjH2Qy9nlWmtDqUsUY7qZlhBOwXFOGWWOasAvBrXNz
         LQjQ==
X-Gm-Message-State: AB4q+uGmIds1rCktpphq135IzV6bibSH3Q8vcxIJdZYje/P4p0GYLkzK
	LMcyES3hif4zJC18y0LK14EhXjvOGlWUPHP7+TnIFgVeUOaCuTIaxMkHAs4gMVcY
X-Gm-Gg: AZFdTZcJFSu1rBGU4zBq9vKzHmiXcpSjpFvWWDtdQ2rGWaLGrAxxhPpuuTh5ZfS8CVd
	9ZDOCs1yc5766xT+vf8sLky8lACPP6F1gKhVeQZLG9vQ/bXKiY0uHRbKgyY1e2usc7hMGkkueWu
	ry8DlVvKdxhO9OpGl6Bgv2B60th5HaooQ2QZYbt2rIFoV8v/slv/6Ov8Q0bpTPRcaXu83Wp6hJi
	0iFRM1e01KPZ3Nd80X/WMlLaKchZytogsOIQActHXbaGfzO8k49cu8V4EPihQXFX6D6NjK3VEvc
	zy5Q74ntM8kE1EocdxRedU3XvKaqn2nLY8bm7vU8Hyu5u6lzwkwyHCSrPdNtW1JjT14brUjbAGx
	bIre/HaIDI52WyeYL7eE9LWuzT1AcqCVKxtOhIFEIZ8oMejY98L9F4SyIFBDDyOZPsmn7zBNq4x
	nCv+UYYyoGyrM7oBtizgs+hw1yb2sjHkmc2/nuQ3Spl4MPQR5mCWtElvwcSDUAH8eZyIVBdHhcl
	AVLjYbk2qSczX6leMW8Bz7kpl+oCgynfgMTw8WI+XtuAtTCaclMQXdbz/91ojNtrqyxRUoGxH+4
	ZPnpvhB6P5rA00XPSY32fpiDQJcrEG+B0Zud6LiDCczkaqhDYXdZv4+OW8G76Mc=
X-Received: by 2002:a17:902:d54a:b0:2f7:337e:cf90 with SMTP id d9443c01a7336-2f7721482e1mr125917125ad.42.1798352306398;
        Sat, 26 Dec 2026 22:18:26 -0800 (PST)
Received: from [127.0.1.1] ([180.154.13.193])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e6667esm129827455ad.62.2026.12.26.22.18.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:18:24 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v7 0/3] rtla/tests: verify tracefs instance cleanup
Date: Sun, 27 Dec 2026 14:18:00 +0800
Message-ID: <cover.1798352280.git.chaosheng.qu.linux@gmail.com>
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

This is v7 of the rtla cleanup tests, based on current master
(a79543c10b20).  The two code fixes are already in, so this series only
contains tests.

v4 replaced the separate cleanup.t and helper script with a cleanup
check in check(): every test case now verifies that no tracefs instance
created by rtla remains.  Patch 1 also makes reset_osnoise() remove all
instances rtla can create, including osnoise_trace and timerlat_aa.

Patch 2 adds explicit tests for the -d/--duration option to osnoise,
timerlat and hwnoise.  Patch 3 adds set_timeout_signal() and tests that
SIGTERM and SIGINT stop osnoise and timerlat and remove their instances.
Both signal cases use set_timeout_signal().

v7: fix the commit message; both signal cases use set_timeout_signal().

v6: pass --preserve-status to timeout and expect exit code 0, and match
timeout's "sending signal" line.  Without --preserve-status, timeout
returns 124 for any exit after the signal, so a failure to shut down
cleanly would be masked.

v5: https://lore.kernel.org/linux-trace-kernel/cover.1797661487.git.chaosheng.qu.linux@gmail.com/
v6: https://lore.kernel.org/linux-trace-kernel/cover.1798350957.git.chaosheng.qu.linux@gmail.com/

Testing: v5 passed on a 7.3-rc7 4 vCPU QEMU guest: the cleanup check,
the -d tests in top mode, trace-output and failed-action cleanup, and
the SIGTERM/SIGINT tests for osnoise and timerlat, including the
negative case with an older rtla.  v6 and v7 only change the timeout
invocation and a commit message; I did not re-run the guest for them.
I checked the --preserve-status behaviour with a small signal-handling
script, and all four test scripts pass bash -n.

Chaosheng Qu (3):
  rtla/tests: Verify instance cleanup in check()
  rtla/tests: Test the -d/--duration option
  rtla/tests: Test cleanup on SIGINT and SIGTERM

 tools/tracing/rtla/tests/engine.sh  | 19 ++++++++++++++++++-
 tools/tracing/rtla/tests/hwnoise.t  |  7 +++++++
 tools/tracing/rtla/tests/osnoise.t  | 16 ++++++++++++++++
 tools/tracing/rtla/tests/timerlat.t | 16 ++++++++++++++++
 4 files changed, 57 insertions(+), 1 deletion(-)

