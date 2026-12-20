Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795434;
	b=xnNxFGqoE/Zg87JjYY0tGAjRMzRgbPXbnIw+VXWJM4+3iYt72sZVorGq+KDCrirAJKAa
	 p0XZkMDq7GoeaeZGOerehn5JDW8Cnz9n4YOiGLcfiuvPRr3l+W0iI5oI2JfZ7FBq/tdSX
	 Q/BHlkNzZoSoj2CJEAiXwB/Vyu7yCzb8+tw7oiE9k94xat/EuXrNFEoFlFTKnIpU+N6cx
	 FJKt3gJRPyAf/HVzPjnZmO0CTJJAzcIK4kpjVq0DkL08KrPgEMGFv7Z2W9A1SyfT06vY0
	 Dgbx8T/0rDaf5mrRUf6rSl8cvCtzYKbV1AfXTBzF3LmUyn0bA/SLfCS6bcIFaJ41BDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5LDISCm2oll78fbrAI0sxTQQ7hrrD5F2siiR7xedoik=;
	b=pMAUxrOg2GvD+KCtacIzPIQ6xjv/d7aiqBgoWtzVv/8GJbsnz6BwQq13PhGsis5vuGjP
	 MWgPQGeBnZ7B9wMyTaRwU5rkSeaAGy1dWmryWYxiMw4O1W206HD769OoNx2PSIYYNvf5t
	 gKw7UL91fhd+hDv1w2gqF120DACB/SlcgIVaXxDzWxk34XsjKtJoSAAI5/qH16gxmg7H0
	 hHOkmr5eScBofWSYpHdekem69KrIhfo+WppzSmxChE5Jp6Zo/vcVVkVrioYC2WsclIt66
	 3zX++hQr/w3QS+ln5/gbBNvs2rALvLZ982oYKX97hpHXwK+2DCIWA78hUPZiJQnmIWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDJpkU0P;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE36606A32F
	for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:37:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE36606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDJpkU0P
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b8f67cd883so2065347b3.1
        for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:37:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795433; x=1798400233; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5LDISCm2oll78fbrAI0sxTQQ7hrrD5F2siiR7xedoik=;
        b=BDJpkU0PGrplCELQk17QHmiq4JafMbNr0I2SulsOc0BP/aqmjfxGkNSfT+p9C4eBAG
         G0m/FV8PuyqoYywsX8fwVUsDfI5EWWk3f2zS9+orIy7KwLj0L/ld4pOIzsqtNieAm6tV
         uK11VrwO0cm12A45zPwZAwDGasSwkZ+coHBV7C258kWPzrsC26OOs5y1Oa7eFpknCbuO
         jnfvnLKm2KRpSZitHv6W3odvKg/r99bWLztRQaPxQm57+HcP1O9JtEj2+692rU4mf33f
         bhyvK5UhF0zC2/OWDXfO4YrWHvE8pFvilIS3GzgPgKEVV4pdZ93u0usVhYS+QdUNl2f6
         aIPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795433; x=1798400233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5LDISCm2oll78fbrAI0sxTQQ7hrrD5F2siiR7xedoik=;
        b=af5Gk4KmlzxNd3J4ACPLSVZAhGXM1WgXITvZ1yF++rBRPlvBlwhaBvmThksRG6dpYP
         TetKp5a3g5NrxdVaVmXz5F2whlTCzZCIcsj9PDKXmGH3qMeeiA0Q8DS/f/kOge6D2XkS
         dndfxSi60ptPaLfmgchXGr4DL1O2oraK/bk3T8Yr4fh+sGoMc3UDA3HoXZQDvPx61q0i
         0TGJNBGcDWv8C4qLo0TCPmHWsuDzaxQmspDDpFqH1g310r6dDFc9JkfnZj9XBsyb86mA
         QCMyAPixD9JMIHi1dGqpZ5usWzTL5K8ik6rFeaGmqjYj+HnUlHIsjhvc+ElxmBiIh7o5
         pCgA==
X-Forwarded-Encrypted: i=1; AL+hErEziGlaVDprtU1AGglAWGmeL//ybxyAVMJCstIacfIFklxPoA/iCZ3AXujldiAsAbnnJKKJN/HYsqxsdG9wg6B5rRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHR8iqSASiHR+fKG1jZAClITAqlAJeI3U5yOipjVvxFoQEVrqrj
	5HTMtesAzVCgj3VPqbJ/W+/PES04s0zms+DVTCgmV6l9SnAKynh3WZs=
