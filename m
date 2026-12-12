Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093161;
	b=L9z+6mRvyI2rd9MdI2cyRlB0x5fPsFahOz1PXiAHgEkD8aCS9tmIO41zif3YpvK/xhdL
	 FqTICJwxvFNkvwXK5B7e5y+zpL2o46LZs/AVWFwzuh9ePyt4xh+yPtF1M2JRSYDDqQNYQ
	 OGkAlaLykOhpvm77rXJI/xlWFd9aAt88FjosEIKbciEX+wyG4xhljE8BJl3Zmb6+GSc3A
	 ETk7FRd+iuKhewcmLw4pMoJF3NLu2A418QWg0T/CMevhcGhluQzEUQFO+BP5WDm4x/MN2
	 5Vq+rMetzwr8n8IAsfVUdV9iZrIw9PZq2NfcEssD55yUzH6wvonKcfOY+UlPDSwH7mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eckNpMbcLZMIfopwX6aCDsGLttJzhwFgv7AbPa+9D+0=;
	b=sYyTe2llklU0t23IfCuDYGIzThzcAiVMRTPwMNDt2HllPYh0W+2TJxUk4DY47ggohiJy
	 LBp4AYQdvOFBDV6PQJx3KMKLhzL7J1zpJX+5jrZn63sH8YAKJJBulMcy/TudkI126o624
	 oeXPUC3DJHzxQEl3GUuyPTpWDHxIpJJiUbSnFpVqtTeeGGpKV3LuHSSa6jORtM17N5Qdj
	 EnubLSnXC3pNeeNl3yQazM/sxL+QcqB6YqpUqHp7dmi2I6fu4Eo21u3ymbgQKGTx8kj8p
	 gopH9D9LoI9xG1i08fuvAvMQzDLL2eyXWTRNx0nyHTnGP8m1FnCim5ZN46RN0/K2Ifg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5ExsW7Z;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA81606A31A
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 16:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FA81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5ExsW7Z
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-389f893ae43so65147eec.3
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 08:32:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797093160; x=1797697960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eckNpMbcLZMIfopwX6aCDsGLttJzhwFgv7AbPa+9D+0=;
        b=l5ExsW7ZbHhjdqfjQBSnZ/m42g/76pM4mMTORmOcM2fFeClquo0fGzIyxmNdUGJJ2C
         IqFn46f27Gurm1YdAYAB7d897JSln6Uu1OSeg59Jpq3S+NduFn3lKdgp7W72gg85zf9a
         z7BNdPt/sePCQkMHFsac4xd9URpTmgDgYp90XWMgDUL1an8cFH0Tfec2NNrDOGMNezfW
         K30AICmufdbKv4tTgUC95sDOH+uGYLvPvSCbzwi03g7OXdFAxpJUc3U5OOh4VugYGuuW
         3C7SU28siXNvXFig2dWo8FgVSIXDp03Ta7NhA0se6gcJN4eopJTRcxPjDu10l2mADhVv
         NK4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093160; x=1797697960;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eckNpMbcLZMIfopwX6aCDsGLttJzhwFgv7AbPa+9D+0=;
        b=kVBSvqJpgrTmiUeEqRoEwAk0ucjDa8QuP3s54/ibjSTvYj83F+ibtndrz/IpainPiN
         7pxf6BeUC2AhUuelcocwuRfFkNJ7Qwv3aUyfP8EFO8X5DBTwQd5rHZXNtXRDn/iueY77
         LHDCmlvcdVVaqPlFtJ+w3JAc83o+Uramhxx8W26AggWbJFS7Gf9R/27gv7VdSXBVOOQJ
         sJOPzi7dBcMB7gQxm/MEJpr3yyL/OOiGIIgjBgbXpDTXBfYSlXQku/CoIBO6S650Djzx
         z0owtiRqbYofB8R2S3G0Aak205UtC3S6KSk74qW7J68G9nLCOmp28th+ro9YFyEk69cf
         xL7Q==
X-Forwarded-Encrypted: i=1; AL+hErG8EmoYf6uqs1ivZBZRH7R3rPqdfWIdkdG5GmYNeZqhX+P3P5etNtcR1Yeu7pCaNt5MBX5TPWHMUMo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8O/JwQ/xiTghqQD7t5B/YX+rSM0KxFAEtax1JgG+Qsv6NJYav6
	0E/PHXlH6Vysk0FhO8UkesKGi27B+s41MK2BGwPe/yuQaA6+tmkdaYMI
