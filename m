Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639590;
	b=OTWYiX8dRPdM8Htpz3vXiTvtr/cKOLFJN5u1aOrGOSX0lyg2mQwgkEgDHDOa7burH5S/
	 RB+qiRXCOsTym0NwNE++sfNNuZZzO1OTgZeCvKsEaKhESsQMw71dA041CTULrm8RaDnL5
	 Pdywm9ZKe8s/V+6zlaBmDf0X1iQMNAYucc+7BfVBYl+3YWdaBDG3ottE/UyDrHECCYEnS
	 3vcFSTPipP29zFvn6fp+sqx/FyXAYwa8MtSrg1cNUpkUnv0lgXVR5cW9AE5YlbsI9kfRk
	 09k1BwHD+6b3IWtv0RweHdUw6AoixA3PlN74w4x1FRfReE5J0oJmzH/sebc99TvI2ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ik2KkV6dGYEdFCSNZG09vu/rWZSmZIvlM0b8tJif9xI=;
	b=5EZj2iIlKTqOtfZ/AGYZMOUmO1cwI3jCErKf59tko4d6Ilz2lt6SJ0syKTPi1Axstf47
	 RTQbFhKGKXBA08mtvjr4RTEINtCzF0zPRdZjVdQeHV9QT3pdxqVCp8s/g/5QwEwtu988N
	 34tLtWY6F+sNOm55Ow65MzvKlrZtJguEnRY0m5fTjDCRvq74f+3RSeqd+MkOulY6j0Cqt
	 Q11YwWWMYkejCf83NblMZEDkcBYjbR/ATP3jZ4shxtZd5QREE7AsL3ZK2J4AAqxyJ+u+d
	 DFkjWKK1m1G7cZQjs31n++jE1aJEDdr/G+Zs+us9GXJo6s3z82FJOJfROT9EFWx/BKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wW6YYSAH;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B241606A32D
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B241606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wW6YYSAH
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso28081285e9.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639588; x=1797244388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ik2KkV6dGYEdFCSNZG09vu/rWZSmZIvlM0b8tJif9xI=;
        b=wW6YYSAHOvnfvrDp1SWQBOB/ULsMtM2lNIfyS0B2ltWyAhY8m27bvak9ty9ROo+14c
         K9YhXq6BrxoO4Il9bBMNJvTjWo2Tx3S6KyqCbnHXZrKbM1pjYaz1s0pIxFSlx6lkQkLS
         P6eovI/fulCObNxaBSfS3JcZJB8SHykfPj4WMlYwtcw7S8iUOBybYEKLhPXLC+yngNfz
         pjQRoOw4zcbfGUeT10uOLkI8BOydScCdgEiCs2eMNHi5BH+5P7KRPkAw1ZEKwu8fqw4N
         TMYKoqicn+PnDHiftBD4Wpu3PQDI0usaP+pOhDCOKxZw4CiexGkIeG8kzG2U1kKJDRdh
         3Ogg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639588; x=1797244388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ik2KkV6dGYEdFCSNZG09vu/rWZSmZIvlM0b8tJif9xI=;
        b=Re0gh0OrgGGpuO+ORxKGb+U06EimA57kIKsNvRKXVqqinL7vTHgylhhJD5a8zDbhxQ
         6lgZwpVgfjLPWVsbv18GZl8ovDq2YzRXX5jSjCMjWvEpGTnLsHan03ux8t1gMXvQgZBL
         0PyBO5Ebqjh8nwlto65xBMmOMh90CImC6GBlZRVhBdcy/GQVUYjU3JC6K9UFoXhUrI5o
         onm6/6TZciojkdERZFjxX5NWFJIi5VDRbDo5wZF63pAjxvy/dtwgT30ZJZvhbGizO/bf
         tUYfgI/3/SgP74Wo6GGGrsobQG0KNCwgZBGvr6UFVz23AZdK2TUPfCl/jOcfsEENaTmY
         qhBg==
X-Forwarded-Encrypted: i=1; AL+hErEtyoYT/BAV1Wz/+Hxu0vin0VzHGHXXyH2tU/Tnmu87Z3WOvg/UL9MkMv5f9H+JrCfIX/kMl4Zd+nmimA7U+635TS4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RWQN3QyDM9GYstY5RdOg7Oi7nZLiABgikgMnrJIHe4RUwPh4F
	bfaijFrbNvBuwV0/S4FbA4WTd9f5E+n/EESHHl+RIqLIAYbXH5csdowQ
