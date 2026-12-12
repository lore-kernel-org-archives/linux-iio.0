Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047341;
	b=Qs0QkR/F3fbWX+YXZZtaHPiHYGvPz5Tndd1vrslMvn0K6uEj8NbhML6Me/tVWO89fdsp
	 Mt7JXe1yvES5cQ10oSvWTnwnNw+xIfjzfaPvuPvdq9PAmgqNYq7wBe/MDG/LIOL4N1H6P
	 YAHMLeGubAT6niyTDlNIw0wvl26RFlClmxETJz+56Ih/0Ka3Bm+doagrLtLWpN4oK+vz9
	 Ndj9ZjdKuCoSbgNDs9Io313mhN9vOHzBfwPQw8F0wOJ7o4P3wVqiO6D8aCOyWWPjrIee4
	 SO7xT5hScijZ3dsoQ/oYBufesI+s/uCCTyMR+BNbrnXJSIRu2ujzRioCvBgyY4alhVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047341;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=GMB7MaiPOgwRpuw8BkXy8MFdwbYjb9w5kGnYUHmm9Z0=;
	b=W57lbTg1JBxo6kDtLiWDavV+ULt/J9Auw5pxLkfB0ihaUwgpOBMyfayCUFTIWf7fX70n
	 A1S0RuQNihhylceOvcKZ7TNK4dk+WzzLO1DVNntryPYcbUwGFam+Sn6xGnwuCARmgjZOL
	 +3D+H2qxsMpYi3ZCvv84f+LasBtXv541p71uL+AG2pLY6t/B1xa2v3WK6dwdxQr53DS20
	 ideoxicosfUjBJnXGvDdWHTDWKtKTltSbAq1sUbMSzPCN1e107FxdGSNqNmFZMy4kktn0
	 ruY/XVPZUBfvyAH5IoXWk2MUNb2KqE4KP+X6brVF3R54iKk2JF4AlmeQHPcYySM69Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=QU839HPq;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EECFC606A31A;
	Sat, 12 Dec 2026 03:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EECFC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=QU839HPq
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a9784d3;
	Sat, 12 Dec 2026 11:48:56 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iio: adc: npcm: initialize the wait queue before requesting the IRQ
Date: Sat, 12 Dec 2026 11:48:53 +0800
Message-ID: <20261212034854.2883955-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2685e3c6803a1kunm86dd93bd10096b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQh4aVkwZQhkYTxhDHU1JTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	JKVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=QU839HPqVjRr5FIc3XNhOPu9026bJdqcmdQM3aD3v/ANQPD5Q5RVsnacukWoe44FmSZE0KpWJYjb4c0HNMECG/hKQcYs0AjZwgrhWoYPq4hgjiv94QnAD9WF6scxMkagL+QnmFPxzZHIHTcT0h0Br9Zk+ZN+9JyKdnZU+rZMtho=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=GMB7MaiPOgwRpuw8BkXy8MFdwbYjb9w5kGnYUHmm9Z0=;
	h=date:mime-version:subject:message-id:from;

npcm_adc_probe() registers npcm_adc_isr with devm_request_irq() at
drivers/iio/adc/npcm_adc.c:249, but initializes info->wq with
init_waitqueue_head() only at :278.  info comes from
devm_iio_device_alloc(), which zeroes it, so throughout that window
info->wq is an all-zero wait_queue_head.

The interrupt line is live as soon as devm_request_irq() returns, and the
window also contains calls that can sleep (devm_regulator_get_optional(),
regulator_enable()).  Before :249 the only access to NPCM_ADCCON is the
ioread32() at :240, which computes the sample rate; the first writes are
the REFSEL updates at :263/:274, still after the request, and they leave
the other bits as they are.  ADC_EN and INT_EN are written only at
:281-:284, after :278.  An interrupt from the controller in this window
therefore needs the ADC and its interrupt to be enabled already, for
instance by firmware or the bootloader.

If NPCM_ADCCON_ADC_INT_ST is set in NPCM_ADCCON when npcm_adc_isr() runs
there, npcm_adc_isr() takes the branch at :106 and calls
wake_up_interruptible(&info->wq) at :108.  __wake_up_common() then walks
wq_head->head, whose next pointer is still NULL, and follows the
resulting pointer in interrupt context.

A trimmed report from an x86_64 KASAN build, with the unmodified driver
and an interrupt injected right after devm_request_irq() returned:

 BUG: KASAN: null-ptr-deref in __wake_up_common+0x5f/0x140
 Read of size 8 at addr 0000000000000000 by task repro/87
 CPU: 1 UID: 0 PID: 87 Comm: repro Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
 Call Trace:
  <IRQ>
  __wake_up_common+0x5f/0x140
  __wake_up+0x36/0x60
  npcm_adc_isr+0x77/0x90 [npcm_adc]
  __handle_irq_event_percpu+0x115/0x430
  handle_simple_irq+0xdf/0x100
  irq_sim_handle_irq+0x165/0x170
  </IRQ>
 RIP: 0010:__wake_up_common+0x5f/0x140
 RBP: 0000000000000000 R08: 0000000000000001 R09: fffffbfff0c48714
 CR2: 0000000000000000 CR3: 000000000a36f005 CR4: 0000000000770ef0
 Kernel panic - not syncing: Fatal exception in interrupt

Move init_waitqueue_head() above platform_get_irq(), so the wait queue is
usable before the handler can run.  The error paths below that point do
not change: init_waitqueue_head() initializes a field of the already
allocated info and takes no resource, so no failure exit needs a matching
undo.

Fixes: 9bf85fbc9d8f ("iio: adc: add NPCM ADC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested in a QEMU guest on Linux 7.4-rc6 with KASAN and lockdep.  The
npcm_adc module was built from the unmodified source; a test module
provided the device tree node, the clock and reset providers, an irq_sim
interrupt controller and a RAM page as the register block, preset
NPCM_ADCCON_ADC_INT_ST, and injected interrupts while a kretprobe held the
probe for 1500 ms after devm_request_irq().  The report above appeared in 3/3
runs.  With this patch applied, the same injection in the same window and
again after the window produced no report and the probe completed, in 2/2
runs.  checkpatch --strict is clean.  The patch applies to master
b3b75d4f18c4, where the order is unchanged.

A reproducer is available privately on request.

 drivers/iio/adc/npcm_adc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/npcm_adc.c b/drivers/iio/adc/npcm_adc.c
index a25c15b38759..693d371a944d 100644
--- a/drivers/iio/adc/npcm_adc.c
+++ b/drivers/iio/adc/npcm_adc.c
@@ -242,6 +242,8 @@ static int npcm_adc_probe(struct platform_device *pdev)
 	div = div >> NPCM_ADCCON_DIV_SHIFT;
 	info->adc_sample_hz = clk_get_rate(info->adc_clk) / ((div + 1) * 2);
 
+	init_waitqueue_head(&info->wq);
+
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
@@ -275,8 +277,6 @@ static int npcm_adc_probe(struct platform_device *pdev)
 			  info->regs + NPCM_ADCCON);
 	}
 
-	init_waitqueue_head(&info->wq);
-
 	reg_con = ioread32(info->regs + NPCM_ADCCON);
 	reg_con |= NPCM_ADC_ENABLE;
 
