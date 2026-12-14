Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291417;
	b=KScavQfs6p6JXUlONdwVFgFoJiRklFP4Jfv/fL69rsi7f0GI++euGrIjwvTTTRPN3PDr
	 k7ZI6y2GXQk17wgQzT9PZGODWTvslmzfC6kmtLsayn8YwYTWp7SHEVLQt9Vfrfiv4+VvP
	 sN+/aKsrjoW2Vij4fZ5abF8rGpwX9nn+KlA4MQV7kDhgg/z44j9zoPCuVaj5VCqd/HV3m
	 h2LlS/N9QO8VnR/Z9SwqFaz+fGiCImZyv5e+3Jc1mqYIBk3WEhRws4i0EMdCiCUiWVllj
	 hYlSLvogViemENexhIj+96FQFqf16JfJ1FOG1hYQ1cYfvdnVTu342asVv8kVh74nP/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Ecj/2YidUGG/ZHfS+kJmQijT4B3MJwjEOxS41CEGN5Y=;
	b=MQaXisDhJ0NjEb7A+NLQBa0PnaI9eGpMByWjLDcsGAufd2NQSR84OyluEfQ9DxQgaK5X
	 cUcCFzCVtp19vPtOonzrTGulX+h33U0AM/3Kae3RepGWyzd4I/R0a4VzLDBGbcZ6gkfck
	 2o2OTQ0VMbZctvkIuYqTi/FyfcQfnVKAIruIxuliXB0LktFxy7sihtL/DJY8t+BI7OgAg
	 Pcj+D9pO3cmFA6Wmxl5FjnfD+/qZp3UcAF1g5DpQLZB6NhxwGy8ZPHKAgrnsfVd4kuBaW
	 mjzctRv+Z5jvZsDXS0XHJ4scCdxWC9ZH8ox3pL0h+Y790wj1ERjrvO0GL4+sqA3ax5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f9+OspXD;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33750606A33E
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33750606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f9+OspXD
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5ffcf15feso104259c88.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291416; x=1797896216; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ecj/2YidUGG/ZHfS+kJmQijT4B3MJwjEOxS41CEGN5Y=;
        b=f9+OspXD/NdA0WrBydOkh9nRqyUP7YHD+UvJSIheFOubt1ohK7ybQFoIV6foQxasWg
         41wuElKvaQHWtXvoqsr6wvUIFT64O8tIfKwstoJm4xuEcrckft65I5UlA1vB4bzSB2d2
         OflmkEX9oSnVzHu2lSnNFGjhLhARjYS7Un0k0OVHUdJDKt5D1gBatlQ1k8qZncAY+1ch
         SrrZuBqtSs2//ePzZ2ergD0ysAlFL5/lAa1TYizNWbM0aMyCaJIlFHbUk+qJTRMt/RNI
         BPyrRkCSwiZfcv0/VYv6Xitl1JPnOgE3djkLbIjQIiVWywhVFTUSWbwTfspVw4sgNfcG
         IEPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291416; x=1797896216;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ecj/2YidUGG/ZHfS+kJmQijT4B3MJwjEOxS41CEGN5Y=;
        b=w57/i+ulBMM+vROp3hkBqiuWUMpxl8FBQRq3W4C89dZkLUvI8zc6VcNWC0OnPmeJUa
         VTs9LtyQwwEN4WIzDfd4SUf3sVNlNZzE/xgAbFc05CGmVSexBPjhvu0mpT4N4IbPm6Pp
         ngD6Y3RTMLvxPBIzbL0aMAiYKFQA3kz5UEHUGd6HfAt4wT585TE3XDGVtpm5SBsnKqSJ
         i3HsPjn1s524NA3l2B1pJft2kAwD1p3rBEK+Bnp4E7ygXaGSNskUL5oFp9UUSQ/S003R
         f8dIfsH9XcCtuUd++bgrbURYRHKkBmAMswpmPDITtVa60b1KK2ROSv4cG1kFXidRj7Zw
         vVFw==
