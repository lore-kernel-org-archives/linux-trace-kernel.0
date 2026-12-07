Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680395;
	b=PAmd2QytY4i++xEoQhLI1rgCXn2INN9FlEoOCb/r8v3LJ+Otn2xOlSo4mu5ew1M2rQ7J
	 ELqu+ITr49ew29w1DQRAyyWBRPhjGVZgT3DuMcz4dGJj8MlKDmn3gjkGKkx3C63KF1VdI
	 S57CbnDDNQUDh1+B8YkYXl3eAEn1O8KooMEQEaiVs1K6sBCHx0z7rqnGiFMd9kT66aT33
	 V4B9peFyGLXTIOcFWXd4Yj4r/fWHGLP67KgBbJC+4OFZuG+0uaG01CE7sOeK7JiIKxPYV
	 BX3VqztYLKW73FAQsJJo0slnM3Y/M9Ym1pinpD9MRWwQslfbmqcpmja56rgu/HMT4gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680395;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9ZuWJKz1QfwLCMaVVh70a0hF0KLHEmXmxLFAXPqgLOY=;
	b=fhXAL4kG982Pv4XblYjJua8TX1yA/BC5s/75etNLRxFzs2TtUSOjacchHTmWeT7p13X7
	 1l6LRM0q9+Ll3DBwW9+qY606E88NJ8PXamKeoXD8JBrsa5Mar0Gy2X3f1HpwAKaj2304B
	 e6ANUCT0+qAfwO/Pgrh6A1BQ2bq2h9yiqPbS/WJnhUH28efHpX4H/PgJ8VE/tRJee0hRe
	 qmmro3JIZOUab5g9yIrvxdY0XNd26w7jaYNUyWZQwZG++2MBCApUdrOclfiNb7/xs0Cpz
	 qsxM9Jgo0hqHf9LDwFQOu3UK9OjdJh5kjfStkkYBHtBU8gltr30cVWoPJNM+PcnyuBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zj6+PGKB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC70B606A333;
	Mon,  7 Dec 2026 21:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zj6+PGKB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7806E1F0093B;
	Mon,  7 Dec 2026 21:53:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680395;
	bh=9ZuWJKz1QfwLCMaVVh70a0hF0KLHEmXmxLFAXPqgLOY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zj6+PGKBmgTlMjYzmz3liMPqfIykHWlZSlW7aznPmkVNBS8v+MoDbl90HHB5b9aM7
	 sdIhUhegASyaW9csZiXYRIphOdQ2XCiGWlVuy8PLILQQ5eAjMxkvXNFLvfG6qLbj43
	 dTRXYgQyZfBi4NkZUDL5eoy3S4gkw2dAyHmVBS25og6jcUX7YjUJ+gP5bdtZFYrnr1
	 zcpG6Ag3mnYO6YRHfYC4Z8T22XVvoxRhXWkx/LaXodRDOtVrzzmWxJyKemVHH6AoxK
	 9PoexjQgWaGhVcd/0IMRE9IGfHyieqotqOqewpFN4lFeE8ptd3CXjCn5VKI35RUirO
	 Jxcqp+Re1JceQ==
Message-ID: <sashiko-outbox-255213@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 1/8] unwind: Add Minimal DWARF CFI bytecode
 interpreter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207212625.1532012-2-irogers@google.com>
References: <20261207212625.1532012-1-irogers@google.com>
 <20261207212625.1532012-2-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:53:15 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] unwind: dwarf_cfi_parse_cie() loses custom CIE ra_reg under
  RULE_SAME
- [Medium] unwind: dwarf_cfi_parse_cie() allows cie->ra_reg to alias
  sp_reg/fp_reg
- [Medium] unwind: cfi_parse_reg_expr() leaves stale SP rules on
  DW_CFA_expression
- [Medium] unwind: DW_CFA_same_value on SP missets caller SP to CFA
- [Medium] unwind: DW_EH_PE_datarel FDE encoding decoded with zero
  datarel_base
- [Low] unwind: dwarf_cfi_parse_cie() breaks DW_EH_PE_omit for P
  augmentation
