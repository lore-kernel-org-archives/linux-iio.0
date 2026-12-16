Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431828;
	b=VJwNnfwAHzgCzT7EtUuNdOvCq/ElnCHHOB04qsQ/PnHkaDkCvo3kvNQgMee7PNyfUF3B
	 JNub6Spbb31+77888P3pcbsnn7AhTMxI0n6Q+sfFeHOijvjM/81lnCIvLfuRtPe2UHVHW
	 gX8EH0MNK/Kp//bLxgxMq6VY8uTyNFevfbdRk3Us8GK8MaYX/Iv4/kEKv/OeiUH0apveD
	 QeDmNsAQ7mNZr83Ykb1npDWpahwZIn5E+6nhHtsxpwHQjQuyM4UZMtvB1HgN8Yez/qGJ9
	 J06x/gDiL2e2UVUSBOWrblzQUegGNARN96zfAzd9M39+lwfJNzwzMrXuJwaOS9xMyyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9QaaPxxRh4Or3t8F5JyZuX6EW8szFnbS+KdHNQCG/WY=;
	b=qtCbDLapBe9RZZZO2AwQZNa5+USK3V/o2koAL1JhgGoyoijYkF3IzRKLks6sCfK0JkOn
	 g3xNIWy7ifDVcDAfWPkbpRYaT2j3BRE0K1jLalhEQr/Ch0fmlFTQ7slTXSMXcIWQrz+4K
	 R5o4c9vmr+x4uS1wzmtrafC8Q4TrtTZezVTYmCy1G5eNcs7BzGHRSor7Qi339ipPMUHKw
	 EhQVNYiRpjiyzjJ6AYXOCXbPs2xBWBiTDJGkIIuV8DqYemVmJ0qLiLIuuZmCBwr2ps80p
	 ptvqHEv75J1KiQzMMDbrKkzASfPP50o++N/6HYZs8aJ18Q5j2VwEcpGytioVN5N0CtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.net;
	spf=pass smtp.mailfrom=posteo.net;
	dkim=pass header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=iaDOIoG9;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33609606A321
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 14:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33609606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=iaDOIoG9
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 02F8624010A
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 15:37:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.net;
	s=1984.8680eb; t=1797431824;
	bh=9QaaPxxRh4Or3t8F5JyZuX6EW8szFnbS+KdHNQCG/WY=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=iaDOIoG98rthluORNFOWcSVB613xkyUMH2KH+2Hx32Hrb07OE/LB/vBJBfYbpWxek
	 lhQBw4lrwiayxN9PPuW1rTxhIxBNmBXD3RBsM9ay9CXrXzHVvGHf2bVOeIbwja6UBN
	 BPQtxKjReWuQhEwG+FBYf89t8etkohMwZCWnDHKF3MtF/VyluJlfxkGp2OY0RU5T0Y
	 O6gN0nT2bFa4sAAsiVd+kXmV8KLhcup0h+RmJxyYbRorbZY+8kHmFKGU4ohovK7ZEg
	 HPCyLmPmUHiKrfXQ1OqOu/npIHmaAHb9PSIpELuUjeyFN5v8VX5R58Gg+M6BtJRNmw
	 FuRvg69aDmAQA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jqGhZ5jfhz9rxM;
	Wed, 16 Dec 2026 15:37:02 +0100 (CET)
From: Joscha Loos <j.loos@posteo.net>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Paul Cercueil <paul@crapouillou.net>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Joscha Loos <j.loos@posteo.net>
Subject: [PATCH v2] iio: buffer-dma: reset next_dequeue when buffer is enabled
Date: Wed, 16 Dec 2026 14:37:03 +0000
Message-ID: <20261216143620.2048119-1-j.loos@posteo.net>
In-Reply-To: <ayKEBPAfe88btQHq@ashevche-desk.local>
References: <ayKEBPAfe88btQHq@ashevche-desk.local>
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

Reading an odd number of times from a DMA buffer can lead to a
desynchronization between which buffer is submitted and which is
marked as next dequeue.

When the buffer is created or reconfigured,
`iio_dma_buffer_request_update()` appends each block to
`queue->incoming` starting from block 0.
Later when the buffer is disabled and re-enabled,
`iio_dma_buffer_enable()` submits block 0 first, regardless of which
block was read last. The value in `queue->fileio.next_dequeue`,
however, is not reset and therefore depends on which buffer
was read last.

As a result, if userspace disables the buffer while `next_dequeue` is on
any block other than the first, userspace reads stale data for one
block-read after the next enable.

The fix resets the `next_dequeue` to 0 before the buffer block is
submitted.

Fixes: ee9ec4904695 ("iio: buffer-dma: Get rid of outgoing queue")
Signed-off-by: Joscha Loos <j.loos@posteo.net>

---

> So, do I understand correctly that this is the limitation of the certain
> DMA engine?

No, as far as I understand this is a core IIO DMA buffer issue,
independent of the hardware underneath.

Changes in v2:
- Reworded my explanation to hopefully make the problem clearer.
- Moved the reproduction notes below the --- marker.

Reproduce:
 1. Open an IIO buffer, call refill() an odd number of times
    (e.g. 5), then close the buffer without an even-numbered refill.
 2. Recreate the IIO buffer. This reinitializes the DMA controller,
    which starts writing to block 0 again, but queue->fileio.next_dequeue
    is still 1 from the previous session.
 3. Read from the buffer: fileio returns block 1 first, which the DMA
    controller has not yet written for this session -- buffers are
    effectively swapped.
---
 drivers/iio/buffer/industrialio-buffer-dma.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/iio/buffer/industrialio-buffer-dma.c b/drivers/iio/buffer/industrialio-buffer-dma.c
index 1daac23087a7..d634251268bd 100644
--- a/drivers/iio/buffer/industrialio-buffer-dma.c
+++ b/drivers/iio/buffer/industrialio-buffer-dma.c
@@ -486,6 +486,14 @@ int iio_dma_buffer_enable(struct iio_buffer *buffer, struct iio_dev *indio_dev)
 
 	guard(mutex)(&queue->lock);
 	queue->active = true;
+
+	/*
+	 * The DMA controller always (re-)starts writing into the first
+	 * block, so make sure fileio starts reading from there as well,
+	 * even if it was left pointing elsewhere by a previous session.
+	 */
+	queue->fileio.next_dequeue = 0;
+
 	list_for_each_entry_safe(block, _block, &queue->incoming, head) {
 		list_del(&block->head);
 		iio_dma_buffer_submit_block(queue, block);
-- 
2.54.0