X-Gm-Gg: AZFdTZdBeTm+eRLRrjziv4FaUkPyv2puxDZ2G4hGVjfKs8MsaC4WScx2MTyrv7VTFkk
	gFo/rOpToTJg/lA7vzdCKZsXemWnrwOMyKwAJaRg4Hfmgn82hkB0ISPBTKmwWVnytDJcm2Tos1C
	uYuZwRyZELf9L3lMqKkHl95H/G2MgXsSkDLrTBgRgYYglIQvhpHAooMpM+mxjynZqngdo8vfCF+
	qkkNLzQpNDtCpw9PL6umja+6N9mgQgxH4NZPyXN6wHHH1KN9Owa/fnVP4V3SNdWc7GkXJmQqAPf
	dsl4vOE9Equo/W3lKTRmMhFgH/xIdIvjRM9NOqywogg9/G0wWqf3WJt7KT20ImQv0hjndsKxRom
	jlrGv8L28HFfoBMFxZI/Z/r1KzWQAD7yQn93yl/YPV1kJXltLwKnd/IH5n0OqwPjUTPnE7g+IQT
	zbthhQH0bmk/sXGqk2EmZsqBfVV5Lexa2kdudqhqp5UpHMeJaA3+PVXJdGAv2PYoaeioPixuaUD
	2QuqM932rTwxLZg+uNOCP6sqEz2G8qyqTm0CcejzzLDZbZBop2tNlhDPlJtsjQQ0ud6afbsl5Kn
	9cuN1PE9khtOL6swBGorHd/LmRwJLUHnX+y5/Vn+jxKfha5hO8mZYDXTzeWAGuhaCwlcCHuplAD
	/nPT1TZCUX0rtrs3Bmg==
X-Received: by 2002:a05:690c:e1c7:10b0:890:c0ab:2303 with SMTP id 00721157ae682-8b8e4d9cf1dmr10052767b3.21.1797795433541;
        Sun, 20 Dec 2026 11:37:13 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eea7dddbsm16907907b3.22.2026.12.20.11.37.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:12 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	rostedt@goodmis.org,
	kunwu.chan@gmail.com,
	linux-trace-kernel@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH v3] mm/damon/core: add damos_quota_goal tracepoint
Date: Sun, 20 Dec 2026 11:37:09 -0800
Message-ID: <20261220193709.65224-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217205838.42752-1-ravis.opensrc@gmail.com>
References: <20261217205838.42752-1-ravis.opensrc@gmail.com>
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

With the temporal goal tuner, the effective size quota only tells
whether a quota goal is met.  It does not tell how close the goal's
current value is to its target value.  User-space tools that adjust
goals at runtime need that to know whether a change has settled, and
the live current value of a DAMON-measured metric such as
node_eligible_mem_bp is not read back through sysfs;
goals/<G>/current_value only stages user_input values.

Add a tracepoint emitted for each quota-goal evaluation, carrying
context_idx, scheme_idx, goal_idx (matching sysfs goals/<G>), and the
goal's current_value.  The current value is the one used for the score,
after complement handling.  context_idx is zero, as for the other DAMOS
tracepoints.  The indices let user-space tools associate the value with
the goal configuration they supplied.

Document the tracepoint in the usage guide,
including its fields and current_value units.

Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
Changes from v2:
- Drop metric, target_value, nid and memcg_id. Keep the
  context, scheme and goal indices and current_value; users
  know the dropped values from their settings.
- Use trace_call__damos_quota_goal() under the enabled check,
  as Steven Rostedt suggested.
- Drop the redundant comment and wrap TP_printk.
 Documentation/admin-guide/mm/damon/usage.rst | 37 +++++++++++++++++---
 include/trace/events/damon.h                 | 26 ++++++++++++++
 mm/damon/core.c                              | 19 ++++++++++
 3 files changed, 77 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/mm/damon/usage.rst b/Documentation/admin-guide/mm/damon/usage.rst
index 3258139dc1a9..7a906c3d28b5 100644
--- a/Documentation/admin-guide/mm/damon/usage.rst
+++ b/Documentation/admin-guide/mm/damon/usage.rst
@@ -1077,8 +1077,9 @@ Tracepoints for Monitoring Results
 Users can get the monitoring results via the :ref:`tried_regions
 <sysfs_schemes_tried_regions>`.  The interface is useful for getting a
 snapshot, but it could be inefficient for fully recording all the monitoring
-results.  For the purpose, two trace points, namely ``damon:damon_aggregated``
-and ``damon:damos_before_apply``, are provided.  ``damon:damon_aggregated``
+results.  For the purpose, trace points such as
+``damon:damon_aggregated`` and ``damon:damos_before_apply`` are
+provided.  ``damon:damon_aggregated``
 provides the whole monitoring results, while ``damon:damos_before_apply``
 provides the monitoring results for regions that each DAMON-based Operation
 Scheme (:ref:`DAMOS <damon_design_damos>`) is gonna be applied.  Hence,
@@ -1091,9 +1092,7 @@ While the monitoring is turned on, you could record the tracepoint events and
 show results using tracepoint supporting tools like ``perf``.  For example::
 
     # echo on > kdamonds/0/state
-    # perf record -e damon:damon_aggregated &
-    # sleep 5
-    # kill -9 $(pidof perf)
+    # perf record -a -e damon:damon_aggregated -- sleep 5
     # echo off > kdamonds/0/state
     # perf script
     kdamond.0 46568 [027] 79357.842179: damon:damon_aggregated: target_id=0 nr_regions=11 122509119488-135708762112: 0 864
