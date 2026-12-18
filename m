Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622308;
	b=Acrmww2ib2h6iV7lfBjXoxkIvuAMrGss1sNfv5ORxKsDt4Vbg7mz9L3kFVKDHjJu+qpB
	 INP7uLvFP4QAjYl65gujd4K2qnUode6ljCUZzx0WuShKmMidjIaG3daQHwCz03824xiE/
	 IHbsYrx+Wr2deVRUHcgzgxXq1mX2dDrrPc5pfnZlXTI8Ld4pECiiHwPfASHnI5lxGci/+
	 hLHewLASkYujMdQUZUiVbSEfYz1mdMEt3g6mvNzvS5Mz/CdK9O+J6M45N0xxwdZKy3PxE
	 r7oU66h/SfByj/HdKIBCnWo7aJJRfEzbDZY+V03uyyyqUcXK/tj9fjBu3rhZGT+B5/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4pyTu4OBQF9Rwh27aDZWUYavjoTJjImNaIXDkLUNFFU=;
	b=fwNmpB2P/8rIHKLyzfHHCaHCpvdnGoVHW9OTg8RB6OnpAao1bpChEGtegp3T2tL7zFFP
	 CGM7JGHyv0DLlNMFumueXhQztAK7iVBpkWHzjhKg2Gt3CC+hk8/3QUpc00OqKGNbBbV7c
	 /vp2M5tXcU7PN3NJjl4XjQrY3b9MBLZUUceHUMDbky+yE4yOh7ERZvjNFLs3OiOEklg91
	 G4gWhcan6Hu+FCpQ56idu+AXQjrcIQte9toFZzrk/RtyD02gtYF6zGCtcQ+/9h7MCsf/0
	 kqkUvkdAwf1+EfuDZx1Aa+ETgZhSpmddaUQsr14Xo1MrxaJLXFb5QllMkgQO9AiRBKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+ZxUAHB;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 898E1606A32F
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 19:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 898E1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+ZxUAHB
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33bb5afa736so299102eec.1
        for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 11:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797622306; x=1798227106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4pyTu4OBQF9Rwh27aDZWUYavjoTJjImNaIXDkLUNFFU=;
        b=L+ZxUAHBytEUeOwlXS8i8SGrGcjcT3y/WpJ58dghARfv0t46GAe8pzABvGnttHY88j
         r8d5cy1SC0C3Fj4wFSAADPVV3CH8dp1lh35ytJ2CeDlwuFLHAc4H2W+xzLzJ6OTIWO4G
         xNeUcL4Jem6kzIFiZpfc60jYB7gi9n6p3chtkkc90djpqkiYPtmt9Ks2cyMissydFRei
         1tpzugDaHBcWrDe6vodwxKEMzxyN5vLmkYIFJ25btfBqJnd3mvJgMGS+/5Q03zzlpG1S
         LjyDGijzzyjUoKrcDoZjCYXZ/riNp07nUnpkkmdu0hyC7e3hx+qG0yWl18+THAgNWfHU
         o0xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622306; x=1798227106;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4pyTu4OBQF9Rwh27aDZWUYavjoTJjImNaIXDkLUNFFU=;
        b=BYwZyeaW+qCQX0gvRaXWmo3NHuOG8PMWzOeYywcc9KNbVrs31+R3rqj5Pnw0J7bkf2
         W0e4iGGV5lJBpTZCKb0pv12vSCAvR6GVXcHK0O5EY+pFFjYuch+fxgTqqOAnuAs2Pop3
         qC/pQkyaNDrq4gMvyXxlD3mZde1OL8QwU1xFY4piLm404ymMl2G3nZMjNblun+sf1rft
         qq2qJojvpTyfcWiGdMFneIQtGfRSTHhB0hYDq8r5TvV9l+u8nUIt4qC9/p81MGg6Oa8X
         T8oM28Rxt0pufgYln+IARDVEEIByACPWD0MnTxPyzVWPmxf35Jih048kgU5w2cJvxPMJ
         EZcA==
X-Forwarded-Encrypted: i=1; AL+hErGWqtag5T/3AGgXwPRMNrVdsTrOfwSMokNC6R7rYQfym3P/0PpWJ6k73fh456nZnDpN0Q8udyBRhbw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYcC7QbmAu27erny20B/8pqZJycGCAdCJTY3zrtXU4bCT0ww7S
	xpSy9IT+Dm/dKV5J2rO4o+aK/85swHXDkf43lI6MdzN0ggzNc1Zu6yIG
X-Gm-Gg: AZFdTZeE/6Rx3Lsqyh8AGU4WIquidI0uZAVl3fVQC/cKfHgpeg88qWMtnmjtXNfB8+O
	WL8KmERimGwzSpFtPEvpaPnlZ/yEl77IqXW8IHxBr6lo6WWyrF9/VCHy+cfG5kjpKj0tT+6XEAv
	zkSOeCg9M/bnrVZ2XSVpAIk8jULTiIdy81C3Osx7AJXU+NyJ6HX5jCo1EvYmftTMajKbKbrYW51
	iwlMboJvY94z08rLHvFuKQI0+pOudHzJYVcdtn0MpSexvB+q9+UTkzEZMBP0m5yyADrPqKNOzju
	3GuEblSIjt1dBVGo3Voh7SwhcSEUKnzIgwZcktBmJkPn07P/yVmeRux2nSz6JJFfDdk7bMx65PD
	fqpJ+SII61/ZCF1M7u7TWGCQuvIwzTvEl7XvKUuCDLtT+axdSQf7NoLIGh96bBqz0A8fQ691XVx
	kYE43MZN6CJT5OUPKBfsVGJt5rZWD1qRjpiD8/CFkxNL+BH4CGannvtwc7RuAp6RKlQ1gLcmkgM
	UvOrz8bj23xLRvAY4O1TI/0pxNEJgXyvWdrVIVKg2QoEbFSHhscjogTYg8TZV99EIr7JZy3gD5D
	q//Vqn1gzTIXopIkXZow41Y0nGpitB6jJ6KCtKw9kD8uPpDNmQLqC+oIBNEbymquHgZ+D9qsYMb
	fPoKemEIjp9awxu1q3l0ZN1r0D0sKQKezadEkBeyZ1U+8IyiOsqzVTN4e8iBLrkGub8B0NCl7U7
	Ukno6kmyQ+r03hGHHeKQXHoojE7GFhlgmOqIg=
