Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083639;
	b=nAttt4eORUerahLWHfAYRD1lIGPpQgqQoS6UvuzBICWixfFrbxKTXkb80PJ7DF5amY8O
	 N1cPv+WobO0FpHn81feactZKIlOypZrG8FzpdZsrHNFKkUYqGnkVi5Z0dzfcAs/pj5W9m
	 GVfHQVApV21zdN9/ka2XrVbAXCq32nqJq7FUybsDCMWLsFisPgSgKnfLQ7bTFluAdLQov
	 POVTF1ZG5vZ5jAJjB6aCzwJ4+rG9/ioHeTi5WzyBi+6vM/VJEu6IrCjE+9i0OM9+Ez8rq
	 2GcBFZyxyJslpNrBLwO6EQI0SqUjlOADNST8QR8zVi++d7A7FuR3ArK+PMILQ/hWUEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083639;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:In-Reply-To:
	 References:To:Cc:X-Mailer:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=M/QuzVkJgOGEGL+XyIx9TuUZOXzBasjjtPe2/1fKONU=;
	b=01vgOUAS8Oe3Pru7ysCW37r4NjmA3SawdAsktC/BodqRDW2DR8LJkzhN77OHPit3cDC9
	 y9i8JhwZj4FUru1y/IFliEA+N+O8lALPGJPwC/tdq+PrbWsS2Ifh0GDCZqX+CJjNjc5cr
	 FYFtk5Ki2m66xWTNGOnpFzasxNpRPZ6FYr9dZOAebkkUaVFwKNRWIRRm9oFRUx2ySGIsd
	 bXzBb7hhSGTZF0NS5nafm3fZlerw00W+0h7TBpPylMuPJSmxEFP8xTDBU5OERXtBpEr5d
	 5XwOWFNumJ7wunzxxeJOKNLHDJrFLiDfj4SpevoWwpmFiC/jnubV2hvpKVSgaS51N+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=clSUwyw+;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA328606A32D;
	Sat, 12 Dec 2026 13:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA328606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=clSUwyw+
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70afe69df;
	Sat, 12 Dec 2026 21:53:54 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sat, 12 Dec 2026 21:53:55 +0800
Subject: [PATCH v2] iio: adc: vf610: initialize completion before
 request_irq()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-b188-v2-v2-1-93da167e98b3@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAPJRHWsC/z3MQQqDMBCF4avIrJvgTILErnqP4iLVWIdClMQER
 bx7Uxdd/o/Hd0B0gV2Ee3VAcJkjz74E3SroJ+vfTvBQGqimBglJvNAYkUn01jZK18qOLUJ5L8G
 NvF3Ssys9cVznsF9wxt/6N2qlW0WSjNEaUaDYk/Vj2tg94prk8knSDUn2HrrzPL+Fju4fowAAA
 A==
In-Reply-To: <20261212034932.2884411-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212034932.2884411-1-yuanfuxie@stu.pku.edu.cn>
To: haibo.chen@nxp.com, linux-iio@vger.kernel.org, jic23@kernel.org
Cc: dlechner@baylibre.com, linux-kernel@vger.kernel.org, nuno.sa@analog.com, 
 andy@kernel.org, stable@vger.kernel.org, imx@lists.linux.dev
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26a881b1703a1kunme9fe067711e15b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGB0fVkNKSEwdGUNKHUhKQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=clSUwyw+D2luuxBtN1JQNyyrEGIE4AcsfwfScPGlXtlbRRz8cdE5uGc0bS8B7lRKhbWtngxWBxx4/kW3aLADp5I8Y2WUUHmx5Fy88NF55y7fr3dbnrIveiQ6QPxlkXVf93n5HbjENtsphSL2GUXkzA91QStlA0gCpKSLKSIMvQo=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=M/QuzVkJgOGEGL+XyIx9TuUZOXzBasjjtPe2/1fKONU=;
	h=date:mime-version:subject:message-id:from;

vf610_adc_probe() calls devm_request_irq() at
drivers/iio/adc/vf610_adc.c:849 and only calls
init_completion(&info->completion) at :880.  The interrupt is requested
without IRQF_NO_AUTOEN and without IRQF_SHARED, so __setup_irq() installs
the action and starts the line inside the call; vf610_adc_isr() can
therefore run as soon as devm_request_irq() returns, before the completion
exists.  The window is longer than a handful of instructions: it spans
devm_clk_get_enabled() at :855, devm_regulator_get() at :859,
regulator_enable() at :863, devm_add_action_or_reset() at :867,
regulator_get_voltage() at :871 and the device-property reads at :873 and
:876.  The clock and regulator calls take mutexes and can sleep; the devm
calls allocate with GFP_KERNEL.

