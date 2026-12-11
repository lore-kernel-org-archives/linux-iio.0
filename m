Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020851;
	b=cwno0gsSsjrMmtamwGP8J2Hno86T5fBZnug1SYr8N4Jtqqn1MmIvUu+EerNOxbixTn8z
	 bsri1AKcT9pfJvVi+X9VHRQmaJ4RT5NZ334nuYSNBb3rUoUNkI396GQ1c8J16NuQ4USh4
	 Yt4984aWz1NouK7x1+K52wU2pMsbh4CmHSxm2VGuWDW/X25AvnHSa6K7dGu056yjdUZ4l
	 foK3cyDvatWVpb6Dhp9d/+StyJg9IjD7codgmPJy7Z37F1GBr0yjHujQuFlKsSkgm1mt/
	 Dn8VvecjjwUiHkyQEF2Ycmv0TRe6qZg6nCwCak8jVQX+vPdvDV6x4788EiRc5Quj2pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JVzy2N2sBe/wEXngvcG/kIddmKUpSmLgWuEX37kcB7k=;
	b=GBJFtJCm3kvUAH0dlqD8nGAOVFOsO5P664jHsLQWNZCIZzxdMUtWY914vJjlhRhgMI73
	 IBaxnFSFQe4lCG40Dnj+tIKWcLRbdBDIN9LuySQaLBpqihAc4iuzO62AcBzsXbBa5iEeN
	 b2xmDPpLjevLRzoRQsXk4YnarfrFkZ2YdkU6P52cAWNIYbaOLw3oQPlo3GAN4O5+mcjgQ
	 1neP2hiKPvQtD1G+4sn+2a1DsDLbHT5O8digrpfukqr5BdPrtYc0O6FRMYIuG/kGWpYbe
	 6Akns8ymSi01b4eyk6+PXBHEi6uUWA5D3If5kMcM0W2UbLaXABjMi6mwjnPO6qMD8Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1NkZlZK;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82951606A325
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 20:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82951606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1NkZlZK
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3873d290514so62991eec.1
        for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 12:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020851; x=1797625651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JVzy2N2sBe/wEXngvcG/kIddmKUpSmLgWuEX37kcB7k=;
        b=X1NkZlZKTm85e33tGBI4jKEeJSkYsMQSB000wlOgXTf7C3oYvY7ee34YkUA+p7Czkk
         a0o+5n8u3koAD7tyWBG0mI6l8LvQN55qrqJWBIkvsKK4Wvd0U81IcfRQY3up+6glQYBU
         Tm9AJhZWrXUx2fEcVdDsH2HQK5cQXPK5z+yPs/nyF4/O9L14/XWENINl5vOMO/8unDJV
         UpFrky4uGpgjYzRFt8eY+n5ywmmJeboKYC7JMjwhuMRaJPT3OTc+p+lpwl4qMi4SN0Rl
         u2yzYO3Uumy4hvuUQ8B9LoquzfhtZ1XAMrzGAo4qFKZb85aldZbnjhpJCYrkhRc4un8n
         YO/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020851; x=1797625651;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JVzy2N2sBe/wEXngvcG/kIddmKUpSmLgWuEX37kcB7k=;
        b=GAA0q/fx/0QSh5eWGf9a/lgtc03XPzRrzkq3cTukN569DRrfQJNQozSPDZnFEvO3vG
         2a4SSK/MFBVBCkT4LsZ9I26poecbGfT4GOftCsu9zBnZEJ/o7Zd67xMrt8YEdu/RuXqb
         qXCVz4pzq567wxgAoWpWD79PAX4eRR6jRxdl0b6k15lxaG0oMe9qBjgKKARExTLaifwB
         zTem+QK1YLviw3a7jKwjTIU5ZWck8VlKFE6NuaAnf4CiMp+r+TWELBCnlvEHKzq9T0RL
         caoFrR6v7/ujXxkIK//YqQ+xkfG0QpHaZU4Ddt7EPlZHPam2rrEx77NUhbpenYusEVYd
         jzcA==
X-Forwarded-Encrypted: i=1; AL+hErFoaWYoHmLzJy4nKeNATKJCFPtrIXyoEJMyvgMu4Q0sdwZDXE2EU5bJyyxu0Xf3ftj93LLIh/i9+CU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcgt2BvXq0K2cFNdtQzXE+AHtYxkToOWZIR0mm3Xco8d+7yYN+
	twRoiLfLkvr39ihwaUfrK2In7xBs5QnZzT3Km3K3iVy3e1ObydOFcDHs
