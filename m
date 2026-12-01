Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796159918;
	b=k1tbBne61SmHoHG7JiMFmFijJxbmzMon2h//53B8IBJDahm3FtBfJK4Z2MB61Z3xIzDX
	 kt3/r4Qq2+Cgq7pPtsvCIUafdn9yEeIH73bFJeVLoBPOdlxx8FpLRYcuRPdAVIC7btZ5v
	 phTUwRsC3g0P3LuoqkSpL0gMlcWeMVHRWXxcGXVtZc7sX73bITWu4QUha8VxX4kWLiKJF
	 bsu1MxaJWJxF8ihk/NOjDAdesM2D+5ejrrL6YDwQyPyc7tpDPV4z3YydBbnQWQw2ZjH/C
	 muMrnW87k76Ng2egyTAwfWyDwCfXKq3UvQ0OhUUX7VrfrNpLtxM7olHCNkt/xcdjWpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rB2IQspTu8n5HFh8WHwY5CJ/lSWyI21zQRM45TxIP+s=;
	b=WHSrxjC7YX9Fjba7+HiRg7h0aEodZBARcuzTtllenBFTkrvE+IE1QGW3l6tXXWtoxI+L
	 ey1cL2wyToGAEVmtYFfo2CGio/WRzUyc0HuQeJSdFtF+SPezT/5asoeeUgggSf1E/raSj
	 c3HAKTqnusAIYyn5OW52eqlui8x787cKG6lu3hEtvKHDHcnsVIfe4E32cMdTCvOKC3NDn
	 pcl+XX88R2spoHXUWqCAYnqIak5Mi1J+9sSyFEr33LZ5UdCbfm6ElIxiukWQa8d07xCVw
	 sCtz+oNHXqMRbyiy/vOjHAxk1AnNv4TDKDRIgH0aMpYZuHWl50xGfcujdDV/o+UpOMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGkn3hzH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B3C1606A320
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B3C1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGkn3hzH
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9214b9e4d74so68581336d6.1
        for <linux-trace-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:18:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796159917; cv=none;
        d=google.com; s=arc-20260327;
        b=e14X2GsZlVv49pVprDZwUq+tNDSYt7wMFpq0aA2VsZEdK7eYghkrZ6/QgMVp71UiZ9
         CxH5+DpBT/VJnhj421+gOeAjd32NMyG6s1eGFKorQJXuTlrTzYfhBE7cSdzsLCRliNe0
         xMLo8Y6GRZADbOcYSbrSjJ8dYiwDSEvoGWzirQx5wxBAj16SzIs9z1ChCTkLjPrUH1PK
         tG1aEdzz9E96fPT2rqMtkN0xWkh9ouhTY7XXGCNVZzFjtkt533tspMw9QiclCJ0x79Az
         lQwXqtlVUK23PMjYNaVC+1tgF4shxAaTjh+QnnSPFya/r8USraD3dqQ6GKYTbnxO1F+8
         ohdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rB2IQspTu8n5HFh8WHwY5CJ/lSWyI21zQRM45TxIP+s=;
        fh=XngOqLsmAKxslJ4nX4MHODDuM1Acy/VCifD+d1fbpRg=;
        b=rrTiLPbaKYGHtEx9IWnDOMZLzPnXIsMw8IfzxAXhwa9XH9tHxJZ8RipiXZLDDA2JH0
         2rXEbJRNuq8aJEIzPwfLkaQGWHkmqJo6u4dXvJCrqeJe2ZbCpjNOtTZQFIicPDFpEH8s
         pOP0leCUQ0J5kjbfjz5C6Wb64IzpxJqAJxIPeN26xnwLZjxQ+Pplvg2ct6uSZnrUt6Jh
         /uT1uwspMZhcwltv5UbhSdEX+BcEt8xoTF5x3z9wsYwrJoHJU6SDK8yBgTuEckQmo01y
         gQVktEqgyV2fNPlaaguALV8z5HSfnnn0DYylOKxlvY35z3O5ZZLjdrgzBdfrRSe0q5G2
         S6CA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796159917; x=1796764717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rB2IQspTu8n5HFh8WHwY5CJ/lSWyI21zQRM45TxIP+s=;
        b=tGkn3hzHIxAdO45ZTufmak0DvKMGj2PvFpa88m4llKDC4AsNJL6uYYZzgDSOK9OoqP
         aRtQlrh/PWEuckNjGwW/koMIBzAjvJUHboIqIW2wj87wHo5ZLFYcPCTriyrAAC7VLjX/
         dSgZEcczHtOGFdDMPsTRX5R1q1NhrCeohOOtGRQrd7LACJe/d35n3Mjnjw+RCqQ9y0sM
         Ds0zIxVzy4MDS4lhs3QVD+CVEVGAQl+/tKtwzsINwFgZew4RHjBAf6jU7qDOYm3/4aTD
         n9ifLM0yukvbip0bEtADppoK48Yhc2bEwdamzJKhbBsL/47bx0kq+4L4xRXawBApYkAT
         rhLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796159917; x=1796764717;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rB2IQspTu8n5HFh8WHwY5CJ/lSWyI21zQRM45TxIP+s=;
        b=je5ml9P5LJ2vuXfpQbRZGt5GFK0nuCfNabKIVenHUY4vjp1JBP+2i5+SSODvnoqwG8
         PWGB7HRkY5iYvfV+p5NY3GiEUJNVEJ35HV9Nd4hfEAmEXkdGBBw9GOL7dFl+nae6qIQt
         yVVJ9JP2ZhxO3YM1nHpnAYmGz4+mRHXol4UzDdlU69rHFaAAFoZOkU68hQFv7QB16Qu3
         N3U5IMmXGCkJ6FfPNiqms+0lYaQS4+vhBeKleV9Wp1tWOEP8ollUv42dN9LDPGDD9gTO
         S8pukjIFHApPMtl+NDpmrRy2hSFBPFVbKkHr3qdlxHRr+tI7KD40Y2W2gJL2uovOo+7T
         e2Rw==
