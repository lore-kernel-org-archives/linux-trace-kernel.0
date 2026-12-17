Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472573;
	b=RTHQ3r/+irDm7JdW+UqIiZr3i87uPmto42DJxQdFTWuc4ZEKoXQWHZ2CAPNLz9T7ocVu
	 jTnTrBSVeJK08oP3xbv+/yBV0AqDHcPK/0Htygsqf/ZsSec3rd3zHIyqDK8SF6ny66Y0Z
	 0/dVk1dtuiIyoaEIyKCp0UYDBLZmp8hcr8NU5KDKI7dD+jxam31ujyCeS/5U4eUNKQ1/V
	 w28+4PD7bHkg4nDDLOBjfgQzutpYybNE+1tRieE9sp6tdO+Pd1ZtNCn/x7ZpLbMdiHaCT
	 /0BbWEQ0Sq43D6sUPm3mItr4tJYh0UBK1qxkatuI4emYJxPT+z5sIX8gIwwIZsRC3Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ak5A85J8mmqjvXHChlVpIqSx8vwd/MASL8OFEcewiJQ=;
	b=FECKFzkkys9Dc19wY7jrKC3mBfjLOQ1pQJ1QMyQuVCbNvCKbwknJjE/j2UBTgz+CEN/u
	 L3qIpEVugXmml/Ad3zNW0qGUMzAYd3ndwtalwaIUyBks/gbiFSw0oQuCusauann5R7roL
	 YiefSLxd1k40UIb6iCWuJj0ybJtWM7PZEkvs7EvtCeVxq7OpQr2tMwr/QgiwXSzf/gj59
	 k/gZ9JEUPK/iKm9uVwcMClRlYP9HFWDm1KUd18CWgjJYgH7Le/ZURp7SbBNlJb5fIh6Dp
	 X6hujKECTPHLPiyLGSdBtI1Jg9iHVDgLb53jGcb+7zG3w6bSdn8hxyLa1I07/HNGZOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AXVG/6YA";
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CC3606A31D
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2CC3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AXVG/6YA
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so114632e87.2
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797472571; x=1798077371; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ak5A85J8mmqjvXHChlVpIqSx8vwd/MASL8OFEcewiJQ=;
        b=AXVG/6YAYr/lsE4+4yVuBNiT3iJtcvDWaN/fJhO822rrCmKSbnyfSzeUOW+eOiF2k4
         /Uc//3Uey4wL+tf0nZSyMaL4QEDuHBBINuniGJEzWysVrDZu4UQIhw7eZgtai7O6YkX9
         Lk3NpXrLzf60PSpjyZhETwYbGVWJayrq2Y1UCYEA4IOnpJmhVVCP6007aJNhMgv2BdjE
         ysO0ED1wF/nuxKFTTR2JNBJwlblLMJMg0PSzAeI3Z+3lvM3TNd7snYMiolb9Jy3bDbZ1
         NDIB5/jyFuxNJ07aCwjvxxkDoywZnhoXcJ48CHN+CYmO0yeI+b8B5YkwXf+sHQ7gYHlU
         dA0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472571; x=1798077371;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ak5A85J8mmqjvXHChlVpIqSx8vwd/MASL8OFEcewiJQ=;
        b=uOH0NC/noVul4RiiptjfCMCJ+pQKUtN8RYYlAMSd44l+VNXthiG89Kh9cpoXlWkBbX
         sLfBZ1Vp7yo9JmCkamRe6ktPgmGvaMvb0mldGHOzGtTlNYmdzq/AhFNd7vKmvNgCQcr8
         FBA3KjHsDvdtONzI3+Qjff85W0YalxDbm5I6VjT/dRH75un9sBgmS0K2BrYZPC9TZFz2
         JHLUThVPurCSv6ofE6LQr4l01F4rO27BZ4gCZb+0l2QZMYrAF+39/YsqOLMYoKTRV0Uv
         BpeQQwpLfjTh44Osld5Z4jVMEe1MBbX4scDDbwpahvvr1GabtFJHMeiYIn298gLm9p3E
         hiZg==
X-Forwarded-Encrypted: i=1; AL+hErETAu2bOUoA38Tkid2qdcWyRynLTCCOl6YW9/2rfdHOw0G1/D45ClsypqKcP1cpwzi4grMpG+eys91AJ5pzoBx/TzM=@vger.kernel.org
X-Gm-Message-State: AB4q+uELmuWEn/WpEgEqwoubBUkhrpFf6t+IWGGVokroKXlOJU+l2dYg
	QB/6KX9HoF40QO1fFoSHCREWcoOkTk+DhYJRin+LsqP+wNoKBII9I7tD
