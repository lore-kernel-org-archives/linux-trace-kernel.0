Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349506;
	b=4yAPdWPmoNJw9a9fdbR1wcOKrUvjiL4SPrR9ijbAQ/vdnyyyp0nulrojFVWhDDG0NdTr
	 bTA1zfDqacTlaPxFA2XYgY0ASHOeKCl3aaA2FoFNkRJhyT0WiTffMadauQHmttznMedue
	 irJOkTggCry0NKtLi6BqwDbeUNXSQziAiETqlOskrOrvPG2tie6gmc+OOVHEETyCNiY8J
	 cCZ03OLG5j/FiRDxj0JuAcqVDrwInAKyI9UiZSV8NKVIkoUBtmAEXPkee83OETL5QW0m0
	 yic9xoD18LndWNgQeGkqQm4N5hIgNDV6qir65al31yA6Nqgs54E5a+GwLVCP9CmWyJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349506;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4fSVowkR9z+a3cPGLeNzo5V53dgzRynas++Vct+f/CU=;
	b=eUmvDSCrksKGTjPgz95lDd/6XWVrKdg5HFpwD47ByjKSzukQKSaEMJdDWhJN5RXJt+sR
	 5ppPu0Mr6DfBQwsWl8Eeb5o0uWqELabovDco7/0M4AYzNiQBlCeEYO/ji2iyXZXakYqgG
	 ExRck/V6ll5eF+Q4+cFmUcKuL4gycU1MhJMI4cDFEUwmSxeemvjuMk82+NsC8hxGAgoxK
	 akGDN9ogjfGqkW6JG63tjdFksJErIvktWSjKfDso79ZtJAKGA2fZ8BwXEt2Qvz6lP6Byl
	 xR6t4x7YOMe2OCNHxuSh5qUzgjKGnqdIqXi7A8ryLerg9MteFLwmiNwdap396fd5eXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crm1uo3U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F215606A324
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crm1uo3U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE6651F00936;
	Tue, 15 Dec 2026 15:45:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349506;
	bh=4fSVowkR9z+a3cPGLeNzo5V53dgzRynas++Vct+f/CU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=crm1uo3UMz0rAzBFffuhTz8nbGUylZGvKDj0SWzRmDP0iVobsuEjiNKscwTbQdu3J
	 xOhoxO+BkbDLbv/MxrPv6u4CS+cnl/JzD7dArCDEUW0ZMa84iVf7wAqROZ0UOHBd+/
	 PINxsbApk/9oX2tOvcg8IOOhmCOr0CpNKClUWlperrZOJMF+unuHS7iBh2YGv9iAtw
	 CRzZCBS4ZMSN0CqJ/oNIk1dra3hGNSpnmqSnoFRyWPKcUOVyNbqoEXL2VznFSXzkFA
	 9vfQpvphMdLTCqWvQSD/HYzsrZ/M4u0UbiItN9lRRcX5UphLy8cLknvbSX7OlJ95DW
	 1KNRIWfC3oM+w==
Message-ID: <sashiko-outbox-270998@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] rtla/tests: Fix ldflags for unit tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gabriele Monaco" <gmonaco@redhat.com>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261215153748.520313-3-gmonaco@redhat.com>
References: <20261215153748.520313-1-gmonaco@redhat.com>
 <20261215153748.520313-3-gmonaco@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:45:05 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] rtla: global _lib_setup for check links rtla and rtla-static
  against libcheck
- [Low] rtla: _lib_setup drops pkg-config --libs-only-other flags for
  unit_tests
- [Low] rtla: missing Fixes trailer for commit 3a4080e5e426
--

commit c5b320ea6386430068642aca9c416e0c740095cc
Author: Gabriele Monaco <gmonaco@redhat.com>