X-Forwarded-Encrypted: i=1; AL+hErExpmyrgqqm1a0LZnSTKr33IcWzjhs2ZfXXMJUF81ssavLE9gG7wwZ369hSEb3l6NmYO32SgjLuwPokwePoPjnvXgw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MJuHAKG+cEXPBNz8nH3O7s4njwGVdsA98pnktLVYw92/2I0wX
	YYxo+5nx0CNhO575JY76P+HK5z/yP8YCVh0njEkhz1CBn9Io1eOd9QgpxL3cVsgO83jBXIDGjYP
	DM6z031Nkac+etUvL4DZ8YWmdJOOK98c=
X-Gm-Gg: AZFdTZf+rogqk/4FWJMXR/9GhF3EvOB7sojdnhDWi5ZkZ2Eo7bpPIc2cEpiX2yaDfv8
	UnrqHvKH0izggbiJuNj9WOH8o4w80fxZFc1ICQePKEKtOsaCTow74G6jCpKGs31A94kn90ocmqk
	0Q7j2H0GiLZSdHreF7XE6QD9ZfxlB0MU+4eFwssGPbAFPfFShwpT59e4fwCOniMJww5cEPYzzhx
	Li5SJu/D/euvZjlKf5wZBU27RTV9XzVvvnQHBF2pI55dQb9hblqVFb+1/gWSRWx/W5Sr1psA2aR
	Tf1H9C5atYat8NoTsiVKrExkzzXM5ep178X4xTWfe6iJX6Gepnevn40SR2rbM+MrXt4zakjwyZy
	2h3z9iCB1VN3h5e+0vhy1NK24xrd8KG/YjlHvmsuxoqtjNkn90xVhopBTALgzNyU+2Z0y7Q2ITZ
	oaWPbspgaUuz6r
X-Received: by 2002:a05:6214:2683:b0:921:9ff4:40e3 with SMTP id
 6a1803df08f44-9219ff443c8mr211287516d6.0.1796159917260; Tue, 01 Dec 2026
 13:18:37 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130122035.1586780-1-dwindsor@gmail.com> <CAEf4BzbBxNWrT+VNwXKFwgjqid9xWACxD1jzwE-=FyOJ9wHVOQ@mail.gmail.com>
In-Reply-To: <CAEf4BzbBxNWrT+VNwXKFwgjqid9xWACxD1jzwE-=FyOJ9wHVOQ@mail.gmail.com>
From: David Windsor <dwindsor@gmail.com>
Date: Tue, 1 Dec 2026 16:18:25 -0500
X-Gm-Features: Aa3M54rGAUpoMuAsR5FJK206L1vFRcegYMEsRi4c4Z2OQ0M4H0dxbS_ph7tq8Yg
Message-ID: <CAEXv5_gS16oSL0BquDyqDe_5kQ=Ypav6URh3mNCAdnzBNf_BsQ@mail.gmail.com>
Subject: Re: [PATCH] uprobes/x86: Recognize user ENDBR64 without kernel IBT
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Cc: peterz@infradead.org, oleg@redhat.com, mhiramat@kernel.org, x86@kernel.org, 
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, 
	hpa@zytor.com, andrii@kernel.org, jolsa@kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:40=E2=80=AFPM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
>
> would anything break if is_endbr() detect endb64 instruction even if
> !HAS_KERNEL_IBT?
>

Shouldn't break anything, AFAICT. Reason I went this way is that if we
update is_endbr(), we'd be doing the check unnecessarily for kprobes,
fprobes and JIT, which will never contain endbr64 if !HAS_KERNEL_IBT.
uprobe case is the only one that can possibly have CFI landing pad
here when !HAS_KERNEL_IBT.

Also is_endbr() checks for poison and endbr32, neither of which are
valid for userspace.

That said, if folks want it in is_endbr(), happy to respin it that way,
