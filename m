Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683283;
	b=djF4alHmb8jKPIfXXeP7+6VOx/58Fz3v+cYRF5fz37+blOSWUX9y4jVg8x1ls/iE4cUU
	 FFqoi5chkSTfiuO8ReCo+1Yu30pq1+9+Mo+p8CNmCYUT1mPv+/3hM+sFPBhKy5mfZEhsV
	 6qd7khbMGutUdIYlbKA5CKxgyyMx2EoY08iUdbYHgN2JgHUXgtcZzsk98UTL+6mntPwF1
	 9Dti8HA8xEd1Xge2ekaJXUJEqBsg8Vozn1/Nb27HenZg1X/H0iiC0w0jO07UMGTi7SM8y
	 QWkrurDK5JwFpoU5Z21q9bGDHcz3rnAyyLSVN6bjwjUojVgNuVUJFviXZPtisPnIqLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683283;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=xVwHvqyo6JK5FB5XpKD1kX4bYumPC8zhGqfU+ZW5zRY=;
	b=aX3hcYFHhUKbj/MUu6hNQhG3JFF0mh/U7BpUdm2L4rnfIz29WT7NmeMNPShEzYYVaFVU
	 NsVbQ8jC9QFf7xLymI+KafsT15iKSdiMUphQww/anuRc808R3XnAuhq96/BHFjM1Hqztx
	 /dbtSLZ5yFSicDd5AmCVMbzxALFbK82jSmtDfZdHLcanGzzEpC0aDNhT/n1G/Dp5ii0jD
	 9PyAKpz1PTsnhpiSMFezyzJOEqhpYaPdT2i9rBIYbemIb9PSH3eJ+bPc9AXsoFcG1Z0Ly
	 v/tFSjgHsrVe2u4hdNDD0sTSf4q/bk+BCJB2Zh01nb3/Vx1QYk4G5RG0s1mI+USS4TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VKe1Bwch;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06821606A695
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 02:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06821606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VKe1Bwch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=xV
	wHvqyo6JK5FB5XpKD1kX4bYumPC8zhGqfU+ZW5zRY=; b=VKe1BwchoMrSlES0uz
	4M8zbx4+Sk90XuEgQWaoq6A+8HiyWaOhChAhXib0qbeYMBUrfNNtrwzGlBN3GIer
	2y9Pa4W5XmnLEGVo6jAexgetvHmPBiPukB8efp00r7LyKi2I3oR+BhNmO5nfR4LV
	c8Ofmg7YgE0vBNkhqGk2FWY1g=
Received: from shaos.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDnd6J9ujVrxxnvOw--.64439S2;
	Thu, 31 Dec 2026 10:14:22 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	zoone.rupert@gmail.com,
	linux-iio@vger.kernel.org
Subject: [PATCH] iio: buffer-dma: preserve queued DMA-BUFs on attach
Date: Thu, 31 Dec 2026 02:14:21 +0000
Message-Id: <20261231021421.1002242-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PygvCgDnd6J9ujVrxxnvOw--.64439S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zry7AF1fXF1DWr4UXF1DKFg_yoW8Kr48pF
	90gr47tw1kXrZ2qa4jqw45XFyYyan5JrWUurW8u3W3Za45Cr1SvrnrK39rtr18trs7X3Z2
	vryxWrWrCr47JFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UJ-BiUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8h71BGs1un54gAAA3-

iio_dma_buffer_attach_dmabuf() calls iio_dma_buffer_fileio_free() for every
attachment. That helper reinitializes the queue's shared incoming list. If
an inactive buffer already has a DMA-BUF queued, attaching a second
DMA-BUF discards the first block from the list, so enabling the queue never
submits it and its completion fence is never signaled.

Remove queued file-I/O blocks from the incoming list before freeing them,
and reset the shared list only when the DMA queue is exiting.

Fixes: d85318900c1c ("iio: buffer-dma: Enable support for DMABUFs")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: With an in-kernel IIO DMA test device and udmabuf in QEMU, the test
attached and enqueued one DMA-BUF while the queue was inactive, attached a
second DMA-BUF, and then enabled the queue. The baseline completion fence
remained unsignaled; the patched kernel signaled it. A single-attachment
control also completed.

Reproduction material: https://gist.github.com/shaos26/8808452122a485dd0628abf5ea4539e7

 drivers/iio/buffer/industrialio-buffer-dma.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/buffer/industrialio-buffer-dma.c b/drivers/iio/buffer/industrialio-buffer-dma.c
index b42b70e9b06d6..18c29c3ea2a09 100644
--- a/drivers/iio/buffer/industrialio-buffer-dma.c
+++ b/drivers/iio/buffer/industrialio-buffer-dma.c
@@ -419,12 +419,12 @@ static void iio_dma_buffer_fileio_free(struct iio_dma_buffer_queue *queue)
 		for (i = 0; i < ARRAY_SIZE(queue->fileio.blocks); i++) {
 			if (!queue->fileio.blocks[i])
 				continue;
+			if (queue->fileio.blocks[i]->state == IIO_BLOCK_STATE_QUEUED)
+				list_del_init(&queue->fileio.blocks[i]->head);
 			queue->fileio.blocks[i]->state = IIO_BLOCK_STATE_DEAD;
 		}
 	}
 
-	INIT_LIST_HEAD(&queue->incoming);
-
 	for (i = 0; i < ARRAY_SIZE(queue->fileio.blocks); i++) {
 		if (!queue->fileio.blocks[i])
 			continue;
@@ -854,6 +854,7 @@ void iio_dma_buffer_exit(struct iio_dma_buffer_queue *queue)
 	guard(mutex)(&queue->lock);
 
 	iio_dma_buffer_fileio_free(queue);
+	INIT_LIST_HEAD(&queue->incoming);
 	queue->ops = NULL;
 }
 EXPORT_SYMBOL_NS_GPL(iio_dma_buffer_exit, "IIO_DMA_BUFFER");
-- 
2.34.1

