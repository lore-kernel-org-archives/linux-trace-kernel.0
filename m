Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325912;
	b=U6CkKkQA4YzetqJy5HEUY1YWX2cRJ30gBZMamllt3jYqGl5aHp5BMurIgHHNQoGiYasx
	 Le2eLWVek8uz3wohJ0cty6oSH4eR/PAIqFUgTEYG/DMCuwifI+tX20iQ7SqCczQvL1g2H
	 WJuplxrUpNFGnRWFSocyclf4gylBgNBn6w/RafKjzFHLUFv/TsKm1vKWX48wjL40Y+Vx1
	 6GWbEVAktydXA4t/FjLzyGTNDodJgCRz0jSwcdHCWYmbvOpKIpNBjKRw4Tqavf/U7ZbQg
	 ugfIviChXb0TUVd4/3GWX96MiB/MLQIbyDo6FHNqvaqP+WbFVFtRiWJDjbyNhCSV8DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325912;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=OhJkfQgr0z0EXpiubSX/SDcCf1wpLQEhYQertQoJiSQ=;
	b=waz18jaaDiTDgKNMXiG74lwn7PwuJWTJdiQFB7A5QvfHhHEaeYhPMJNXnKMuSPMEg2X4
	 A0QgqoiglBlnlBdSuLfzpG5MPkKnGSWudNQi4JOLFRJWnjclH640xKcqI4LU8Eqt2MJTh
	 VO4ffAIywwLHrl2NPyvKyVvNxJjxdvP9TQ/POKyyQkBuoO2xxlk1UEHRYe+TO5a9eZ1t+
	 WLUYQeFZwE/JijmyefYFJHnZltVlG/U2nSZjP5JzpMhPSyqBDO7mS10ti3+VbS4aa0Jie
	 5Bv5vqtSPJbs7+XzYFFi6qu4bPNKQRQSLSAKuj4HBNDPkV5GAo5efsmXn4oET1EJjYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JEfH2cDO;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C17F606A31F
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C17F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JEfH2cDO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797325910;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=OhJkfQgr0z0EXpiubSX/SDcCf1wpLQEhYQertQoJiSQ=;
	b=JEfH2cDO4q09rN9DhXnjpA1Rgs/Xqw2GGHwsZf1COxkvUrCygTrC29kKMP2P5oQ0hVJHwR
	xOjB3fmwLfBRpQjALRLdIaXnB8XFTyRnp0YHXbCi5YXrL3yxLtwrGrCOZBNtEKvH8WJJEl
	arw0IYUiFc8mL5/jqRJuAYkAaE9knW8=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-483-QS6zlZFhO-e1tov3e-9wQA-1; Tue, 15 Dec 2026 09:11:47 +0000
X-MC-Unique: QS6zlZFhO-e1tov3e-9wQA-1
X-Mimecast-MFC-AGG-ID: QS6zlZFhO-e1tov3e-9wQA_1797325907
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc07bcb7ebso3541025e9.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:11:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325907; x=1797930707;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OhJkfQgr0z0EXpiubSX/SDcCf1wpLQEhYQertQoJiSQ=;
        b=x3qKyeY9ir6D29Ud/E6adXs+FcB+ua8+LMDw3W1rPF089eCL1fk7imRSZYpqUscLOX
         yRf8fXIWdrGqItZ/kA4Yr4WN5HMcSrgCI+0l0lmwvqrnffyTXVCzKxUkdyd2zPH3dE/x
         Xfboz2pL6VmVmhlgXrUf2C0emeheRGq4I+5p+DyfVHZCOBALncjrAA4HhaBvB30oOaKc
         7kWg4dDmlvo2QmEUncMikBaZlsz+rwasSF11IW8OQ/5pMPDkoPQaCh/xMAI2/h5RD4Ji
         pKJRISVaMLtcVk5e0XLj0p3CnlMAdpANmdpJgznAHivHp1YDygtsJDs6/pGh4pjbeMTq
         REKA==
X-Forwarded-Encrypted: i=1; AL+hErHfA08EParkauhmH/vCvve0hfij1C5TxB2jhxziwmIAXR14OzhCVJN5cpW4gQ0p172yQiv6WGzC627dVDjmA5Q8Kt8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+StIJ+z8U8xd+0BDQDBab+JlrEte7PTACgpbVkQovnrixqpSnI
	qVvDQNMKeunQOPH1alo9drgoh6VA1s65K2Vo1O9i3Ljrnp5/+OeijpZLkl87x/PesDpY4kgLouc
	JcRZigHROQ3geQh+00ph+wVxg0ASsI+R1UIY5gi803bt6v/fNOdvzcYEMR1gLpOliw5J9cu+IcO
	a/OgyP7w==
X-Gm-Gg: AZFdTZdLawH/huq1UGgUCvdTHzsCaPlVZX+uofv6Rl7dq8G7/1IHym8Dt/9vJHkoqZ/
	vTfS/bxBzpw+6EH6hHvrqwgzKH1p9VrxpIvXXS8BLY9toMI+5YcVzv3dX5MVP+NUZS3BPy8o0uz
	xB8rTjA8Es0XmLViYV5nibCvaNEhOvMOMTebQTGUXBP+88FLFFUMMgzS+JGppGVBuSb1/NnVlmj
	2tuUiUjwdf25Ds/CTfQhM/zdg5UvBU8lxORQKvKIX5VHtG2wZ2WJ7yTJq/Q09fvmQLEAn/J+XJE
	zbFxJeRZoPKCnsoJ44Ru/4BKNIZgN8ht+3KBbAOgbIsvHkCD34qw9MRZlb1DmtzxnKAOxbK408Z
	3DLaCwUgtT2+FkCRmJtkgCuccqO5ZXdZzeHDv8fkKV3vbKCOfgHzBcJ8erEbylOx15f5pTVxIDh
	nc
