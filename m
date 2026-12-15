Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341461;
	b=R0GqgXd3S22eKEdnjt+9anfg0gQHgaxgPbW6lOx/EzPUYBm2jleacVv55keWhygJ1aIC
	 /jPHL6JPVKmfM5yAI9Jrmuf7FlNO4kvnxjpr69F9exN8LsBRMy19isbXtMlBtgR1po1I3
	 ZevOELbZ1Y4CNfcJviRtxtweZRWri7qKXorLY7xgfWC3PcnOwIQGq2z3JNr4XzPuUs60P
	 8+/vjN9PppUqCBFNDmT28R4a+sjmYPPkQrJxFA54vEArOg37njufA0QarCtj/OzW+ThYg
	 02is20HOjrMbd4MhatItrX8IrjyLpDvm1mSfSgfnyg5QIKSMDeVapFxptPggL1E6vFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gC8S8XlkDj7vjxKPSEEkEeTJfyZ7WQBZUwf1PnjvB/0=;
	b=KakFeg68u8JXCWMLtoAtREVTpxVdP57AEIFgBDt5bsFt9X/mRem3E9MyE05MOi1sOh3P
	 DBIPNTNrkfNz5TERN0orLwYK5BtG2NlpR6WAxYmA9TpGIxJM5H/xOYp2EQjCTUnyvFrSv
	 59Pr7yzdox1rYkxj3ulv0Cx2b4Lycmn0xkluYwVEG0okdjjnPNb+YOzZDSxj0E69cjwv8
	 gimZXySsJe3/yZjynxbYfkhUBftJ37EjX6VMrD4pmqevb/SgJ7d7+3GaUNKoZGDUtQb1x
	 RWkw0PGSKBadUvkjIBKeg3/1g98rdOg8XFmBeFBkoVxQH81JwpVQcQsI+CpiSC6z4kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kc8994lT;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF07606A321
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FF07606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kc8994lT
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c50f64df7fso604234e87.3
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:31:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797341459; x=1797946259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gC8S8XlkDj7vjxKPSEEkEeTJfyZ7WQBZUwf1PnjvB/0=;
        b=kc8994lTKBg89TzGMbHBV0K41MLQaKtOahSZjMFveuD6AVjmKtvT/8eaRlJ32rXqyt
         aD6FXRIk9QtCQahtdFvV0NJAZH7ZQmIWZA+/P/bRRy0XoqDHCwXWn1k5Yph/NwgCTDni
         oXkfVphmwvHtHlzkr6ZSASSO3KWQl7fYk4uLEOMyKACwps1EmknZ7BpNmsdS0Ws3kgoC
         4+j6Tm7JU4UfGMztBvd/79ykljHtDS5cv3XAWtiuDP9+1R7rwGKCMNcpIz+SAvfXTkN8
         t+P5hgAk64wkP/m1kENYMePjyXnGzuve2JqhE+AVtfMa0YsubTDeMic1+gEner83XFIU
         V/2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341459; x=1797946259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gC8S8XlkDj7vjxKPSEEkEeTJfyZ7WQBZUwf1PnjvB/0=;
        b=LALB2iKo6zcGhfw39sB5xkXin2qaES0M2DGB3jXuhfEFvrFhZmCkbLRI6J33iJKyx7
         A49OTjxz1vIao6Mwo6AfE+jWHtEhXq0g2Ek9SBulmeKr5uPOamcHlq6HziWlBX1uMQx/
         IhleCenW1J77QlfxR8EMv6Es8+wlWWwCEKuUGb+A6uL/RVqXToLE2B8gpw26HUccwyHr
         6oMjUD1zK/3ZfnLTbPFsv2jbY+oRWVlIfGJmY45q2ZTTmsa+OG5olXK752aax77OjctB
         7YpRH+XF3REqRAqOa+ottk8upEBOUi2W69TqDtkL1WatAJu1kus5wZlK9xV3F+FrQFhL
         AS4g==
X-Forwarded-Encrypted: i=1; AL+hErH3sjmLyC+ETQhB4KwnWbSdfnVuapzf9VbCe8UV0F3c50wwqSxN2AGCiQk+rek0tTltCQohhNa7Pj+NsNobEoI9G7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uELAoeyhdY0JEm1xq/+NeQWgy1wHkYxrZBxDUMY+xnvIiO67nDd
	yzJkrc3cYOv7Wd7lTr0xon+UB6RcEPJk0Ov31nN0B3kS0jB1bEoBoo62gX++GQ/M