X-Forwarded-Encrypted: i=1; AL+hErHQegSc0uuIzzT7Q/8Z5I1IxGk9DwKx97gEd2zGHufeiKlijnLs7TQBRFsc4rEy22w8EDpDcOlnGMhE2ZxAlabvooI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+coDqxQ7FhYL2mcbbm4RfDaHnYQwusYIiYrkFKTuaaOLmr6Toz
	byoYGIGbBYa12GntUU1NaMG14R6qzf4SBWmufJ8uQZGAd2nSbnl1h7mtz3tgNYBRJGxui/831IM
	o1zAETJR4zQ==
X-Received: from dlgw15-n1.prod.google.com ([2002:a05:701a:cc8f:10b0:1b6:27c4:9f76])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:d20e:20b0:1b5:39fb:c6ba
 with SMTP id a92af1059eb24-1b783c1abc8mr142774c88.35.1797291415829; Mon, 14
 Dec 2026 15:36:55 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:18 -0800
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
Message-ID: <20261214233628.2800829-6-irogers@google.com>
Subject: [RFC PATCH v4 05/15] unwind_user: Support CFA based on any register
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

From: Jens Remus <jremus@linux.ibm.com>

The minimal DWARF CFI interpreter maps a CFA based on any register
other than SP and FP to DWARF_CFI_CFA_REGISTER with the DWARF register
number in cfa_reg.  On s390, GCC may emit such a CFA in the stack clash
protector, using a scratch register as temporary frame pointer: for
frames larger than a few probe intervals it probes the stack in a loop
in which SP changes by the probe interval on every iteration.

In unwind_user_next_common(), handle UNWIND_USER_CFA_REGISTER by
resolving the base register via unwind_user_get_reg() when
state->regs_valid is set, and adding frame->cfa_off.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
[irogers: rebased onto v4: add UNWIND_USER_CFA_REGISTER and cfa_reg to
 struct unwind_user_frame, translate them in kernel/unwind/user_cfi.c,
 and use add_user_off() for overflow/compat-width checking]
Signed-off-by: Ian Rogers <irogers@google.com>
---
 include/linux/unwind_user_types.h | 6 +++++-
 kernel/unwind/user.c              | 9 +++++++++
 kernel/unwind/user_cfi.c          | 6 ++++--
 3 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/include/linux/unwind_user_types.h b/include/linux/unwind_user_types.h
