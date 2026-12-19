Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797647482;
	b=rZfsnCQzSSHUKOWlJPJfPDVbK2BMZyX7pzUYe7el1lcdv3bCSgRoMbfCu1dSFbhMM8g5
	 PHRspQoHlIT81fsjhev1ZRDh3T/SlmJL9G+dlkZZOGuRWQh6//lP3k43ts7yNM8HNOzfb
	 SRocB5sDDTM2wj2xsKRSBKKQeOHzZh/A0kWnwuis9CjxsOv+HrJNYcsJRQiZ9Z+RRJx93
	 1ta+uMHbICtIUQDI1+5PeXQTV3gjsATJK7FW71RjqaaOtT+QnY+yCt4zozRC4DpqIsIRK
	 zXEdIzhWBve8Okxh0XKExrF/qtkeFKMm/0wEUNFGSANzTi7e4KHgdlrhnAzTEDdimmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647482;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rbf/Yeia17PAdzH0JpHgBxj/HDBcENezVr0VaDiQ684=;
	b=Nu/CZrTjsbPJ6VUf6HrypIK4JIXCtcG+re7YnKJxuHRbUcleNMm/26diZ7XT1Ac7Nbrg
	 MCP9aJM3NMlv7D/phurcI3tygMrmCqZXRtykmJF+lM47UXCnedX3bPSH0P9WP5qTOKMCt
	 qwcqGc389f1N2TPuvfsymkopCYJ3ThSi+q4J0d97TydlN/I54xM7jCaLZ3xjJ36vc0j8r
	 RMtljNdbd7I5btqr7YEogIed0lPiHeTSvCp4wV8q2wGwuiyrLqpuGe0qWJV3F54u2ZZye
	 2k63XTyjHQ0acxkvucCtWXEzDxtQDf6ZiYoO69ef4l3cnfrYf5ygHmkvKt+mcbQqYsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NCS/ylit";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06E7606A32E;
	Sat, 19 Dec 2026 02:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCS/ylit
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797647482;
	b=hJ5Tnu2b9vZzJpGxevoAnCJudc9QRN+PqMOFNbdw1JlslmGB1HS5caQcnk1c1cZkLS5t
	 Su8WKntKWaF/UbpDj+j4sMJAZDHVfVEAiPzJy7Y2ZgLkYwM/GWWj8Sy4SAeRUe0aqErLN
	 mkBs/sZprDLx37YcAbyuRPg3mvLLhV+XXxqbb6HlPDquIpxxxSpgk3VDN7yftUp0X7GKC
	 +zfgHq7pej9135Z0qJnAGXjX/4p1oQJOXSK1Cxw+we4K8CpmSF90afIBeb7XRYlDmQEua
	 urDsJKi8eVQocOl96UxUgN6hP0OUm+7ec1NICENO4aO3af6UkboHt0OBcJkyV+H0hKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797647482;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rbf/Yeia17PAdzH0JpHgBxj/HDBcENezVr0VaDiQ684=;
	b=HJOWLkmlF6Kr/XIqVEylgHOuzbM6NoaXi87MjolwRsUJ1ZpSc2eQpwQ+XWYiOckdfT7T
	 nF3gRjoR4z93ixfuudYKRZA/87DZBIfdz93TALgloCibMMDeM/kJubH5aeGnCyghu6saF
	 uGve3LU18TLvKZNudplaJqXDQdW3T7aTQwqt2+8HhsG7xARG407EFISWPd5GD58vSo03X
	 T3WdfFX1d/y9uMDmpBmiFKFphxSbgwaVdReO8sz9vUKGdN3V3On4YxNM2uHtYB7hwapel
	 wwT6Ntc0IGz4k7AwWl+oRi2M+k/GK+I6Lr4KWLsKoNlLQ6dORV9fYXGEOdj7IXMUMFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D3F01F000DA;
	Sat, 19 Dec 2026 02:31:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797647482;
	bh=Rbf/Yeia17PAdzH0JpHgBxj/HDBcENezVr0VaDiQ684=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NCS/ylit3R/H8YSYgYTaZaDIs39BBz6EI/hU7+whPIKvsBMyyQ6OEEb3DMkYlgnCo
	 lw+PDmaGlrNh1yFK223M9HNcZNl5wdukzl0p58/friybxlJZNM0+CHf6s1lOs6G+Nv
	 m9SZM2ggA6Wbl+DuY5xpJdrecCIaKgMHBQEyPBMi2fpm6OgekyZwqE1A6i3cmol1yL
	 NWnOGkhUskS7TC7ZfL/y+d68HTOLUn4NgQyfHMt5VKvl3x2niX635KxA6ZqfczAvts
	 FE+if6SKuoCiARXEb6RP6ghTf/5ZRsIBVc12h1veCUD87yCxzTLuk8qPA18jp3bF7Y
	 AL83koK6n/p2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 94CB25566F;
	Sat, 19 Dec 2026 02:31:21 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:31:13 +0800
