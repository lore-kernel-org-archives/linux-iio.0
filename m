Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628065;
	b=lmMH9WgQ/ephO3D3jTlreQR+jar0FeL4DmC9Hg771Vmxx4fWaELhvBjqg7BPYCLv3rIh
	 4g3KmF9vZQMoYb0q/fievh8vu63ekzyXw0OvU8hEgpvw5KP4737cPFLb/rS1O8oFlUpt7
	 zh6mq8bfY/gCVLOZueOZkN1QLMRU5oKkB7eAlZE0125YMHzLpE2N0yh2s0Z5kC+XiMuPc
	 YUEmk6vbumDmL0XL9c8rFq+JNDU+WFyyyS2v0MDdG5+4fr44Ur71TNjoNQ+Z6jxGHowJV
	 rG9kEKi2eyPjKefcKPkX/eIh0AZANE+PBMaZ0r0WvIiofAWHDEHjfQ7OB+NOdwAKlKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=eYytCdWvFr0ZaALWy7fnfn8E/kI8OmKgRNPH2BFFDjg=;
	b=rE+s2PYVuiom1EdZlyhjEY1jCAZ2RZOWQhTMNgUQmgkIYRB4r7uzwpg/BcmdhHwsLRvH
	 uKnX7oUU6ZqMY+Q5EhDsctEaTDjl/pHY4xlpUBLFc3jJ/ZXELK2uCYof8jnhn15n+ofX6
	 0DGi6xyBkw031lpIUh56uFuF2fysfZtsOCl02yFrEdiiXqw3UKfw29p3B8zMWDiCR4DXQ
	 xGARuSdkR2nZ5ranqoYGdsozNnQe51mw6p8RFJyOguCyKeZpfHPIBB8/dLQqyY+Hi8iV1
	 QQf3PcwiXSBJYdIOePlcEGUPABYq/PCE0Zw6bVM7QdwwL1gMoSOPCKlFa1M3cDbouEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZ+mYG+h;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380C4606A31F
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 07:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 380C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZ+mYG+h
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a2af4c8d00so3612487c88.0
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 23:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796628064; x=1797232864; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eYytCdWvFr0ZaALWy7fnfn8E/kI8OmKgRNPH2BFFDjg=;
        b=DZ+mYG+hcg8LyF30NT+t+qeFkks+ZDktMi8VF6mCyt1tndsOarvZEHDQJ7dKc351eD
         dAny3QdTV6y/oCSOeWmvvBGSNNLRe5KiWSn/PFwnWRXZLEc1L6Lsxqw+yI4oPz3KBki6
         G5MwGqhMWb4lAOt3azpUkU4g3mConbLvS3m0mFWUJiE16zXT7wEIFcOfYaAaXRyZt93P
         jiRb/1fJEnXWuqpy/02JwAZqfD/Azi7d6ryI1iD3Fl/TDJ9wsDVAk+XFC+rHYkyRzo5/
         Qgqn2DnM72ove/5XMtB0euhYfHd32zPc2Ba2jLi609Z9SIm5/XTn8U5Fi8/Mn22Py3Ne
         p9Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628064; x=1797232864;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eYytCdWvFr0ZaALWy7fnfn8E/kI8OmKgRNPH2BFFDjg=;
        b=RJq10vP7iCT6GLShOJrIxDr5Lqx7vinrQJGlPmqFOe+TC9WnNqcvMV5vR9T5a5+5bY
         Fr78SZ/NRhD/EV9rs15FkssXOIf4Gr5UqAvZxsfRNjbEkk9RewMNmYwJdA17o8I6Q5aH
         U+6h/DTpA/A4hbKNLGipJS3f8CUQtlXaP6FVaR6Zi5HSwaMNh/9nzm8G3lBB618zjv8p
         4Iunk/FXXnrmElAgN3nD1Cz5g/6j5uVLBv2GFdVkPW/EwGG95aeSMWLUNjHjg7Ln0yOJ
         R9j2VXWdDw22RzsBGhZWRakHdWPIie91emZhywmFpcC9+VgDsI3g7tkszVSwbawHS9Iu
         B+dQ==
X-Gm-Message-State: APuU4Z+WdlEm20ewnwGqC9RBm+mEF/hf0gkZm9L80EGysW41ETPPCaf7
	1zszYMPxn1LO/6A50NCDv0llaR8ChNo5PdspHpxy5J59/57m3kLPxSaeDjluaA==
