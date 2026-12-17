Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472581;
	b=oZ3oXrMAgoAm6kcInWyAjjboAhEo5OSf8+KORz0EKUia4LDvvBuIyuUoPOYfH++72m08
	 lw+dSYxmQmBn37hVj9Og8NSaaGekZJYU3h6U36hvYt0ktiE9snj6ocKSe3JDNq6l5fc2E
	 9lUYtmvvEcbpWdjNrw/YgJDvBClXxkG36YElOMI9qks48h6jH7mfb7Gjmf0D+cKztJ+FH
	 yyz6PcMIUNY0XJESNtf7W3EqLpSRaTbUjrj6djDiXw96J/KDJ2XXmzoYKjIyZx7ACEGGS
	 9jo4wcBOESuhzc0u7I8SEoxVBzs4jEWj6wLcqPnHS63KR7zBrxWN0u1arQCfS0ETlNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aNWUr0P7Ac8+bogTWgoiP03Ym4db+XD4VU6v0PhTAtQ=;
	b=1N+hj3cpDyxhs9Tl0BfIqgZ0CVQlKkTN7f10ro9ItgUDWAPv6jlQJswCZe4iITgwSFd2
	 6Lv6ijKBlavfQ6x1nKKiln2uqs6DuecgA6/cK848RboyhGOa8sw3liqFkDTtEsYhnf7Hg
	 bGErzPn0gnETmdaublZqAsTvNsaNerApOV3TUAu2AZ5Ku7oO/w57M/3DzG18A8hempAEq
	 Dhlikc2Yijagvw/+bcVwu/VYN+svA/ebiiIDiXo1g55IcQ9DEkj3ZGXj5xdr1XdVrhsTk
	 07ScVhO5FiL6wQGGzFOWGdgmh7zUivsO80bM0IJxXAmm3n1lIKnBv9XJA64ogjWjFiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4glWgbx;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F043C606A326
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F043C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4glWgbx
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso117297e87.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:56:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797472579; x=1798077379; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aNWUr0P7Ac8+bogTWgoiP03Ym4db+XD4VU6v0PhTAtQ=;
        b=U4glWgbxYdA+DD9s5hBFInNCk127EqBXRgLmjjQyFc/sCmAkQluiEClRPcgkM/tl9f
         O1UwEoPmyO+X8shUARiqt4nF74Hdo8gTriGNgLtkX1neVzCSPYDpX2+PuAD3xS8qLQez
         lw9t6zJLMkH3Pp7wY1IuDX9nG9pPAq0Y85Uhz3l6mzeRI5X4nzpYC4gSUlv7Q/C7L9H2
         9pSuRkBqv1VqkGmuhaWCGVHYLof4khgM6HYgKld290iscra4TpDBHiSna5wk5TzMjXHH
         rHSmN9TJNFrhHKVlYYvVBEC88pjpYfEEMzwcg6mjatiOc1lIeLV2FJ151j5qv6iJ3g14
         9crQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472579; x=1798077379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aNWUr0P7Ac8+bogTWgoiP03Ym4db+XD4VU6v0PhTAtQ=;
        b=cM9NOL8JV0y03F6M2I3zq/9cP792l/6LU29l+BfGdf3c1MIUkvdJWDqXTLuLdRAb2T
         h5aNqoZCzd0QYsUr+abNplv67XGL9EreWtj6Jc+WHyVqOuoFHLJrN+7E3E6eGnigjgi5
         hf8jopK5PHc3tFNfwfHl0FjRq/axMn02Q9YBYMbrkgL4BelpFIVbkIcso6U+Z882cFQN
         g4ZHliihGxf8PXxOw7zBbV9NUOwZiUrHP+YiYhA3TYmze6TCqMb1bGiFYHHSXKNj3VGP
         I19eKRRvOEu1miSQCUGBHcomAw+bIZc8Eu7Hd9VD+jLbx7Dt4ZAnEK+LAUBVlRxdrXPy
         eoWg==
X-Forwarded-Encrypted: i=1; AL+hErEf8JthSdEmAdPbYMSKcMEnD6YHBxB/Yzqa0kk10rdL/LvT4cwVUkXbpGvmBqogsK9atrP6npaz7arGzWsA/WU4lYY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF242OqTI2nM7ILjAFz4CpOBYPfScz3vNquzk/hUeMyCqaKq5Ge
	SKAglyQmw0R+sdEkAcYFsJ1rT/UMXtPCknEmB6OH9/sjvvn5qSDmxYMF