Subject: [PATCH 1/2] tracing/user_events: Hold event_mutex in
 user_seq_show()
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
Message-Id: <20261219-fix-user-events-p0-v1-1-a79b9532b6e4@gmail.com>
References: <20261219-fix-user-events-p0-v1-0-a79b9532b6e4@gmail.com>
In-Reply-To: <20261219-fix-user-events-p0-v1-0-a79b9532b6e4@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Beau Belgrave <beaub@linux.microsoft.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797647480; l=1817;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=TmMnjPXuUyD/dPnhWGdqZL5AptAhcurWOt3XxUfwvkI=;
 b=K8jnh0ncDTZnrfRg4EnaHRC9UfdUJk3sXv66QediF0mDkB0zy3ApcWIQ3wv1qmqWdlfgcsRfm
 /NVjeTeyyhyDeXt7kFFkzWoPenhWLUWAact7VCRif7JiYZkYBDatxca
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit

From: Pavee Zheng <pavee.zheng@gmail.com>

user_seq_show() walks group->register_table with hash_for_each() while
holding only group->reg_mutex. However, delayed_destroy_user_event() and
user_event_free() call destroy_user_event() holding only event_mutex to
unlink user->node with hash_del() and kfree() both EVENT_TP_NAME(user)
and user without waiting for an RCU grace period.

Reading user_events_status concurrently with non-persistent event
teardown or dynamic_events deletion can therefore hit a
slab-use-after-free or traverse a corrupted hash list.

All other insertions, removals, and lookups on group->register_table, as
well as user->status updates in user_event_reg(), already hold
event_mutex. Hold event_mutex instead of group->reg_mutex in
user_seq_show() so traversal is serialized with all modifications
without introducing lock inversion.

Fixes: 7f5a08c79df3 ("user_events: Add minimal support for trace_event into ftrace")
Cc: stable@vger.kernel.org
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 kernel/trace/trace_events_user.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/trace_events_user.c b/kernel/trace/trace_events_user.c
index c561443f7947..bb03661bb170 100644
--- a/kernel/trace/trace_events_user.c
+++ b/kernel/trace/trace_events_user.c
@@ -2832,7 +2832,7 @@ static int user_seq_show(struct seq_file *m, void *p)
 	if (!group)
 		return -EINVAL;
 
-	mutex_lock(&group->reg_mutex);
+	mutex_lock(&event_mutex);
 
 	hash_for_each(group->register_table, i, user, node) {
 		status = user->status;
@@ -2854,7 +2854,7 @@ static int user_seq_show(struct seq_file *m, void *p)
 		active++;
 	}
 
-	mutex_unlock(&group->reg_mutex);
+	mutex_unlock(&event_mutex);
 
 	seq_putc(m, '\n');
 	seq_printf(m, "Active: %d\n", active);

-- 
Git-157)


