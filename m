Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781265;
	b=ZfxL6MAJ6nUwyAGgg2KENje72ls9kaYywIAlODO2SNUcDT/29YITa2HezlgE+PwqNKZ6
	 l0WAE4WRZ2GpX0b/rphPEOfKp6VXjeqEgedIpDC0NnUMtD8fYm4BteKDDNlaqKyLfI+KH
	 6hekc/iZTcUe/zlQYUXGOZ9e8XDAy3SrPekGGE2JwM1w00vvZsYZTnaRPXbU3DO5IutIL
	 BKrkHlsVMHKj7jWUw6p5hvP6EuFj2cL6DSoi872RhAZaVJsjD+dTa9xLL0PpsN1RJGfKQ
	 wsVKdmP2Xgle0HNJWiSkcV2lnwFq3LpKOyXnFaiSoWI6+/A070lXqN5N1S/SuReamDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781265;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wTZZlI2i8X4oOWiwG6ZxTQNlsYD+HlwIogcKvg1w7XQ=;
	b=XlzZnB7s6p60fqCjqKkZxyTKQEECVhzHjicvehBT83OWzITBZ5f3vukx1qw0mrWNtmeP
	 tn+ZQAzU9m+o3alOGafP2IOMglQQuR3+b8h75wgzZC7muH9D7rAaU4U694Wv3bGlK4tEX
	 KUhGNnEPc7+yC0P9KqZrwDXwNSDTlZXaax+5yChbTsIQUeLCw6x8p64F53OXWN05elXyj
	 VFcyXLJ5YbalJnfsY98I1G1cylMRCPJiTyhaNEPNEk1B6MH/J0Oeie00hqJ4CMngjKYEK
	 fB2G1k7yVXeACVoKo3FxPvwFoc2i+ut+j69EyH0bQjtySFPB7aFijJmMFud2AduzRlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVt2sEDZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BA0606A320;
	Wed,  9 Dec 2026 01:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVt2sEDZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E5AC1F00936;
	Wed,  9 Dec 2026 01:54:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796781265;
	bh=wTZZlI2i8X4oOWiwG6ZxTQNlsYD+HlwIogcKvg1w7XQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jVt2sEDZHy+cx1rZ+Ah9mXt1XsKG7JGwB9K3drn/F41INA2GLqrutWhxH89KX79t2
	 wqNK4c1K9ycqFJsXejH9RY1w/TO4GJQEtRZ+8jvpr4qxk8Sb+XB4obz4HKXDAAPXKw
	 l3HMrnAWmpMBrUPDJJ/MsYnRGWyqyASyJz/9+IMvZ0TGzv47XgWkriKGBcQ5jr+72J
	 YcRUjWkHzZWBHlLNSwBiqxwv8grVxFg1IQncoPEQ3ke/wFFjbRXiZFLr58XA5Jl9Z6
	 YDNHMcO1pP8CvgBP/dYL5rKyUZwb5oi6vMXJupqXrLTKQ70ksq/fiHLjU+qkICKx0T
	 X689UuxRnzYrw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, "Masami Hiramatsu" <mhiramat@kernel.org>
Subject: [PATCH 3/3] kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed
Date: Wed, 09 Dec 2026 10:54:23 +0900
Message-ID: <20261209014332.61784-4-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261209014332.61784-1-mhiramat@kernel.org>
References: <20261209014332.61784-1-mhiramat@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

In enable_kprobe(), clearing KPROBE_FLAG_DISABLED on the target probe
(or its aggregator p) is currently gated on !kprobes_all_disarmed:

    if (p != kp)
        kp->flags &= ~KPROBE_FLAG_DISABLED;

    if (!kprobes_all_disarmed && kprobe_disabled(p)) {
        p->flags &= ~KPROBE_FLAG_DISABLED;
        ret = arm_kprobe(p);
        ...
    }

When kprobes are globally disarmed (kprobes_all_disarmed == true, e.g.
via debugfs kprobes/enabled = 0), calling enable_kprobe() returns 0
without clearing KPROBE_FLAG_DISABLED on p. For an aggregated kprobe,
this leaves the child enabled while the aggregator remains disabled;
for a standalone kprobe, it remains disabled altogether. When
arm_all_kprobes() later re-arms all kprobes, it skips p because
kprobe_disabled(p) is still true, leaving the enabled kprobe permanently
unarmed.

Match the behavior of register_aggr_kprobe() and __disable_kprobe() by
always clearing KPROBE_FLAG_DISABLED on p when kprobe_disabled(p) is
true, and gating only arm_kprobe(p) on !kprobes_all_disarmed.

Fixes: afd66255b9a4 ("kprobes: Introduce kprobes jump optimization")
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/kprobes.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 53bc009cd00a..01a71d5d5f03 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -2835,13 +2835,15 @@ int enable_kprobe(struct kprobe *kp)
 	if (p != kp)
 		kp->flags &= ~KPROBE_FLAG_DISABLED;
 
-	if (!kprobes_all_disarmed && kprobe_disabled(p)) {
+	if (kprobe_disabled(p)) {
 		p->flags &= ~KPROBE_FLAG_DISABLED;
-		ret = arm_kprobe(p);
-		if (ret) {
-			p->flags |= KPROBE_FLAG_DISABLED;
-			if (p != kp)
-				kp->flags |= KPROBE_FLAG_DISABLED;
+		if (!kprobes_all_disarmed) {
+			ret = arm_kprobe(p);
+			if (ret) {
+				p->flags |= KPROBE_FLAG_DISABLED;
+				if (p != kp)
+					kp->flags |= KPROBE_FLAG_DISABLED;
+			}
 		}
 	}
 	return ret;
-- 
2.43.0

