Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797133022;
	b=amzYnyy6gUL+4cGMOHgBiUo9FzMLtJId+5F24xGcq7NqUUus0M7GH49IUf00zpjaZmvN
	 jzJ0jo4W1XLrGaisyqBNNVBj4rReqEF++8EXl4NMu1vmWZFvODHrWk5GZLsXPPxx5iVsS
	 mINXalYzsaRXd3UGU5f88eB+P9LneLwpGky0+nILGBFoRh6hmXJFZXFcmbeiVz2RMG7N0
	 D7PMz2MJzOEQASjhydMQWFpC0ZpwVZHSXjECzyKGTAshVpZSJGcEvUupf6iVKARenPFov
	 88KcRoS/dAmyLFxQyervF9Px0E/ZpqIa6bsdOlmI711Uj/Il0ZkA1UD6poiV8ykCTGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LA2AnQ9uxQLNe5CrfHApe7sqN4+wI6PqV+6GnMX0Ea8=;
	b=1PIbz65x1Z+wfyrfaYc7apg0a4iH7TKPiF2cr70BJPomY2vzo8D6YYV2jWITljVwylBr
	 m8Kjd2CkBDuUQQWpG2pW89TkTctB9OwwuQMVv3pMFbV8Gd2iaFMP0fcsyDv4vT9JgEvJL
	 iRCMG98/EWXaDSZWLsL6cPTdd9dhwwcpcTz9azeatOfoOyZ3eaH/FP4w1GdoB+U1IDpb6
	 PlhrOwW1I3fNjPiqojYVoFVEX2LMj2/zJIWzghv8/NA+u4E6VXNaDcfZM45EQGAepbDAc
	 jdpWUsgEz4jqwoi5neT0OMjpG6Qdc8CLThcOzVgVNVaC71c8IZnDyYx5pY1tfP+ZBZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4cOYTXV;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7923606A327
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 03:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7923606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4cOYTXV
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386b921f2a5so189213eec.1
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 19:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797133021; x=1797737821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LA2AnQ9uxQLNe5CrfHApe7sqN4+wI6PqV+6GnMX0Ea8=;
        b=n4cOYTXVuy6HKJOVKrNOoyo1A3a13DCaXDhdx+xwwcHaQwvqlJpJriH3LijUpU8bCj
         OAcPilyqmuzHy7Lok8pOuZKdHoZChZ1gTOQZBXwoip89bY6IQx+xF0uFtz00sLclT3br
         yuLWtlYoF7Fu46PsOxP09u21I8dom0dPU2R+BGv/+0r4YR7gpDDQgZAgrj3ShCxT8SSm
         ZkFbkFjnBnTm7G9GO7erlMWinM0hMQ+DRrQPEq3IyoVAK63WanYx8gUN7dB3kDu1udW7
         +11hEpDQx5Xri7d11/FSqQADKqaoVfz/aki5GsamYeUMJSe8HJkstg9MvkJFOGHjkqDN
         s8UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797133021; x=1797737821;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LA2AnQ9uxQLNe5CrfHApe7sqN4+wI6PqV+6GnMX0Ea8=;
        b=mp9G8/JKBLfBgaRZqxq1HxSQZ/4IVjsATn2VoQK8/NQk3CZ1o872Jre4hjKNGm/VZO
         gtgt0TdRhmX4VFgC8oKQEVZUtVCmBgWOkyY8PXqu0UcA97t75wDl3ZJK6D07PZGYVbgV
         dXibK3E6Dt14NgeHIZORQIRitIm9mx91RY8nBj2Ezq1FpwUs0MBYC8qOzhPD4v68LQ5S
         iID86MYxb1yq1lSeECBpqyBfUfYcxiOPo8vvI+jzgd7gSuVaD4PA1oHI91CFeIoSjO8v
         LeH5AiXLuRh9cOKJTZFwZvbSdLt2bupby0eplRhkYUbl4P8J2QDlz/Qb8ym3W9cLXJiA
         r88w==
X-Forwarded-Encrypted: i=1; AL+hErGou2AlByScGDTNrZ6Kr6fFNGGa4i+O+vGd9O1Z3UpfHG6WIvCbQTrFUgSLctrKUoDFjTSC1qeXjGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2uc64OlFV2ghKInbkMbBJzRvAwMoUMnNJiqCexpPDqzjQiyah
	MNuhf0RKr426WMAUL0wU5H6g9xw+RT690cMS4kM5yRX1jgBvweUY6cixbvHa64c3XSA=
X-Gm-Gg: AZFdTZcN9vTALByOInN+bgsgPPCItBzbDYie+iam4u2piJgdEeb/1HkV/By4In4neQ/
	UY2CkoSbUHZN2kNKSW4bJ7Z2VWizhVw2SVgzrYEJXynQ9xujF4Jrqyoo6Uj0Uofu0Z8S+5Vsym0
	qy9a2Xt7zY4WWvVHhLBCLwLy2waZISm6xbtp6H9b//IkqBkio/ECEIGhVHGgYbMJ5vUZIBPjPpT
	JEy69W8jNWQSBXshTCngS1t218EiVchQplbb7TZnevjuLooLyO6Z7kZ48YyvX3/fPfPHs+YBRY8
	vsxz0zbmz0oQgY9baH3vKFNwXHh+AAc+XC6cUze/knDm6joxd6KpMADMeQMRiGEjCsS90FHGTNF
	wVMoT2IAVDPqDYg816faIJDfnGkp35Vd40HSFEDhlhKpE482kkS25YUmjtJOtNZWASJyg2TFL5Q
	+ZHYcysXX/Y0d3aNn/V1e8oQ6Q4+D+5Z6bHrsm4BetnxrY6WME3+ew85NGEM7fubsyKYo0dCI9R
	Gl91Iw/bfHrmIPdrNNsNtJXF2RX79w/eccbfkiUGP4MDPTVIPyqM1bzURFYInZ/s8wKicV3iYbs
	mARGM0Zp2gnypfHfPSY1sKf9dE0VkuGt3ztYF4duJY6GonKvaSsCXfODTo2ClycmjlU87cEVbYI
	DZXXtYWh5TZvHSNQS2okNmeBbsa8e9Ze0f3XbkwJCBdm9ZT/5t1782x0/KwDvSx8D7K14U+k7hY
	AwwCnjag==
