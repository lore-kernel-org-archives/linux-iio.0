Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516583;
	b=mymkZuS0Ac1uuK4+MHJDsGtGmcIoeRaMES73IVzGOf4Q9Wl4E3U5pWuxBn6uLhHKlN6c
	 6pboyfCT2Q/qyQ/1cuS2Y1yowwLABSNGydl+yyNGX48xImnWQux4hW8Z0Yod/frYI9/D4
	 W8dmAqCoLDgXxaYr9xaEHB19PJH5EdlhyTx2gaAjcIq9cCCcApELDgTjfYXRd6Byp5JV/
	 Y5edyQ1dbW8shmjXkqQUTawaOz/9T7uU6Ecb+tSfpkkU3cyPjkrYyicYfJ6yy+1rYUe57
	 mND3DfVWsz6UZSz1madWGcunIoUdbpCPdo8mcBDB1BR3V1d3sQSm0ApTk65b3t0iIFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L/gCIzPIjT5MMIl6UDQIbaa0KbmW3PYvFrv9YmUfSmc=;
	b=ziJWfymcldlgENyhG9OFFu1ewpxbDLPIJo+qGTW8QzS/zfiyxV7PPDAkKq7I+BQNkUQy
	 2c8UzNDqGtIZ8d52lJzoczXoiEwBdoom7cH148ldhFsvGTXdP+0oUVeDUB4aOrGHG36KS
	 KoYTh5jqVlUGeee83jmkMXfS9l9gVPkWZBGz/BnjMEVcGMJ677JrILn8NujAghDzzGxqF
	 nL76e9BXwguOQGLyOJUxLCt4BwVZPewciPcLNtWCVFhsquC/aafu5jczfV8Deas4FtrUO
	 i3X3i1+MnHkl2hITEHZJpDljb+3GKAulCQTt/MGJbOZ5ACvKwp6qf3XaJkg9w/vCtLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.net;
	spf=pass smtp.mailfrom=posteo.net;
	dkim=pass header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b="oQ/af/Di";
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7871606A323
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 14:09:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7871606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=oQ/af/Di
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id C3EE1240101
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 15:09:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.net;
	s=1984.8680eb; t=1797516573;
	bh=L/gCIzPIjT5MMIl6UDQIbaa0KbmW3PYvFrv9YmUfSmc=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=oQ/af/Di1MdrTahBuTw3p/fPqsSHK6nkvJYwRNjafP7ncx5FOJqM0czv/RRxTCWhO
	 MtnP6fHkP9aaSawKs3UVyUcQqUEBCCiBq6AibL3cQzPiXl8REAGQECGJ/yEfzuyOf3
	 ckqlboRdhOOGoN+r1y+BQj4EZPPfyQoHWDPkFm2GpOlFD910luVjbl2O0ZUBTQc/FQ
	 BsGec8FCh+yXqiy7GPqYJK21KCaGALTBMzHCVzaElEMXHEiFl13zT+iXYDdG7+24He
	 rX1PKmRtX7InQDLphZj7K2uZak0VIgSEC/1ZmGrrKZ794oRZHn6TyjSsu5EWUmBBC/
	 sczUv28pUuVXw==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jqt2N6H24z9rxK;
	Thu, 17 Dec 2026 15:09:32 +0100 (CET)
From: Joscha Loos <j.loos@posteo.net>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Joscha Loos <j.loos@posteo.net>
Subject: [PATCH v3] iio: buffer-dma: reset next_dequeue when buffer is enabled
Date: Thu, 17 Dec 2026 14:09:33 +0000
Message-ID: <20261217140919.3562632-1-j.loos@posteo.net>
In-Reply-To: <20261216143346.f960468d65d8c272@analog.com>
References: <20261216143346.f960468d65d8c272@analog.com>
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

Changes in v3:
- Moved the patch from `iio_dma_buffer_enable()` to
  `iio_dma_buffer_request_update()`
- Clarify comment to better reflect why we need the reset of
  `next_dequeue`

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
 drivers/iio/buffer/industrialio-buffer-dma.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/iio/buffer/industrialio-buffer-dma.c b/drivers/iio/buffer/industrialio-buffer-dma.c
index 1daac23087a7..7bfde79540de 100644
--- a/drivers/iio/buffer/industrialio-buffer-dma.c
+++ b/drivers/iio/buffer/industrialio-buffer-dma.c
@@ -347,6 +347,12 @@ int iio_dma_buffer_request_update(struct iio_buffer *buffer)
 	queue->fileio.block_size = size;
 	queue->fileio.active_block = NULL;
 
+	/*
+	 * The buffer blocks are inserted in the queue starting at block 0.
+	 * Reset next_dequeue to 0 to keep them in sync.
+	 */
+	queue->fileio.next_dequeue = 0;
+
 	scoped_guard(spinlock_irq, &queue->list_lock) {
 		for (i = 0; i < ARRAY_SIZE(queue->fileio.blocks); i++) {
 			block = queue->fileio.blocks[i];
-- 
2.54.0

