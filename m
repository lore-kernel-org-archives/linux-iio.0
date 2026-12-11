Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017010;
	b=vLwyhi9E+SlEGFIzkuPrjgY49H1tBJ4jBDR53g2y00CGT5UbJsYrhVifcMUrjCFsL4Bd
	 OQM9tyfcjNGauPpD/I2S59A68/qdFg/2BMs8RlxWPS6QFGvlSom9JGMg3LkG6buaR28JB
	 i1EmnF+LIb+mc8seLjRek8ILUPSQxJujI1lc/VsUYb+x9Q1y4avJb50Dx3nKOIt3/pA/L
	 Lel5dzalWizPw0mCe4Eae0i2aBGt7qMEm/X6M2th0ABDqCY5ueBu/34iKqMmvlpn5jftG
	 +7wBmcn4eiSPzt43l19srTuMBfCT7SDqlvVZUwXJuZ1oiL2dIQbV7WrQeo2Dy1f6H/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017010;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Gd/5yxtOlq8m/o4ucHc3G3RF+Sn3ITebRID37C8SF+4=;
	b=R7CG6jtgv0FXtY1VpOeK7ofkwRG73Xk3zFben+R06HDOSUuaI5LXPw31w5tE9eVg2WGb
	 j/0sJxLJ4imP73iQ/FOFpHQ7kTcOqsnWbSnBkSprhuoMyA2DRntR9Zd21xnNLHEDhlbFO
	 N1/BcUbAMu+g18ygzb+op+bOlUgNos389/AOTPEvO8tx2277yuUNzIjVEbUbUguezxCso
	 /OKN1EhmBS1HRnPQM1+sXB8C/CaQmZKVqxx9X3wiE0G0amPFIqD4CpXUX2cRagG+7kkdN
	 d6nPf+Redhe2YrdPZHT/ndsJq7OXaQuo6v5tudbCL6clUYj317IU4WVXxHicHI5mnSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="FtsT/l5S";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A32606A31A;
	Fri, 11 Dec 2026 19:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=FtsT/l5S
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a2ca425;
	Sat, 12 Dec 2026 03:23:25 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iio: humidity: hts221: set up the trigger before requesting the IRQ
Date: Sat, 12 Dec 2026 03:23:23 +0800
Message-ID: <20261211192324.2244696-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa2668f6f2103a1kunmae87eccbec8f9
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCShpIVh1JTR9PHx8aHUkZGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=FtsT/l5Sft9Xrm03oP/s+bxTCN7YmNAu1vOVou1ED8ZzB48nX3M+q2WECkf7qFwm3DnZtDakitemg4XGq3ejor7zTuSqNeVHox9h7XfVhNb49QaMLkE2mrzodRYaJMXEr4ld9co6gpfAiFLb7vzLU2BI2Y9ixN66fmpgBBaw3PA=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=Gd/5yxtOlq8m/o4ucHc3G3RF+Sn3ITebRID37C8SF+4=;
	h=date:mime-version:subject:message-id:from;

hts221_allocate_trigger() requests the threaded interrupt before it
allocates and registers the IIO trigger that the handler polls:
devm_request_threaded_irq() is called first and hw->trig is assigned by
devm_iio_trigger_alloc() only after that.  The interrupt is live as soon
as request_threaded_irq() returns, because __setup_irq() calls
irq_startup() for every action that does not pass IRQF_NO_AUTOEN, and
this driver passes irq_type | IRQF_ONESHOT.

hts221_trigger_handler_thread() returns early only when the H_DA bit is
clear in the status register; otherwise it calls
iio_trigger_poll_nested(hw->trig).  hw comes from devm_iio_device_alloc()
and is zeroed, so a data-ready interrupt that arrives in the window before
the trigger is allocated runs the handler with hw->trig == NULL, and the
atomic_read() of trig->use_count in iio_trigger_poll_nested() dereferences
NULL + offsetof(struct iio_trigger, use_count).

Allocate and register the trigger before requesting the interrupt, so the
handler always finds it.  iio_trigger_get() now runs only after both the
registration and the interrupt request have succeeded, so the reference is
never taken for a trigger that failed to register.  The failure paths keep
working: both objects are devm-managed and released by devres if a later
step fails, and the interrupt is only requested once the trigger exists.

Fixes: e4a70e3e7d84 ("iio: humidity: add support to hts221 rh/temp combo device")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/iio/humidity/hts221_buffer.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

Tested in a QEMU guest on a v7.3 kernel (c03c1a14507d) built with
CONFIG_KASAN and CONFIG_PROVE_LOCKING, with the hts221, hts221_i2c and
regmap-i2c modules built from the unmodified v7.3 sources.  A stub I2C
adapter and an irq_sim interrupt drive the unmodified driver: the stub
answers the chip ID, calibration and configuration reads and raises the
data-ready interrupt, while a kretprobe holds request_threaded_irq() for
1500 ms after it returns so the interrupt is delivered inside the window.
Without this patch KASAN reported four times out of four runs:

 BUG: KASAN: null-ptr-deref in iio_trigger_poll_nested+0x29/0x1d0
 Read of size 4 at addr 00000000000004f8 by task irq/26-hts221/83
  iio_trigger_poll_nested+0x29/0x1d0
  hts221_trigger_handler_thread+0xe8/0x110 [hts221]

0x4f8 is offsetof(struct iio_trigger, use_count).  With this patch
applied the same test produced no report in one run, with the interrupt
delivered inside the same window.  The file compiles without warnings
with W=1 and with the default flags, and checkpatch --strict reports
nothing.  The patch was applied to master b3b75d4f18c4 with git am; the
file is identical on master and in v7.3, and it was not run on master.

A reproducer is available privately on request.

diff --git a/drivers/iio/humidity/hts221_buffer.c b/drivers/iio/humidity/hts221_buffer.c
index df12c7a25b2e..cfc26d145912 100644
--- a/drivers/iio/humidity/hts221_buffer.c
+++ b/drivers/iio/humidity/hts221_buffer.c
@@ -118,13 +118,6 @@ int hts221_allocate_trigger(struct iio_dev *iio_dev)
 	if (err < 0)
 		return err;
 
-	err = devm_request_threaded_irq(hw->dev, hw->irq, NULL,
-					hts221_trigger_handler_thread,
-					irq_type | IRQF_ONESHOT,
-					hw->name, hw);
-	if (err)
-		return err;
-
 	hw->trig = devm_iio_trigger_alloc(hw->dev, "%s-trigger",
 					  iio_dev->name);
 	if (!hw->trig)
@@ -134,10 +127,19 @@ int hts221_allocate_trigger(struct iio_dev *iio_dev)
 	hw->trig->ops = &hts221_trigger_ops;
 
 	err = devm_iio_trigger_register(hw->dev, hw->trig);
+	if (err)
+		return err;
+
+	err = devm_request_threaded_irq(hw->dev, hw->irq, NULL,
+					hts221_trigger_handler_thread,
+					irq_type | IRQF_ONESHOT,
+					hw->name, hw);
+	if (err)
+		return err;
 
 	iio_dev->trig = iio_trigger_get(hw->trig);
 
-	return err;
+	return 0;
 }
 
 static int hts221_buffer_preenable(struct iio_dev *iio_dev)
-- 
2.43.0