X-Received: by 2002:a05:693c:a7d6:10b0:38a:3c9:cd18 with SMTP id 5a478bee46e88-38a03c9d106mr1931804eec.1.1797133020711;
        Sat, 12 Dec 2026 19:37:00 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:3a:cf81:60ff:d60b:6532:7db2])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm14943823eec.28.2026.12.12.19.36.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 19:37:00 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH v2] iio: adc: ti-ads1100: fix unbalanced regulator disable at unbind
Date: Sun, 13 Dec 2026 09:06:13 +0530
Message-ID: <20261213033613.14295-1-ayushkumar2.0ds@gmail.com>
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

At unbind, the action of devm_pm_runtime_enable() calls
pm_runtime_dont_use_autosuspend(), which runtime suspends the device if
it is still active, and then disables runtime PM. Either way vdd is off
by the time the actions registered before it run, so
ads1100_disable_continuous() writes to a powered-down chip and
ads1100_reg_disable() disables vdd a second time:

  unbalanced disables for regulator-dummy
  WARNING: ... at drivers/regulator/core.c:3027 _regulator_disable+0x164/0x2a8

Keep track of vdd in the runtime PM callbacks, and skip both actions
when runtime suspend has already done their work.

Fixes: 541880542f2b ("iio: adc: Add TI ADS1100 and ADS1000")
Suggested-by: Jonathan Cameron <jic23@kernel.org>
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---

Notes:
    Changes in v2:
    - Keep track of vdd in the runtime PM callbacks and skip what runtime
      suspend has already done, instead of resuming the device before
      runtime PM is disabled at unbind (Jonathan).
    - Moved the notes on how the bug was found and tested below the ---
      line (Andy, Jonathan).
    
    Tested on Linux 6.8 with the same change to the driver's v6.8 source,
    bound to a simulated chip: unbound after autosuspend, unbound right
    after a read (device active), and bound where no chip answers (probe
    fails in ads1100_setup()). None of them warns "unbalanced disables",
    and the regulator's user count comes back to where it was; without the
    change both unbinds warn. Not tested on hardware.
    
    Found by a test harness that runs the driver's own source against
    simulated chips. The patch, and the harness, were written with the
    help of an AI coding assistant (Claude).
    
    v1: https://lore.kernel.org/all/20261211202724.72070-1-ayushkumar2.0ds@gmail.com/

 drivers/iio/adc/ti-ads1100.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1100.c b/drivers/iio/adc/ti-ads1100.c
index 9957c4d81..1cddfbd0b 100644
--- a/drivers/iio/adc/ti-ads1100.c
+++ b/drivers/iio/adc/ti-ads1100.c
@@ -79,6 +79,7 @@ struct ads1100_data {
 	const struct ads1100_config *chip_info;
 	u8 config;
 	bool supports_data_rate;
+	bool vdd_enabled;
 };
 
 static const struct iio_chan_spec ads1100_channel = {
@@ -425,14 +426,22 @@ static int ads1100_setup(struct ads1100_data *data)
 	return 0;
 }
 
-static void ads1100_reg_disable(void *reg)
+static void ads1100_reg_disable(void *arg)
 {
-	regulator_disable(reg);
+	struct ads1100_data *data = arg;
+
+	/* Runtime suspend may have disabled vdd already */
+	if (data->vdd_enabled)
+		regulator_disable(data->reg_vdd);
 }
 
-static void ads1100_disable_continuous(void *data)
+static void ads1100_disable_continuous(void *arg)
 {
-	ads1100_set_config_bits(data, ADS1100_CFG_SC, ADS1100_SINGLESHOT);
+	struct ads1100_data *data = arg;
+
+	/* Runtime suspend has already selected single-shot mode */
+	if (data->vdd_enabled)
+		ads1100_set_config_bits(data, ADS1100_CFG_SC, ADS1100_SINGLESHOT);
 }
 
 static int ads1100_probe(struct i2c_client *client)
@@ -471,8 +480,9 @@ static int ads1100_probe(struct i2c_client *client)
 	if (ret < 0)
 		return dev_err_probe(dev, ret,
 				     "Failed to enable vdd regulator\n");
+	data->vdd_enabled = true;
 
-	ret = devm_add_action_or_reset(dev, ads1100_reg_disable, data->reg_vdd);
+	ret = devm_add_action_or_reset(dev, ads1100_reg_disable, data);
 	if (ret)
 		return ret;
 
@@ -508,6 +518,7 @@ static int ads1100_runtime_suspend(struct device *dev)
 
 	ads1100_set_config_bits(data, ADS1100_CFG_SC, ADS1100_SINGLESHOT);
 	regulator_disable(data->reg_vdd);
+	data->vdd_enabled = false;
 
 	return 0;
 }
@@ -522,6 +533,7 @@ static int ads1100_runtime_resume(struct device *dev)
 		dev_err(&data->client->dev, "Failed to enable Vdd\n");
 		return ret;
 	}
+	data->vdd_enabled = true;
 
 	/*
 	 * We'll always change the mode bit in the config register, so there is
-- 
2.55.0

