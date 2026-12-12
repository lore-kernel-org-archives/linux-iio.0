Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047378;
	b=1+I1GEVf4NBHP64fZEKLhshXlEevsrcTxulEgqn6v/CILuo956dRIPJKWVHafMnNh+VC
	 2Z5BIWXnaKelfnl7wZHCMpJfsK35vDDucG43LwGKMbP30RYqhBpMeWYJTm3vwzIcul16L
	 zRkEjxLnw/tRvhSBHcQspx5W7i1KaMwuxe08ZKKoSCI7h/tYNq1j+2omFOVdN9UYbSuWZ
	 /j5FtnnMWJg2j8is8FKy9x8BZ5bknA930C1EwnzViraWsw/HqY1sM6WBFu13zKD6orpsY
	 1by0gj8aJ9on5HrrqTwzSexdIXEDtQ6d2bsAl/rG8tPZjiMMMDUMbej+qwVHJ+lm92A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047378;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=s4IrmuNynOKpbHAFFjZ4lkWq3bnYW0JhPrtjzQnWfZU=;
	b=F0+dYK8GD5NWF+ktVxu4hIGQogbc/vhWu+QbtdUvpcgk6U14pkxN7IW+hB/3F0oRjPa6
	 A+EQIcy4Br25Ri5Q1agWWO0HJTWoLINC3hzHE9sO9ClLnFAROFdsFLB/bhbhD0Xv1TWwr
	 CScfTdI/DRaj7I6ewJEdN75SNdFPZHlHZOImJKkp+KZANP7VeuDRD2LvJLqVoczLYXckC
	 5PNBjB293/e/ZM85Q9qirGwQSN5tD1kNNkgg2rk23pFbkNzD4YGZwVfJZdhe+OGlvfYR3
	 KUWm7r9TySs5DRY0zHkVYbEG/fokP3+FXiO2lxKTHk4aeSNaGhRlR4bSL6tfGD/mlIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=SCmsdhMU;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C8B606A31D;
	Sat, 12 Dec 2026 03:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=SCmsdhMU
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a979fdb;
	Sat, 12 Dec 2026 11:49:33 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Haibo Chen <haibo.chen@nxp.com>,
	Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	imx@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iio: adc: vf610: initialize completion before request_irq()
Date: Sat, 12 Dec 2026 11:49:31 +0800
Message-ID: <20261212034932.2884411-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2685ecef503a1kunm2e4641ac1009f8
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSRhMVh5KTU4YTB0YSxkaTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=SCmsdhMUmIL4zFxU2fIbhXqjd2NpFSFKIAXo64seSww0nZGZUYvXql9ZIp7cSs9vW8h3yLroMoBANeyrVM6ME2U5d5HLgdg0XnevaBqzVfTO/PitGey8vco3Cnw+wIOM9lsb6W/Yj39wEZAcpmlsmSZDnd/eoz5/2KhZgFGrr/s=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=s4IrmuNynOKpbHAFFjZ4lkWq3bnYW0JhPrtjzQnWfZU=;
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

Fixes: a775427632fd ("iio:adc:imx: add Freescale Vybrid vf610 adc driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested in a QEMU guest on a 7.4-rc6 debug kernel with KASAN and lockdep,
with vf610_adc built from the kernel tree source.  QEMU has no Vybrid ADC,
so a stub platform device provides the fsl,vf610-adc device, a fake
register page in which HS.COCO0 reads as set, and a virtual IRQ; a
kretprobe holds probe for 1000 ms right after devm_request_threaded_irq()
returns, and the IRQ fires from CPU 1 in that window.  Unmodified driver:
the report above in 6/6 runs.  With this patch applied, the same run gives
no report in 3/3 runs (the window is opened the same way, the IRQ fires,
and the probe completes).  Runs without the widener were not tried.  The
driver object builds with no new warnings on v7.3 and on 7.4-rc6, with
and without W=1, before and after the patch;
checkpatch --strict is clean, and the patch applies to master b3b75d4f18c4.

A reproducer is available privately on request.

 drivers/iio/adc/vf610_adc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/vf610_adc.c b/drivers/iio/adc/vf610_adc.c
index bcbeb482e714..46599f8f179f 100644
--- a/drivers/iio/adc/vf610_adc.c
+++ b/drivers/iio/adc/vf610_adc.c
@@ -846,6 +846,8 @@ static int vf610_adc_probe(struct platform_device *pdev)
 	if (irq < 0)
 		return irq;
 
+	init_completion(&info->completion);
+
 	ret = devm_request_irq(info->dev, irq,
 				vf610_adc_isr, 0,
 				dev_name(&pdev->dev), indio_dev);
@@ -877,8 +879,6 @@ static int vf610_adc_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, indio_dev);
 
-	init_completion(&info->completion);
-
 	indio_dev->name = dev_name(&pdev->dev);
 	indio_dev->info = &vf610_adc_iio_info;
 	indio_dev->modes = INDIO_DIRECT_MODE;
-- 
2.43.0

