Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599042;
	b=UCjnxiQJZFhKcZv1l2jet7h1PKhK43ECQcKb2oT4x8LQljwLG3Fl7bYqymjXnUrAPoQX
	 4E3GJFOOQAcPZ/5HPi71ASCeSDb9XYjMxG4Pxfgl/7VBdGqRqBws4ko9LiJ/KvUvcSDCy
	 PeuVvb0wLJ6zLwrg3OT2WIJhMB8XH2PDmaAl9yiFVj2aSSO9485KH4lnWRRMLcRnrd4qI
	 VtvYDXm7TXFt7Y8srcgPUo6WHpR0Mdpbu7juxYvrxHnpWuSr1jmamcPrsZuwh4omLMb9e
	 BQZBFUTmEYnJ1S1HX9YZhDWFBv+fnT4d1KO3PIe9Jg/OtD0D8DyBN9AILDt1c+YeAnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3pBNL9ACE26eF1AsThxEl8zyYCA16ez0oxaVTpGLBvU=;
	b=FlHVQvVDdRlzP/WTOGwzL5d2fd1w0kQKFD4tywGc/Rljk2cHNhp4ph5qAI9Sf6sYSEPl
	 sY1cxSH3OTksOWuAsbntl0rEIF+qRWBE6nr3vd3vv/qqTMO3PTHJpKbQ8SKz6qoIghgvT
	 0f75os6w+70fDhKmGuvKa5lTuWIEUrmJYzmc/CeH0RZnAnVEViNKBrwpYmK+y9xbk8bVQ
	 Ym8RkcCDvpxxsqLZ4dS67nz8kAcGKHc0YpP/SK7BDKEhdFein/ow50k93J54Ph3sLllRz
	 JAkW4QVf7G0cesDPapvWNDSLofGEojR5B8pZhBLBlBo0m2cg98552nUVR+3qXzSz0cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CymHG7lo;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E37606A332
	for <linux-trace-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E37606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CymHG7lo
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so20824125e9.0
        for <linux-trace-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796599040; x=1797203840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3pBNL9ACE26eF1AsThxEl8zyYCA16ez0oxaVTpGLBvU=;
        b=CymHG7lo2hIV2kyATSLBU0+IcE8mgGRf7qO5F5cflNIWLz8caPVy1zTaUJL7R0uMXz
         lzpE7b+uRHtHTVewnOA0eXbneQLZtQ2V2BzeaBo5pf3GFc6AHhsH3QZbNUoabL1AgqL4
         jZbMOAYsX2giSiYWnT4Az3Ffmos0RseOZo5Ow3+bv3chxbMyv3dcgly/AEuXCECOs78j
         4UchTVh92e9IgRnYqUHAI8MhaE4nyvs5GemV/ygDMuAusP/bq9sF6vO3XWFRja3G8usb
         SSZ+mqX2JDaQFc4WKcpgFTv/+TNGCYhDwgnwbhe/NUtdqVaBxGMdwnMak+sfokjftZSd
         7Dsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796599040; x=1797203840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3pBNL9ACE26eF1AsThxEl8zyYCA16ez0oxaVTpGLBvU=;
        b=Qo0s58FDZLrSslpK/l2fOXz8ta5bw/MQkOLIRlaWbTX3PX30uFW7iJTdfkF/nNU2OC
         5mzOr+mo8f0XcpxCb8bDG+0+/kdakaThtm6hjtJs+W8yShZCGTp5skIBa1doe92LcZ4m
         XFa4WP7kTNXQ+SE2JgYoNH3FWGQhQ+fLFZrpP+R1bnYoXjUU2P2bdvX9bS2KukBOGYXE
         qhKrkQ0v8cn1pCt0FyU6O57BB+lceLbA+nrtT2xGgQH4HEkA3C4l+TTeTpPdUu9EM5bs
         QdfXeECBEJxf6KJhMdbA7/O8zBcN+v+rcqKj46hot5Dvq9+jzjeuPrTT/UcPZeNUmXx0
         QTXw==
