Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720636;
	b=OGw++Ku8KkZaIJO6HWtcYm9fOiUwN9aPAtNNWj7SIW5gu2OMk7C+QlUEP2jWtNPMUFdM
	 DfUO2OGelEgpL3MeyqPA8KzwynSO/29FD72MkRVO99QHskJoMfpYN776l+gToRRNVxV0C
	 6ACqIw1nk6IqrL7/t7ulkQ4brnlddgv3Eqn57iBHK4MM4ra93dppvlMf9qnmN+vJyDnxR
	 waGgcA4XJ1GND+mRLxfQZrPfEBRCBpPiTwE6Ok8bqAbS7FbIC9tvTL5t+npilP5x+6Jc9
	 Da0q1oKAFY/kvPtmBmnjuP5WaSlOxcz3caZiRPDUKseBhbqvwq+bbQYkfkraoifNXTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720636;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MmOF02AA0RU9/R6kCkli9aSV9CBGtwRMgyj/glJEbr0=;
	b=oggQZWsGsmeMqgFJGK3qNGEIccjJZMRJFMPuKDVoy4ZnnqZh3fl/y3ZaIs7QV1pOZ+Lo
	 fhpHDSQ/4jFmSL4h7KvD/LQJjTe6FqvEgcTs5Qgi57EKcA+/Y3VGzGulZZr5SzYqv6AZX
	 OzRGfMEK4yySd5m28q7fiqRXHGv1FCMszms+lhkBJxGgIfX7vVgu1HMoAS/3u7PHAXldM
	 FhZhEMVrNpJLRMpVt+wb9Soof0OHfzT8BnfCYIFhIW+84ruQn+HEyMC3aekhagVD+9PH7
	 j9+r7M5d3+e/kAbCVrqcQWk3evjfnrpN7yZinm86DGs6T8d48RcHWiiQMdy8FtZSUMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KaAEqHQA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC7C606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 12:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KaAEqHQA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B95A1F000DA;
	Thu, 31 Dec 2026 12:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720635;
	bh=MmOF02AA0RU9/R6kCkli9aSV9CBGtwRMgyj/glJEbr0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KaAEqHQA0KdDoBbVyBks2GdtONAzxmfUy8wd9cwPCbcG58a3xkD7mImCzysQP2yjg
	 erwdPwKaNO974Zg8xzmEd0aG+8VZ1s537W2KT0zhprFSgzZYgD3Xo/oz14c4LY/YqS
	 Hrhk+ZrFVfBgYwUaCmQb9sZnboMhuWIqzE7jE+Jua96vcAUFWek9S8oE+kX9Thlx6+
	 UkO7dD3AP6xIqzAhv8UFQ1m0NFIq93ci47ygz7Pl8yTDwYi8/fWUsusFCczNLsTxiw
	 PCJhsVOfzGxE+jZn/T3Cv+8qOnYqadDXuL3HZHQmvNPMjOcBsBIszq0sZLzt7KsVQ/
	 yknfTmsCnhBIQ==
Date: Thu, 31 Dec 2026 12:37:08 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Shawn Shao <shawnq1@163.com>
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 zoone.rupert@gmail.com, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: buffer-dma: preserve queued DMA-BUFs on attach
Message-ID: <20261231123708.5cebfa1e@jic23-hlaptop>
In-Reply-To: <20261231021421.1002242-1-shawnq1@163.com>
References: <20261231021421.1002242-1-shawnq1@163.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 31 Dec 2026 02:14:21 +0000
Shawn Shao <shawnq1@163.com> wrote:

> iio_dma_buffer_attach_dmabuf() calls iio_dma_buffer_fileio_free() for every
> attachment. That helper reinitializes the queue's shared incoming list. If
> an inactive buffer already has a DMA-BUF queued, attaching a second
> DMA-BUF discards the first block from the list, so enabling the queue never
> submits it and its completion fence is never signaled.
> 
> Remove queued file-I/O blocks from the incoming list before freeing them,
> and reset the shared list only when the DMA queue is exiting.
> 
> Fixes: d85318900c1c ("iio: buffer-dma: Enable support for DMABUFs")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

Hi Shawn,

Could you take a look at this which seems at least a tiny bit related?

https://lore.kernel.org/all/20261221195059.384822-1-j.loos@posteo.net/ 

For this stuff I mostly rely on Nuno, and others more familiar with the code
than I am. So I'll be waiting on their reviews.

Thanks,

Jonathan


> ---
> Tested: With an in-kernel IIO DMA test device and udmabuf in QEMU, the test
> attached and enqueued one DMA-BUF while the queue was inactive, attached a
> second DMA-BUF, and then enabled the queue. The baseline completion fence
> remained unsignaled; the patched kernel signaled it. A single-attachment
> control also completed.
> 
> Reproduction material: https://gist.github.com/shaos26/8808452122a485dd0628abf5ea4539e7
> 
>  drivers/iio/buffer/industrialio-buffer-dma.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/buffer/industrialio-buffer-dma.c b/drivers/iio/buffer/industrialio-buffer-dma.c
> index b42b70e9b06d6..18c29c3ea2a09 100644
> --- a/drivers/iio/buffer/industrialio-buffer-dma.c
> +++ b/drivers/iio/buffer/industrialio-buffer-dma.c
> @@ -419,12 +419,12 @@ static void iio_dma_buffer_fileio_free(struct iio_dma_buffer_queue *queue)
>  		for (i = 0; i < ARRAY_SIZE(queue->fileio.blocks); i++) {
>  			if (!queue->fileio.blocks[i])
>  				continue;
> +			if (queue->fileio.blocks[i]->state == IIO_BLOCK_STATE_QUEUED)
> +				list_del_init(&queue->fileio.blocks[i]->head);
>  			queue->fileio.blocks[i]->state = IIO_BLOCK_STATE_DEAD;
>  		}
>  	}
>  
> -	INIT_LIST_HEAD(&queue->incoming);
> -
>  	for (i = 0; i < ARRAY_SIZE(queue->fileio.blocks); i++) {
>  		if (!queue->fileio.blocks[i])
>  			continue;
> @@ -854,6 +854,7 @@ void iio_dma_buffer_exit(struct iio_dma_buffer_queue *queue)
>  	guard(mutex)(&queue->lock);
>  
>  	iio_dma_buffer_fileio_free(queue);
> +	INIT_LIST_HEAD(&queue->incoming);
>  	queue->ops = NULL;
>  }
>  EXPORT_SYMBOL_NS_GPL(iio_dma_buffer_exit, "IIO_DMA_BUFFER");