X-Received: by 2002:a05:600c:5395:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bd8b919cc2mr30976885e9.9.1797325906668;
        Tue, 15 Dec 2026 01:11:46 -0800 (PST)
X-Received: by 2002:a05:600c:5395:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bd8b919cc2mr30976595e9.9.1797325906279;
        Tue, 15 Dec 2026 01:11:46 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.133.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm50033675e9.5.2026.12.15.01.11.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:11:45 -0800 (PST)
Message-ID: <a3f42828ddcedc53161ff1bd62b0ffdd83f6bd58.camel@redhat.com>
Subject: Re: [GIT PULL] RTLA changes for 7.5
From: Gabriele Monaco <gmonaco@redhat.com>
To: Tomas Glozar <tglozar@redhat.com>, Steven Rostedt <rostedt@goodmis.org>
Cc: Chaosheng Qu <chaosheng.qu.linux@gmail.com>, Daniel Wagner
 <wagi@monom.org>, 	linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 10:11:44 +0100
In-Reply-To: <CAP4=nvR34u8==JgL57SpHMXOdNgLYh7wxFTxK8reCWZCqtOT+w@mail.gmail.com>
References: <20261211125813.1140637-1-tglozar@redhat.com>
	 <20261211102346.6101d5ae@gandalf.local.home>
	 <CAP4=nvR34u8==JgL57SpHMXOdNgLYh7wxFTxK8reCWZCqtOT+w@mail.gmail.com>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: G_jHH1DxzkHEWW6kSDc94o8YssEcYm3S3EAo_Fdv2n0_1797325907
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Steve and Tomas,

On Mon, 2026-12-14 at 15:36 +0100, Tomas Glozar wrote:
> The feature test [2] needs "check.h" in the include path and to link
> correctly against libcheck.so. You can check where it fails like this:
>=20
> root@417a4004a6ce:/linux-7.4-rc6/tools/tracing/rtla# cat
> feature/test-libcheck.make.output
>=20
> In a Ubuntu 26.04 container, I get the following:
>=20
> /usr/bin/x86_64-linux-gnu-ld.bfd:
> /usr/lib/gcc/x86_64-linux-gnu/15/../../../x86_64-linux-
> gnu/libcheck.a(check.o):
> in function `tcase_create':
> (.text+0x1c6): undefined reference to `floor'
> /usr/bin/x86_64-linux-gnu-ld.bfd: (.text+0x1d9): undefined reference to
> `floor'
> /usr/bin/x86_64-linux-gnu-ld.bfd:
> /usr/lib/gcc/x86_64-linux-gnu/15/../../../x86_64-linux-
> gnu/libcheck.a(check.o):
> in function `tcase_set_timeout':
> (.text+0x6ba): undefined reference to `floor'
> /usr/bin/x86_64-linux-gnu-ld.bfd: (.text+0x6cd): undefined reference to
> `floor'
> collect2: error: ld returned 1 exit status
>=20
> libm seems to be missing during linking, somehow, on Ubuntu only; on
> Fedora, this is not an issue for some reason, for example, the rtla-ci
> script builds unit tests without issue on both Fedora and CentOS
> Stream containers [3].

That's because libcheck isn't using pkg-config and assumes -lcheck, which i=
s the
case for fedora but not for ubuntu:

[fedora] # pkg-config --libs --cflags check
-lcheck

[ubuntu] # pkg-config --libs --cflags check
-pthread -lcheck_pic -lrt -lm -lsubunit

The following should fix:

diff --git a/tools/build/Makefile.feature b/tools/build/Makefile.feature
index c010049d9720..0aa394f8683d 100644
--- a/tools/build/Makefile.feature
+++ b/tools/build/Makefile.feature
@@ -182,8 +182,6 @@ ifneq ($(PKG_CONFIG),)
   $(foreach package,$(FEATURE_PKG_CONFIG),$(call
feature_pkg_config,$(package)))
 endif
=20
-FEATURE_CHECK_LDFLAGS-libcheck =3D -lcheck
-
 # Set FEATURE_CHECK_(C|LD)FLAGS-all for all FEATURE_TESTS features.
 # If in the future we need per-feature checks/flags for features not
 # mentioned in this list we need to refactor this ;-).
diff --git a/tools/build/feature/Makefile b/tools/build/feature/Makefile
index 359da8b98bc5..83b704a9fb5c 100644
--- a/tools/build/feature/Makefile
+++ b/tools/build/feature/Makefile
@@ -297,7 +297,7 @@ $(OUTPUT)test-libcapstone.bin:
        $(BUILD) # -lcapstone provided by $(FEATURE_CHECK_LDFLAGS-libcapsto=
ne)
=20
 $(OUTPUT)test-libcheck.bin:
-       $(BUILD) # -lcheck is provided by $(FEATURE_CHECK_LDFLAGS-libcheck)
+       $(BUILD) $(shell $(PKG_CONFIG) --libs --cflags check 2>/dev/null)
=20
 $(OUTPUT)test-compile-32.bin:
        $(CC) -m32 -Wall -Werror -o $@ test-compile.c