X-Gm-Gg: AZFdTZeFFaDPcFIC3y1jn7Aof+DDFeHw9OBWvvsbrKAC41dBUEkRQYP3xSIo1iS5GjN
	K6f9MLGG19M3OyioNytVs0nwnZ3BS7I8Bn2nkZxYRpaErl3265C/6gWvFOb5QwTPZz4bfuMc0d3
	NlCe9Y0J7gu4qAT460kd1v4Go0Gs5ySCkmeyeu3Q5tmeo1YzAfNdv9VMdmFjozQMnLoSWrSQavF
	+Qi7Zr1ceoRkRuD7S1xn+YS+TjxsiqhPPm3uSiY7HFqmRr2/uYgZintpMdmne5wCLm/uBPtwDg9
	zBhqUB/Gks0wYQQTu4NJ8EqF8aRqslgXyx5jt0qf7IoQvtQjVRoLI/Y9x7KnQobM2ewPNm8SPxX
	bJZ2vDbDPlLzkYMljUJG6Ejps9bmtS2TX2HezqASMyi+x6cIbsXUNwjV86P1D/0lmHgoW1zO64a
	AamBYy3JOpSQcR5B9gdUQM3N5jBMjAoXepQaGO9g8kys3QTGvY/ejC1xcAdUD0Kfn+ZNA7wFFsI
	+9ImhmvTFqCl7XBqaAGY3twV7f6rVUHscnf4n3cJyafZBMIUFo4NVY0dQhmYtTwPDdXFgdLF7Vn
	il3fxGUtYAy/8HDMyZhSMyX958xbAD9m2Zx3ZvBQ9KHiRh3GUMqI53b1VXkPP/JjPtAKuSRStWw
	8FMxBProylheeOuhOLZ5zMA==
X-Received: by 2002:a05:6512:4024:b0:5c1:ad16:20fe with SMTP id 2adb3069b0e04-5c518979e6bmr2558682e87.46.1797341459072;
        Tue, 15 Dec 2026 05:30:59 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040bc67sm464537e87.50.2026.12.15.05.30.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 05:30:58 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: probes: Reset BTYPE when simulating an instruction
Date: Tue, 15 Dec 2026 14:30:51 +0100
Message-ID: <20261215133053.12464-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-270444@kernel.org>
References: <20261215104727.74721-1-od.bjerke@gmail.com> <sashiko-outbox-270444@kernel.org>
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

On Tue, 15 Dec 2026 11:00:44 +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: Medium]
> Should update_pc() be marked __always_inline or __kprobes?
>
> Plain inline does not force inlining, so under -Os or instrumentation the
> compiler can emit an out-of-line copy into probeable .text.
[...]

Not new: the handlers already called instruction_pointer_set(), which
update_pc() still does, and simulate_ret() calls get_x_reg(). Both are
plain static inline, so marking update_pc() alone wouldn't close it.
If they need __always_inline, that's a separate change.

> [Severity: Low]
> Can unconditionally clearing PSR_BTYPE_MASK here turn a probed simulated
> instruction on a guarded page into a synthetic BTI landing pad?
[...]

Yes, BRK is compatible with any BTYPE (on hardware, a BR to a guarded
BRK traps). That isn't new, though: a stepped instruction runs in the
XOL slot, which isn't guarded, and simulate_nop() has cleared BTYPE via
arm64_skip_faulting_instruction() since commit ac4ad5c09b34 ("arm64:
insn: Simulate nop instruction for better uprobe performance"). This
patch makes the other handlers match.

> [Severity: Low]
> Should simulate_br_blr() set PSTATE.BTYPE instead of clearing it when
> system_supports_bti() is true?
[...]
> Because simulate_br_blr() already decodes xn and distinguishes BLR from BR,
> it could set PSR_BTYPE_C for BLR (matching setup_return() in signal.c),
> PSR_BTYPE_JC for BR x16/x17, and PSR_BTYPE_J for other BR registers.

Not as suggested: a BR in an unguarded page sets PSR_BTYPE_JC whatever
the register, so PSR_BTYPE_J would make an indirect tail call from code
built without BTI into a BTI library get SIGILL. Nor does this patch
drop a check: the stale BTYPE is normally 0b00, as the BR is reached in
sequence.

Thanks,
Odin