info lives in the private area of devm_iio_device_alloc(), which is
kzalloc()ed, so until init_completion() runs info->completion is all
zeros.  In the ISR, when HS.COCO0 reads as set and iio_buffer_enabled()
is false (currentmode is still zero at this point), the else branch calls
complete() on that zeroed completion.  complete() takes x->wait.lock and
calls swake_up_locked(); with task_list.next zero, list_empty() reports
the list as non-empty and list_first_entry() yields NULL -
offsetof(struct swait_queue, task_list), 0xfffffffffffffff8, which
try_to_wake_up() then reads.

With lockdep the zeroed spinlock is reported first as "trying to register
non-static key", followed by:

  BUG: KASAN: out-of-bounds in complete+0x5f/0xe0
  Read of size 8 at addr fffffffffffffff8 by task swapper/1/0
  Call Trace:
  <IRQ>
  kasan_report+0x96/0xd0
  complete+0x5f/0xe0
  vf610_adc_isr+0x184/0x1b0 [vf610_adc]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_simple_irq+0xdf/0x100
  ...
  </IRQ>
  Kernel panic - not syncing: Fatal exception in interrupt

Without debug options the same read faults: 0xfffffffffffffff8 is a
canonical address with no mapping, and on x86 the Oops in interrupt
context becomes a panic.

Move init_completion() to just before devm_request_irq(), so the
completion is usable before the handler can run.  init_completion() reads
no probe state and fails never, so the error paths between the two old
positions are unaffected.

An interrupt that arrives after init_completion() but before the
calibration starts can complete the completion early, and the calibration
wait would then consume that stale completion and stop waiting before
calibration finishes.  Reinitialize the completion in
vf610_adc_calibration() before enabling the calibration interrupt.

Fixes: a775427632fd ("iio:adc:imx: add Freescale Vybrid vf610 adc driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Changes in v2:
- Reinitialize the completion in vf610_adc_calibration() before enabling
  the calibration interrupt, so an interrupt delivered between
  init_completion() in probe and the calibration wait cannot satisfy the
  wait early.

Link to v1: https://lore.kernel.org/r/20261212034932.2884411-1-yuanfuxie@stu.pku.edu.cn

Testing: v1 was run in a QEMU guest on a 7.4-rc6 debug kernel with KASAN and
lockdep, with vf610_adc built from the kernel tree source, a stub platform
device whose HS.COCO0 reads as set, and a 1000 ms kretprobe after
devm_request_threaded_irq() so the IRQ fires inside the window: the
unmodified driver produced the zeroed-completion report in 6/6 runs; with
the v1 patch the same run completed with no report in 3/3 runs. v2
compile-tested with default and W=1; v2 runtime negative control was not rerun.

A reproducer is available privately on request.
---
 drivers/iio/adc/vf610_adc.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/vf610_adc.c b/drivers/iio/adc/vf610_adc.c
index bcbeb482e714..ce22e00df244 100644
--- a/drivers/iio/adc/vf610_adc.c
+++ b/drivers/iio/adc/vf610_adc.c
@@ -302,6 +302,8 @@ static void vf610_adc_calibration(struct vf610_adc *info)
 	if (!info->adc_feature.calibration)
 		return;
 
+	reinit_completion(&info->completion);
+
 	/* enable calibration interrupt */
 	hc_cfg = VF610_ADC_AIEN | VF610_ADC_CONV_DISABLE;
 	writel(hc_cfg, info->regs + VF610_REG_ADC_HC0);
@@ -846,6 +848,8 @@ static int vf610_adc_probe(struct platform_device *pdev)
 	if (irq < 0)
 		return irq;
 
+	init_completion(&info->completion);
+
 	ret = devm_request_irq(info->dev, irq,
 				vf610_adc_isr, 0,
 				dev_name(&pdev->dev), indio_dev);
@@ -877,8 +881,6 @@ static int vf610_adc_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, indio_dev);
 
-	init_completion(&info->completion);
-
 	indio_dev->name = dev_name(&pdev->dev);
 	indio_dev->info = &vf610_adc_iio_info;
 	indio_dev->modes = INDIO_DIRECT_MODE;

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261212-b188-v2-caa63403af91

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

