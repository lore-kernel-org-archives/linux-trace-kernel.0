Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679658;
	b=UueRzOCBhfqEBznVoWoJaMY3LbfWzBe3xptrkIH1HJ6G2RzL6VRfch4qll+m+o+csY2i
	 33x57CcfmzBagWKShLR813C9pKbsNnrB9grwH7jJupc8/JHZBrCbglXpRJLxbmFKrwi/i
	 lvTHV3gBTQmXLRaqyhYPLN5osINOJIx5qTpsAXUzOKHJ7/lUI5ud2sfusIFKmbaAviXiH
	 ymUHHZE0k5GEBhP2cvylhl71q53H2XMxEA3ZYEVxENr665Gxpt1VaggaWdl2RwlAc48PT
	 cOaeL3L50/OBwr/maP+owOnwFg/u+SSBeZEgOJnybWKXkeLF4hJcUXhKVFmjM/mOEbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679658;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=DjxpCl98vyypv7Kf/S92x3HFUEaO7GTVjAr/Yw84t2w=;
	b=Pox68FJixd/kt1+DG2zmy4+aXB8DGs+Q/EcMqkxN4/vl7ml10XEZfMNWCQaq0f/pIl2g
	 uEO+Qw0IU078mC6UTOd4hwP4A1pUF39o8QbHeWvmJ7NB9RW0e3weSipZVz4q8/2fBW2GD
	 dezmeVgya30CDEuOoTMwQ0QDdkn5LzGmjMkn+DZLDG+1RFy5PiTuDFNaPwR9I+vPiKK42
	 AZzx0KEFSwcEtBCck+ISVybJaeJrtSaTkZxDk/Ys6+LHDnkSUF0b1Lh9YmathSz/Y57YL
	 1Rpa135+RxGPatXbB/WdUEtZy2IHuxAkZ/1A74nHFnduombK6onSIBj4NfjCwx8st/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ydt2XgOP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC7B606A336;
	Mon,  7 Dec 2026 21:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ydt2XgOP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DD711F00936;
	Mon,  7 Dec 2026 21:40:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679658;
	bh=DjxpCl98vyypv7Kf/S92x3HFUEaO7GTVjAr/Yw84t2w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ydt2XgOPnSxmBweAPmb3c5djxIxVaok6tsHeCOPg/6Gt62z9AhfeRzfMYJdsL8NET
	 3H8MOiOYMYtYjJrywXnWmsxAWQDR6RxdeKWd4Tc+4PZiOLKPpkCL+y51NF6fAyo+XP
	 CHFHW2xNH6MXK3HNG7UQR7HtXDmp8JebXjN0/JAR3ELJf/fm/V4SwPfql70j6mbQKw
	 LGC/nNFDnyO6xduu6nXZKp15XiJ7MPJ1EMKLSb8lEZRVSRrqayWCLqSjBTzzHya5Vq
	 hiS0UtL2ul5MWM9faARwbkDFkl+M4LFAsRDbsAnVhhcAO7ULWi1bFzArveHgRuHBh2
	 HWbax1HATlCVw==
Message-ID: <sashiko-outbox-255190@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 2/8] unwind: Add KUnit tests for Minimal DWARF
 CFI interpreter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207212625.1532012-3-irogers@google.com>
References: <20261207212625.1532012-1-irogers@google.com>
 <20261207212625.1532012-3-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:40:57 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] unwind: DW_EH_PE_indirect mask breaks DW_EH_PE_omit in
  dwarf_cfi_parse_cie()
- [Low] unwind: test_cfi_security_rejections() omits fde < eh_start test
  case
--

commit ddc0fa702b1bf6084ed7f196fd59938f6b734820
Author: Ian Rogers <irogers@google.com>

unwind: Add KUnit tests for Minimal DWARF CFI interpreter

This commit adds a built-in KUnit test suite under
CONFIG_UNWIND_DWARF_CFI_KUNIT_TEST exercising the Minimal DWARF CFI
interpreter across multiple architectures, frame layouts, .eh_frame_hdr
lookups, and malformed input rejections.

> diff --git a/kernel/unwind/dwarf_cfi_kunit.c b/kernel/unwind/dwarf_cfi_ku=
nit.c
> new file mode 100644
> index 0000000000000..b409d298ad4dc
> --- /dev/null
> +++ b/kernel/unwind/dwarf_cfi_kunit.c
> @@ -0,0 +1,716 @@

[ ... ]

> +static int eval_blob(const struct test_eh_blob *b, unsigned long pc,
> +		     const struct dwarf_cfi_arch *arch,
> +		     struct dwarf_cfi_row *row)
> +{
> +	memset(row, 0, sizeof(*row));
> +	return dwarf_cfi_eval_fde_kmem(b->buf + b->fde_off, b->buf,
> +				       b->buf + b->total_len, pc, arch, row);
> +}

[Severity: Low]
In commit "unwind: Add Minimal DWARF CFI bytecode interpreter", does
dwarf_cfi_parse_cie() break DW_EH_PE_omit (0xff) handling for the 'P'
augmentation by masking out DW_EH_PE_indirect (0x80)?

kernel/unwind/dwarf_cfi.c:dwarf_cfi_parse_cie() {
	...
	case 'P':
		/* Personality encoding + pointer; skipped without deref */
		err =3D cfi_read_u8(s, &enc, is_user);
		if (err)
			return err;
		psize =3D cfi_encoded_ptr_size(enc & ~DW_EH_PE_indirect,
					     arch->ws);
	...
}

Masking out DW_EH_PE_indirect turns DW_EH_PE_omit (0xff) into 0x7f, so
the enc =3D=3D DW_EH_PE_omit check in cfi_encoded_ptr_size() is unreachable.
A CIE with a 'P' augmentation and omitted personality encoding then
fails with -EINVAL.

Since cfi_encoded_ptr_size() already masks enc & DW_EH_PE_FORM for
non-omit encodings, passing enc directly preserves skipping indirect
personality pointers while allowing DW_EH_PE_omit to return 0.

[ ... ]

> +	/* 6. Out-of-bounds FDE pointers (fde >=3D eh_end or fde < eh_start) mu=
st not underflow */
> +	build_test_eh_blob(&blob, "zR", /*fde_enc=3D*/0x04, /*init_pc=3D*/0x300=
0,
> +			   /*pc_range=3D*/0x20, /*fde_insns=3D*/NULL,
> +			   /*fde_insns_len=3D*/0);
> +	memset(&row, 0, sizeof(row));
> +	KUNIT_EXPECT_EQ(test, -EINVAL,
> +			dwarf_cfi_eval_fde_kmem(blob.buf + blob.total_len + 64, blob.buf,
> +						blob.buf + blob.total_len, 0x3004,
> +						&test_x86_64_arch, &row));
> +	KUNIT_EXPECT_EQ(test, -EINVAL,
> +			dwarf_cfi_eval_fde_kmem(blob.buf + blob.total_len, blob.buf,
> +						blob.buf + blob.total_len, 0x3004,
> +						&test_x86_64_arch, &row));

[Severity: Low]
Should this subtest also exercise fde < eh_start to match the comment?

Both assertions pass fde >=3D eh_end, so the fde < eh_start rejection path
in dwarf_cfi_eval_fde_kmem() is left untested.  Adding a call with
fde =3D blob.buf and eh_start =3D blob.buf + 8 would cover it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207212625.1532=
012-1-irogers@google.com?part=3D2