index 2c0435c90c82..c68e4878f413 100644
--- a/include/linux/unwind_user_types.h
+++ b/include/linux/unwind_user_types.h
@@ -55,6 +55,7 @@ struct unwind_stacktrace {
  * @UNWIND_USER_CFA_FP: CFA = FP + @cfa_off.
  * @UNWIND_USER_CFA_FP_INDIRECT: CFA = *(FP + @cfa_off) (DRAP frame).
  * @UNWIND_USER_CFA_SP_INDIRECT: CFA = *(SP + @cfa_off) (sigframe).
+ * @UNWIND_USER_CFA_REGISTER: CFA = reg(@cfa_reg) + @cfa_off.
  */
 enum unwind_user_cfa_rule {
 	UNWIND_USER_CFA_UNDEFINED = 0,
@@ -62,6 +63,7 @@ enum unwind_user_cfa_rule {
 	UNWIND_USER_CFA_FP,
 	UNWIND_USER_CFA_FP_INDIRECT,
 	UNWIND_USER_CFA_SP_INDIRECT,
+	UNWIND_USER_CFA_REGISTER,
 };
 
 /**
@@ -88,11 +90,12 @@ enum unwind_user_reg_rule {
 
 /**
  * struct unwind_user_frame - Evaluated unwind rule for stepping one user frame
- * @cfa_off: Byte offset added to the CFA base register (SP or FP) to form CFA.
+ * @cfa_off: Byte offset added to the CFA base register to form CFA.
  * @sp_off: Byte offset used to recover SP when @sp_rule is an offset rule.
  * @fp_off: Byte offset used to load saved FP when @fp_rule is an offset rule.
  * @ra_off: Byte offset used to load saved RA when @ra_rule is an offset rule.
  * @cfa_rule: CFA computation mode (&enum unwind_user_cfa_rule).
+ * @cfa_reg: DWARF register number when @cfa_rule is %UNWIND_USER_CFA_REGISTER.
  * @sp_rule: Recovery rule for SP (&enum unwind_user_reg_rule).
  * @sp_reg: DWARF register number holding saved SP when @sp_rule is
  *          %UNWIND_USER_REG_REGISTER.
@@ -110,6 +113,7 @@ struct unwind_user_frame {
 	s32 fp_off;
 	s32 ra_off;
 	u8 cfa_rule;
+	u8 cfa_reg;
 	u8 sp_rule;
 	u8 sp_reg;
 	u8 fp_rule;
diff --git a/kernel/unwind/user.c b/kernel/unwind/user.c
index 23555d599f51..634de5c2a092 100644
--- a/kernel/unwind/user.c
+++ b/kernel/unwind/user.c
@@ -158,6 +158,15 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 		    get_user_word(&cfa, state->fp, frame->cfa_off, state->ws))
 			return -EINVAL;
 		break;
+	case UNWIND_USER_CFA_REGISTER: {
+		unsigned long reg;
+
+		if (!state->regs_valid ||
+		    unwind_user_get_reg(state, &reg, frame->cfa_reg) ||
+		    !add_user_off(reg, frame->cfa_off, state->ws, &cfa))
+			return -EINVAL;
+		break;
+	}
 	default:
 		return -EINVAL;
 	}
diff --git a/kernel/unwind/user_cfi.c b/kernel/unwind/user_cfi.c
index 31c74f408193..7de39771772e 100644
--- a/kernel/unwind/user_cfi.c
+++ b/kernel/unwind/user_cfi.c
@@ -451,6 +451,8 @@ static enum unwind_user_cfa_rule cfi_to_user_cfa_rule(u8 cfa_rule)
 		return UNWIND_USER_CFA_FP_INDIRECT;
 	case DWARF_CFI_CFA_SP_INDIRECT:
 		return UNWIND_USER_CFA_SP_INDIRECT;
+	case DWARF_CFI_CFA_REGISTER:
+		return UNWIND_USER_CFA_REGISTER;
 	default:
 		return UNWIND_USER_CFA_UNDEFINED;
 	}
@@ -560,13 +562,12 @@ int unwind_user_next_cfi(struct unwind_user_state *state,
 
 	/*
 	 * Reject unsupported CFA, SP, and RA rules so callers may fall back to
-	 * FP. Register rules for SP, FP, and RA are forwarded to
+	 * FP. Register-based CFA and SP/FP/RA register rules are forwarded to
 	 * unwind_user_next_common(), which resolves them via
 	 * unwind_user_get_reg() when state->regs_valid is set (and degrades
 	 * unresolvable FP register rules to fp = 0).
 	 */
 	if (row.cfa_rule == DWARF_CFI_CFA_UNDEFINED ||
-	    row.cfa_rule == DWARF_CFI_CFA_REGISTER ||
 	    row.sp_rule == DWARF_CFI_RULE_UNDEFINED ||
 	    row.ra_rule == DWARF_CFI_RULE_VAL_OFFSET)
 		return -EINVAL;
@@ -577,6 +578,7 @@ int unwind_user_next_cfi(struct unwind_user_state *state,
 		.fp_off		= row.fp_off,
 		.ra_off		= row.ra_off,
 		.cfa_rule	= cfi_to_user_cfa_rule(row.cfa_rule),
+		.cfa_reg	= row.cfa_reg,
 		.sp_rule	= cfi_to_user_reg_rule(row.sp_rule),
 		.sp_reg		= row.sp_reg,
 		.fp_rule	= cfi_to_user_reg_rule(row.fp_rule),
-- 
2.56.1.987.g2ec0ab4260-goog