X-Forwarded-Encrypted: i=1; AL+hErFN9uOEzOCcVym55e8wzZYZCJ4T1PIlVeYVFC0/GgkS7x4FBeWJA9q/kWehsypUi28IvhdkKB0x2nhx4dHB0siRmpU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JZtpGsXW8O9X/PBlh02txSEh1TSJdZqN1Jkt+TSBsYGd9P97H
	9pGCNxmIpNqXLXFU770JYgRHyXpieoxUWxsP2F/YDosz7qxmtiF3hYmxiY/qVPP8
X-Gm-Gg: AZFdTZfAlGh2DC1Wkgq8HbCtCtt0p931KhG16rjwJDJaBXJ6Dd3zRXpKTjw5cQafObl
	651lNVVg4gKQjeGb3yNV1hzU0SQlgtww8toXiyhWr/C8oX4L3cM4UxX3fZpG1a3yNSX2X8BgdaI
	EH5BJEN2MijYNkzYvqsxSPXrCjd1rPrbJOaj7jKBok2xQiMMWgByyRgwIojXO7dfuX/Qb0IP/SV
	nbATROfLWYFfmu5PkXCF+prbCVsl9eHO3KCgki7w8slbawe2aEMzjqtesCnZ+9Pf867Pcvr76Tp
	TZFZKH4rAp6u5pOJRCwcS1Jd7lI/XhDIlRh1kvnYBg4B5kL6QMAqpHijVoQwryakgszolJgquFU
	gly4VuqDUoEwmZc0TKdECN/F50NnlTP9rxYJJaU+k1VA3Y0GhHYeAPlcHrIg2lnV6i3X6vJVRoY
	zR0AVdCZTNllqo77WKq93KrJGto3HG3MVwwlXgwDIYt2x9enaQgz6/opKY+WiosYxafUQXnBu7/
	WHRVhBWe80vPTF4tddaMj9LVBQFd93Rv/KG8KhuvRtDC4Q3/21NJZY1WJ3TQ2JgMwVTBCRty6MM
	6ixNckgbwH6qiKgM+ygpXYVl03ZYpP4UUKf2pkWLM98zJW+aPFVjWvCtfCqlF8UUYeVSw1KaGu6
	+YBvKHadFtVQ4KOABLm4gPB4haE5R0P8cBSB5cd7Lc5bQBbKmDvD41sttmTsP06T9Qj1a/YCTWm
	C596Oc6wQHpXYhVvuXStLXiJ+FApeZtsqXIqcj3TIsWZDbk5mrGKOaU4QohIUNDF+m0QjFcVGbw
	dzfyeU+K1cZEFS1Vw==
X-Received: by 2002:a05:600c:3b1d:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bbeb8df168mr163015485e9.33.1796599039648;
        Sun, 06 Dec 2026 15:17:19 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-6c6f-935b-8877-4967.rev.sfr.net. [2a02:8434:fda5:4201:6c6f:935b:8877:4967])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d6asm19709978f8f.25.2026.12.06.15.17.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:17:18 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] tools/bootconfig: Return success for -h
Date: Mon,  7 Dec 2026 00:17:06 +0100
Message-ID: <17d6828e190d1e18e7db261d756ff15d27fd0309.1796599025.git.edumucelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796599025.git.edumucelli@gmail.com>
References: <cover.1796599025.git.edumucelli@gmail.com>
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

Advertise -h in the usage text and return success for this option.
Keep the current status for invocation errors. Exercise both outcomes
in the bootconfig test script.

Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
---
 tools/bootconfig/main.c             | 3 +++
 tools/bootconfig/test-bootconfig.sh | 4 ++++
 2 files changed, 7 insertions(+)

diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
index 1a0ac55ba3eaca..7e14ca5999705b 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -544,6 +544,7 @@ static int usage(void)
 		"Or     bootconfig <CONFIG>\n"
 		" Apply, delete or show boot config to initrd.\n"
 		" Options:\n"
+		"\t\t-h : Show this help\n"
 		"		-a <config>: Apply boot config to initrd\n"
 		"		-d : Delete boot config file from initrd\n"
 		"		-l : list boot config in initrd or file\n"
@@ -577,6 +578,8 @@ int main(int argc, char **argv)
 			render_cmdline = true;
 			break;
 		case 'h':
+			usage();
+			return EXIT_SUCCESS;
 		default:
 			return usage();
 		}
diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
index 05d88b20a251fc..ddf32cd641353f 100755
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
 
-- 
2.53.0