- [Low] unwind: incomplete Spectre v1 clamping on uninitialized
  cie_win/fde_win tails
--

commit 7e6a5b8631e41f2311574cb7defcf99026945ea0
Author: Ian Rogers <irogers@google.com>

unwind: Add Minimal DWARF CFI bytecode interpreter

This commit adds a bounded DWARF Call Frame Information (.eh_frame /
.eh_frame_hdr) bytecode interpreter under CONFIG_UNWIND_DWARF_CFI for
kernel and user-space stack unwinding.

> diff --git a/kernel/unwind/dwarf_cfi.c b/kernel/unwind/dwarf_cfi.c
> new file mode 100644
> index 0000000000000..517ccb166bd11
> --- /dev/null
> +++ b/kernel/unwind/dwarf_cfi.c
> @@ -0,0 +1,1731 @@
[ ... ]
> +static __always_inline int cfi_read_u8(struct dwarf_cfi_stream *s, u8 *v=
al,
> +				       bool is_user)
> +{
> +	size_t idx;
> +
> +	if (unlikely(s->pos >=3D s->win_len)) {
> +		int err;
> +
> +		if (!is_user)
> +			return -EINVAL;
> +		err =3D cfi_stream_refill(s);
> +		if (err)
> +			return err;
> +	}
> +	/*
> +	 * Prevent Spectre v1 OOB reads past the 128-byte user stack window if
> +	 * a preceding bounds check in cfi_skip_bytes() or here mispredicts.
> +	 */
> +	idx =3D is_user ? array_index_nospec(s->pos, DWARF_CFI_WIN_SIZE) : s->p=
os;
> +	s->pos =3D idx + 1;
> +	*val =3D s->buf[idx];
> +	return 0;
> +}
> +
> +static __always_inline int cfi_read_bytes(struct dwarf_cfi_stream *s,
> +					  void *dst, size_t n, bool is_user)
> +{
> +	u8 *out =3D dst;
> +	size_t i;
> +
> +	if (likely(n <=3D s->win_len && s->pos <=3D s->win_len - n)) {
> +		size_t idx =3D is_user ?
> +			array_index_nospec(s->pos, DWARF_CFI_WIN_SIZE - n + 1) :
> +			s->pos;

[Severity: Low]
Can speculative execution still read uninitialized kernel stack bytes from
cie_win and fde_win when CONFIG_INIT_STACK_ALL_ZERO is disabled?

dwarf_cfi_unwind_user_eh_frame_hdr() leaves both 128-byte windows
uninitialized and cfi_stream_init_user() only populates s->win_len bytes.
Clamping against DWARF_CFI_WIN_SIZE lets a mispredicted bounds check on a
short CIE or FDE speculatively load stale stack bytes from the unused tail.

The likely() fast path in dwarf_cfi_eval_fde_streams() also reads 8 bytes
from fde_s->buf without barrier_nospec() when fde_s->win_len < 8.  Zeroing
the unused tail in cfi_stream_init_user() would cover all three sites.

[ ... ]
> +	if (reg =3D=3D arch->sp_reg && rule =3D=3D DWARF_CFI_RULE_SP_OFFSET &&
> +	    row->cfa_rule =3D=3D DWARF_CFI_CFA_SP_INDIRECT && off =3D=3D row->c=
fa_off)
> +		return 0;

[Severity: Medium]
Does returning 0 here without updating row->sp_rule leave a stale SP rule
in place?

When arch->sp_off is non-zero (such as -160 on s390), dwarf_cfi_parse_cie()
initializes cie_row->sp_rule to DWARF_CFI_RULE_VAL_OFFSET, and an earlier
rule may also be active.  Setting row->sp_rule =3D rule, row->sp_reg =3D 0,=
 and
row->sp_off =3D off avoids recovering the wrong caller SP.

[ ... ]
> +		case DW_CFA_same_value:
> +			err =3D cfi_read_uleb128_u32(s, &reg, is_user);
> +			if (err)
> +				return err;
> +			cfi_apply_reg_rule(reg, DWARF_CFI_RULE_SAME,
> +					   /*src_reg=3D*/0, /*off=3D*/0, arch,
> +					   cie->ra_reg, row);
> +			break;

[Severity: Medium]
Will DW_CFA_same_value on arch->sp_reg miscompute the caller's stack pointer
as CFA instead of the current SP?

struct dwarf_cfi_row overloads sp_rule =3D=3D DWARF_CFI_RULE_SAME to mean c=
aller
SP equals CFA, whereas an explicit DW_CFA_same_value(sp_reg) in DWARF means
the caller SP retains the current SP.  For reg =3D=3D arch->sp_reg, this co=
uld
either emit DWARF_CFI_RULE_REGISTER with arch->sp_reg or return -EINVAL.

[ ... ]
> +	if (ra_col > U8_MAX)
> +		return -EINVAL;
> +	cie->ra_reg =3D (u8)ra_col;

[Severity: Medium]
Should dwarf_cfi_parse_cie() reject ra_col when it aliases arch->sp_reg or
arch->fp_reg?

cfi_apply_reg_rule() and cfi_restore_reg() dispatch in mutually exclusive
fp_reg, ra_reg, sp_reg order.  A CIE with ra_col =3D=3D arch->sp_reg misrou=
tes SP
rules into row->ra_*, even letting DW_CFA_val_offset emit
DWARF_CFI_RULE_VAL_OFFSET on ra_rule despite the SP-only contract.

[ ... ]
> +			case 'P':
> +				/* Personality encoding + pointer; skipped without deref */
> +				err =3D cfi_read_u8(s, &enc, is_user);
> +				if (err)
> +					return err;
> +				psize =3D cfi_encoded_ptr_size(enc & ~DW_EH_PE_indirect,
> +							     arch->ws);

[Severity: Low]
Does masking off DW_EH_PE_indirect here break DW_EH_PE_omit in
cfi_encoded_ptr_size()?

Clearing bit 7 turns DW_EH_PE_omit (0xff) into 0x7f, so the DW_EH_PE_omit
check in cfi_encoded_ptr_size() is unreachable and a 'P' augmentation with
DW_EH_PE_omit fails with -EINVAL instead of skipping 0 bytes.  Passing enc
unmasked works because the switch already masks with DW_EH_PE_FORM.

[ ... ]
> +	memset(cie_row, 0, sizeof(*cie_row));
> +	if (arch->sp_off) {
> +		cie_row->sp_rule =3D DWARF_CFI_RULE_VAL_OFFSET;
> +		cie_row->sp_off =3D arch->sp_off;
> +	}
> +	cie_row->signal =3D cie->signal;

[Severity: Medium]
Does zero-initializing cie_row lose a non-default cie->ra_reg when the retu=
rn
address stays in its column?

Because struct dwarf_cfi_row does not record cie->ra_reg, a CIE that uses a
custom .cfi_return_column (for example, RISC-V -msave-restore millicode usi=
ng
t0) produces ra_rule =3D=3D DWARF_CFI_RULE_SAME with ra_reg =3D=3D 0 here a=
nd on
DW_CFA_same_value.  Callers then read arch->ra_reg instead of cie->ra_reg.

Representing same-value for cie->ra_reg !=3D arch->ra_reg as
DWARF_CFI_RULE_REGISTER with ra_reg =3D cie->ra_reg would preserve the colu=
mn.

[ ... ]
> +		err =3D cfi_read_encoded_ptr(fde_s, cie.fde_enc, arch->ws,
> +					   /*datarel_base=3D*/0, &init_loc,
> +					   is_user);

[Severity: Medium]
Can a CIE with DW_EH_PE_datarel in its 'R' augmentation silently misdecode
init_loc as an absolute address here?

dwarf_cfi_parse_cie() accepts DW_EH_PE_datarel in cie->fde_enc, and
cfi_read_encoded_ptr() computes datarel_base + raw without rejecting a zero
datarel_base.  Rejecting DW_EH_PE_datarel when !datarel_base (or in CIE 'R')
with -EINVAL would avoid false PC matches or spurious -ENOENT results.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207212625.1532=
012-1-irogers@google.com?part=3D1
