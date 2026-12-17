Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797487206;
	b=Nb9SjJdDH/EApWTquIKCfYiUceAipPOgwhDZrwatkY7SJYHXsg9cHvsJqN0p6hoKJ9ds
	 8wm8ZmHQ07UcOD7lZfvJOc0m5GkYBN0ih6nmrEJd7CsTjOdNIv2XeGQse/aqjFGnx/AFu
	 6l4ZYyUEoAD+bPrlBDMsXU3c6OH6VkiCUDFbItC2ARsco1idpibeW59IIZ+7hIr2+dm0A
	 vCCzjyLfs+cqfgX2lKxjXxqEEBJUZmxvysU0eihmOIMDSfkmk28FwECXEMLr+xyy2jnvB
	 Y1OVDd7l5XCERdF28SjlUo0Jj04HqM893xJyn8YaoYf8wfprE8xgePjHFccH1mD4Ftw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
	b=hfDXJEDKkYWe9BepBpborRG+dKU0NcrumeOPlE29DN12u21zVI8Fs49EvKEtB2kKf5z0
	 uQ5i9YbMFgfA+DCwFGUInG84EGRFoa0ZRxMZJIapLjqB5R/v6pqO0ln+qldJQh7CvV8z2
	 UCpdsbV4edxNSaNswVWVq0bO3C7e5vQk0DnmRhEwvEeHVN9XYKjjG+MQd5NfaJlBS5LrH
	 rqxCnMXcr+rCALrt71Qi/Vv7tLpuawh8kceN9XDXcwHUwn4vjCxO3UAjONpnGgJve4b7z
	 yht8nc8O5aws84O5wSBvcAqgR3BAQlvq2A0X9jz4CybQJ2DSBwrRc/04Ss4Kd2ppDRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=duyo0AhS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E98606A329
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E98606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=duyo0AhS
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-560369c1dbbso180451cf.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:00:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797487205; cv=none;
        d=google.com; s=arc-20260327;
        b=dFvtYwjoKe5s8m1JD5Ra1NAxf8EIXC/qOe0kSm8cW2tWBdcRHwnBq8hHmKrP6jJxFX
         ddWxXfThokT75LTauFFneIZvjmlnGUBget3a4Cb9x+PydDzFIPyzb+3MwQ1TjUEs+3sF
         sp3Qy5IoqNX88eecf6ssdEvlzxgpyKtbRnInplXAo8xXMRQq9tWKTktiNJ6f1lF13jR9
         b3NL7kKrEjV4LHiuwfduB8h+J4//ubSw8Jnc2iVLflmL3sZRwWsGrlgEJH03fnvsypOT
         ngw34G0roYiYpKp2G5q7blPXLvcuypPrxLJmkKBqz7LjzpacvXikbByhO4Sjn9gTLGbP
         gHaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        fh=J2iyo2xZOdV4SXKk8ZhPLagIV1y1nL1k3oEwT7qPvsE=;
        b=VOM67DvTkNiWlvOq2Q7e8xrpsDYa49v4iMkWdGGUdabWI95RA3SQYw7XuWA1Q7esL/
         Sy0Kgh/jSbRmilvA/Gii78t3MKh7CTeN8RRsFBceWNvYERWI6GphtV1rbQ15jInDMuHA
         2g/CU822MD4VnHjO9p9e/mje5vj41EGhAVqsgCjBVbh4iJAwp/fB+PeZBnpImx0fmG0/
         jIY4SB2w86pKfFR5QYyxF7a1ODsA2VmZgOFfErCSPl6qmLsUND3t4KqBija66YM0L35H
         lBElpCjxMUSusdLpOBRFRsujwEcGvbO04hKSxV2sFj8+MX1uY0YjIt3c5/DJ1t5sFRTv
         u8OQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797487205; x=1798092005; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        b=duyo0AhSWuFT91WX53WTU/dZ7UGLo8mnKYtiFu2lL+Hf7x+MWHi6yFTw7KneMmsWl4
         DxhBSYVRDIHO4UAsywOqKTWc0+JVYGOSp6+uyfJpdDrvpdpPgsHGna5CZMY/d8ss9W/A
         p2eFmeJ14B4kUCJ8OFfnvzk5cDpsehc49FoTFeDcu/5FQfXQiJ6f5+dpNj/wRZG2T8vp
         +4v97it0sa6XZ6zZyptWIyhpUYs600Lo/P5NbRtszR0bmHw8HL3uTIQ8RAK4Jbk2x95i
         QjIQQ4hm1DyJHVRoqfzn8hXnKfFP1Q05o0LJHKaHqnQLGEstcHVNG3I63WaHOegv6vep
         Wz8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487205; x=1798092005;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        b=wX1dzVE2jRCTkuyW7UTHr8HfTpB7K/YPIf3NpsahAK+DYudLOQglCtlaqhb/oVxXNz
         P7Edclzu4ffw3jrmOzCZkjUm5FLwdZ+52DWgCWdbPh/vXk3h4whducZzd34DUWsMcZ6U
         T92Kp2QDaQPFscpgRJ59cOuHD1/krkGymmmA0xTkKOY30fl9GZ4uQoB83rig3/OwzNWJ
         QdEDBpOFZZhB1lGwBOSUyWVHTAyDZStl+muSIoxYQfDDO3/4gubdLyRJO3SeqFSMJg9W
         894+MKZAEmL662wel576LHEpShL1Rx668Ji37RBYGbd5TNzKGRXxhEX7eVQZJCTXUYw+
         87Cw==