X-Gm-Gg: AZFdTZdfc0RReBrS6WcCos/b5YZBDtRNUV5lSmQPt9iLu+JYxB/uaQDfO0g/ij6NCcn
	eULv8HOdrdrKF6483OTZLI/2E//rT1iVr6mxYwl7CM11Mn8VAvkrK+fiCbUAo0wOJZ5PYo4Zz6r
	J3lqPM2yjf9AjBndKTGTDkrV6xc+8cTotJVeIX0FlRHMTHZvM8+zoImgtcyhCSVIfmCTiej45xw
	IPuFY9Mr3/d0rZFzo2spRubwgrUp+9rU6jWCfyOVUcw9nviuKovcsVQwMPzlNSIUXaiOdTTKY9w
	FMBB3CTgVscIBXNHURmE0q2/x5A5lfIsYtw3bmucW7CtAVaSwRyFgpUJMR8PWrPePX4ty4eIXUf
	hrjSf1e0MIcgqGczFTMbBC6E3p1/2n3qS7hXx+5WrsYDsSEYjE47vGc+dJdA3kk0EpcrPZotmzG
	3TMRAhl73SOVWc8Q7eIxiS0nfWuOPtygepK2xbD+2c2Ua10nMdfkfcFtysZDd00cokQl0Hb7R3W
	HCTDwmUH9OatcSbLx9uAULNQXSy4Dv+nGlRnjis0/++/cFNcnkDarhYyvUPz/QTuxjH0hvNJgCO
	6Wn5QQu3BpsjI3EMxvoB/E4vF71ApDkxQ0g6VeZ8zPC2u5b45sfcBEgezpJgQmyYG/9eczOsFBI
	sJHnkdLcW38kQbEtw9ydYsw==
X-Received: by 2002:ac2:5695:0:b0:5c3:96ed:8117 with SMTP id 2adb3069b0e04-5c55ac7bb55mr117515e87.15.1797472570797;
        Wed, 16 Dec 2026 17:56:10 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040d1f4sm1468166e87.55.2026.12.16.17.56.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 17:56:09 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiri Olsa <jolsa@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Shuah Khan <shuah@kernel.org>,
	KaFai Wan <kafai.wan@linux.dev>
Subject: [PATCH bpf-next v2 0/4] bpf: Remove uprobe_multi breakpoints from forked children
Date: Thu, 17 Dec 2026 02:55:40 +0100
Message-ID: <20261217015555.30191-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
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

A uprobe_multi link with a pid installs its breakpoints in the target
only, but children forked from the target inherit them. The program
never runs in those children, yet each hit still traps. Lazy removal is a
good fit, and the cost to the common case is negligible.

Patch 1 fixes the pid filter, which rejects the target once its thread
group leader has exited. Oleg suggested the fix in [1]. Patch 2 tests
it. Neither depends on patches 3-4.

Patch 3 has the child remove the breakpoint at its first hit, as Jiri
suggested in [2]. It needs patch 1: a vfork() child shares the target's
mm, and would otherwise remove the target's breakpoint once the leader
has exited. Patch 4 tests patch 3, including a vfork() child.

A forked child calling the probed function 100000 times, on an arm64
VM:

  bpf-next      53142 us
  this series     138 us

The target's own calls take as long as before. Each removal walks the
child's vmas: about 2 us per probe with a few vmas, and 100 us with
20000, where a trap costs about 0.5 us.

[1] https://lore.kernel.org/all/20240827104052.GD30765@redhat.com/
[2] https://lore.kernel.org/all/ahNzlAfUnymDDGOR@krava/

v1: https://lore.kernel.org/bpf/20261215215837.43356-1-od.bjerke@gmail.com/

Changes in v2:
- Split the tests into patches 2 and 4.
- Patch 1: correct the Fixes tag.
- Patch 3 (was 2): check same_thread_group() first, so that hits in the
  target don't reach the filter (Sashiko).
- Patch 4: also test a vfork() child.
- Tests: probe a function of their own, as other tests attach
  uprobe_multi_func_1() without a pid (Sashiko).

Odin Bjerke (4):
  bpf: Fix uprobe_multi pid filter once the thread group leader exits
  selftests/bpf: Add uprobe_multi leader exit test
  bpf: Remove inherited uprobe_multi breakpoints outside the target
  selftests/bpf: Add uprobe_multi fork removal test

 kernel/trace/bpf_trace.c                      |  32 +-
 .../bpf/prog_tests/uprobe_multi_test.c        | 293 ++++++++++++++++++
 2 files changed, 324 insertions(+), 1 deletion(-)


base-commit: c37bbddc046e38709f759f9f2fab4bf7c5c99be2
-- 
2.50.1 (Apple Git-155)