X-Gm-Gg: AZFdTZe1gucPclPr/KWD2zG44jwqPlMi+lG1OK26ku8phLHQYbxRQWYvnpCzLLDmfEP
	QBxr3/878zGsyYa8qPLE0Xb1fkb8hngAi2R/OD9Hu8NGkd5lriZi2TV5e1q81kn61JkRspEGaST
	B7ptsiog8o/EiYeorGtlpCd568eLQHSZk1hQOdYPiMx/rIth8HPTe5R3gshENhSKFudJmjM6Jxz
	zwP8Ut0caG/N6wiicEbB4/BWkNkBWER000Dw567KxbLDZt9AcOvAwgUYVHHtHhzb6k++CqxIaj6
	Kl89rIpgqcN+lQngAiQ3xVQy99G/USjsEcDi+SqtW1qjbusiL47jBzz+taTrTYYsPMTmdE8gBwL
	fTGotYpdf4CVgxTenGtRPDjKbO4dqsbdSFiCQlGhr4rL8JrU3V3jKiN+bDYLggdwvwivjgtgBZv
	W0vd7ghAOZGHQg7MkRsbWdUSSMPWunxrMS7fgb9gk2ud+asUISqzQkPpNzHBBuEvz9NixirW/HC
	rfISCrwekpxW1I+MsMNu59FKLspqDkRCoWooMKVPR0KAOzOvdv8UytMbbkKnzXyCTTHbBGeOYFz
	Wrx/PqP5XfZAf06A+vId7SU4lh+9YNscTFkM2bvq2c9csf54avUz6Hx/Cw==
X-Received: by 2002:a05:7022:221b:b0:1b3:a9c6:b293 with SMTP id a92af1059eb24-1b5d7118900mr16179963c88.25.1796628064126;
        Sun, 06 Dec 2026 23:21:04 -0800 (PST)
Received: from hu-ckantibh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm34613465c88.14.2026.12.06.23.21.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:21:03 -0800 (PST)
From: Sanjay Chitroda <sanjayembeddedse@gmail.com>
Date: Mon, 07 Dec 2026 12:50:50 +0530
Subject: [PATCH v3] iio: magnetometer: hid-sensor-magn-3d: remove redundant
 probe errors
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-19-oct-hid-iio-unified-print-framework-v3-1-ec0385912bce@gmail.com>
X-B4-Tracking: v=1; b=H4sIAFFeFmsC/42OzQ6CMBAGX4X07Jr+ABVPvofxgO0WVoWaFlFje
 HeLXjiS7GWSLzP7YREDYWT77MMCjhTJ9wnUJmOmrfsGgWxiJrksBRcVpPNmgJYsEHl49OQILdw
 D9QO4UHf49OEKyuy0zrVwRiuWZPeAjl6/0PH05/g4X9AMs31etBQHH96/T0Yx7/5RwYu10VEAB
 35WJbdVUUhbHZquptvW+I7N0VEutFKv1sqkVS7XpUNRVzlfaqdp+gLvEJhrRQEAAA==
X-Change-ID: 20261019-19-oct-hid-iio-unified-print-framework-3c877471fc73
To: andy@kernel.org
Cc: linux-iio@vger.kernel.org, Sanjay Chitroda <sanjayembeddedse@gmail.com>, 
 Jiri Kosina <jikos@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796628060; l=4551;
 i=sanjayembeddedse@gmail.com; s=20260702; h=from:subject:message-id;
 bh=Qxy4Di2f+zFtC/+pE98Lac+H/Aomulnn1P/3YZzsHaQ=;
 b=3K0ah/xDS/oqSDtXrD5Q57pFJ+sN+SqRmm7K+7Uf48Vx2uQTmMXn7tcPl8pGhZNeVXQ8zwmok
 xDPm5dQu3isA3zVs72arahiHOXviyczS+kXkpL1TT96wDsviEnx0tEE
X-Developer-Key: i=sanjayembeddedse@gmail.com; a=ed25519;
 pk=PcneEFtkmY+Ldl+KmOTpB/Q/HDsqko6Fb0/Z/5cuycI=

The probe path emits error messages for failures where the returned
error code already identifies the cause, or where existing debug
messages from magn_3d_parse_report() provide sufficient context.

Remove the redundant error messages to reduce log noise and simplify
the error handling path.

Also replace the attr_count and *chan_count checks from <= 0 to == 0.
Both variables represent counts and cannot contain negative error
values, so checking for zero is sufficient to detect failure.

