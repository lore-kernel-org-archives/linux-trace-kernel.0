Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230463;
	b=mhQGIC9ro5j0Sbfvk3YJ+6Y5VBQP2kjpvMs41Usv9gJMJgoU4wszKq9mG5ExCE3ZTEbv
	 E71oB2L1JPHFydtwCcviymD2cRPxUhQNx7dpKt9YLW8HvuL7c5LgWDSN526IzPWLfxIoY
	 QOGhZVXvDkPx1c8/L06zs3jlXrxrue8fmXuQGqQg61eY7Xlpt03K+rIVdOWn91ZXQNixU
	 heibskKPUoH6tMSwFWIS0ZdgqNzUD8HmKfb3JX3Gtly/DJqfjzWasHSwHUQC7ky9n2F0d
	 n0faGuQ3nmzF8HqJCXat4wzDfOOs7tcF/4nTBQOT7A506BWJ6iHm/MKfRRh9/E9pEnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
	b=vfd9pBpLEcRsXbx5nEjKn1K0YhXlyq4R7sTLAycRHYAzd8ZocNDL2woTTnk+aXusIeIm
	 MwcnGB8XicL8F/5nc9bcMhn3/QUNndnyaxvKjqZsSa/RwA9A76Kv/mzq+Kqkvq2sbgIW0
	 TN94FWxk75We8KIjA6M6GqmKU0UEOrE83gCXP9DjjlsB7HfTIu2+kSnqdEd5rWYTESpmH
	 NRiqrdFIY/ERf04UcB04EyuIb3s/WV0TA18AzrGz+8F1c94cddcCU7npY/Z9ela7AabE6
	 GWm/eN18XNoZNB/dnB6Fnb2C+uX/3euJdFMhHiTXNSuiczthh4PGXEUwcFpIL9va4Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh9PnY1a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EC3606A332
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7EC3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh9PnY1a
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5198302d38so1422189366b.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:54:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230461; cv=none;
        d=google.com; s=arc-20260327;
        b=S43DXKks/dtXoIIscxXy0NIamd21POtmKduCt1bNhqAvSWACEFb0bxMlD+9sUkaP2o
         JLrGm8wIAbLIOa+btyl/ZLcEZJvP2Mv8UG4ufVuUxK7qIj15maX4Y7yXdBHttoz0nFPJ
         fqQ10MZjHMuC7lBm+Ze1ZSGy6I5fq8K5CHMJaNMkVrqcGFdi7+B2TrOWT+jy8eOuL0pq
         Ppyr/u9GZx5quxOV5n1gpG69c0qm4hqJYxDSi3qJQiluUQNmmnVPlRhYknPTP36zJWPs
         pgRe6+5vGaYnt96aFp+PMD0sjn9U2kbcrc0B8h3HWsdSMKVE7xOZhci7+OWdhOZ9Zj18
         yKgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        fh=WHQak4CgOTSEnVRftoJ6zlP91FUEfSkIeLrgyV9NN38=;
        b=CLBMsiiS/v/yys9+l82+ToEfHpHMi9GLhsk3gzeyTw8xbiZEGg1PtHnbI6/IW4LSlc
         5wQbZZydEZi477lDROraItLsyEs8/8gamLnNk3nkOHYvZOKFc2qIrITdMVvRi1SopsUO
         3m615CcSjVYs7d9o9s/C460dlotv9Qcq29CncmQfcVD7VeKQdG1ikoio/gQcLespmoJA
         sYkjUJQYgvgUQY8NL0Dt8Ir8aWt1TYAy5PKxvOxFjx0vUi8raf9wfGtQlweBZDMagh3L
         E9ESuw5saevlvC4EuVX+Ni+Tfqs4In37wu/bPkspKypeVG0foTbedltmod5kq0NMO741
         CnZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796230461; x=1796835261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=Fh9PnY1agGqTe7MCnQ2gLpY2lsXyBlmDbX8iZ5xiWhzD2YxpHQ+Gr1TWCjI18zUgcL
         ZiqhGqJn3U80lDl4S/3oz+3b1BvN3CoXGUlxYBG3qqSyhCC2l2biI5TuGCel5Dkcg+v2
         q6NKzFT9CzU3T7ytD64nKJh1HBY5d9tieb7Chn7uZDkItO2DByc5gDnrW5KkoQtVPTj4
         sc1kpk/0Hurn16cGjebmp1PpbIYuqZaYK2vJ7Lbedaaqk6ye8ToOAn2jlpRmuTigyQIE
         5UZcp5HXmmVNhmacMBHOE41BpEZCsLETFBexx28FmOgFmA45+jw7SU7RuTHO2T+TL1vx
         cllA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230461; x=1796835261;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=woRXEVmIWM4H4fRuqWFydhNsKMgZD188/VzOp2sNwxubxDG3VoPRQQQNYF5RuKAPRa
         CrPDhDbM3ih4M6Vq4Qa7UQqog4w1FJCKW5liwsH59mCj73pT5bhwXHpIQWRRPaiWGcpw
         /WXXoR8G98Art2CJKr5KsovrirSkd7Uxvey49qnekIFK4EYUMpOs+W0igzSTB3xGXPpA
         PWybUcK/ron0vcQi9aLnJwn9Vtsp7XKMKCV1lacfxjjRkmNIU46IkO1IyyO8uwvbUhEK
         KIoTAFpu+0e18D7MzZpCR6MlcIjcujRXUwxsImSC7U5ECUUv6+nqN15AqRqgWHqxyADQ
         eWVA==
