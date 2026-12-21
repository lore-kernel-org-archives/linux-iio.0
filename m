Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882685;
	b=LDjVOpJLcI3X9XLWK2mPj0pQMNk6vH1/q7duXMUz/Wx8tTvD1wS3JcXnxKrA5zxWYzj/
	 WA9Jy0gcVQTBRBPiZtRrlXy7ceGpUWxjFUXMpD1h+FYA7jGfD6S8XXPPmJ6SQ9VtR5Wjz
	 FucQ/X43w4/ReyLdzlnkUoQKRjTvp/bcFUwls3QnKXwc2316hG2chNpAmHDlrFeoxlqFx
	 uAVn4IU5BaDJOIBF86jFHB6zksz5HCYYK331599ISZTKz0nKZZj4UgEeNpQuXgjGAm6SF
	 jVwDp7ZyOiYrWTVrfJZJJa1W6wzx2eleTTC2SxzSCl4RC9zi3l5ki1zj3hUSiUqgL1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882685;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=j9/UJ42sROAaHpOiNNtR9z9STx8884AdAD5W0uFGxd0=;
	b=vxgk/g9l8NnUC2VYCAZGBGUZQdDVOg3sq0a21IbTdGinUIVhrYUBrZU3vWsELfZR90Tn
	 ewoXbNA3LFeryZJY+C+IOR9UwSwl5Syy7enxeWw59188S3ImpqtMuHl72B0CQ673qAx1t
	 IOOWvPnjjPTBKxXltzqmYeTPWygc+DIiTBlr4viwyTDHghgIPox7/F9CIrUx0aIJULi7d
	 2ZQ4LHSRLRfYUxfpKehexIXp0l7n4dexEV7TO8SFb68jSSytVCZyj5Etq5tbgOLUy521k
	 ez/IQL8Zp7oT/oW0B3QhaYnBuRddA2LDttIVoIi0Vookqd84Gnl7QQjJkXhpFBFI6cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.net;
	spf=pass smtp.mailfrom=posteo.net;
	dkim=pass header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=HlInmLPu;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B0B606A334
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 19:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82B0B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=HlInmLPu
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id B37DA240101
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 20:51:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.net;
	s=1984.8680eb; t=1797882676;
	bh=j9/UJ42sROAaHpOiNNtR9z9STx8884AdAD5W0uFGxd0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From;
	b=HlInmLPuM2VsKPyq+inFzcg5B52Q5e/veG786KE0oBl1ZGYwF32mIN+geGB4RheLP
	 kIKlM+x3GlUZzixj1Rw9hc9TsoEowEr2zSxSpLJ8O15h4mJHhysppS9lTPcbiv8uDq
	 jnrkEn+oNoWNAMELzKyBe2vhTOtJtT5crKQrKDkfqYvMpKMWa124A549OWopRa0mIZ
	 SeRKnb7lLMuXYTlGWM+SbqVYM4Ta2JJvTuTBy/LnJN6hKXeMoBGVVn35GOer6uKQKd
	 nESaLlEucbRukhGCR7WvXQRHowlBrW4q6q6fgW3VrF/Ty1Ha6VmusE2pMSxhxBAAGE
	 8ikctGBxJr+sg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jtTQq5GNjz6v1s;
	Mon, 21 Dec 2026 20:51:15 +0100 (CET)
From: Joscha Loos <j.loos@posteo.net>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	andy@kernel.org,
	nuno.sa@analog.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Joscha Loos <j.loos@posteo.net>
Subject: [PATCH v4] iio: buffer-dma: reset next_dequeue when buffer is enabled
Date: Mon, 21 Dec 2026 19:51:16 +0000
Message-ID: <20261221195059.384822-1-j.loos@posteo.net>
In-Reply-To: <20261217150207.d773ad75835c4f47@analog.com>
References: <20261217150207.d773ad75835c4f47@analog.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
Changes in v2:
- Reworded my explanation to hopefully make the problem clearer.
- Moved the reproduction notes below the --- marker.

Changes in v3:
- Moved the patch from `iio_dma_buffer_enable()` to
  `iio_dma_buffer_request_update()`
- Clarify comment to better reflect why we need the reset of
  `next_dequeue`

Changes in v4:
- Removed the comment, as suggested by Nuno Sá.

Reproduce:
 1. Open an IIO buffer, call refill() an odd number of times
    (e.g. 5), then close the buffer without an even-numbered refill.
 2. Recreate the IIO buffer. This reinitializes the DMA controller,
    which starts writing to block 0 again, but queue->fileio.next_dequeue
    is still 1 from the previous session.
 3. Read from the buffer: fileio returns block 1 first, which the DMA
    controller has not yet written for this session -- buffers are
    effectively swapped.

 drivers/iio/buffer/industrialio-buffer-dma.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/buffer/industrialio-buffer-dma.c b/drivers/iio/buffer/industrialio-buffer-dma.c
--- a/drivers/iio/buffer/industrialio-buffer-dma.c
+++ b/drivers/iio/buffer/industrialio-buffer-dma.c
@@ -347,6 +347,8 @@ int iio_dma_buffer_request_update(struct iio_buffer *buffer)
 	queue->fileio.block_size = size;
 	queue->fileio.active_block = NULL;

+	queue->fileio.next_dequeue = 0;
+
 	scoped_guard(spinlock_irq, &queue->list_lock) {
 		for (i = 0; i < ARRAY_SIZE(queue->fileio.blocks); i++) {
 			block = queue->fileio.blocks[i];
--
2.54.0