X-Gm-Gg: AZFdTZeM2Q9+Ab1BNkHYCVoZZZPE85cAW377WBk+niMe+aYBXmZKxDg3X1292g7Ugex
	biVvGY8vVfprnkQcAE7ZoxlgQvEdGaGQ9SS9c4NXVr4SUbguBUf+UmYV3y6EAV1WMfKrLxKgR3k
	tYfB8S+bMBbXZmTXm50gzXC3yxI7VEcTWRb+id2PLfuB6H6Pl0uG2sLUHd9CxxwohCRge1HolS/
	m8+KyWLltKd0MtvzblKJjTleQs+SWd3EN6K67xfRWNET4rBB6t+8MuzrKpAtc2TE63U3EZaDs5b
	GvjoInWhoKoAAU4DvUiojJhP2Uez9gEm3rEbtOIwccihFeF+VfDbz617lXe34zzHdLglTFVJCjf
	tNM//yIQRG+6tg+5djY2z4vAsp5TVLK+AdQ52m85BI1gFLbqMRAtYmC/QJQN9QuZ1V50ot1l6JT
	06/PG4+Qh9sYwJW8L/3acCJUxP7uHJELv34gOt731ekYzEuS4iGQ4ZNHZtLNokRh/RoSnLitKa+
	BM4EJnIe7oPCfnaMxAm92qLOKuHhfqDp2FJ5b/AuluGCWJELVaeXIXmJk7iDNu9tWboQeSXu1Rq
	6Is6zQwnCik7Ktin650Uz3bFDbFoB6UmajjGukhKXzYtJxaM5A4P1XbAiQ3KZY1qJ87jEFe/fqi
	QjbjA/I9+1IVEexxWoBhAwLCisPUC2/aC1uRN7AzDj+jNIq6GgnWKS2OwSK1boK84TijvxeJ9Av
	T7wrfqDfgxoJM=
X-Received: by 2002:a05:693c:87d6:10b0:36d:5fbc:8c8d with SMTP id 5a478bee46e88-389f480adc5mr135836eec.2.1797020850433;
        Fri, 11 Dec 2026 12:27:30 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:5c:8fde:4ca4:e194:67b3:5556])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f3991233sm740696eec.26.2026.12.11.12.27.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 12:27:30 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH] iio: adc: ti-ads1100: fix unbalanced regulator disable at unbind
Date: Sat, 12 Dec 2026 01:57:24 +0530
Message-ID: <20261211202724.72070-1-ayushkumar2.0ds@gmail.com>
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

Runtime suspend disables vdd. When the device is unbound after it has
autosuspended, the action of devm_pm_runtime_enable() only disables
runtime PM, so the actions registered before it run with the chip
powered down: ads1100_disable_continuous() writes its configuration
register, and ads1100_reg_disable() disables vdd a second time:

  unbalanced disables for regulator-dummy
  WARNING: CPU: 0 PID: 254544 at drivers/regulator/core.c:3027 _regulator_disable+0x164/0x2a8

Resume the device before disabling runtime PM at unbind, so that the
chip is powered for the actions that follow and vdd is disabled once.

Found by binding the driver to a simulated chip, letting it autosuspend
and unbinding it.

Tested on Linux 6.8 with the driver bound to a simulated chip, with and
without the fix; not tested on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: 541880542f2b ("iio: adc: Add TI ADS1100 and ADS1000")
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---
 drivers/iio/adc/ti-ads1100.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ti-ads1100.c b/drivers/iio/adc/ti-ads1100.c
index 9957c4d81..535b3dc51 100644
--- a/drivers/iio/adc/ti-ads1100.c
+++ b/drivers/iio/adc/ti-ads1100.c
@@ -435,6 +435,18 @@ static void ads1100_disable_continuous(void *data)
 	ads1100_set_config_bits(data, ADS1100_CFG_SC, ADS1100_SINGLESHOT);
 }
 
+static void ads1100_pm_disable(void *dev)
+{
+	/*
+	 * Resume the device first: the actions that run after this one write
+	 * to it and disable vdd, which runtime suspend may have done already.
+	 */
+	pm_runtime_get_sync(dev);
+	pm_runtime_disable(dev);
+	pm_runtime_dont_use_autosuspend(dev);
+	pm_runtime_put_noidle(dev);
+}
+
 static int ads1100_probe(struct i2c_client *client)
 {
 	struct iio_dev *indio_dev;
@@ -490,7 +502,8 @@ static int ads1100_probe(struct i2c_client *client)
 	pm_runtime_set_autosuspend_delay(dev, ADS1100_SLEEP_DELAY_MS);
 	pm_runtime_use_autosuspend(dev);
 	pm_runtime_set_active(dev);
-	ret = devm_pm_runtime_enable(dev);
+	pm_runtime_enable(dev);
+	ret = devm_add_action_or_reset(dev, ads1100_pm_disable, dev);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable pm_runtime\n");
 
-- 
2.55.0