X-Forwarded-Encrypted: i=1; AL+hErEURMrnygzUD4YI9pIqSy4kAj5DHjnBKorRJtg0X5vwT/hTCIoz5mHkP7vtIeX3UTn9rVf7JZHcBDdN+eEMmj+YQmc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DHG1CqBsqGw4I8tnr+FXRPiKAa7VGcp1NHfNrNZG4f44ZGn6A
	IxuEScgFUOc72hzHbs9KvXQSgbUSn53keRx2Wj7gSx6nC2+l6h7hfH/zP0F4qVHdkMyhgAgMQUw
	COx4PyBx8Ote2qnJzSdBqlaXrChNnPzLVlgCcvOSD
X-Gm-Gg: AZFdTZeht9Eee94SXi7I9jF699paKR9pJdiK6hNDRa2zu8oCyRoj6+HvWvZ1Te8pYb3
	jwnHwtvWCAUK0X/8Sg3LljuRaAYpZUYUTmGUNY5dqB0TT3A316LUGFsNxQFYxfxt7Jw0D4F8c8a
	8QKA/QqDz6UiyDaFt/ibC78C+w6InyIDbo5Uienh3yrUAZrvDcXd3JUvJ/HeIidti0JGwljEjmP
	QIZ5T++mH8rg3kwTPpGd4Kx2J+Ft2MBQT1s7eAytVg2nL8gyK39dGUcY6OzuCiKMkjvv7E5X9f+
	Y8/I7zg2SFWM183kIU4z9f98HjMGlS9SIq1R6992WcmaLMXTxd8I3WU2PzvTTANTp/RKsMO8mmW
	pIiouxXw/77gmRnJh1B2Q+MFDnz3dEz5OGoFXRc+BvqOpMr23gytuhghCRpSvjSWs2kMNW8Pu1Y
	84HOA2FfF71jloK90iP2T1Q4cPaWiJzN303iREhQ4aMq/vj/s97OE5Ep7xr2WovWngzkN4ayBIt
	G4zcmOa
X-Received: by 2002:a17:907:1c9d:b0:c37:8c7c:a840 with SMTP id
 a640c23a62f3a-c513a80fcb0mr3314090266b.18.1796230460752; Wed, 02 Dec 2026
 08:54:20 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-12-jthoughton@google.com> <20261202123552.32c99eef@pumpkin>
In-Reply-To: <20261202123552.32c99eef@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:53:43 -0500
X-Gm-Features: Aa3M54oaSUdvU3ORwDXYhZM02sfNqOfdf7zkNs5FPIhx_h14qA-r7HN_U7R9g0g
Message-ID: <CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user accesses
 without an mm
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 7:36=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  2 Dec 2026 02:39:18 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > With masked user access (x86-64 and powerpc), mask_user_address() and
> > masked_user_*_access_begin() take the place of access_ok(), so the
> > NULL current->mm check that the previous patch added to access_ok()
> > doesn't cover these paths.
>
> Ugg...
> This adds a conditional branch to hot code paths that are pretty much
> carefully arranged to not contain one.
>
> The WARN_ON_ONCE() also add inline bloat (more so on some architectures
> than others).
> (The same is true for the previous patch.)
>
> Adding tests to the unusual call paths is one thing, but not to the
> normal paths which always run in the context of a system call for a
> normal user process.

Thanks David, yeah I think I'll put the checks back into the copying
routines and leave them out of access_ok() and the masking routines.
Christophe and Dave had similar concerns[1].

The WARN_ON_ONCE() bloat is real but doesn't seem that high; I
measured it[2]. Let me know if those results concern you.

Thanks for the feedback!

[1] https://lore.kernel.org/kvm/b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.=
com/
[2] https://lore.kernel.org/kvm/CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBiD4=
-AcysFkw@mail.gmail.com/
