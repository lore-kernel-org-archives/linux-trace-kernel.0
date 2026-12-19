Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641907;
	b=0SHzxccgk1vc6rIWRQP/a20UGOv/SvlEsT6ev4DeOKd/oI0r4zQYGjIReYOqSpsw2YZO
	 TaPFd1xOWZaJ+KD6UD0aPA4QYC3LVNVb+cWKwkNKAD/J03xb75oRt+79vpa/xTAExklgJ
	 ATqIoQant4kcufFqnlkRzBG8+YMM7tiUO2DXejjxNFHD8m8KGSjR2DgyJ6R0xb0RIN2I1
	 M6jF6EyrBF8VkAeGaRmqxTJDxCGycE5cKxKD3zN3T7M6BebolfY2x1BD1MNXnjr/iIIQs
	 CVG9Q5rNVlGmWw4EHqBujhhU05ZieAcQApE6tOv4uravIPthyHe2gP3VNq+O5f17kyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1grDxSAXZTa+8jWlArbdLkRyNdLajkzB+pw2iuGVrPI=;
	b=0+RrC7U1WxV6NiymEdVal1dq5fsW9UGyRxA0jor8HvQPaBqHpoZDCt3W47rXCGYWInXy
	 QzqBzvE+WHSsyDFDASCX/mLXtH8J/tfNjCDCcH5S2Nj9Tmeov33H4YWkR8J2Vdl2ZClGS
	 KyqLbEq4qkd8S3ciRVQ9tKzsmIgj6Xt6gNe6i+1Rh+bx5BVwesvLlOp7GCxtAsgq0eejU
	 Exx2ifrCAeHG2pUDjhVUkj6cvRPxvaYabxhbYT3YVdM6BChgY7hDaOZfaNt+Dcj3E99qH
	 W0jJYYwCv39TXea4F/u1QZ3Fwa2fB6dyZzZMlMhikV71UJmHZo1QQEB6teP3j1049Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lnEBM52/";
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C11A0606A32E
	for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C11A0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lnEBM52/
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5365f9a04c5so30034421cf.1
        for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797641906; x=1798246706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1grDxSAXZTa+8jWlArbdLkRyNdLajkzB+pw2iuGVrPI=;
        b=lnEBM52/gBcJLbFxQrzqpvTRewzt5ak8W+P/nT0Mf45V9IoGbPwSGPSfi0jcyav2xY
         kOG2VS8bu5RBUQ5nnJkai4e84BNTL0cwsUnph/nGrlIbBuHNIb2raRXIKEvZSlJoAN0H
         wbkLEo9iR1zwi/FzpgUmN8ZlIsnINm/RA+rX5x8GSZy1tzRN2za6PLyEzIpgx2Vgn5ZZ
         fovCZwQU8egqlk4/NWV7CV7VoGvWkgom2J5hGcHLeIhKtN+kshOqrTDYrNtFwEgq/I+D
         g3OPG95t4gHLh2kMUj8BJg4ZHBy2kT+GvEypYvZVKDWi1jhGpRFT0xeZaPwXftX4RSaK
         BIdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797641906; x=1798246706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1grDxSAXZTa+8jWlArbdLkRyNdLajkzB+pw2iuGVrPI=;
        b=rV99XXwtQ/qZUS4fADn8SxdDuAh2HqkcmP9z5SrzVc26Uc0lnc5VZ7Vz7DpN/lEm9i
         W9Ty0rkmI8itDNKAf80MM+KrEnej+GbZTY1O+92qqc6I+YfJndIS3mLepyAkgUVwIxJc
         2emRcEj1Vdd/Rz7mGqXlJ6LcT1/15TRcSXEDgPQAeF0PNaA3evGNWDb9t1P/rgGRlK/W
         R21jXFEQgeyQryGryLuIBGJaRmUAYjazPRG5dDRD3kJb0vg00nfmFb4a5H9mIyGrZ97A
         ToAWLZcpuBrDQnxeWvrnW0Q/KE5+qHya2ksT9NFlCVj2whmIZqOeFlaq71+jA2lMLApb
         1sqw==
X-Forwarded-Encrypted: i=1; AL+hErEVr+plDPKQdcFFjtqJbOYVq3gI39XZ/KFYTSsrtQGtycIrAX+m4FqfGx52Ap1Sv8EEXr0UBnQwfv5U4E7Z7qePc2I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcTRkXRnr6D8Od6t4nqTwYC0ndbEyE5W9nUAhBJVFdkpPrZfBy
	7DLfgmeKdo5x5V66Q/b2EAlxTzLcRAF6siB8ELMZwXHEAIKe0PYdgb5H
X-Gm-Gg: AZFdTZfQvLZP0jjrQn89xJnwA620od+ZsF2oSPYy6NMEA934q7EkdEV86gKVnT/wiRe
	mWkGIWnMxCZQDebtIKJQ47pWMRrGeAn5MkkhKk3OXsdN5lkPpexvCVH1xtrU5OugHNuKKh/zJFy
	s67h8k2glXM039lSrtjW0Uc9H5xHEXL3v+D8dGGqMueBEZBy49tsH+zFY+ut/0r5DEcCpSix+F8
	fbY4ebtGCNYOV+ep+yxhPbeNhfgmTbeGHuErAxRmboTI6lhrqlju9lq29fp5iMO/hes1YpcQ0vY
	MxaNI/EVgWhH1IazEBrytdFJyjx6+X+UUhzm36sIILX6hvRwWgopv3woafWfjBDr0DVTpEmaZg+
	oWVuMo2qHU1+x4RlsXaeMIUWOID9UIRFiHjJkTgIIwvGryk9WCSQpxsNsXtX/Y5cMPDhHtLY1N/
	pSAoB4zUVFwjmFmvOp7rNgxMcW7CX9h0gY2z8UZakghK9NyQoH8liQJ3lgzVOxrSz4NuGV33+vX
	TcrFVxaZPzibCYRl1CkUyySSaaLmRWHYjkFT4Ytl1tHPvP3myGFEhwrTMpED7lnoyLq2fdDOn4V
	e9w+bUuJgm3vNCCjJcHn0Mx3eLkjaESvbnfFrmkXQaYmAZqpVz65NncAgHSVme9DZFq7oO9Ebdz
	hb19SEdJdj6vhRCfoMwjoZS+CQ/+7NU0DbqH7QF74DYijpTM7JHhSlfEnSuQK/F9A/ayf3wyerz
	mEEA==
X-Received: by 2002:a05:622a:1a8b:b0:536:e29:e774 with SMTP id d75a77b69052e-5606a6e39cfmr4712031cf.77.1797641905652;
        Fri, 18 Dec 2026 16:58:25 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63b11dsm2372961cf.7.2026.12.18.16.58.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 16:58:25 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	Jiri Olsa <jolsa@kernel.org>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexei Starovoitov <ast@kernel.org>,
	"H. Peter Anvin" <hpa@zytor.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] x86/fgraph: Fix the unwind hint at the end of return_to_handler()
Date: Fri, 18 Dec 2026 16:58:19 -0800
Message-Id: <20261219005819.91310-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261119125309.75c417b7@gandalf.local.home>
References: <20261118235023.14978-1-evanfengff@gmail.com> <20261119125309.75c417b7@gandalf.local.home>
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

On Thu, 19 Nov 2026 12:53:09 -0500 Steven Rostedt <rostedt@goodmis.org> wrote:

> Peter, can you take this?

Hi Peter,

A gentle ping on this one.  It still applies to tip/master
(bd13f4a87917).

Thanks,
Yifan