Signed-off-by: Sanjay Chitroda <sanjayembeddedse@gmail.com>
---
This series provides consistent support for logs in probe() path for
HID IIO drivers with suggestion and input from Jonathan.

This is followup series on top of multiple sub-series submitted for HID
IIO device drivers which included fixes, devm support, cleanup and using
preferred kernel coding style. This series adopts a common logging
approach throughout the HID IIO device drivers in probe path and from v2
6/7 commits are part of the iio/testing branch.

Testing:
  - Compiled with W=1 for each patch in series
PS:
- Sashiko reported an issue in a different driver and noted that it is not
  introduced by this series. I have taken this feedback into account and
  will address the actual issue in a separate series focus on that driver.

To: Jiri Kosina <jikos@kernel.org>
To: Jonathan Cameron <jic23@kernel.org>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: David Lechner <dlechner@baylibre.com>
To: Nuno Sá <nuno.sa@analog.com>
To: Andy Shevchenko <andy@kernel.org>
Cc: linux-input@vger.kernel.org
Cc: linux-iio@vger.kernel.org
---
Changes in v3:
- Following Andy's review comments, replace the <= 0 checks for
  attr_count and *chan_count with == 0, as these variables represent
  counts and cannot contain negative error values.
- Keep this as part of the same commit since the count checks are in
  the probe error-handling path being cleaned up and do not represent
  an independent functional change.
- From v2 series 6/7 changes are part of iio/testing branch.
- Link to v2: https://patch.msgid.link/20261127-19-oct-hid-iio-unified-print-framework-v2-0-3f476fe1a940@gmail.com

Changes in v2:
- Following suggestion of Joshua, remove the comparison and change the
  checks to `if (ret)` as respective devm_*() API `return 0` on success.
- Link to v1: https://patch.msgid.link/20261105-19-oct-hid-iio-unified-print-framework-v1-0-0b360d9552d9@gmail.com

To: Jiri Kosina <jikos@kernel.org>
To: Jonathan Cameron <jic23@kernel.org>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: David Lechner <dlechner@baylibre.com>
To: Nuno Sá <nuno.sa@analog.com>
To: Andy Shevchenko <andy@kernel.org>
Cc: linux-input@vger.kernel.org
Cc: linux-iio@vger.kernel.org
---
 drivers/iio/magnetometer/hid-sensor-magn-3d.c | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/drivers/iio/magnetometer/hid-sensor-magn-3d.c b/drivers/iio/magnetometer/hid-sensor-magn-3d.c
index 8d6327628c59..9e8385420d97 100644
--- a/drivers/iio/magnetometer/hid-sensor-magn-3d.c
+++ b/drivers/iio/magnetometer/hid-sensor-magn-3d.c
@@ -357,11 +357,8 @@ static int magn_3d_parse_report(struct platform_device *pdev,
 			attr_count++;
 	}
 
-	if (attr_count <= 0) {
-		dev_err(&pdev->dev,
-			"failed to find any supported usage attributes in report\n");
+	if (attr_count == 0)
 		return  -EINVAL;
-	}
 
 	dev_dbg(&pdev->dev, "magn_3d Found %d usage attributes\n", attr_count);
 	dev_dbg(&pdev->dev, "magn_3d X: %x:%x Y: %x:%x Z: %x:%x\n",
@@ -373,11 +370,8 @@ static int magn_3d_parse_report(struct platform_device *pdev,
 	/* Setup IIO channel array */
 	_channels = devm_kzalloc_objs(&pdev->dev, struct iio_chan_spec,
 				      attr_count);
-	if (!_channels) {
-		dev_err(&pdev->dev,
-			"failed to allocate space for iio channels\n");
+	if (!_channels)
 		return -ENOMEM;
-	}
 
 	for (i = 0, *chan_count = 0;
 	i < MAGN_3D_CHANNEL_MAX && *chan_count < attr_count;
@@ -401,11 +395,8 @@ static int magn_3d_parse_report(struct platform_device *pdev,
 		}
 	}
 
-	if (*chan_count <= 0) {
-		dev_err(&pdev->dev,
-			"failed to find any magnetic channels setup\n");
+	if (*chan_count == 0)
 		return -EINVAL;
-	}
 
 	*channels = _channels;
 

---
base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
change-id: 20261019-19-oct-hid-iio-unified-print-framework-3c877471fc73

Best regards,
--  
Sanjay Chitroda <sanjayembeddedse@gmail.com>