X-Gm-Gg: AZFdTZdanRY3ufsCwtOj/zKa9H6KRChcf9PBO4UcJTp580/2zama2PxEoR10LRMSizs
	sqlmBH3A8DIJ7IxqFqfpiawiF2wDE0na7y22VnH3ARkdezTHFRZq6gsWQYNaVCNHBGhBeH88H+h
	S2YfsY9WP7GjrNn90KF/B0gpx92jlNSi3muzcYuEGYz7WcAeyI3ciztKhivZyujhPji3mqwdgX6
	NBuIYCjcpeYmi8cdOZvZlYn5pZjZ32f95zm3p8Bn1Oh5PUKupgTwBpyedLaRgmwkIZhdmhTyMG4
	aiLUQjo5FiWDxwLO+0TmTOHzP62eKGIHR1I1JoHskCUCqwlxsLc4b5TnPYnlk+e80h4FQvleflV
	P1D/DjndyHopnkHHrDldOhex3utRa2ZpCztK6ncHkIoJLxBb7euEkPEZXZeaFVBUF4g/FtMXWI2
	BOCYb9lmWo1qAD4mg9JxArT4DFx/94T+SwccO36PhORQgqi1h0SHbsZVXH4NMtmlFnZMG6cSTaH
	fRfRNxZN2xPBdE3ibMeUNyMYfc/tA01yIp/DyKhaGG/AhRGpVOISqp0GWg0uNbtwM1ikDXGYBbU
	hb9NfFMZNYhWFbLEmOikYSne94ziK371zM7YfvlIxPd8a5qM4dPhoq/GLTC+wr/mEv9X4lsTn4u
	KCJuumsWnDMEgKUfK/qq1lw==
X-Received: by 2002:a05:6512:3b11:b0:5bf:ce20:57e8 with SMTP id 2adb3069b0e04-5c55ae9a9c3mr73101e87.40.1797472578986;
        Wed, 16 Dec 2026 17:56:18 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040d1f4sm1468166e87.55.2026.12.16.17.56.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 17:56:17 -0800 (PST)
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
Subject: [PATCH bpf-next v2 1/4] bpf: Fix uprobe_multi pid filter once the thread group leader exits
Date: Thu, 17 Dec 2026 02:55:41 +0100
Message-ID: <20261217015555.30191-2-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217015555.30191-1-od.bjerke@gmail.com>
References: <20261217015555.30191-1-od.bjerke@gmail.com>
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

uprobe_multi_link_filter() accepts only link->task->mm. If the thread
group leader exits before the rest of the group, its ->mm is NULL, and
the filter rejects the target. The target then gets no new breakpoints,
whether on attach or in new mappings, and loses those it has when
another consumer of the same uprobe unregisters.

Compare with the mm of the first thread that still has one, as Oleg
suggested [1]. The leader is first on the thread list, so the loop stops
there unless it has exited.

uprobe_prog_run() has used same_thread_group() since commit 900f362e2062
("bpf: Fix uprobe multi pid filter check"), so it isn't affected.

Fixes: b733eeade420 ("bpf: Add pid filter support for uprobe_multi link")
Suggested-by: Oleg Nesterov <oleg@redhat.com>
Link: https://lore.kernel.org/all/20240827104052.GD30765@redhat.com/ # [1]
Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>
---
Please queue for stable. Kernels without 900f362e2062, such as 6.6.y,
need that commit too: their uprobe_prog_run() rejects every thread
once the leader has exited, so this alone gives the target breakpoints
that only trap.
---
 kernel/trace/bpf_trace.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 4d59b1b1c6d2..f20f5f7c30ba 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -3200,9 +3200,27 @@ static bool
 uprobe_multi_link_filter(struct uprobe_consumer *con, struct mm_struct *mm)
 {
 	struct bpf_uprobe *uprobe;
+	struct task_struct *t;
+	bool ret = false;
 
 	uprobe = container_of(con, struct bpf_uprobe, consumer);
-	return uprobe->link->task->mm == mm;
+
+	/*
+	 * The leader's ->mm is NULL once it has exited, so compare with
+	 * the first thread that still has one.
+	 */
+	rcu_read_lock();
+	for_each_thread(uprobe->link->task, t) {
+		struct mm_struct *t_mm = READ_ONCE(t->mm);
+
+		if (t_mm) {
+			ret = t_mm == mm;
+			break;
+		}
+	}
+	rcu_read_unlock();
+
+	return ret;
 }
 
 static int
-- 
2.50.1 (Apple Git-155)