X-Gm-Gg: AZFdTZeloIAuI7EPcF7uhZvmz6vhJpHlaLt1PcRgpd7rneQEt8dIOa0xWNCqnCgQVM1
	GuihUjX9WLiU7J0jDKOJnTsBeB8BLtqTfU+RZA7hj0oQr8kBY9j1POOTwA/jBqGSM9tHnY12TZm
	VVqBmZ9gFvTHdtUrXgN+q7YWRgBfErFVal+TneaXq3MNVyf3il3aaZaLMb5snWW7D7+44vQ/AhC
	qc/ouEAzETi+EvLrMfxFZjVzG9U5Q8wl8N8z8rrLKFN1rPMa6N3VqDuZfunfLkHhNogBZ2/lGKC
	Esb+DTp99Av1a6BdnBShOA2WgRrmC+7d28LfxRuL5TH2ZDBWjG31ptTwpXgJUQq5/5xksCpB2eQ
	/Vox2nq2jLoRXRs19qPPmB38PArz4gZrINHxRYONNTqN5ZPjgLmxpYaT1e7JbRbxwrd56hQHkOp
	jpskkpseFK2qZfhT+z6vFl1fKq5w/34FI8O2sUBwYdYA5J5nGAEVDOb9M2vEhp++HlgJmdWknii
	MJVTPPY1LxcsuGKBXNSpQrSLhT7FRRpgMVg5bZZWwoq2eBMBhT1GNaXiSxxi5TZOIxwhtPIuyFf
	OuvodabzrNW+lGlhtaGCN3Fw90fBlGp4L6y2+rHQzAs7IFAvGMMpdO737L0XG5FAoIe//i79GDh
	HHu23/fJm08YKXWyZD+AaZN2hgnDb/vXF921KNfd0e5cpePoNV6IvKNzI+PpojNnCv8s6URyKC5
	cwM5f1VdY=
X-Received: by 2002:a05:701a:cc0c:10b0:1b5:d170:5b5a with SMTP id a92af1059eb24-1b61aa14067mr5489603c88.2.1797093159345;
        Sat, 12 Dec 2026 08:32:39 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:28:50e6:2c29:34:4d10:561f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068077sm8271454c88.2.2026.12.12.08.32.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 08:32:39 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH v2] iio: light: tsl2583: load the defaults before registering
Date: Sat, 12 Dec 2026 22:01:44 +0530
Message-ID: <20261212163144.98636-1-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

tsl2583_probe() enables runtime PM and registers the IIO device before
it loads the default settings. Registering the device resumes its
parent, the I2C client, so the chip is first powered on with the
zeroed settings: tsl2583_chip_init_and_power_on() writes an ALS timing
of 0xff (a 2.7 ms integration) where the default of 100 ms is 0xdb.
Userspace can also read and write the settings in that window.

Load the defaults before enabling runtime PM and registering the
device.

Fixes: 371894f5d1a0 ("iio: tsl2583: add runtime power management support")
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---

Notes:
    Found by comparing the driver's bus traffic at probe with the settings
    it reports, in a test harness that runs the driver's own source against
    simulated chips.
    
    Tested on Linux 6.8 with the driver bound to a simulated chip, with and
    without the fix: the first power-on writes ATIME 0xff without it and
    0xdb with it. Not tested on hardware.
    
    The patch, and the harness that found the bug, were written with the
    help of an AI coding assistant (Claude).
    
    Changes in v2:
    - Moved the notes on how the bug was found and tested below the ---
      line (Andy, Jonathan).
    
    v1: https://lore.kernel.org/all/20261211202731.72090-1-ayushkumar2.0ds@gmail.com/

 drivers/iio/light/tsl2583.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/light/tsl2583.c b/drivers/iio/light/tsl2583.c
index 2d041b753..564d75ff2 100644
--- a/drivers/iio/light/tsl2583.c
+++ b/drivers/iio/light/tsl2583.c
@@ -841,6 +841,9 @@ static int tsl2583_probe(struct i2c_client *clientp)
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->name = chip->client->name;
 
+	/* Load up the V2 defaults (these are hard coded defaults for now) */
+	tsl2583_defaults(chip);
+
 	pm_runtime_enable(&clientp->dev);
 	pm_runtime_set_autosuspend_delay(&clientp->dev,
 					 TSL2583_POWER_OFF_DELAY_MS);
@@ -853,9 +856,6 @@ static int tsl2583_probe(struct i2c_client *clientp)
 		return ret;
 	}
 
-	/* Load up the V2 defaults (these are hard coded defaults for now) */
-	tsl2583_defaults(chip);
-
 	dev_info(&clientp->dev, "Light sensor found.\n");
 
 	return 0;
-- 
2.55.0