> rtla/tests: Fix ldflags for unit tests
>
> The unit tests use libcheck and hardcode the -lcheck flag, this however
> doesn't work on Debian derivatives.
>
> Set the appropriate ldflags with PKG_CONFIG like it's done for
> libtraceevent and libtracefs. Adapt lib_setup to allow libraries not
> starting with lib.
>
> Reported-by: Steven Rostedt <rostedt@goodmis.org>
> Closes: https://lore.kernel.org/lkml/20261211102346.6101d5ae@gandalf.loca=
l.home
> Signed-off-by: Gabriele Monaco <gmonaco@redhat.com>

[Severity: Low]
This fixes the hardcoded -lcheck link flag for unit tests.  Should this
include:

  Fixes: 3a4080e5e426 ("tools/rtla: Add unit tests for utils.c")

> diff --git a/tools/tracing/rtla/Makefile.config b/tools/tracing/rtla/Make=
file.config
> index 0bdd258b76de0..9bb8ccebeea70 100644
> --- a/tools/tracing/rtla/Makefile.config
> +++ b/tools/tracing/rtla/Makefile.config
> @@ -13,10 +13,14 @@ ifndef ($(NO_LIBTRACEEVENT),1)
>    endif
>  endif
> =20
> +define _lib_setup
> +  $(eval LIB_INCLUDES +=3D $(shell sh -c "$(PKG_CONFIG) --cflags $(1)"))
> +  $(eval LDFLAGS +=3D $(shell sh -c "$(PKG_CONFIG) --libs-only-L $(1)"))
> +  $(eval EXTLIBS +=3D $(shell sh -c "$(PKG_CONFIG) --libs-only-l $(1)"))
> +endef
> +
>  define lib_setup
> -  $(eval LIB_INCLUDES +=3D $(shell sh -c "$(PKG_CONFIG) --cflags lib$(1)=
"))
> -  $(eval LDFLAGS +=3D $(shell sh -c "$(PKG_CONFIG) --libs-only-L lib$(1)=
"))
> -  $(eval EXTLIBS +=3D $(shell sh -c "$(PKG_CONFIG) --libs-only-l lib$(1)=
"))
> +  $(call _lib_setup,lib$(1))
>  endef
> =20
>  $(call feature_check,libtraceevent)

[Severity: Low]
Does _lib_setup drop pkg-config --libs-only-other flags such as -pthread
or -Wl,... from check.pc?

The test-libcheck.bin probe in tools/build/feature/Makefile uses
pkg-config --libs --cflags, whereas _lib_setup only queries --libs-only-L
and --libs-only-l, and unit_tests links without CFLAGS.

On older glibc (< 2.34) or non-glibc systems where check.pc relies on
-pthread in Libs, feature detection can pass while linking unit_tests
fails with undefined pthread symbols.  Querying --libs-only-other
alongside --libs-only-L would match pkg-config --libs.

[ ... ]

> @@ -64,6 +68,7 @@ endif
>  $(call feature_check,libcheck)
>  ifeq ($(feature-libcheck), 1)
>    $(call detected,CONFIG_LIBCHECK)
> +  $(call _lib_setup,check)
>  else
>    $(info libcheck is missing, building without unit tests support.)
>    $(info Please install check-devel/check)

[Severity: Medium]
Does calling _lib_setup for check here link the production rtla and
rtla-static binaries against libcheck?

_lib_setup appends to the global LIB_INCLUDES, LDFLAGS, and EXTLIBS
variables, which tools/tracing/rtla/Makefile passes when linking both
$(RTLA) and the static target even though only tests/unit/ uses libcheck.

When only shared libcheck.so is installed without static archives,
make static fails to link.  On toolchains without --as-needed by default,
rtla also gains an unintended runtime dependency on libcheck and its
transitive libraries.

Storing the check pkg-config flags in dedicated variables and applying
them only to $(UNIT_TESTS_IN) and $(UNIT_TESTS) in Makefile.unit would
avoid affecting the main rtla targets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215153748.5203=
13-1-gmonaco@redhat.com?part=3D2
