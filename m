Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017118;
	b=W/43/KB38NZm97+Gdw6I12LxA/eOr5laolQ6bWFL1Px6mxfydAKHgcuj7GS099RzTaNS
	 xDTGvKt7TzColKwecJh4FisS1oOaca6StbeKi1OWbQZZ02hC0TZaPz7Hzh/vSSLM0Vt0f
	 2PwbF3He+apbWnbaSX/fJbCQizND4B43k4YPtbwceNWOpKg4HwSqLjPztWEppf/6+nz9e
	 H0L+vSrs6K2PDIotprB91zfD3GrYLFGIH4scChQnZeZEpKyEttnM3rwLrgbFaGcGwyq36
	 Fm66vsPh42t9Lz1k1Y5YXbUslVo8i3Q2K7ifU3phzn5Bayks/zNDwK/F+wxeKxlAumQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017118;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=LAJLXeU+tVyPLQxN5XjepJV41VzfHVoTnCBamfXgESI=;
	b=TfAXg7/PCKmbr1WQpvPhKCAV7cOQOOG9uhbEf6/H6VX4qip8KDdh5LnnK7V3H+I3fcyT
	 1bA0fRWGkzMElhRcxdV/Qx28nDb+XlP1aBVBFOEjXfSpGl5O5gTwbpb/Z26w36hcSnhdg
	 PjVXkTCfffnLNA5ymnT+clwVa6f6H0ACnNgQgh/ZNLO7dFCsiyqGaIQkm/7iu6rcX4gJG
	 d7vKRiD3iDT6+Da9QvIV/fp3sCzILMJ9kCuHZ4eQsoSKYWw05453A81CCjU3/dYRJVZkw
	 mJjOZSRwewILE6WeOf1Y224dHDcGM4MhEyGtg+aUINTx1nyIMHCHJr5gs4hZJOadIOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=KIaqkLII;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7794E606A31A;
	Fri, 11 Dec 2026 19:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7794E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=KIaqkLII
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a2cf652;
	Sat, 12 Dec 2026 03:25:12 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iio: light: st_uvis25: allocate trigger before request_irq
Date: Sat, 12 Dec 2026 03:25:10 +0800
Message-ID: <20261211192511.2247936-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa266910ffe03a1kunmc3ee4bf6ec9e1
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTkhLVkkdHU5NSx5PQ0lMGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=KIaqkLIIXhL4Y68B2orl6KymjumVUTDRIXDirvemkswarSplpwRAv7y/v+Cau59tcvZrs8bkEvxbRGQ677lPZMwex4WIZazBzZLu67kTMbaSzAjJywEkccn4NAdnBkRMyjqIF3tdJTfbpgZxWHbl1BAYi62vdl/Zkl8BtEfa32A=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=LAJLXeU+tVyPLQxN5XjepJV41VzfHVoTnCBamfXgESI=;
	h=date:mime-version:subject:message-id:from;

st_uvis25_allocate_trigger() requests the threaded interrupt before it
allocates the trigger whose pointer the handler dereferences:

	err = devm_request_threaded_irq(dev, hw->irq, NULL,
					st_uvis25_trigger_handler_thread,
					irq_type | IRQF_ONESHOT,
					iio_dev->name, hw);
	if (err)
		return err;

	hw->trig = devm_iio_trigger_alloc(dev, "%s-trigger",
					  iio_dev->name);

The driver does not set IRQF_NO_AUTOEN, so __setup_irq() calls
irq_startup() and the line is live before devm_request_threaded_irq()
returns. The interrupt thread can run from that point on: when the
STATUS register reports UV_DA it calls iio_trigger_poll_nested(hw->trig),
which reads trig->use_count. hw is iio_priv() of a zeroed iio_dev, so
hw->trig is NULL in the window before the allocation, and nothing between
the handler entry and iio_trigger_poll_nested() checks it.

Allocate the trigger and set its driver data before requesting the
interrupt, so the handler always sees a valid hw->trig. The allocation
only needs dev and iio_dev->name, both available at that point, and a
failure unwinds through devres as before.

Fixes: 3025c8688c1e ("iio: light: add support for UVIS25 sensor")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/iio/light/st_uvis25_core.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, built with
the IIO core as modules and with the st_uvis25 driver unmodified. A test
module held the probe for 2 s right after devm_request_threaded_irq() with
a kretprobe and raised a virtual interrupt from another CPU every 50 ms in
that window: the NULL dereference in iio_trigger_poll_nested() followed by
the Oops below appeared in 5/5 runs, with the trace landing in
st_uvis25_trigger_handler_thread().

 BUG: KASAN: null-ptr-deref in iio_trigger_poll_nested+0x28/0xf0 [industrialio]
 Read of size 4 at addr 0000000000000500 by task irq/26-uvis25/85
 Call Trace:
  <TASK>
  kasan_report+0x96/0xd0
  kasan_check_range+0x39/0x1c0
  iio_trigger_poll_nested+0x28/0xf0 [industrialio]
  st_uvis25_trigger_handler_thread+0xcb/0xe0 [st_uvis25_core]
  irq_thread_fn+0x45/0xb0
  irq_thread+0x275/0x470
  kthread+0x1dc/0x220
  ret_from_fork+0x3ca/0x530
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000500
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

With this patch applied the same test gave no report in 2/2 runs, with 39
interrupts injected inside the window each time. The module builds with
W=1 and with the default options, zero new warnings, and
checkpatch --strict is clean. The patch applies to master b3b75d4f18c4
with git am, where the order in st_uvis25_allocate_trigger() is unchanged.

A reproducer is available privately on request.


diff --git a/drivers/iio/light/st_uvis25_core.c b/drivers/iio/light/st_uvis25_core.c
index 94d5261b2663..d9d0ff5d09dc 100644
--- a/drivers/iio/light/st_uvis25_core.c
+++ b/drivers/iio/light/st_uvis25_core.c
@@ -192,13 +192,6 @@ static int st_uvis25_allocate_trigger(struct iio_dev *iio_dev)
 	if (err < 0)
 		return err;
 
-	err = devm_request_threaded_irq(dev, hw->irq, NULL,
-					st_uvis25_trigger_handler_thread,
-					irq_type | IRQF_ONESHOT,
-					iio_dev->name, hw);
-	if (err)
-		return err;
-
 	hw->trig = devm_iio_trigger_alloc(dev, "%s-trigger",
 					  iio_dev->name);
 	if (!hw->trig)
@@ -206,6 +199,13 @@ static int st_uvis25_allocate_trigger(struct iio_dev *iio_dev)
 
 	iio_trigger_set_drvdata(hw->trig, iio_dev);
 
+	err = devm_request_threaded_irq(dev, hw->irq, NULL,
+					st_uvis25_trigger_handler_thread,
+					irq_type | IRQF_ONESHOT,
+					iio_dev->name, hw);
+	if (err)
+		return err;
+
 	return devm_iio_trigger_register(dev, hw->trig);
 }
 
