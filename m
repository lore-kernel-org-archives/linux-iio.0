Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645592;
	b=nNq0vQv144S2LcQfk61EMYV0k86794QgHyNlRYYfINokZ9aLBMhGoPf79FIbIWTcCsLZ
	 bGKQbW7CbKUbXigsv8VNgpeKtWlgFSapT0stxBtzNUq4hMRYddDyu8UVreiGjcM+NBrEL
	 ZImwyFLsE9qXNHBzL/VfHA4uzU1XsNZ9floe4BM+bVhE+mUI7baLHPdC2h2dXCE+zP8g/
	 X96FYQ2upFosCFDy+wHrJPc9zGvy3FWsoOmu93sBmQ8lvQ7Zd2sA+MFvSt7KOi9qyiv0t
	 8EYuKHOzVM2hPV6zZNBeEDCLAjPzcy4lIPRx044d2TBYdL1vTEl1OhmBjjwr5JVShBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645592;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=C+om5HrqJX4X5PeJGWkXRXc7ryHAe33O4CK3wr7C9jc=;
	b=K/CvOoivZAgSlxE9HJvYCUVEiIMGblBREP2GhrSU/AzxeqoyymAmJ2RDQqWZD7ZXlgVQ
	 Qeqfugo8EKoscN+Pp/5JWElgKRWfD2Zh7aY3iHZH4CxzN3U9Gtk/F1Z/t+dbK820b054w
	 mydsgyjF/jhL0gS0uRQhwu3n/BTgCWZgta2rqr8AmkanH6+B/NK7FAuffzJD+a/Dwh0Ro
	 WdI9t1mezTnw7RKY45s/uzCqC69MqNTtLvV6Nz0pdmNr3e1FQTw4nKIf5wHUEoAdKrobT
	 Ws5h5tgAoPTiG/F8hROgqsgcVdy3VDJJPqkzxJEtpMoOI2NkIrDJBY+Flko/WmPvpBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKbgjfPE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF631606A31F;
	Wed, 30 Dec 2026 15:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKbgjfPE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5C5F1F000D9;
	Wed, 30 Dec 2026 15:46:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645591;
	bh=C+om5HrqJX4X5PeJGWkXRXc7ryHAe33O4CK3wr7C9jc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EKbgjfPEi/9vGd5nteLqWPQ5oT1J6RbDJQ2Lk/uBtu5IDNs02kTOjQjcc5XGAZFVJ
	 gGpqO3YKmpg4EdRVKOtDsUoomOfkVTEAD3LVDDbIeO06qel1IhgDHkj1M3ZKAJQW9i
	 VlxLu8qTlumJK7A4lWFh1rX2yY1QR9HmQ4y1mjk3/sZ1+XDVcjYe/Pz/vtyYtGUB7C
	 No+hXweNgBawiGdFy011nAcAEUUfpHEtfzP9xLjWtToAZf5OcaN2UQrZh/DSWLwRQq
	 CqVpUOXJcNSN0l5yFdhrSsvPtZpwwo7JwBzk72ib6jseOtIQKAgwVqmj0EjRLiBBlm
	 8WUOnZFNLOAfg==
Date: Wed, 30 Dec 2026 15:46:23 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Joscha Loos <j.loos@posteo.net>, dlechner@baylibre.com, andy@kernel.org,
 nuno.sa@analog.com, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] iio: buffer-dma: reset next_dequeue when buffer is
 enabled
Message-ID: <20261230154623.047e9f46@jic23-hlaptop>
In-Reply-To: <aymHd8t9GmQQuMv4@ashevche-desk.local>
References: <20261217150207.d773ad75835c4f47@analog.com>
	<20261221195059.384822-1-j.loos@posteo.net>
	<aymHd8t9GmQQuMv4@ashevche-desk.local>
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

On Mon, 21 Dec 2026 22:09:27 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Mon, Dec 21, 2026 at 07:51:16PM +0000, Joscha Loos wrote:
> > Reading an odd number of times from a DMA buffer can lead to a
> > desynchronization between which buffer is submitted and which is
> > marked as next dequeue.
> > 
> > When the buffer is created or reconfigured,
> > `iio_dma_buffer_request_update()` appends each block to
> > `queue->incoming` starting from block 0.
> > Later when the buffer is disabled and re-enabled,
> > `iio_dma_buffer_enable()` submits block 0 first, regardless of which
> > block was read last. The value in `queue->fileio.next_dequeue`,
> > however, is not reset and therefore depends on which buffer
> > was read last.
> > 
> > As a result, if userspace disables the buffer while `next_dequeue` is on
> > any block other than the first, userspace reads stale data for one
> > block-read after the next enable.
> > 
> > The fix resets the `next_dequeue` to 0 before the buffer block is
> > submitted.  
> 
> ...
> 
> >  	queue->fileio.block_size = size;
> >  	queue->fileio.active_block = NULL;  
> 
> >   
> 
> This blank line is not needed as the new code belongs to the above group of
> initialisations.
> 
> > +	queue->fileio.next_dequeue = 0;
> > +  
> 
> But do not resend just for this, I hope Jonathan can tweak this.
> 

It's an area I haven't looked at for a long time and is complex so I'll
be wanting a tag from Nuno before considering pick this up.
Also, sashiko seems to disagree about stale data

https://sashiko.dev/#/patchset/20261221195059.384822-1-j.loos%40posteo.net

Does userspace actually read stale data here?
iio_dma_buffer_request_update() sets all input fileio blocks to
IIO_BLOCK_STATE_QUEUED, and iio_dma_buffer_enable() submits them as
IIO_BLOCK_STATE_ACTIVE.  iio_dma_buffer_dequeue() returns NULL until
block->state is IIO_BLOCK_STATE_DONE, so unwritten stale data is not read.
Once block 0 finishes while block 1 is still active, iio_dma_buffer_usage()
reports available data while iio_dma_buffer_dequeue() checks block 1 and
returns NULL.  O_NONBLOCK reads get -EAGAIN and blocking reads in
iio_buffer_read() spin until block 1 completes, delivering it before block 0

I haven't looked at why you are seeing different from this or where it
is going wrong, so please take a look.

Also, please send new versions as new threads. Deeply nested versions
like you have here are both hard to read and end up way back in
reviewer's inboxes!

Thanks

Jonathan