@@ -1123,3 +1122,31 @@ fields are as usual.  It shows the index of the DAMON context (``ctx_idx=X``)
 of the scheme in the list of the contexts of the context's kdamond, the index
 of the scheme (``scheme_idx=X``) in the list of the schemes of the context, in
 addition to the output of ``damon_aggregated`` tracepoint.
+
+Another tracepoint, ``damon:damos_quota_goal``, reports quota
+goal evaluation for schemes with automatic quota tuning
+goals. It is emitted once per goal each time the scheme's
+quota score is evaluated, for example::
+
+    # perf record -a -e damon:damos_quota_goal -- sleep 5
+    # perf script
+    kdamond.0 46568 [027] 79357.842179: damon:damos_quota_goal: ctx_idx=0 scheme_idx=0 goal_idx=0 current_value=5731
+    [...]
+
+``ctx_idx`` is the index of the DAMON context (currently
+always 0), ``scheme_idx`` is the index of the scheme in the
+context, and ``goal_idx`` is the index of the goal in the
+scheme, matching the ``goals/<G>`` sysfs directory the goal
+was configured through. ``current_value`` is the goal's
+current value as used for the score, after complement
+handling, in the units of the goal's metric: basis points
+for the ``*_bp`` metrics, microseconds for
+``some_mem_psi_us``, and the user-supplied unit for
+``user_input``. Comparing ``current_value`` with the
+goal's configured ``target_value`` over time shows how
+close the goal is to its target and whether a runtime
+change to the goal has settled, which the effective quota
+alone does not show. In particular, the live current value
+of a DAMON-measured metric such as ``node_eligible_mem_bp``
+is not read back through sysfs; ``goals/<G>/current_value``
+only stages ``user_input`` values.
diff --git a/include/trace/events/damon.h b/include/trace/events/damon.h
index 4dfc9467ea4b..adaea64f647c 100644
--- a/include/trace/events/damon.h
+++ b/include/trace/events/damon.h
@@ -74,6 +74,32 @@ TRACE_EVENT(damos_esz,
 			__entry->esz)
 );
 
+TRACE_EVENT(damos_quota_goal,
+
+	TP_PROTO(unsigned int context_idx, unsigned int scheme_idx,
+		unsigned int goal_idx, unsigned long current_value),
+
+	TP_ARGS(context_idx, scheme_idx, goal_idx, current_value),
+
+	TP_STRUCT__entry(
+		__field(unsigned int, context_idx)
+		__field(unsigned int, scheme_idx)
+		__field(unsigned int, goal_idx)
+		__field(unsigned long, current_value)
+	),
+
+	TP_fast_assign(
+		__entry->context_idx = context_idx;
+		__entry->scheme_idx = scheme_idx;
+		__entry->goal_idx = goal_idx;
+		__entry->current_value = current_value;
+	),
+
+	TP_printk("ctx_idx=%u scheme_idx=%u goal_idx=%u current_value=%lu",
+			__entry->context_idx, __entry->scheme_idx,
+			__entry->goal_idx, __entry->current_value)
+);
+
 TRACE_EVENT_CONDITION(damos_before_apply,
 
 	TP_PROTO(unsigned int context_idx, unsigned int scheme_idx,
diff --git a/mm/damon/core.c b/mm/damon/core.c
index 5077eaf32a34..120a91fda46f 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3906,19 +3906,38 @@ static void damos_set_quota_goal_current_value(struct damon_ctx *c,
 		goal->current_value = 0;
 }
 
+static void damos_trace_quota_goal(struct damon_ctx *c, struct damos *s,
+		unsigned int goal_idx, struct damos_quota_goal *goal)
+{
+	unsigned int cidx = 0, sidx = 0;
+	struct damos *siter;
+
+	damon_for_each_scheme(siter, c) {
+		if (siter == s)
+			break;
+		sidx++;
+	}
+	trace_call__damos_quota_goal(cidx, sidx, goal_idx,
+			goal->current_value);
+}
+
 /* Return the highest score since it makes schemes least aggressive */
 static unsigned long damos_quota_score(struct damon_ctx *c, struct damos *s)
 {
 	struct damos_quota_goal *goal;
 	struct damos_quota *quota = &s->quota;
 	unsigned long highest_score = 0;
+	unsigned int goal_idx = 0;
 
 	damos_for_each_quota_goal(goal, quota) {
 		damos_set_quota_goal_current_value(c, s, goal);
+		if (trace_damos_quota_goal_enabled())
+			damos_trace_quota_goal(c, s, goal_idx, goal);
 		highest_score = max(highest_score,
 				damos_ratio_bp_uncapped(
 					goal->current_value,
 					goal->target_value));
+		goal_idx++;
 	}
 
 	return highest_score;