X-Received: by 2002:a05:7300:d810:b0:384:cea9:a109 with SMTP id 5a478bee46e88-38a71e57aa6mr7080288eec.0.1797622306200;
        Fri, 18 Dec 2026 11:31:46 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:13a:3bda:9c3d:179c:a33d:e8da])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm25717827eec.18.2026.12.18.11.31.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 11:31:45 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH v3] iio: adc: ti-ads1100: fix unbalanced regulator disable at unbind
Date: Sat, 19 Dec 2026 01:01:33 +0530
Message-ID: <20261218193133.34932-1-ayushkumar2.0ds@gmail.com>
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
it is still active, and then disables runtime PM. When runtime PM is in
use, vdd is therefore already off by the time ads1100_reg_disable()
runs, and it is disabled a second time:

  unbalanced disables for regulator-dummy
  WARNING: ... at drivers/regulator/core.c:3027 _regulator_disable+0x164/0x2a8

Without CONFIG_PM the callbacks never run, vdd is still on at that
point, and ads1100_reg_disable() has to turn it off.

Keep track of vdd in the runtime PM callbacks, and only disable it in
ads1100_reg_disable() if it is still on.

Fixes: 541880542f2b ("iio: adc: Add TI ADS1100 and ADS1000")
Suggested-by: Jonathan Cameron <jic23@kernel.org>
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---

Notes:
    Changes in v3:
    - Call ads1100_set_config_bits() unconditionally in
      ads1100_disable_continuous() again: it returns early when single-shot
      mode is already selected (Jonathan).
    - Commit message: vdd is only off at that point when runtime PM is in
      use (Jonathan). Dropped the claim that ads1100_disable_continuous()
      writes to a powered-down chip; it was wrong, for the same reason as
      above (sashiko-bot).
    
    Changes in v2:
    - Keep track of vdd in the runtime PM callbacks and skip what runtime
      suspend has already done, instead of resuming the device before
      runtime PM is disabled at unbind (Jonathan).
    - Moved the notes on how the bug was found and tested below the ---
      line (Andy, Jonathan).
    
    v2 was tested on Linux 6.8 with the same change to the driver's v6.8
    source, bound to a simulated chip: unbound after autosuspend, unbound
    right after a read (device active), and bound where no chip answers
    (probe fails in ads1100_setup()). None of them warned "unbalanced
    disables", and the regulator's user count came back to where it was;
    without the change both unbinds warn. I have not rerun this for v3,
    which only removes the check in ads1100_disable_continuous(). Not
    tested on hardware.
    
    Found by a test harness that runs the driver's own source against
    simulated chips. The patch, and the harness, were written with the
    help of an AI coding assistant (Claude).
    
    v2: https://lore.kernel.org/all/20261213033613.14295-1-ayushkumar2.0ds@gmail.com/
    v1: https://lore.kernel.org/all/20261211202724.72070-1-ayushkumar2.0ds@gmail.com/

 drivers/iio/adc/ti-ads1100.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1100.c b/drivers/iio/adc/ti-ads1100.c
index 9957c4d..61e5b11 100644
--- a/drivers/iio/adc/ti-ads1100.c
+++ b/drivers/iio/adc/ti-ads1100.c
@@ -79,6 +79,7 @@ struct ads1100_data {
 	const struct ads1100_config *chip_info;
 	u8 config;
 	bool supports_data_rate;
+	bool vdd_enabled;
 };
 
 static const struct iio_chan_spec ads1100_channel = {
@@ -425,9 +426,13 @@ static int ads1100_setup(struct ads1100_data *data)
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
 
 static void ads1100_disable_continuous(void *data)
@@ -471,8 +476,9 @@ static int ads1100_probe(struct i2c_client *client)
 	if (ret < 0)
 		return dev_err_probe(dev, ret,
 				     "Failed to enable vdd regulator\n");
+	data->vdd_enabled = true;
 
-	ret = devm_add_action_or_reset(dev, ads1100_reg_disable, data->reg_vdd);
+	ret = devm_add_action_or_reset(dev, ads1100_reg_disable, data);
 	if (ret)
 		return ret;
 
@@ -508,6 +514,7 @@ static int ads1100_runtime_suspend(struct device *dev)
 
 	ads1100_set_config_bits(data, ADS1100_CFG_SC, ADS1100_SINGLESHOT);
 	regulator_disable(data->reg_vdd);
+	data->vdd_enabled = false;
 
 	return 0;
 }
@@ -522,6 +529,7 @@ static int ads1100_runtime_resume(struct device *dev)
 		dev_err(&data->client->dev, "Failed to enable Vdd\n");
 		return ret;
 	}
+	data->vdd_enabled = true;
 
 	/*
 	 * We'll always change the mode bit in the config register, so there is
-- 
2.55.0