X-Gm-Gg: AZFdTZcoEAc6VHaQIzniJ7hSXzKMvXZlzMCovkWGRNXuSZJ+tWiaJkPNwi3ilK/Pt26
	ahizCcwMKKjAtY+Yu16NPkJjVig+6BF3ORIUaPOqRerB1UPV5Py54p8bj3czy2uMZfcCKKPjbFq
	HljQcUAcyJM2+nXMLxzPJhCmppofbGFa8kIQ32BTuJoajNFKelJ4t3ScVPEwIYrGAfdHI6XdrLu
	VoWDIz0D1trP8CO7PCADv22LjJG2dpWQJQEPFvC4zeH5Bxhh7CtK0j9GCUptThzFQTAcK2DSn0M
	nkuPiGc21c5z+5V9ooR6zIZoXnloygoTtYh3q3it8cnR7HhD4CYaY3hUnf/qOqu/TWzfDPghsTf
	14YcOSrqKzyfcZ0aUkTNCWkLxI6Az+P3kUHf1N82viVXX4EM3HwOmNiRPOE0dznuRwagCcGxGVW
	qjxtQdj0jsahLM/oT46Q8wC4AfyArzIu54Ax3j4HOau4X3K1vqz2EW+M621uTA5C4boIewYYiMU
	1/AYQps6FD2/8p5YDYtjoLfYwMk+3P8cP1EtosFKAkWJr4K6VZiQVpBau9+LsvjZpfBT+7gJ1y8
	IIaVPXJYftahsrcRk7IufEtCe07PcWr/bBmy8DWanuDg5/WEZ9J/u8WPo90u+TjePM32bzsRFKm
	K2rUulPvXdAN7z3e0dM425iLztRj2yvibs1VZeySeSotNEnnJfv0/p3BuiFmSlFwg/21l28XU/G
	WDn2dxOh6RM4CoqOuNPEaR1yeqK4RCbZPGnf3GKz6BGOZHItagOEUhAEECPTzfMpRA7/lSKHIwj
	CNSNNDp+nY5+hsCqw==
X-Received: by 2002:a05:600c:4f47:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bbeb89d91amr203218855e9.18.1796639587616;
        Mon, 07 Dec 2026 02:33:07 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-1522-cbbd-1bcd-6dbe.rev.sfr.net. [2a02:8434:fda5:4201:1522:cbbd:1bcd:6dbe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm24841047f8f.44.2026.12.07.02.33.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:33:07 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] tools/bootconfig: Return success for -h
Date: Mon,  7 Dec 2026 11:32:49 +0100
Message-ID: <075c4754f9116b96487b72f48d7df3929151550f.1796639569.git.edumucelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796639569.git.edumucelli@gmail.com>
References: <cover.1796599025.git.edumucelli@gmail.com> <cover.1796639569.git.edumucelli@gmail.com>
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

An explicit request for help prints the usage text and exits with the
same failure status as an invalid command. Shell scripts that check
whether bootconfig supports -h therefore report a failure after it
prints help successfully.

Advertise -h in the usage text and return success when the output is
written. Share the stdout check with the display modes so -h also
returns failure if stdout rejects the help text. Keep the existing
failure status for invocation errors.

Test a successful help request, a missing operand and a help request
redirected to /dev/full.

Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
---
 tools/bootconfig/main.c             | 21 ++++++++++++++++-----
 tools/bootconfig/test-bootconfig.sh |  5 +++++
 2 files changed, 21 insertions(+), 5 deletions(-)

diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
index 1a0ac55ba3eaca..4f736934805ce3 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -538,12 +538,23 @@ out_rollback:
 	goto out;
 }
 
+static int flush_stdout(void)
+{
+	if (fflush(stdout) == EOF || ferror(stdout)) {
+		pr_err("Failed to write bootconfig output.\n");
+		return -EIO;
+	}
+
+	return 0;
+}
+
 static int usage(void)
 {
 	printf("Usage: bootconfig [OPTIONS] <INITRD>\n"
 		"Or     bootconfig <CONFIG>\n"
 		" Apply, delete or show boot config to initrd.\n"
 		" Options:\n"
+		"\t\t-h : Show this help\n"
 		"		-a <config>: Apply boot config to initrd\n"
 		"		-d : Delete boot config file from initrd\n"
 		"		-l : list boot config in initrd or file\n"
@@ -577,6 +588,8 @@ int main(int argc, char **argv)
 			render_cmdline = true;
 			break;
 		case 'h':
+			usage();
+			return flush_stdout();
 		default:
 			return usage();
 		}
@@ -600,10 +613,8 @@ int main(int argc, char **argv)
 		return delete_xbc(path);
 
 	ret = show_xbc(path, list, render_cmdline);
-	if (!ret && (fflush(stdout) == EOF || ferror(stdout))) {
-		pr_err("Failed to write bootconfig output.\n");
-		return -EIO;
-	}
+	if (ret)
+		return ret;
 
-	return ret;
+	return flush_stdout();
 }
diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
index 05d88b20a251fc..262a379742219d 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -41,6 +41,10 @@ xfail() { # fail test command
   NO=$((NO + 1))
 }
 
+echo "Help command test"
+xpass $BOOTCONF -h
+xfail $BOOTCONF
+
 echo "Basic command test"
 xpass $BOOTCONF $INITRD
 
@@ -290,6 +294,7 @@ if [ -c /dev/full ]; then
   xfail bootconfig_to_full "$TEMPCONF"
   xfail bootconfig_to_full -l "$TEMPCONF"
   xfail bootconfig_to_full -C "$TEMPCONF"
+  xfail bootconfig_to_full -h
 fi
 
 
-- 
2.53.0