X-Forwarded-Encrypted: i=1; AL+hErFx+yUCso3MftBQjaapQ+PR/KOR6DgtSaXKgL82OgbEaMe7HAd5Vc4jZxsWXvjRwNbrGVVea/Zm+hg5ThqEd2hqhKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfMXIlSdPX75gs1T0QlTsrkz8SyrkyuqFQ80DcDjasUqoVsHAh
	G64zy1YNEWOiNbcvJY2fGox92VfjkIl8AlTiDXPfQu9beKjN0Dn4hma0UivP9+2JiZG0hiHaH1d
	GuEYddSM51xlUjHD+eNEpj56FsUFXGUnAU+EwqAVn
X-Gm-Gg: AZFdTZdI06VW0XbglzWCe0jKQFCjeM3nyBR1lGxsTIy7nojvpLG5IRFDivdcsKgehjH
	l0nVGa+6YRoVELAdH4SLI8GHOE0U6xJTt2GuHS1hKYyn46AH1NBQ0JIUvoHR08zOmiYWhofI/jc
	e59K5MakHMmuLVHhfd7Q9GIRDmdHwAd5i1fjxFsYr2vJPd+YwXsJi7tnD4WTLyYWoHHGOeLGM2z
	qPFdOcDGz+5NOuCXviRps2ERqorfakJ2ubrrQ5Uhp8ot2Baa/4rHMHN75zvIuJDDpmkNZlhiBXF
	qaK4z9510jnkHOB4rN5qKxUpHP4ZL/spQKaXPAn6qlroduNELhuIE1W6Zq6NHxFI/VduPxgIEl5
	znO7do6gxC9Vu7kUptdFsu6mfk3lJATRWc7fEoTmPLphQxnyXEuOrH4A/yg==
X-Received: by 2002:a05:622a:410a:b0:560:2907:1a61 with SMTP id
 d75a77b69052e-5604af6eecdmr7323851cf.31.1797487203609; Wed, 16 Dec 2026
 22:00:03 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com> <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
In-Reply-To: <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 21:59:52 -0800
X-Gm-Features: Aa3M54pbfH-qHn3TWg_3psMmlg-B3dGPjeE1zSB75wh8o4wIjuRaQELFJ8zBVEE
Message-ID: <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Borislav Petkov <bp@alien8.de>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org, jpoimboe@kernel.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:52=E2=80=AFPM Borislav Petkov <bp@alien8.de> wrot=
e:
>
> On Wed, Dec 16, 2026 at 09:46:15PM -0800, Ian Rogers wrote:
> > Overview
> > =3D=3D=3D=3D=3D=3D=3D=3D
>
> C Dec 14 Ian Rogers [RFC PATCH v4 00/15] unwind_user: Minimal DWARF CFI u=
ser-space unwinding
> C Dec 15 Ian Rogers [RFC PATCH v5 00/16] unwind_user: Minimal DWARF CFI u=
ser-space unwinding
> C Dec 16 Ian Rogers [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI u=
ser-space unwinding
>
> Stop spamming!
>
> You're sending a new version every day!

This follows up on today's SFrame meeting and was requested by those
attending. I'm happy to drop you from future emails.

> From: Documentation/process/submitting-patches.rst

You are quoting guidance on resubmitting the same series or pinging
reviewers about the same series. This isn't the same series as made
clear in the cover letter. Indeed, your quote above shows a differing
number of patches. Anyway, don't let the content of a series of
changes get in the way of wanting to shout at somebody on LKML. You
may want to watch the youtube talks from LPC on AI code review where
the expectation of slower feedback was called out as being
unreasonable.

Thanks,
Ian

> Don't get discouraged - or impatient
> ------------------------------------
>
> After you have submitted your change, be patient and wait.  Reviewers are
> busy people and may not get to your patch right away.
>
> Once upon a time, patches used to disappear into the void without comment=
,
> but the development process works more smoothly than that now.  You shoul=
d
> receive comments within a week or so; if that does not happen, make sure
> that you have sent your patches to the right place.  Wait for a minimum o=
f
>                                                      ^^^^^^^^^^^^^^^^^^^^=
^
>
> one week before resubmitting or pinging reviewers - possibly longer durin=
g
> ^^^^^^^^
>
> busy times like merge windows.
>
> --
> Regards/Gruss,
>     Boris.
>
> https://people.kernel.org/tglx/notes-about-netiquette
