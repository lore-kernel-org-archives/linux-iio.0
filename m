Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047363;
	b=2nWXAwO5/q40RfgNkPQQEpqZJVr5u06rCX/PMrsJk/yA20c7l+D0xyzVu0hLWOWECKlY
	 cOxXrvxwefZ+1O4tJMWExLKp1I8ccw+r8CZrJXSWu3tSPCIPpaeZJ09ZQTCdQ4lzqjUBx
	 EAxH8HJWBIN7ZcFqVU4YWqaziiSb3gcJSQRD5X1bViN8UnuQLv4V9EBMy3iBiBf/CUWRN
	 Oku9eFWzgeWPJrt/QhFE/1l46FBc3/m4ZCjfePYtI+T3MBXF4HhiUhK1ETzZ/3ndjf+Qq
	 gBBDC/jejFy9j0U6QEb5pvzhPQoYvWcOpelmP1mZIhUSOMJQ0Qf5v5u6lNk65K7GoYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047363;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=WiRs/J24noez6mf1IiUViDztiC125GM+RrWpYFzYPAE=;
	b=3YVJaYyS+MUActyhmVDjiYkQVJO/MU5BU0XpQ2akLClwJMUeQgNK7ttKlUwz4XU3Wy1j
	 ByZZRbXx56GkRMf+YCwhAinnKCNqVlV7PjVJlv8wDmL/8cEtOVQNK/3aWyTWZOPN3qMk0
	 WVdYCexHueA5O76y4Lm1C2FCyBkXufVdCAXfR4eHXKw9yIri79/SGpPLDN8PqaGAM6AWX
	 jU+oeoA4UJ+k+VoxxWM710HMvYld73RXY9HbPFimt1tPmPjPsvw3fWACHXLLTJeY+sAZS
	 QoPGDzwf55BeCj0EYaJxdP37hMP1R/0epK3shho4+ZSbcKL0bzDO7QKljOF3pdNMzWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=M2VEO9Er;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6245606A31A;
	Sat, 12 Dec 2026 03:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6245606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=M2VEO9Er
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a9786da;
	Sat, 12 Dec 2026 11:49:18 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Daniel Lezcano <daniel.lezcano@linaro.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iio: adc: nxp-sar-adc: init completion before request_irq()
Date: Sat, 12 Dec 2026 11:49:16 +0800
Message-ID: <20261212034917.2884217-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2685e942d03a1kunm916d2b671009ae
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZS0tLVkJLGhhKSU8aGklCSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=M2VEO9Er9k6cECIanGhpoKgKe5Viuho80YU/L18pg/Jd4epN0lkqypxE2VsGmROnPLBBtYJ+1q/oPdck1R78E9c0vJaDXrEHFhCm2ukf+aSKMq1W0BBi9KAmssyvc+/Obi65O1kRmqD6mKyxbDPfSvvkGWgbKNSFK7hUf7vTHwM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=WiRs/J24noez6mf1IiUViDztiC125GM+RrWpYFzYPAE=;
	h=date:mime-version:subject:message-id:from;

nxp_sar_adc_probe() requests the interrupt before it initializes the
completion that the hardirq handler signals: devm_request_irq() is at
drivers/iio/adc/nxp-sar-adc.c:931 and
init_completion(&info->completion) at :943.  The request does not pass
IRQF_NO_AUTOEN, so __setup_irq() calls irq_startup()
(kernel/irq/manage.c:1773) before devm_request_irq() returns, and the
line stays enabled from then on.  Until :943 the handler can run with
the completion still zeroed; the window includes devm_clk_get_enabled()
at :936 and platform_set_drvdata() at :941.
info comes from devm_iio_device_alloc(), which allocates from kzalloc(),
so the completion is all zero while the handler runs.

The handler reads NXP_SAR_ADC_ISR and, when the ECH bit is set and no
buffer is enabled, calls nxp_sar_adc_isr_read_raw().  That reads CEOCFR0
and CDR, and if both report a finished conversion it calls
complete(&info->completion) (:374) on the zeroed object.  On a kernel
with lockdep and KASAN (lockdep first reports "trying to register
non-static key" from the same complete()):

   INFO: trying to register non-static key.
    complete+0x22/0xe0
    nxp_sar_adc_isr+0x1ab/0x270 [nxp_sar_adc]
    __handle_irq_event_percpu+0x115/0x430
    handle_simple_irq+0xdf/0x100
   BUG: KASAN: out-of-bounds in complete+0x5f/0xe0
   Read of size 8 at addr fffffffffffffff8 by task repro/82

complete_with_flags() (kernel/sched/completion.c:21-30) takes the zeroed
lock and calls swake_up_locked() (kernel/sched/swait.c:22-31).  On a
kernel without lockdep or KASAN the lock is acquired, list_empty()
(include/linux/list.h:417-420) treats the NULL next pointer as
non-empty, list_first_entry() produces fffffffffffffff8, and
try_to_wake_up(curr->task) reads that address.  The resulting page fault
in hardirq context is an oops.  The EOC/VALID state that makes
nxp_sar_adc_read_data() succeed is non-reset state that can be left by
the bootloader or a previous user of the ADC; the probe has not
initialized or calibrated the block yet.

Initialize the completion before the interrupt is requested, so the
handler always finds it initialized.  init_completion() only writes
memory and cannot fail, so no error path changes.

Fixes: 4434072a893e ("iio: adc: Add the NXP SAR ADC support for the s32g2/3 platforms")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/iio/adc/nxp-sar-adc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

Tested on Linux 7.4-rc6 with KASAN and lockdep, with the module built
from the v7.3 source of this file; it differs from 7.4-rc6 only in one
unrelated DMA line.  Expressing the S32G2 ADC on x86_64 needs a test
module that registers the platform device, its clock and a virtual IRQ,
presets ISR/CEOCFR0/CDR0, and raises the interrupt from another CPU
while a kretprobe on devm_request_threaded_irq holds the probe
for 1000 ms between devm_request_irq() and init_completion(): the
report above appeared in 3/3 runs.  With this
patch applied the same run gave no report in 1/1.  The module was built
out of tree against that kernel; with the patch applied the object also
builds with no new warnings against a v7.3 tree, with default options and
with W=1.  checkpatch --strict is clean apart from the expected missing
Signed-off-by before signing, and the patch applies to master
b3b75d4f18c4, where the order is unchanged.

A reproducer is available privately on request.

diff --git a/drivers/iio/adc/nxp-sar-adc.c b/drivers/iio/adc/nxp-sar-adc.c
index 2f716a2f97b8..02efdc9b7232 100644
--- a/drivers/iio/adc/nxp-sar-adc.c
+++ b/drivers/iio/adc/nxp-sar-adc.c
@@ -928,6 +928,8 @@ static int nxp_sar_adc_probe(struct platform_device *pdev)
 	if (irq < 0)
 		return irq;
 
+	init_completion(&info->completion);
+
 	ret = devm_request_irq(dev, irq, nxp_sar_adc_isr, 0, dev_name(dev),
 			       indio_dev);
 	if (ret < 0)
@@ -940,8 +942,6 @@ static int nxp_sar_adc_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, indio_dev);
 
-	init_completion(&info->completion);
-
 	indio_dev->name = data->model;
 	indio_dev->info = &nxp_sar_adc_iio_info;
 	indio_dev->modes = INDIO_DIRECT_MODE | INDIO_BUFFER_SOFTWARE;
-- 
2.43.0

