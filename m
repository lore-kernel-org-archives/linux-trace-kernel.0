Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831492;
	b=WX05U/HrEZCicPqSdDUIRqa+p5vHg3vYi9AUJaL6pznib8F9A76l3ipUdKu1mcJNwZ7c
	 A+Ukv5r0g99zFoWulLZRRIEcc8OOyVKTmKp89d76a93zmGxXmihwA1KFyK0Gr+6KsGyxL
	 Zb2q40f9yXL9kKRp8Sn1FsWylatZPMnwt4Lw8PypmOeeaJrXR2DF7yzBfNWUxDPLh/OXM
	 ifFS48WglIqp95ypGoEcU8HK/CQSb/PwrddnVTGMJk73TZxuhVD1NHUQTKYphtfJiNV/3
	 OJkR4SN+pbv2qPmU1v1aQx38jTQ6c70RM6gqQr4yBjdtisKmGa8kSNMH7aTK2QpqoRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831492;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OKIOXPoxgIJPns9GqiB1JiqPeNDQMhfBpITqrCHHzzg=;
	b=bpbby1UDXJkBIlay6VTMtf9RoxNj4CaMyo4OgLh5zwEoNAlzjXc0YrGbdZKNM2hUFoOY
	 kgh0jZR4n2RbdhAJhpLT53svMZZSmLqYZqhW+u0IjMZJm1cCfAmTwIThBYDpEpeib+o7b
	 iSzZG1erT2jq/sWFtKIOzkA7Bm3Cz7xlrmFFwxeJJfNtpQ/tyKli/opFpqeLHcQBs2MZM
	 xqDbQ8y01mzQb3DnE/y4ZVolCngs1vYlBML71ePTbmR+cUUCnj+hb93zgFVLPkdBu32T0
	 LmWy3sS35eXT8i7QfLNylRDVQFr7yPi/UZh+PhiiWbApxZbA6O1zVIrQEk+4fq0qIbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CXFITqf+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B90606A33F;
	Wed,  9 Dec 2026 15:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CXFITqf+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B54031F00936;
	Wed,  9 Dec 2026 15:51:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831491;
	bh=OKIOXPoxgIJPns9GqiB1JiqPeNDQMhfBpITqrCHHzzg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CXFITqf+RgQlZSf0io4k9sUYIPLpWOyP2lKlRDK8fghtF3pAxD/o37atMq+2HmLWN
	 aRv/FGTqDNr976uGsAb61Zw2F6RIfrBeRIoj9IZGpa9ulHny5PfXCIUAoBxGvC0Mpu
	 ZfuYA8eq+W3fD1oqGEvtNy48+F+UyHDzBSnFiIlll8jaBWb5pGODGxqubhmCAyOoIi
	 uoPA4iWQI4+MpiYHbexueAnSfv4WFt3gLEwE64q74ezzKHoJlDXMheVtLP9u7xk4Nl
	 s6BCRPSCJGJLPRQZfxEDCUesnmsw147dYbW7kJGuDyGyFRJ021eDLr3RDRXzepR9kW
	 K+GJOOZR53FeQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, "Steven Rostedt" <rostedt@goodmis.org>
Subject: [PATCH v2 3/4] kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed
Date: Thu, 10 Dec 2026 00:51:29 +0900
Message-ID: <20261209133028.65491-4-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261209133028.65491-1-mhiramat@kernel.org>
References: <20261209133028.65491-1-mhiramat@kernel.org>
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
true, and gating only arm_kprobe(p) on !kprobes_all_disarmed. Also
guard opt_pre_handler() with READ_ONCE(kprobes_all_disarmed) (paired
with WRITE_ONCE() updates) so an optprobe still sitting on
unoptimizing_list cannot invoke handlers while kprobes are globally
disarmed.

Fixes: afd66255b9a4 ("kprobes: Introduce kprobes jump optimization")
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v2:
 - Check unlikely(READ_ONCE(kprobes_all_disarmed)) in opt_pre_handler()
   and pair with WRITE_ONCE() updates.

 kernel/kprobes.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index e1d5cdee84be..231ac792264e 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -429,6 +429,9 @@ void opt_pre_handler(struct kprobe *p, struct pt_regs *regs)
 {
 	struct kprobe *kp;
 
+	if (unlikely(READ_ONCE(kprobes_all_disarmed)))
+		return;
+
 	list_for_each_entry_rcu(kp, &p->list, list) {
 		if (kp->pre_handler && likely(!kprobe_disabled(kp))) {
 			set_kprobe_instance(kp);
@@ -2872,13 +2875,15 @@ int enable_kprobe(struct kprobe *kp)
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
@@ -3169,7 +3174,7 @@ static int __init init_kprobes(void)
 	}
 
 	/* By default, kprobes are armed */
-	kprobes_all_disarmed = false;
+	WRITE_ONCE(kprobes_all_disarmed, false);
 
 	/* Initialize the optimization infrastructure */
 	init_optprobe();
@@ -3345,7 +3350,7 @@ static int arm_all_kprobes(void)
 	 * kprobes_all_disarmed, so set kprobes_all_disarmed before
 	 * arm_kprobe.
 	 */
-	kprobes_all_disarmed = false;
+	WRITE_ONCE(kprobes_all_disarmed, false);
 	/* Arming kprobes doesn't optimize kprobe itself */
 	for (i = 0; i < KPROBE_TABLE_SIZE; i++) {
 		head = &kprobe_table[i];
@@ -3384,7 +3389,7 @@ static int disarm_all_kprobes(void)
 	if (kprobes_all_disarmed)
 		return 0;
 
-	kprobes_all_disarmed = true;
+	WRITE_ONCE(kprobes_all_disarmed, true);
 
 	for (i = 0; i < KPROBE_TABLE_SIZE; i++) {
 		head = &kprobe_table[i];
-- 
2.43.0

