Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047298;
	b=VD12IjBpbJf5cMN9R4vjZ+gvsEGS8zu/yMyA5D32QczEj7CBvBmu/VuwTR3Q3lFDpvIj
	 xzHkiBSbHRbrCs6Y+YY5GwLObDEgxGH5IpGH46gMftDuDPH8rDSKo9hegk4YnckkkQsGr
	 0A9CD0ukIGrUrXFjhjSoslRu46pfa5BEnTfzIiLw0Rpuxjy5iOaBhCczIHz6wmFynH0S+
	 h44vhyWbmgZQ4YyBAbMX/DU9ufl3acGifav0y2XUqrvgoJmBURLaFPfWvdSozOp/mW8YL
	 nKfdDIxF5gbH+/pKUikSzcKTKglJypOAf/T6df20wBGsAv40TRmbAt58dleE/pOWK5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047298;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=YcMrB9a1t8tBoTtKc/7T2W+J++GEv7tfgYljUqOI12M=;
	b=WIHrdY/R7sFOwrC/9ztEek5pL4EmS4NBCgP6Z3iOGuylV9iKW3s3hiJoi7CrBVNBQLci
	 p6AdXpGXHKIreCiTNcoIHIcCNmISl+YitsCBY8viRsJsjsc32zqE9fjNgCaKcFr3QESi9
	 CF0vpu2rP7a1uw9LbCnMTBLwh6FZwNzA3YTXMoKvzkGAapHEC5cNMWfu1mHGtT7/Aw+/3
	 ikalcnw9OBFCKveavBWYtuZ9BkOlwgro3I/4jKPcl7VKjz1W0O6WqemJwJdSgdfaD4msn
	 ucoLrFq83Sx8WShBIBebcDGzp0nnvB2lDbUthSWdlGyfN0WkZp9+NODTSTupVx27GhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=CU6raKky;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B8FE606A31A;
	Sat, 12 Dec 2026 03:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B8FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=CU6raKky
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a9761a7;
	Sat, 12 Dec 2026 11:48:13 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>
Cc: Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iio: adc: berlin2-adc: init waitqueue before requesting IRQs
Date: Sat, 12 Dec 2026 11:48:10 +0800
Message-ID: <20261212034811.2883448-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2685d942903a1kunm6ce2e0a51008db
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSRpJVkpKSUhCThhPQh5CSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=CU6raKkyorikunwQ2YnZOh/2L9MmFXwSWLcf8cnEfLWo7Ilqgk/Th74rknpc0hTTy/Q86FmEqRCtonIfQ+OM1IpalY1a0kc+zPkT/hzHPsQiueHodS4Wd1wDigLUa/lCartlQpzSW3fkXxtPsMAH724oSZGsNtTV73eFU/gpKU4=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=YcMrB9a1t8tBoTtKc/7T2W+J++GEv7tfgYljUqOI12M=;
	h=date:mime-version:subject:message-id:from;

berlin2_adc_probe() requests the ADC and temperature-sensor handlers at
drivers/iio/adc/berlin2-adc.c:319 and :324 but initializes priv->wq only
at :329.  __setup_irq() publishes the new action with *old_ptr = new at
kernel/irq/manage.c:1796 and releases desc->lock and request_mutex before
it returns (kernel/irq/manage.c:1814 and :1816), so the ADC handler can run
as soon as the request at :319 returns, with probe still anywhere between
:319 and :329, including the remaining steps up to the second request at
:324.

priv comes from the zeroed allocation in iio_device_alloc()
(drivers/iio/industrialio-core.c:1755), so during that window
wq.head.next is NULL and wq.lock has no lockdep class.  If the handler
sees DATA_RDY set, berlin2_adc_irq() calls wake_up_interruptible() at
:254, __wake_up_common() (kernel/sched/wait.c:97) walks wq.head at :105
and dereferences the NULL list entry.  With lockdep enabled the zeroed
spinlock is reported first as "trying to register non-static key"
(kernel/locking/lockdep.c:1024); the dereference itself is reported as
a null-ptr-deref in __wake_up_common().

The report from a KASAN and lockdep kernel with an unmodified module:

 BUG: KASAN: null-ptr-deref in __wake_up_common+0x5f/0x140
 Read of size 8 at addr 0000000000000000 by task repro/90
 Call Trace:
  __wake_up_common+0x5f/0x140
  __wake_up+0x36/0x60
  berlin2_adc_irq+0x14d/0x160 [berlin2_adc]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
 BUG: kernel NULL pointer dereference, address: 0000000000000000
 RIP: 0010:__wake_up_common+0x5f/0x140
 CR2: 0000000000000000

Move init_waitqueue_head() to just after iio_priv(), before the
interrupts are requested.  It only writes priv->wq, needs nothing that is
set up later in probe, and allocates no resource, so no error path
changes.

Fixes: 70f1937911ca ("iio: adc: add support for Berlin")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/iio/adc/berlin2-adc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Tested on a 7.4-rc6 kernel with KASAN and lockdep in QEMU, with the
berlin2-adc module built from unmodified source and the probe held for
1000 ms right after the first devm_request_irq() (the ADC handler at
:319) returned, while an ADC interrupt was raised on the other CPU: the
"trying to register non-static key" report and the null-ptr-deref in
__wake_up_common() appeared in 3/3 runs.  With this change applied the
same test gave no report in 1/1 run and probe completed.  The system used
lacks a Berlin2 SoC, so the syscon regmap, the two interrupts and the
interrupt source come from a test module; only the environment is
replaced.  checkpatch --strict reports no style problems (the sign-off
is added before sending), and the change applies to master
b3b75d4f18c4.

A reproducer is available privately on request.

diff --git a/drivers/iio/adc/berlin2-adc.c b/drivers/iio/adc/berlin2-adc.c
index a67edf0bddaa..8a2531a652bb 100644
--- a/drivers/iio/adc/berlin2-adc.c
+++ b/drivers/iio/adc/berlin2-adc.c
@@ -302,6 +302,7 @@ static int berlin2_adc_probe(struct platform_device *pdev)
 	}
 
 	priv = iio_priv(indio_dev);
+	init_waitqueue_head(&priv->wq);
 
 	priv->regmap = syscon_node_to_regmap(parent_np);
 	of_node_put(parent_np);
@@ -326,7 +327,6 @@ static int berlin2_adc_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	init_waitqueue_head(&priv->wq);
 	mutex_init(&priv->lock);
 
 	indio_dev->name = dev_name(&pdev->dev);
